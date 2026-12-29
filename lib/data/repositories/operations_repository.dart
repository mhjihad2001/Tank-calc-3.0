import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';

/// Step 3 operations persistence (bulk dip sheets, transfer logs,
/// blending programs, saved drafts) in the same single database.
abstract interface class OperationsRepository {
  Stream<List<BulkDipSheet>> watchBulkDipSheets();
  Future<List<BulkDipSheet>> listBulkDipSheets();
  Future<void> saveBulkDipSheet(BulkDipSheet sheet);
  Future<void> deleteBulkDipSheet(String id);

  Stream<List<TransferLog>> watchTransferLogs();
  Future<List<TransferLog>> listTransferLogs();
  Future<void> saveTransferLog(TransferLog log);
  Future<void> deleteTransferLog(String id);

  Stream<List<BlendProgram>> watchBlendPrograms();
  Future<List<BlendProgram>> listBlendPrograms();
  Future<void> saveBlendProgram(BlendProgram program);
  Future<void> deleteBlendProgram(String id);

  Stream<List<SavedDraft>> watchDrafts();
  Future<List<SavedDraft>> listDrafts();
  Future<SavedDraft?> getDraft(String moduleKey, String contextKey);

  /// Upserts by (moduleKey, contextKey) — autosave overwrites the
  /// previous draft of the same module instead of piling up copies.
  Future<void> saveDraft(SavedDraft draft);
  Future<void> deleteDraft(String id);

  /// Atomically replaces operations data (backup import). Master data
  /// and settings/PIN are handled separately and never touched here.
  Future<void> replaceOperationsData({
    required List<BulkDipSheet> bulkDipSheets,
    required List<TransferLog> transferLogs,
    required List<BlendProgram> blendPrograms,
    required List<SavedDraft> drafts,
  });

  /// Backup import: master + operations in one transaction.
  Future<void> replaceAllData({
    required List<Tank> tanks,
    required List<Product> products,
    required List<BulkDipSheet> bulkDipSheets,
    required List<TransferLog> transferLogs,
    required List<BlendProgram> blendPrograms,
    required List<SavedDraft> drafts,
    ProcessData process = const ProcessData(),
  });
}
