/// Step 3 operations entities: bulk dip sheets, transfer logs,
/// blending programs and saved drafts. Plain data; calculation rules
/// live in the engines, persistence in the repositories.
library;

/// How a tank reading was entered. The selected mode is authoritative:
/// the other field is ignored even if it still holds a stale value
/// (the old app's production report let a stale volume win over dip).
enum ReadingMode {
  dip('DIP', 'Dip (mm)'),
  volume('VOLUME', 'Volume (L)');

  const ReadingMode(this.code, this.label);
  final String code;
  final String label;

  static ReadingMode fromCode(String? code) =>
      values.firstWhere((m) => m.code == code, orElse: () => ReadingMode.dip);
}

/// One tank line of a bulk dip sheet. Volumes are the computed snapshot
/// at save time; null means "not computable" (see [status]) — never a
/// silent zero.
class BulkDipEntry {
  const BulkDipEntry({
    required this.tankId,
    required this.tankName,
    this.productName,
    this.dipMm,
    this.waterDipMm,
    this.volumeLiters,
    this.waterVolumeLiters,
    this.netVolumeLiters,
    this.status = 'ok',
  });

  final String tankId;
  final String tankName;
  final String? productName;
  final double? dipMm;
  final double? waterDipMm;
  final double? volumeLiters;
  final double? waterVolumeLiters;
  final double? netVolumeLiters;

  /// ok | missing_dip | missing_calibration | out_of_range | invalid
  final String status;

  bool get isOk => status == 'ok';
}

class BulkDipSheet {
  const BulkDipSheet({
    required this.id,
    required this.dateStr,
    this.title = '',
    this.entries = const [],
    this.updatedAt,
  });

  final String id;

  /// yyyy-MM-dd, as in the old app.
  final String dateStr;
  final String title;
  final List<BulkDipEntry> entries;
  final DateTime? updatedAt;
}

/// A saved tank-to-tank transfer with before/after readings and the
/// computed quantities. Source-out vs destination-in difference is the
/// transfer gain/loss.
class TransferLog {
  const TransferLog({
    required this.id,
    required this.dateTime,
    required this.sourceTankId,
    required this.sourceTankName,
    required this.destTankId,
    required this.destTankName,
    this.productName,
    this.mode = ReadingMode.dip,
    this.sourceBeforeDipMm,
    this.sourceAfterDipMm,
    this.sourceBeforeVolumeLiters,
    this.sourceAfterVolumeLiters,
    this.destBeforeDipMm,
    this.destAfterDipMm,
    this.destBeforeVolumeLiters,
    this.destAfterVolumeLiters,
    this.quantityOutLiters = 0,
    this.quantityInLiters = 0,
    this.differenceLiters = 0,
    this.remarks = '',
  });

  final String id;
  final DateTime dateTime;
  final String sourceTankId;
  final String sourceTankName;
  final String destTankId;
  final String destTankName;
  final String? productName;
  final ReadingMode mode;
  final double? sourceBeforeDipMm;
  final double? sourceAfterDipMm;
  final double? sourceBeforeVolumeLiters;
  final double? sourceAfterVolumeLiters;
  final double? destBeforeDipMm;
  final double? destAfterDipMm;
  final double? destBeforeVolumeLiters;
  final double? destAfterVolumeLiters;
  final double quantityOutLiters;
  final double quantityInLiters;

  /// quantityIn - quantityOut (negative = loss in transfer).
  final double differenceLiters;
  final String remarks;
}

class BlendComponent {
  const BlendComponent({
    required this.id,
    required this.name,
    this.sourceTankName,
    this.productId,
    this.ratioPercent = 0,
    this.density15KgM3,
    this.quantityLiters,
  });

  final String id;

  /// Component / stage name, e.g. "Light naphtha".
  final String name;
  final String? sourceTankName;
  final String? productId;
  final double ratioPercent;
  final double? density15KgM3;

  /// Computed quantity snapshot at save time.
  final double? quantityLiters;

  BlendComponent copyWith({
    String? name,
    String? sourceTankName,
    double? ratioPercent,
    double? density15KgM3,
    double? quantityLiters,
  }) => BlendComponent(
    id: id,
    name: name ?? this.name,
    sourceTankName: sourceTankName ?? this.sourceTankName,
    productId: productId,
    ratioPercent: ratioPercent ?? this.ratioPercent,
    density15KgM3: density15KgM3 ?? this.density15KgM3,
    quantityLiters: quantityLiters ?? this.quantityLiters,
  );
}

class BlendProgram {
  const BlendProgram({
    required this.id,
    required this.name,
    this.tankId,
    this.tankName = '',
    this.targetVolumeLiters,
    this.targetDensity15KgM3,
    this.components = const [],
    this.updatedAt,
  });

  final String id;
  final String name;

  /// Destination (blending) tank.
  final String? tankId;
  final String tankName;
  final double? targetVolumeLiters;
  final double? targetDensity15KgM3;
  final List<BlendComponent> components;
  final DateTime? updatedAt;
}

/// A resumable in-progress input set for one module, mirroring the old
/// app's DraftRecord shape so old drafts import directly.
class SavedDraft {
  const SavedDraft({
    required this.id,
    required this.moduleKey,
    required this.moduleTitle,
    this.contextKey = '',
    required this.payloadJson,
    this.updatedAt,
  });

  final String id;
  final String moduleKey;
  final String moduleTitle;
  final String contextKey;
  final String payloadJson;
  final DateTime? updatedAt;
}
