import 'package:material_ui/material_ui.dart';

import '../core/security/pin_gate.dart';
import '../data/repositories/operations_repository.dart';
import '../data/repositories/process_repository.dart';
import '../data/repositories/tank_repository.dart';

/// App-wide services, provided once at the root. Plain InheritedWidget —
/// no state-management framework until a real need appears.
class AppServices {
  AppServices(this.repository)
    : pinGate = PinGateService(_RepositoryPinStore(repository));

  final MasterDataRepository repository;
  final PinGateService pinGate;

  /// Step 3 operations data, same underlying database/repository.
  OperationsRepository get operations => repository as OperationsRepository;

  /// Step 4 process/reporting data, same underlying database.
  ProcessRepository get process => repository as ProcessRepository;

  static AppServices of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_ServicesScope>();
    assert(scope != null, 'AppServices not found in widget tree');
    return scope!.services;
  }
}

class _RepositoryPinStore implements PinStore {
  _RepositoryPinStore(this._repo);
  final MasterDataRepository _repo;
  @override
  Future<String?> read(String key) => _repo.getSetting(key);
  @override
  Future<void> write(String key, String value) => _repo.setSetting(key, value);
  @override
  Future<void> delete(String key) => _repo.deleteSetting(key);
}

class ServicesScope extends StatelessWidget {
  const ServicesScope({super.key, required this.services, required this.child});

  final AppServices services;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      _ServicesScope(services: services, child: child);
}

class _ServicesScope extends InheritedWidget {
  const _ServicesScope({required this.services, required super.child});
  final AppServices services;
  @override
  bool updateShouldNotify(_ServicesScope old) => services != old.services;
}
