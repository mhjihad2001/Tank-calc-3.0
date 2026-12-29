import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tank_calc/app/services.dart';
import 'package:tank_calc/app/tank_calc_app.dart';
import 'package:tank_calc/core/theme/app_theme.dart';
import 'package:tank_calc/data/db/app_database.dart';
import 'package:tank_calc/data/repositories/drift_master_repository.dart';
import 'package:tank_calc/features/operations/bulk_dip_screen.dart';
import 'package:tank_calc/features/process/production_screen.dart';

/// Preview screenshots rendered through the real Flutter UI (golden tests),
/// used because headless Chrome is unavailable in the dev VM.
/// Regenerate with:
///   flutter test --update-goldens test/preview_golden_test.dart
Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final path in paths) {
    final bytes = await File(path).readAsBytes();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(() async {
    final home = Platform.environment['HOME']!;
    final fonts =
        '$home/workspace/tooling/flutter/bin/cache/artifacts/material_fonts';
    await _loadFont('Roboto', [
      '$fonts/Roboto-Regular.ttf',
      '$fonts/Roboto-Medium.ttf',
      '$fonts/Roboto-Bold.ttf',
    ]);
    await _loadFont('MaterialIcons', ['$fonts/MaterialIcons-Regular.otf']);
    // Theme declares DejaVu Sans as glyph fallback (Roboto/Noto lack →
    // in "Dip → Volume").
    const dejavu = '/usr/share/fonts/truetype/dejavu';
    if (File('$dejavu/DejaVuSans.ttf').existsSync()) {
      await _loadFont('DejaVu Sans', [
        '$dejavu/DejaVuSans.ttf',
        '$dejavu/DejaVuSans-Bold.ttf',
      ]);
    }
  });

  late AppDatabase db;
  late DriftMasterRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftMasterRepository(db);
    await repo.seedDemoDataIfEmpty();
  });
  tearDown(() => db.close());

  void phoneSize(WidgetTester tester) {
    // 412x915 logical (typical Android phone), 2x for crisp PNGs.
    tester.view.physicalSize = const Size(824, 1830);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
  }

  Widget app() =>
      ServicesScope(services: AppServices(repo), child: const TankCalcApp());

  testWidgets('preview: home dashboard', (tester) async {
    phoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Tank Farm & Volume Operations'), findsOneWidget);
    await expectLater(
      find.byType(TankCalcApp),
      matchesGoldenFile('goldens/01-home.png'),
    );
  });

  testWidgets('preview: dip to volume result', (tester) async {
    phoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dip → Volume').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();
    expect(find.text('461,600 L'), findsOneWidget);
    await expectLater(
      find.byType(TankCalcApp),
      matchesGoldenFile('goldens/02-dip-volume.png'),
    );
  });

  testWidgets('preview: bulk dip matrix with entries', (tester) async {
    phoneSize(tester);
    await tester.pumpWidget(
      ServicesScope(
        services: AppServices(repo),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: const BulkDipScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final dipFields = find.widgetWithText(TextField, 'Dip (mm)');
    await tester.enterText(dipFields.at(0), '4500');
    await tester.enterText(dipFields.at(1), '1000');
    await tester.pumpAndSettle();
    // Dismiss keyboard/focus so the full sheet is visible.
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    expect(find.textContaining('461,600'), findsWidgets);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/03-bulk-dip.png'),
    );
  });

  testWidgets('preview: production and ERP', (tester) async {
    phoneSize(tester);
    await tester.pumpWidget(
      ServicesScope(
        services: AppServices(repo),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: const ProductionScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Production & ERP'), findsWidgets);
    // Fill sample readings so the preview shows computed production,
    // not empty-form validation errors.
    final opening = find.widgetWithText(TextField, 'Opening volume (L)');
    final closing = find.widgetWithText(TextField, 'Closing volume (L)');
    final delivered = find.widgetWithText(TextField, 'Delivered (L)');
    await tester.enterText(opening.at(0), '400000');
    await tester.enterText(closing.at(0), '461600');
    await tester.enterText(delivered.at(0), '20000');
    await tester.enterText(opening.at(1), '100000');
    await tester.enterText(closing.at(1), '120000');
    await tester.pumpAndSettle();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    expect(find.textContaining('Produced'), findsWidgets);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/04-production-erp.png'),
    );
  });
}
