enum ProductCategory {
  product('PRODUCT', 'Product'),
  intermediate('INTERMEDIATE', 'Intermediate');

  const ProductCategory(this.code, this.label);
  final String code;
  final String label;

  static ProductCategory fromCode(String? code) => values.firstWhere(
    (c) => c.code == code,
    orElse: () => ProductCategory.product,
  );
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.shortCode,
    this.category = ProductCategory.product,
    this.density15KgM3,
    this.colorHex = '#1565C0',
    this.isActive = true,
    this.isDemo = false,
    this.erpReportGroup = 'Other',
    this.sortOrder = 0,
  });

  final String id;
  final String name;
  final String shortCode;
  final ProductCategory category;

  /// Density at 15 °C in kg/m³ (old app stored kg/m³, e.g. 745).
  final double? density15KgM3;
  final String colorHex;
  final bool isActive;
  final bool isDemo;
  final String erpReportGroup;
  final int sortOrder;

  Product copyWith({
    String? name,
    String? shortCode,
    ProductCategory? category,
    double? density15KgM3,
    bool clearDensity = false,
    String? colorHex,
    bool? isActive,
    bool? isDemo,
    String? erpReportGroup,
    int? sortOrder,
  }) => Product(
    id: id,
    name: name ?? this.name,
    shortCode: shortCode ?? this.shortCode,
    category: category ?? this.category,
    density15KgM3: clearDensity ? null : (density15KgM3 ?? this.density15KgM3),
    colorHex: colorHex ?? this.colorHex,
    isActive: isActive ?? this.isActive,
    isDemo: isDemo ?? this.isDemo,
    erpReportGroup: erpReportGroup ?? this.erpReportGroup,
    sortOrder: sortOrder ?? this.sortOrder,
  );
}
