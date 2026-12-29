import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';

/// Master-data persistence boundary. One local database is the single
/// source of truth (the old app's dual Room+SharedPreferences storage
/// silently reverted data).
abstract interface class MasterDataRepository {
  Stream<List<Tank>> watchTanks();
  Stream<List<Product>> watchProducts();
  Future<List<Tank>> listTanks();
  Future<List<Product>> listProducts();
  Future<void> saveTank(Tank tank);
  Future<void> deleteTank(String id);
  Future<void> saveProduct(Product product);
  Future<void> deleteProduct(String id);

  /// Atomically replaces all master data (backup import).
  /// Settings (incl. PIN) are never touched by import.
  Future<void> replaceMasterData({
    required List<Tank> tanks,
    required List<Product> products,
  });

  Future<String?> getSetting(String key);
  Future<void> setSetting(String key, String value);
  Future<void> deleteSetting(String key);

  /// Seeds clearly-marked demo data on first run only.
  Future<void> seedDemoDataIfEmpty();
}
