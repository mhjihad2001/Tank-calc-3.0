import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/data/backup/backup_service.dart';
import 'package:tank_calc/domain/engines/calibration_engine.dart';
import 'package:tank_calc/domain/entities/operations.dart';
import 'package:tank_calc/domain/entities/product.dart';
import 'package:tank_calc/domain/entities/tank.dart';

/// Builds an old-app-format backup (schema 2) exactly as BackupManager.kt
/// does: checksum = SHA-256 of the serialized data payload.
String oldBackup({
  int schema = 2,
  String app = 'TankCalc',
  bool tamper = false,
}) {
  final payload = {
    'tanks': [
      {
        'id': 't1',
        'name': 'T-201',
        'type': 'PRODUCT',
        'shape': 'VERTICAL',
        'maxVolumeLiters': 200000.0,
        'productId': 'p1',
        'dipCalibrationMode': 'BASE_10MM_PLUS_FRACTION',
      },
      {
        'id': 't2',
        'name': 'T-202',
        'type': 'FEED',
        'shape': 'VERTICAL',
        'dipCalibrationMode': 'DIRECT_1MM',
      },
    ],
    'calibration': {
      'dip': {
        'T-201': [
          [0.0, 0.0],
          [10.0, 1000.0],
          [20.0, 2010.0],
        ],
        'T-202': [
          [0.0, 0.0],
          [1000.0, 50000.0],
        ],
      },
      'fraction': {
        'T-201': [
          [1.0, 100.0],
          [5.0, 505.0],
          [9.0, 910.0],
        ],
      },
      'n2': <String, dynamic>{},
    },
    'products': [
      {
        'id': 'p1',
        'name': 'MS',
        'shortCode': 'MS',
        'category': 'PRODUCT',
        'defaultDensity15': 745.0,
        'colorHex': '#EF6C00',
        'isActive': true,
        'erpReportGroup': 'MS',
      },
    ],
    'settings': {'passwordHash': 'should-never-import'},
  };
  final payloadJson = jsonEncode(payload);
  final envelope = {
    'app': app,
    'schemaVersion': schema,
    'createdAt': '2026-12-29 10:00:00',
    'deviceInfo': 'test',
    'manifest': {'exportType': 'FULL_BACKUP', 'tanksCount': 2},
    'checksum': BackupService.sha256Hex(payloadJson),
    'data': null,
  };
  var text = jsonEncode(envelope)
      .replaceFirst('"data":null', '"data":$payloadJson');
  if (tamper) text = text.replaceFirst('200000.0', '999999.0');
  return text;
}

void main() {
  group('old backup import', () {
    test('valid schema-2 backup imports tanks/products/calibration', () {
      final preview = BackupService.parseAndValidate(oldBackup());
      expect(preview.tanks.length, 2);
      expect(preview.products.single.density15KgM3, 745);
      final t201 = preview.tanks.firstWhere((t) => t.name == 'T-201');
      // 10mm base + fraction expanded to direct rows:
      // 0,1,5,9,10,11,15,19,20
      expect(t201.calibrationRows.length, 9);
      final table = t201.calibrationTable!;
      expect(table.volumeAtDip(15), 1505); // base 1000 + fraction 505
      expect(table.volumeAtDip(10), 1000);
    });

    test('tampered payload is rejected by checksum', () {
      expect(
        () => BackupService.parseAndValidate(oldBackup(tamper: true)),
        throwsA(
          isA<BackupException>().having(
            (e) => e.code,
            'code',
            'checksum_mismatch',
          ),
        ),
      );
    });

    test('wrong schema is rejected', () {
      expect(
        () => BackupService.parseAndValidate(oldBackup(schema: 99)),
        throwsA(
          isA<BackupException>().having(
            (e) => e.code,
            'code',
            'unsupported_schema',
          ),
        ),
      );
    });

    test('wrong app is rejected', () {
      expect(
        () => BackupService.parseAndValidate(oldBackup(app: 'Other')),
        throwsA(
          isA<BackupException>().having((e) => e.code, 'code', 'wrong_app'),
        ),
      );
    });

    test('garbage is rejected', () {
      expect(
        () => BackupService.parseAndValidate('not json'),
        throwsA(isA<BackupException>()),
      );
    });
  });

  group('new backup export', () {
    test('round-trips through the importer with checksum intact', () {
      final tanks = [
        const Tank(
          id: 'a',
          name: 'T-A',
          productId: 'p',
          calibrationRows: [
            CalibrationRow(dipMm: 0, volumeLiters: 0),
            CalibrationRow(dipMm: 1000, volumeLiters: 102400),
          ],
        ),
      ];
      final products = [
        const Product(
          id: 'p',
          name: 'HSD',
          shortCode: 'HSD',
          density15KgM3: 830,
        ),
      ];
      final json = BackupService.buildExport(tanks: tanks, products: products);
      expect(json.contains('password'), isFalse);
      final preview = BackupService.parseAndValidate(json);
      expect(preview.schemaVersion, BackupService.currentSchema);
      expect(preview.tanks.single.calibrationRows.length, 2);
      expect(preview.products.single.density15KgM3, 830);
    });

    test('operations sections round-trip through export/import', () {
      final json = BackupService.buildExport(
        tanks: const [Tank(id: 'a', name: 'T-A')],
        products: const [],
        bulkDipSheets: const [
          BulkDipSheet(
            id: 's1',
            dateStr: '2026-12-29',
            entries: [
              BulkDipEntry(
                tankId: 'a',
                tankName: 'T-A',
                dipMm: 1000,
                volumeLiters: 100000,
                netVolumeLiters: 100000,
              ),
            ],
          ),
        ],
        transferLogs: [
          TransferLog(
            id: 'tr1',
            dateTime: DateTime(2026, 12, 29),
            sourceTankId: 'a',
            sourceTankName: 'T-A',
            destTankId: 'b',
            destTankName: 'T-B',
            quantityOutLiters: 5000,
            quantityInLiters: 4900,
            differenceLiters: -100,
          ),
        ],
        blendPrograms: const [
          BlendProgram(
            id: 'b1',
            name: 'Blend',
            tankName: 'T-A',
            targetVolumeLiters: 10000,
            components: [
              BlendComponent(id: 'c1', name: 'Light', ratioPercent: 100),
            ],
          ),
        ],
        drafts: const [
          SavedDraft(
            id: 'd1',
            moduleKey: 'transfer',
            moduleTitle: 'Tank Transfer',
            payloadJson: '{"x":1}',
          ),
        ],
      );
      final preview = BackupService.parseAndValidate(json);
      expect(preview.bulkDipSheets.single.entries.single.volumeLiters, 100000);
      expect(preview.transferLogs.single.differenceLiters, -100);
      expect(preview.blendPrograms.single.components.single.ratioPercent, 100);
      expect(preview.drafts.single.moduleKey, 'transfer');
    });
  });

  group('old backup operations sections', () {
    String oldBackupWithOps() {
      final payload = {
        'tanks': [
          {'id': 't1', 'name': 'T-201', 'type': 'PRODUCT'},
        ],
        'calibration': {
          'dip': {
            'T-201': [
              [0.0, 0.0],
              [1000.0, 100000.0],
            ],
          },
          'fraction': <String, dynamic>{},
          'n2': <String, dynamic>{},
        },
        'products': <dynamic>[],
        'settings': {'passwordHash': 'never-import'},
        'transactions': [
          {
            'id': 'tx1',
            'tankName': 'T-201',
            'type': 'RECEIVE',
            'productName': 'MS',
            'dateTime': '2026-12-28 08:00:00',
            'initialDip': 1000.0,
            'finalDip': 2000.0,
            'initialVolume': 100000.0,
            'finalVolume': 200000.0,
            'quantity': 100000.0,
            'mode': 'NORMAL',
          },
          {
            'id': 'tx2',
            'tankName': 'T-201',
            'type': 'DELIVERY',
            'productName': 'MS',
            'dateTime': '2026-12-28 12:00:00',
            'initialDip': 2000.0,
            'finalDip': 1500.0,
            'initialVolume': 200000.0,
            'finalVolume': 150000.0,
            'quantity': 50000.0,
            'mode': 'NORMAL',
          },
        ],
        'blendPrograms': [
          {
            'id': 'bp1',
            'name': 'MS Blend',
            'tankName': 'T-201',
            'stages': [
              {
                'id': 'st1',
                'stageName': 'Stage 1',
                'componentName': 'Light',
                'orderIndex': 0,
              },
              {
                'id': 'st2',
                'stageName': 'Stage 2',
                'componentName': 'Heavy',
                'orderIndex': 1,
              },
            ],
          },
        ],
        'blendRecords': [
          {
            'id': 'br1',
            'programId': 'bp1',
            'programName': 'MS Blend',
            'tankName': 'T-201',
            'dateTime': '2026-12-28 09:00:00',
            'finalVolumeL': 100000.0,
            'componentTransfers': [
              {
                'stageName': 'Stage 1',
                'componentName': 'Light',
                'transferredL': 60000.0,
              },
              {
                'stageName': 'Stage 2',
                'componentName': 'Heavy',
                'transferredL': 40000.0,
              },
            ],
          },
        ],
        'drafts': [
          {
            'id': 'dr1',
            'moduleKey': 'transfer_calc',
            'moduleTitle': 'Transfer',
            'contextKey': '',
            'payloadJson': '{"a":1}',
            'lastModified': 1767000000000,
          },
        ],
        'lossReports': [
          {'id': 'lr1'},
        ],
        'extraStorageKeys': {
          'bulk_dip_sheets_data': jsonEncode([
            {
              'dateStr': '2026-12-28',
              'entries': {
                't1': {
                  'tankId': 't1',
                  'tankName': 'T-201',
                  'dipMm': 1500.0,
                  'calculatedVolume': 150000.0,
                  'netVolume': 150000.0,
                  'isInvalid': false,
                },
              },
              'lastModified': 1767000000000,
            },
          ]),
        },
      };
      final payloadJson = jsonEncode(payload);
      final envelope = {
        'app': 'TankCalc',
        'schemaVersion': 2,
        'createdAt': '2026-12-29 10:00:00',
        'deviceInfo': 'test',
        'manifest': {'exportType': 'FULL_BACKUP'},
        'checksum': BackupService.sha256Hex(payloadJson),
        'data': null,
      };
      return jsonEncode(envelope)
          .replaceFirst('"data":null', '"data":$payloadJson');
    }

    test('transactions, blend, drafts, bulk sheets imported + counted', () {
      final preview = BackupService.parseAndValidate(oldBackupWithOps());
      // Transactions → external transfer logs.
      expect(preview.transferLogs.length, 2);
      expect(preview.transferLogs[0].sourceTankName, 'External');
      expect(preview.transferLogs[0].destTankName, 'T-201');
      expect(preview.transferLogs[1].sourceTankName, 'T-201');
      expect(preview.transferLogs[1].destTankName, 'External');
      // Blend ratios derived from latest record.
      final program = preview.blendPrograms.single;
      expect(program.components[0].ratioPercent, 60);
      expect(program.components[1].ratioPercent, 40);
      expect(program.targetVolumeLiters, 100000);
      // Drafts + bulk sheets from extraStorageKeys.
      expect(preview.drafts.single.moduleKey, 'transfer_calc');
      expect(preview.bulkDipSheets.single.dateStr, '2026-12-28');
      expect(preview.bulkDipSheets.single.entries.single.volumeLiters, 150000);
      // Step 4: loss reports are now imported, not deferred.
      expect(preview.process.lossReports.single.id, 'lr1');
      // Settings are warned, never imported.
      expect(preview.warnings.any((w) => w.contains('settings/PIN')), isTrue);
    });
  });
}
