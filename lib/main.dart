import 'package:material_ui/material_ui.dart';

import 'app/services.dart';
import 'app/tank_calc_app.dart';
import 'data/db/app_database.dart';
import 'data/repositories/drift_master_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = DriftMasterRepository(AppDatabase.defaults());
  await repository.seedDemoDataIfEmpty();
  runApp(
    ServicesScope(
      services: AppServices(repository),
      child: const TankCalcApp(),
    ),
  );
}
