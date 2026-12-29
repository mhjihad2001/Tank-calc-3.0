import '../engines/calibration_engine.dart';

enum TankType {
  feed('FEED', 'Feed'),
  product('PRODUCT', 'Product'),
  blending('BLENDING', 'Blending'),
  n2Storage('N2_STORAGE', 'N2 Storage');

  const TankType(this.code, this.label);
  final String code;
  final String label;

  static TankType fromCode(String? code) =>
      values.firstWhere((t) => t.code == code, orElse: () => TankType.product);
}

enum TankShape {
  vertical('VERTICAL', 'Vertical'),
  horizontal('HORIZONTAL', 'Horizontal');

  const TankShape(this.code, this.label);
  final String code;
  final String label;

  static TankShape fromCode(String? code) => values.firstWhere(
    (s) => s.code == code,
    orElse: () => TankShape.vertical,
  );
}

/// A storage tank with its calibration rows (single source of truth: DB).
class Tank {
  const Tank({
    required this.id,
    required this.name,
    this.type = TankType.product,
    this.shape = TankShape.vertical,
    this.productId,
    this.maxVolumeLiters,
    this.isDemo = false,
    this.sortOrder = 0,
    this.calibrationRows = const [],
  });

  final String id;
  final String name;
  final TankType type;
  final TankShape shape;
  final String? productId;

  /// Nameplate capacity if known. Never invented: null means unknown.
  final double? maxVolumeLiters;
  final bool isDemo;
  final int sortOrder;
  final List<CalibrationRow> calibrationRows;

  bool get hasCalibration => calibrationRows.length >= 2;

  /// Validated table, or null when fewer than two rows exist.
  /// Throws EngineException when rows exist but are invalid.
  CalibrationTable? get calibrationTable =>
      hasCalibration ? CalibrationTable(calibrationRows) : null;

  Tank copyWith({
    String? name,
    TankType? type,
    TankShape? shape,
    String? productId,
    bool clearProduct = false,
    double? maxVolumeLiters,
    bool clearMaxVolume = false,
    bool? isDemo,
    int? sortOrder,
    List<CalibrationRow>? calibrationRows,
  }) => Tank(
    id: id,
    name: name ?? this.name,
    type: type ?? this.type,
    shape: shape ?? this.shape,
    productId: clearProduct ? null : (productId ?? this.productId),
    maxVolumeLiters: clearMaxVolume
        ? null
        : (maxVolumeLiters ?? this.maxVolumeLiters),
    isDemo: isDemo ?? this.isDemo,
    sortOrder: sortOrder ?? this.sortOrder,
    calibrationRows: calibrationRows ?? this.calibrationRows,
  );
}
