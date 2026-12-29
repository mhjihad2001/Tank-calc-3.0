import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/calibration_engine.dart';
import 'package:tank_calc/domain/engines/coefficient_table.dart';
import 'package:tank_calc/domain/engines/cru_engine.dart';
import 'package:tank_calc/domain/engines/csv_export.dart';
import 'package:tank_calc/domain/engines/dual_correction.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';
import 'package:tank_calc/domain/engines/injection_engine.dart';
import 'package:tank_calc/domain/engines/loss_engine.dart';
import 'package:tank_calc/domain/engines/n2_engine.dart';
import 'package:tank_calc/domain/engines/production_engine.dart';
import 'package:tank_calc/domain/engines/solution_engine.dart';
import 'package:tank_calc/domain/entities/operations.dart';

void main() {
  group('coefficient table + dual correction', () {
    test('VCC lookup picks band row, flags out of range', () {
      final lookup = CoefficientTable.find(0.745, CoefficientTable.defaultVcc);
      expect(lookup.coefficient, 0.00120);
      expect(lookup.outOfRange, isFalse);
      final low = CoefficientTable.find(0.5, CoefficientTable.defaultVcc);
      expect(low.outOfRange, isTrue);
      expect(low.coefficient, 0.00152);
    });

    test('empty/invalid table and bad density throw, no made-up coeff', () {
      expect(
        () => CoefficientTable.find(0.745, const []),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => CoefficientTable.find(double.nan, CoefficientTable.defaultVcc),
        throwsA(isA<EngineException>()),
      );
      expect(
        CoefficientTable.validate(const [
          DensityCoefficientRow(0.7, 0.001),
          DensityCoefficientRow(0.7, 0.001),
        ]),
        isNotEmpty,
      );
    });

    test('volumeAt30 linear formula golden', () {
      // 100000 - 100000*0.0012*(40-30) = 98800
      expect(
        CoefficientTable.volumeAt30(
          naturalVolume: 100000,
          tempC: 40,
          coefficient: 0.0012,
        ),
        closeTo(98800, 1e-9),
      );
    });

    test('dual correction: three methods + deviation surfaced', () {
      final r = DualCorrection.calculate(
        observedVolume: 100000,
        observedTempC: 40,
        density: 745,
      );
      expect(r.density15KgM3, 745);
      expect(r.density30KgM3, lessThan(745));
      expect(r.volume30Astm, lessThan(100000));
      expect(r.volume30Vcc, lessThan(100000));
      expect(r.volume30Vcf30, lessThan(100000));
      expect(r.deviationAstmVsVccPercent, greaterThanOrEqualTo(0));
      expect(r.selectedVolume30, r.volume30Astm);
      // At exactly 30 °C all methods return the observed volume.
      final at30 = DualCorrection.calculate(
        observedVolume: 100000,
        observedTempC: 30,
        density: 0.745,
      );
      expect(at30.volume30Astm, closeTo(100000, 1));
      expect(at30.volume30Vcc, closeTo(100000, 1e-9));
      expect(at30.volume30Vcf30, closeTo(100000, 1e-9));
    });

    test('dual correction rejects invalid density/temp (no defaults)', () {
      expect(
        () => DualCorrection.calculate(
          observedVolume: 1000,
          observedTempC: 40,
          density: 0,
        ),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => DualCorrection.calculate(
          observedVolume: 1000,
          observedTempC: double.nan,
          density: 745,
        ),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('production engine', () {
    const calib = [
      CalibrationRow(dipMm: 0, volumeLiters: 0),
      CalibrationRow(dipMm: 1000, volumeLiters: 100000),
      CalibrationRow(dipMm: 2000, volumeLiters: 200000),
    ];

    test('golden balance: feed processed, product produced, loss B', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-501A',
            role: TankRole.feed,
            openingVolumeLiters: 500000,
            closingVolumeLiters: 400000,
            receivedLiters: 50000,
          ),
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            groupCode: 'Diesel',
            openingVolumeLiters: 100000,
            closingVolumeLiters: 180000,
            deliveredLiters: 60000,
            internalUsedLiters: 5000,
          ),
        ],
      );
      expect(r.totalFeed, 150000); // 500k-400k+50k
      expect(r.totalProductA, 145000); // 80k change + 60k + 5k
      expect(r.lossA, 5000);
      expect(r.totalChangeB, 145000);
      expect(r.groupProduction['Diesel'], 145000);
      expect(r.isBlocked, isFalse);
    });

    test('regression: dip mode ignores stale volume input', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            mode: ReadingMode.dip,
            openingDipMm: 1000,
            closingDipMm: 500,
            openingVolumeLiters: 999999, // stale, must be ignored
            closingVolumeLiters: 50000, // stale, must be ignored
            calibrationRows: calib,
          ),
        ],
      );
      expect(r.tanks.single.openingVolume, 100000);
      expect(r.tanks.single.closingVolume, 50000);
    });

    test('regression: volume mode ignores stale dip input', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            mode: ReadingMode.volume,
            openingDipMm: 2000,
            closingDipMm: 2000,
            openingVolumeLiters: 42000,
            closingVolumeLiters: 43000,
            calibrationRows: calib,
          ),
        ],
      );
      expect(r.tanks.single.openingVolume, 42000);
      expect(r.tanks.single.change, 1000);
    });

    test('regression: T-508 received quantity is counted like any tank', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-508',
            role: TankRole.feed,
            openingVolumeLiters: 100000,
            closingVolumeLiters: 90000,
            receivedLiters: 30000,
          ),
        ],
      );
      expect(r.totalFeed, 40000); // old code dropped the 30000
    });

    test('missing calibration flagged, volume null not zero', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-999',
            role: TankRole.product,
            mode: ReadingMode.dip,
            openingDipMm: 1000,
            closingDipMm: 1200,
          ),
        ],
      );
      expect(r.tanks.single.openingVolume, isNull);
      expect(r.isBlocked, isTrue);
      expect(r.warnings.join(), contains('no calibration'));
    });

    test('no invented capacity: ullage null when unknown', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            openingVolumeLiters: 1000,
            closingVolumeLiters: 2000,
          ),
        ],
      );
      expect(r.tanks.single.ullageLiters, isNull);
    });

    test('30C basis requires density+temp, no silent defaults', () {
      final r = ProductionEngine.compute(
        basis: CalculationBasis.at30,
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            openingVolumeLiters: 100000,
            closingVolumeLiters: 110000,
          ),
        ],
      );
      expect(r.tanks.single.closingVolume, isNull);
      expect(r.warnings.join(), contains('no default substituted'));
    });

    test('ERP difference is real with production override', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            groupCode: 'Diesel',
            openingVolumeLiters: 100000,
            closingVolumeLiters: 150000,
            deliveredLiters: 20000,
          ),
        ],
        erpRows: const [
          ErpRowConfigInput(
            itemCode: 'DIESEL',
            itemName: 'Diesel',
            assignedTankNames: ['T-506'],
            productionOverrideLiters: 65000, // derived would be 70000
          ),
        ],
      );
      final row = r.erpRows.single;
      expect(row.productionDerived, isFalse);
      expect(row.closingStock, 145000);
      expect(row.difference, -5000); // not forced to zero
      expect(row.hasDifference, isTrue);
    });

    test(
      'ERP splits must sum to 100 per tank; duplicate assignment warned',
      () {
        final r = ProductionEngine.compute(
          tanks: const [
            ProductionTankInput(
              tankName: 'T-501A',
              role: TankRole.feed,
              openingVolumeLiters: 100000,
              closingVolumeLiters: 50000,
            ),
            ProductionTankInput(
              tankName: 'T-506',
              role: TankRole.product,
              openingVolumeLiters: 0,
              closingVolumeLiters: 10000,
            ),
          ],
          erpRows: const [
            ErpRowConfigInput(
              itemCode: 'COND_EXP',
              itemName: 'Condensate Export',
              rowType: ErpRowType.rawSplit,
              tankSplits: {'T-501A': 75},
            ),
            ErpRowConfigInput(
              itemCode: 'DIESEL',
              itemName: 'Diesel',
              assignedTankNames: ['T-506'],
            ),
            ErpRowConfigInput(
              itemCode: 'DIESEL2',
              itemName: 'Diesel again',
              assignedTankNames: ['t-506'],
            ),
          ],
        );
        expect(r.warnings.join(), contains('sum to 75.0%'));
        expect(r.warnings.join(), contains('double-counted'));
      },
    );

    test('same tank twice in report warned', () {
      final r = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: 'T-506',
            role: TankRole.product,
            openingVolumeLiters: 0,
            closingVolumeLiters: 1000,
          ),
          ProductionTankInput(
            tankName: 't 506',
            role: TankRole.product,
            openingVolumeLiters: 0,
            closingVolumeLiters: 1000,
          ),
        ],
      );
      expect(r.warnings.join(), contains('appears 2 times'));
    });
  });

  group('loss engine', () {
    test('golden natural balance', () {
      final r = LossEngine.compute(
        feedTanks: const [
          LossTankInput(
            tankName: 'T-501A',
            initialTovLiters: 500000,
            finalTovLiters: 400000,
            receivingLiters: 50000,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'T-506',
            initialTovLiters: 100000,
            finalTovLiters: 200000,
            deliveryLiters: 48000,
          ),
        ],
      );
      expect(r.totalFeed, 150000);
      expect(r.totalProduct, 148000);
      expect(r.loss, 2000);
      expect(r.lossPercent, closeTo(1.333, 0.001));
      expect(r.flag, LossFlag.green);
    });

    test('regression: self-blend A->A invents no product', () {
      final r = LossEngine.compute(
        feedTanks: const [
          LossTankInput(
            tankName: 'F1',
            initialTovLiters: 100000,
            finalTovLiters: 0,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'T-509',
            initialTovLiters: 100000,
            finalTovLiters: 100000,
            blendingLines: [
              BlendingLineInput(
                amountLiters: 10000,
                destinationTankName: 'T-509',
              ),
            ],
          ),
        ],
      );
      // Old code produced +10000 from nothing.
      expect(r.totalProduct, 0);
      expect(r.warnings.join(), contains('self-blend'));
    });

    test('regression: destination case mismatch still blends in', () {
      final r = LossEngine.compute(
        feedTanks: const [
          LossTankInput(
            tankName: 'F1',
            initialTovLiters: 100000,
            finalTovLiters: 0,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'T-502A',
            initialTovLiters: 50000,
            finalTovLiters: 40000,
            blendingLines: [
              BlendingLineInput(
                amountLiters: 10000,
                destinationTankName: 't-509',
              ),
            ],
          ),
        ],
        blendingTanks: const [
          LossTankInput(
            tankName: 'T-509',
            initialTovLiters: 20000,
            finalTovLiters: 30000,
          ),
        ],
      );
      // LN net = 40k-50k+10k out = 0; MS net = 30k-(20k+10k in) = 0.
      expect(r.totalProduct, 0);
      expect(r.blendingTanks.single.blendedInLiters, 10000);
    });

    test('regression: large gain flags RED, never GREEN', () {
      final r = LossEngine.compute(
        feedTanks: const [
          LossTankInput(
            tankName: 'F1',
            initialTovLiters: 100000,
            finalTovLiters: 0,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'P1',
            initialTovLiters: 0,
            finalTovLiters: 150000,
          ),
        ],
      );
      expect(r.lossPercent, -50);
      expect(r.flag, LossFlag.gain);
      expect(r.flagLabel, contains('RED'));
    });

    test('TEMP_30C missing density/temp is an error, no 750/25 default', () {
      expect(
        () => LossEngine.compute(
          mode: LossMode.temp30,
          feedTanks: const [
            LossTankInput(
              tankName: 'F1',
              initialTovLiters: 100000,
              finalTovLiters: 50000,
            ),
          ],
          productTanks: const [],
        ),
        throwsA(
          isA<EngineException>().having(
            (e) => e.code,
            'code',
            'missing_correction_input',
          ),
        ),
      );
    });

    test('TEMP_30C dual summary computed', () {
      final r = LossEngine.compute(
        mode: LossMode.temp30,
        feedTanks: const [
          LossTankInput(
            tankName: 'F1',
            initialTovLiters: 100000,
            finalTovLiters: 50000,
            density: 736,
            initialTempC: 35,
            finalTempC: 35,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'P1',
            initialTovLiters: 0,
            finalTovLiters: 49000,
            density: 745,
            initialTempC: 35,
            finalTempC: 35,
          ),
        ],
      );
      expect(r.dualSummary, isNotNull);
      expect(r.totalFeed, lessThan(50000)); // corrected down from 35C
      expect(r.dualSummary!.astmLoss, isNot(equals(r.dualSummary!.vccLoss)));
    });

    test('negative blending amount rejected, not clamped', () {
      expect(
        () => LossEngine.compute(
          feedTanks: const [],
          productTanks: const [
            LossTankInput(
              tankName: 'P1',
              initialTovLiters: 0,
              finalTovLiters: 0,
              blendingLines: [BlendingLineInput(amountLiters: -5)],
            ),
          ],
        ),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('injection engine', () {
    test('wt-ppm golden + required dose inverse', () {
      // 2 L/hr * 0.778 * 5% * 0.885 / 50000 kg/hr * 1e6 = 1.37706 ppm
      final ppm = InjectionEngine.wtPpm(
        doseLitersPerHour: 2,
        basisStreamKgHr: 50000,
        densityKgL: 0.778,
        activeFractionPercent: 5,
        elementFactor: 0.885,
      );
      expect(ppm, closeTo(1.37706, 0.0001));
      final required = InjectionEngine.requiredLitersPerHour(
        targetWtPpm: ppm,
        basisStreamKgHr: 50000,
        densityKgL: 778, // kg/m3 form accepted
        activeFractionPercent: 5,
        elementFactor: 0.885,
      );
      expect(required, closeTo(2, 1e-9));
    });

    test('density 0 / ambiguous rejected, never Infinity', () {
      expect(
        () => InjectionEngine.requiredLitersPerHour(
          targetWtPpm: 5,
          basisStreamKgHr: 50000,
          densityKgL: 0,
          activeFractionPercent: 10,
        ),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => InjectionEngine.normalizeDensityKgL(75),
        throwsA(isA<EngineException>()),
      );
      expect(InjectionEngine.normalizeDensityKgL(778), 0.778);
    });

    test('dosing tank litres/mm + mm/day conversion', () {
      // diameter 1000mm -> pi*500^2/1e6 = 0.7854 L/mm
      final lpm = InjectionEngine.litresPerMm(diameterMm: 1000);
      expect(lpm, closeTo(0.785398, 1e-6));
      final mmDay = InjectionEngine.mmPerDayFromLitersPerHour(
        litersPerHour: 1,
        litresPerMmValue: lpm,
      );
      expect(
        InjectionEngine.litersPerHourFromMmPerDay(
          mmPerDay: mmDay,
          litresPerMmValue: lpm,
        ),
        closeTo(1, 1e-9),
      );
      expect(
        () => InjectionEngine.litresPerMm(diameterMm: 0),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('solution engine', () {
    test('volume-% recipe golden', () {
      final r = SolutionEngine.forTotalVolume(
        totalVolumeLiters: 1000,
        strengthPercent: 10,
        basis: StrengthBasis.volume,
        neatDensityKgL: 1.06,
        solventDensityKgL: 0.74,
      );
      expect(r.neatVolumeLiters, closeTo(100, 1e-9));
      expect(r.solventVolumeLiters, closeTo(900, 1e-9));
      expect(r.strengthVolumePercent, closeTo(10, 1e-9));
      // Weight-% is a different number (denser neat).
      expect(r.strengthWeightPercent, greaterThan(10));
    });

    test('weight-% recipe hits weight target, not volume target', () {
      final r = SolutionEngine.forTotalVolume(
        totalVolumeLiters: 1000,
        strengthPercent: 10,
        basis: StrengthBasis.weight,
        neatDensityKgL: 1.06,
        solventDensityKgL: 0.74,
      );
      expect(r.strengthWeightPercent, closeTo(10, 1e-6));
      expect(r.strengthVolumePercent, lessThan(10));
      expect(r.totalVolumeLiters, closeTo(1000, 1e-9));
    });

    test('purity accounted; invalid inputs rejected', () {
      final r = SolutionEngine.forTotalVolume(
        totalVolumeLiters: 1000,
        strengthPercent: 10,
        basis: StrengthBasis.volume,
        neatDensityKgL: 1.0,
        solventDensityKgL: 1.0,
        purityPercent: 50,
      );
      expect(r.neatVolumeLiters, closeTo(200, 1e-9));
      expect(
        () => SolutionEngine.forTotalVolume(
          totalVolumeLiters: 1000,
          strengthPercent: 10,
          basis: StrengthBasis.volume,
          neatDensityKgL: 0,
          solventDensityKgL: 0.74,
        ),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => SolutionEngine.forTotalVolume(
          totalVolumeLiters: 1000,
          strengthPercent: 100,
          basis: StrengthBasis.volume,
          neatDensityKgL: 1.06,
          solventDensityKgL: 0.74,
        ),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('CRU engine', () {
    test('WAIT/WABT weighted golden', () {
      const beds = [
        CruBedInput(
          name: 'R1',
          catalystWeightTonnes: 10,
          inletTempC: 490,
          outletTempC: 430,
        ),
        CruBedInput(
          name: 'R2',
          catalystWeightTonnes: 30,
          inletTempC: 500,
          outletTempC: 440,
        ),
      ];
      expect(CruEngine.wait(beds), closeTo(497.5, 1e-9));
      expect(CruEngine.wabt(beds), closeTo(467.5, 1e-9));
    });

    test('empty beds / zero catalyst throw, not zero WAIT', () {
      expect(() => CruEngine.wait(const []), throwsA(isA<EngineException>()));
      expect(
        () => CruEngine.wait(const [
          CruBedInput(
            name: 'R1',
            catalystWeightTonnes: 0,
            inletTempC: 490,
            outletTempC: 430,
          ),
        ]),
        throwsA(isA<EngineException>()),
      );
    });

    test('interpolate: midpoint, clamp flag, empty/mismatch errors', () {
      final mid = CruEngine.interpolate(2.0, const [0.8, 3.2], const [0, 24]);
      expect(mid.value, closeTo(12, 1e-9));
      expect(mid.outOfRange, isFalse);
      final clamped = CruEngine.interpolate(5, const [0.8, 3.2], const [0, 24]);
      expect(clamped.value, 24);
      expect(clamped.outOfRange, isTrue);
      expect(
        () => CruEngine.interpolate(1, const [], const []),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => CruEngine.interpolate(1, const [1, 2], const [1]),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => CruEngine.interpolate(double.nan, const [1, 2], const [1, 2]),
        throwsA(isA<EngineException>()),
      );
    });

    test('SOR WAIT golden at reference conditions', () {
      // RON 98, A+0.85N 35 -> Fig22 = 502.1; corrections zero at refs
      // (WHSV 2.0, P 13.5 bar g, MABP 125.6).
      final r = CruEngine.sorWaitAndActivity(
        ron: 98,
        an: 35,
        pressure: 13.5,
        pressureUnit: PressureUnit.barG,
        whsv: 2.0,
        mabp: 125.6,
        actualWait: 510,
      );
      expect(r.sorWaitBase, closeTo(502.1, 1e-9));
      expect(r.pressureCorrection, closeTo(0, 1e-9));
      expect(r.whsvCorrection, closeTo(0, 1e-9));
      expect(r.mabpCorrection, closeTo(0, 1e-9));
      expect(r.activityLoss, closeTo(7.9, 1e-9));
    });

    test('WHSV SG trap: 750 and 0.75 give same result', () {
      final a = CruEngine.whsv(
        feedRate: 100,
        feedUnit: FeedRateUnit.m3PerHour,
        specificGravity: 0.75,
        catalystTonnes: 50,
      );
      final b = CruEngine.whsv(
        feedRate: 100,
        feedUnit: FeedRateUnit.m3PerHour,
        specificGravity: 750,
        catalystTonnes: 50,
      );
      expect(a, closeTo(1.5, 1e-9));
      expect(b, closeTo(a, 1e-9));
      expect(() => CruEngine.normalizeSg(75), throwsA(isA<EngineException>()));
    });

    test('MABP + H2/HC golden', () {
      expect(CruEngine.mabp(100, 125, 160), closeTo(127.5, 1e-9));
      final ratio = CruEngine.h2HcRatio(
        recycleGasNm3PerHour: 22414,
        h2PurityVolPercent: 100,
        feedKgPerHour: 100000,
        feedMolecularWeight: 100,
      );
      expect(ratio, closeTo(1, 1e-9));
    });
  });

  group('N2 engine', () {
    const table = [
      N2Row(heightMm: 0, volume: 0),
      N2Row(heightMm: 100, volume: 1250),
      N2Row(heightMm: 200, volume: 2600),
    ];

    test('exact + interpolated', () {
      expect(N2Engine.volumeAtHeight(table, 100).volume, 1250);
      expect(N2Engine.volumeAtHeight(table, 100).exactMatch, isTrue);
      expect(N2Engine.volumeAtHeight(table, 150).volume, closeTo(1925, 1e-9));
    });

    test('NaN / out of range / empty table are clear errors', () {
      expect(
        () => N2Engine.volumeAtHeight(table, double.nan),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => N2Engine.volumeAtHeight(table, 500),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => N2Engine.volumeAtHeight(const [], 100),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('CSV export', () {
    test('quoting + formula injection guard', () {
      expect(CsvExport.escapeCell('=2+5'), "'=2+5");
      expect(CsvExport.escapeCell('+cmd'), "'+cmd");
      expect(CsvExport.escapeCell('@SUM(A1)'), "'@SUM(A1)");
      expect(CsvExport.escapeCell('-Tank'), "'-Tank");
      expect(CsvExport.escapeCell('a,b'), '"a,b"');
      expect(CsvExport.escapeCell('say "hi"'), '"say ""hi"""');
      expect(CsvExport.escapeCell(12500.0), '12500');
      expect(CsvExport.escapeCell(null), '');
    });

    test('production/loss/bulk CSV contain totals', () {
      final prod = ProductionEngine.compute(
        tanks: const [
          ProductionTankInput(
            tankName: '=Evil',
            role: TankRole.feed,
            openingVolumeLiters: 100000,
            closingVolumeLiters: 50000,
          ),
        ],
      );
      final csv = CsvExport.productionReport(prod, dateStr: '2026-12-29');
      expect(csv, contains("'=Evil"));
      expect(csv, contains('Total feed (L),50000'));

      final loss = LossEngine.compute(
        feedTanks: const [
          LossTankInput(
            tankName: 'F1',
            initialTovLiters: 100000,
            finalTovLiters: 0,
          ),
        ],
        productTanks: const [
          LossTankInput(
            tankName: 'P1',
            initialTovLiters: 0,
            finalTovLiters: 99000,
          ),
        ],
      );
      expect(CsvExport.lossReport(loss), contains('Loss (L),1000'));

      const sheet = BulkDipSheet(
        id: 's1',
        dateStr: '2026-12-29',
        entries: [
          BulkDipEntry(
            tankId: 't1',
            tankName: 'T-101, North',
            dipMm: 1000,
            volumeLiters: 102400,
            netVolumeLiters: 102400,
          ),
        ],
      );
      expect(CsvExport.bulkDipSheet(sheet), contains('"T-101, North"'));
    });
  });
}
