import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/app/services.dart';
import 'package:tank_calc/app/tank_calc_app.dart';
import 'package:tank_calc/data/db/app_database.dart';
import 'package:tank_calc/data/repositories/drift_master_repository.dart';
import 'package:tank_calc/features/operations/blending_screen.dart';
import 'package:tank_calc/features/operations/bulk_dip_screen.dart';
import 'package:tank_calc/features/operations/drafts_screen.dart';
import 'package:tank_calc/features/operations/transfer_screen.dart';
import 'package:tank_calc/features/process/cru_screen.dart';
import 'package:tank_calc/features/process/injection_screen.dart';
import 'package:tank_calc/features/process/loss_screen.dart';
import 'package:tank_calc/features/process/n2_screen.dart';
import 'package:tank_calc/features/process/production_screen.dart';
import 'package:tank_calc/features/process/solution_screen.dart';

void main() {
  late AppDatabase db;
  late DriftMasterRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftMasterRepository(db);
    await repo.seedDemoDataIfEmpty();
  });
  tearDown(() => db.close());

  Widget app() =>
      ServicesScope(services: AppServices(repo), child: const TankCalcApp());

  testWidgets('dashboard shows module groups and ready modules', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Tank Calc'), findsWidgets);
    expect(find.text('Tank Farm & Volume Operations'), findsOneWidget);
    expect(find.text('Dip → Volume'), findsWidgets);
  });

  testWidgets('dip calculator uses seeded demo tank from DB', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dip → Volume').last);
    await tester.pumpAndSettle();
    // Tap Calculate (stream may deliver after first frame).
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();
    // Default dip 4,500 mm on demo T-101: 461,600 L.
    expect(find.text('461,600 L'), findsOneWidget);
  });

  testWidgets('tank master lists demo tanks', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tanks'));
    await tester.pumpAndSettle();
    expect(find.text('T-101 (demo)'), findsOneWidget);
  });

  Widget screen(Widget child) => ServicesScope(
    services: AppServices(repo),
    child: MaterialApp(home: child),
  );

  testWidgets('bulk dip matrix flags tank without calibration', (tester) async {
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(screen(const BulkDipScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Bulk Dip Matrix'), findsOneWidget);
    expect(find.text('T-101 (demo)'), findsOneWidget);
    // Enter dip for both demo tanks; T-102 has no calibration.
    final dipFields = find.widgetWithText(TextField, 'Dip (mm)');
    await tester.enterText(dipFields.at(0), '1000');
    await tester.enterText(dipFields.at(1), '1000');
    await tester.pumpAndSettle();
    expect(find.textContaining('102,400 L'), findsWidgets);
    expect(find.textContaining('no calibration table'), findsOneWidget);
    expect(find.textContaining('excluded'), findsOneWidget);
  });

  testWidgets('transfer, blending and drafts screens open', (tester) async {
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(screen(const TransferScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Tank Transfer'), findsOneWidget);
    expect(find.text('Save transfer log'), findsOneWidget);

    await tester.pumpWidget(screen(const BlendingScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Product Blending'), findsOneWidget);
    expect(find.text('Save blend program'), findsOneWidget);

    await tester.pumpWidget(screen(const DraftsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Saved Drafts'), findsOneWidget);
  });

  testWidgets('step 4 process screens open', (tester) async {
    tester.view.physicalSize = const Size(500, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    for (final (screen, title) in [
      (const ProductionScreen(), 'Production & ERP'),
      (const LossScreen(), 'Process Loss'),
      (const InjectionScreen(), 'Chemical Injection'),
      (const SolutionScreen(), 'Solution Making'),
      (const CruScreen(), 'CRU WAIT'),
      (const N2Screen(), 'N2 Water Column'),
    ]) {
      await tester.pumpWidget(
        ServicesScope(
          services: AppServices(repo),
          child: MaterialApp(home: screen),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(title), findsWidgets, reason: title);
    }
  });
}
