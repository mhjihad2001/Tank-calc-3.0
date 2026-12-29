/// Step 4 process/reporting entities. Complex report snapshots keep a
/// JSON payload (inputs + computed result, exactly as saved/imported)
/// alongside typed summary columns for listing; see ARCHITECTURE.md.
library;

class ProductionDay {
  const ProductionDay({
    required this.id,
    required this.dateStr,
    this.basis = 'NATURAL',
    this.totalFeedLiters,
    this.totalProductLiters,
    this.lossPercent,
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String dateStr;
  final String basis;
  final double? totalFeedLiters;
  final double? totalProductLiters;
  final double? lossPercent;
  final String payloadJson;
  final DateTime? updatedAt;
}

class LossReportRecord {
  const LossReportRecord({
    required this.id,
    required this.startTime,
    required this.endTime,
    this.mode = 'NORMAL',
    this.totalFeedLiters,
    this.totalProductLiters,
    this.lossPercent,
    this.flag = '',
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String startTime;
  final String endTime;
  final String mode;
  final double? totalFeedLiters;
  final double? totalProductLiters;
  final double? lossPercent;
  final String flag;
  final String payloadJson;
  final DateTime? updatedAt;
}

class Chemical {
  const Chemical({
    required this.id,
    required this.name,
    required this.densityKgL,
    required this.activeFractionPercent,
    this.elementFactor = 1,
    this.basisStreamName = '',
    this.targetWtPpm = 0,
    this.minPpm = 0,
    this.maxPpm = 0,
    this.payloadJson = '{}',
  });

  final String id;
  final String name;
  final double densityKgL;
  final double activeFractionPercent;
  final double elementFactor;
  final String basisStreamName;
  final double targetWtPpm;
  final double minPpm;
  final double maxPpm;

  /// Full original record (old backup shape) for lossless re-export.
  final String payloadJson;
}

class DosingTank {
  const DosingTank({
    required this.id,
    required this.name,
    required this.diameterMm,
    required this.heightMm,
    this.overrideLitresPerMm,
    this.linkedChemicalName = '',
    this.payloadJson = '{}',
  });

  final String id;
  final String name;
  final double diameterMm;
  final double heightMm;
  final double? overrideLitresPerMm;
  final String linkedChemicalName;
  final String payloadJson;
}

class InjectionRecord {
  const InjectionRecord({
    required this.id,
    required this.dateStr,
    required this.chemicalName,
    required this.tankName,
    this.dosingLitersPerHour,
    this.dosingMmPerDay,
    this.basisStreamKgHr,
    this.wtPpm,
    this.status = '',
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String dateStr;
  final String chemicalName;
  final String tankName;
  final double? dosingLitersPerHour;
  final double? dosingMmPerDay;
  final double? basisStreamKgHr;
  final double? wtPpm;
  final String status;
  final String payloadJson;
  final DateTime? updatedAt;
}

class SolutionPreset {
  const SolutionPreset({
    required this.id,
    required this.name,
    required this.neatChemicalName,
    required this.neatDensityKgL,
    required this.solventName,
    required this.strengthPercent,
    this.basis = 'VOLUME',
    this.defaultTankName = '',
    this.drumSizeKg = 200,
    this.payloadJson = '{}',
  });

  final String id;
  final String name;
  final String neatChemicalName;
  final double neatDensityKgL;
  final String solventName;
  final double strengthPercent;
  final String basis;
  final String defaultTankName;
  final double drumSizeKg;
  final String payloadJson;
}

class SolutionBatch {
  const SolutionBatch({
    required this.id,
    required this.dateTime,
    required this.presetName,
    this.plannedStrengthPercent,
    this.actualStrengthPercent,
    this.neatVolumeLiters,
    this.solventVolumeLiters,
    this.totalVolumeLiters,
    this.tankName = '',
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String dateTime;
  final String presetName;
  final double? plannedStrengthPercent;
  final double? actualStrengthPercent;
  final double? neatVolumeLiters;
  final double? solventVolumeLiters;
  final double? totalVolumeLiters;
  final String tankName;
  final String payloadJson;
  final DateTime? updatedAt;
}

class CruBed {
  const CruBed({
    required this.id,
    required this.name,
    required this.catalystWeightTonnes,
    this.inletTempC = 490,
    this.outletTempC = 430,
    this.sortOrder = 0,
    this.payloadJson = '{}',
  });

  final String id;
  final String name;
  final double catalystWeightTonnes;
  final double inletTempC;
  final double outletTempC;
  final int sortOrder;
  final String payloadJson;
}

class CruRecord {
  const CruRecord({
    required this.id,
    required this.dateTime,
    this.ronClear,
    this.actualWait,
    this.correctedSorWait,
    this.activityLoss,
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String dateTime;
  final double? ronClear;
  final double? actualWait;
  final double? correctedSorWait;
  final double? activityLoss;
  final String payloadJson;
  final DateTime? updatedAt;
}

class N2Reading {
  const N2Reading({
    required this.id,
    required this.tankName,
    required this.heightMm,
    required this.volume,
    this.dateTime = '',
    this.payloadJson = '{}',
    this.updatedAt,
  });

  final String id;
  final String tankName;
  final double heightMm;
  final double volume;
  final String dateTime;
  final String payloadJson;
  final DateTime? updatedAt;
}

class ReadingLog {
  const ReadingLog({
    required this.id,
    required this.tankName,
    required this.dateTime,
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String tankName;
  final String dateTime;
  final String payloadJson;
  final DateTime? updatedAt;
}

/// Everything Step 4 backup import/export moves as one unit.
class ProcessData {
  const ProcessData({
    this.productionDays = const [],
    this.productionSetupJson,
    this.lossReports = const [],
    this.injectionRecords = const [],
    this.solutionPresets = const [],
    this.solutionBatches = const [],
    this.dosingTanks = const [],
    this.chemicals = const [],
    this.cruTablesJson,
    this.cruRecords = const [],
    this.cruBeds = const [],
    this.readingLogs = const [],
    this.n2RowsByTank = const {},
    this.n2Readings = const [],
  });

  final List<ProductionDay> productionDays;

  /// Raw productionReportSetup JSON (VCC/VCF30 tables, ERP configs...).
  final String? productionSetupJson;
  final List<LossReportRecord> lossReports;
  final List<InjectionRecord> injectionRecords;
  final List<SolutionPreset> solutionPresets;
  final List<SolutionBatch> solutionBatches;
  final List<DosingTank> dosingTanks;
  final List<Chemical> chemicals;

  /// Raw cruLookupTables JSON.
  final String? cruTablesJson;
  final List<CruRecord> cruRecords;
  final List<CruBed> cruBeds;
  final List<ReadingLog> readingLogs;

  /// tankName -> [[heightMm, volume], ...] from calibration.n2.
  final Map<String, List<List<double>>> n2RowsByTank;
  final List<N2Reading> n2Readings;

  bool get isEmpty =>
      productionDays.isEmpty &&
      productionSetupJson == null &&
      lossReports.isEmpty &&
      injectionRecords.isEmpty &&
      solutionPresets.isEmpty &&
      solutionBatches.isEmpty &&
      dosingTanks.isEmpty &&
      chemicals.isEmpty &&
      cruTablesJson == null &&
      cruRecords.isEmpty &&
      cruBeds.isEmpty &&
      readingLogs.isEmpty &&
      n2RowsByTank.isEmpty &&
      n2Readings.isEmpty;
}
