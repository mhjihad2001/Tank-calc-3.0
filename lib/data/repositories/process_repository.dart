import '../../domain/entities/process.dart';

/// Step 4 process/reporting persistence in the same single database.
abstract interface class ProcessRepository {
  Future<List<ProductionDay>> listProductionDays();
  Future<void> saveProductionDay(ProductionDay day);
  Future<void> deleteProductionDay(String id);

  Future<List<LossReportRecord>> listLossReports();
  Future<void> saveLossReport(LossReportRecord report);
  Future<void> deleteLossReport(String id);

  Future<List<Chemical>> listChemicals();
  Future<void> saveChemical(Chemical chemical);
  Future<void> deleteChemical(String id);

  Future<List<DosingTank>> listDosingTanks();
  Future<void> saveDosingTank(DosingTank tank);
  Future<void> deleteDosingTank(String id);

  Future<List<InjectionRecord>> listInjectionRecords();
  Future<void> saveInjectionRecord(InjectionRecord record);
  Future<void> deleteInjectionRecord(String id);

  Future<List<SolutionPreset>> listSolutionPresets();
  Future<void> saveSolutionPreset(SolutionPreset preset);
  Future<void> deleteSolutionPreset(String id);

  Future<List<SolutionBatch>> listSolutionBatches();
  Future<void> saveSolutionBatch(SolutionBatch batch);
  Future<void> deleteSolutionBatch(String id);

  Future<List<CruBed>> listCruBeds();
  Future<void> saveCruBed(CruBed bed);
  Future<void> deleteCruBed(String id);

  Future<List<CruRecord>> listCruRecords();
  Future<void> saveCruRecord(CruRecord record);
  Future<void> deleteCruRecord(String id);

  Future<List<N2Reading>> listN2Readings();
  Future<void> saveN2Reading(N2Reading reading);
  Future<void> deleteN2Reading(String id);

  /// N2 calibration rows: tankName -> [[heightMm, volume], ...].
  Future<Map<String, List<List<double>>>> listN2RowsByTank();
  Future<void> saveN2Rows(String tankName, List<List<double>> rows);

  Future<List<ReadingLog>> listReadingLogs();

  /// Singleton JSON documents (production setup, CRU lookup tables),
  /// stored in settings under process keys — configuration, not a
  /// second copy of master data.
  Future<String?> getProductionSetupJson();
  Future<void> setProductionSetupJson(String? json);
  Future<String?> getCruTablesJson();
  Future<void> setCruTablesJson(String? json);

  Future<ProcessData> loadProcessData();

  /// Atomically replaces all Step 4 data (backup import).
  Future<void> replaceProcessData(ProcessData data);
}
