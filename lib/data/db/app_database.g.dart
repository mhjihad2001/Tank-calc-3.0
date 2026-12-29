// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products
    with TableInfo<$ProductsTable, ProductRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shortCodeMeta = const VerificationMeta(
    'shortCode',
  );
  @override
  late final GeneratedColumn<String> shortCode = GeneratedColumn<String>(
    'short_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PRODUCT'),
  );
  static const VerificationMeta _density15KgM3Meta = const VerificationMeta(
    'density15KgM3',
  );
  @override
  late final GeneratedColumn<double> density15KgM3 = GeneratedColumn<double>(
    'density15_kg_m3',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#1565C0'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _erpReportGroupMeta = const VerificationMeta(
    'erpReportGroup',
  );
  @override
  late final GeneratedColumn<String> erpReportGroup = GeneratedColumn<String>(
    'erp_report_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Other'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    shortCode,
    category,
    density15KgM3,
    colorHex,
    isActive,
    isDemo,
    erpReportGroup,
    sortOrder,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('short_code')) {
      context.handle(
        _shortCodeMeta,
        shortCode.isAcceptableOrUnknown(data['short_code']!, _shortCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_shortCodeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('density15_kg_m3')) {
      context.handle(
        _density15KgM3Meta,
        density15KgM3.isAcceptableOrUnknown(
          data['density15_kg_m3']!,
          _density15KgM3Meta,
        ),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    if (data.containsKey('erp_report_group')) {
      context.handle(
        _erpReportGroupMeta,
        erpReportGroup.isAcceptableOrUnknown(
          data['erp_report_group']!,
          _erpReportGroupMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      shortCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short_code'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      density15KgM3: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}density15_kg_m3'],
      ),
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
      erpReportGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}erp_report_group'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class ProductRow extends DataClass implements Insertable<ProductRow> {
  final String id;
  final String name;
  final String shortCode;
  final String category;
  final double? density15KgM3;
  final String colorHex;
  final bool isActive;
  final bool isDemo;
  final String erpReportGroup;
  final int sortOrder;
  final DateTime updatedAt;
  const ProductRow({
    required this.id,
    required this.name,
    required this.shortCode,
    required this.category,
    this.density15KgM3,
    required this.colorHex,
    required this.isActive,
    required this.isDemo,
    required this.erpReportGroup,
    required this.sortOrder,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['short_code'] = Variable<String>(shortCode);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || density15KgM3 != null) {
      map['density15_kg_m3'] = Variable<double>(density15KgM3);
    }
    map['color_hex'] = Variable<String>(colorHex);
    map['is_active'] = Variable<bool>(isActive);
    map['is_demo'] = Variable<bool>(isDemo);
    map['erp_report_group'] = Variable<String>(erpReportGroup);
    map['sort_order'] = Variable<int>(sortOrder);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      shortCode: Value(shortCode),
      category: Value(category),
      density15KgM3: density15KgM3 == null && nullToAbsent
          ? const Value.absent()
          : Value(density15KgM3),
      colorHex: Value(colorHex),
      isActive: Value(isActive),
      isDemo: Value(isDemo),
      erpReportGroup: Value(erpReportGroup),
      sortOrder: Value(sortOrder),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      shortCode: serializer.fromJson<String>(json['shortCode']),
      category: serializer.fromJson<String>(json['category']),
      density15KgM3: serializer.fromJson<double?>(json['density15KgM3']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
      erpReportGroup: serializer.fromJson<String>(json['erpReportGroup']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'shortCode': serializer.toJson<String>(shortCode),
      'category': serializer.toJson<String>(category),
      'density15KgM3': serializer.toJson<double?>(density15KgM3),
      'colorHex': serializer.toJson<String>(colorHex),
      'isActive': serializer.toJson<bool>(isActive),
      'isDemo': serializer.toJson<bool>(isDemo),
      'erpReportGroup': serializer.toJson<String>(erpReportGroup),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProductRow copyWith({
    String? id,
    String? name,
    String? shortCode,
    String? category,
    Value<double?> density15KgM3 = const Value.absent(),
    String? colorHex,
    bool? isActive,
    bool? isDemo,
    String? erpReportGroup,
    int? sortOrder,
    DateTime? updatedAt,
  }) => ProductRow(
    id: id ?? this.id,
    name: name ?? this.name,
    shortCode: shortCode ?? this.shortCode,
    category: category ?? this.category,
    density15KgM3: density15KgM3.present
        ? density15KgM3.value
        : this.density15KgM3,
    colorHex: colorHex ?? this.colorHex,
    isActive: isActive ?? this.isActive,
    isDemo: isDemo ?? this.isDemo,
    erpReportGroup: erpReportGroup ?? this.erpReportGroup,
    sortOrder: sortOrder ?? this.sortOrder,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductRow copyWithCompanion(ProductsCompanion data) {
    return ProductRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      shortCode: data.shortCode.present ? data.shortCode.value : this.shortCode,
      category: data.category.present ? data.category.value : this.category,
      density15KgM3: data.density15KgM3.present
          ? data.density15KgM3.value
          : this.density15KgM3,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
      erpReportGroup: data.erpReportGroup.present
          ? data.erpReportGroup.value
          : this.erpReportGroup,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shortCode: $shortCode, ')
          ..write('category: $category, ')
          ..write('density15KgM3: $density15KgM3, ')
          ..write('colorHex: $colorHex, ')
          ..write('isActive: $isActive, ')
          ..write('isDemo: $isDemo, ')
          ..write('erpReportGroup: $erpReportGroup, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    shortCode,
    category,
    density15KgM3,
    colorHex,
    isActive,
    isDemo,
    erpReportGroup,
    sortOrder,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.shortCode == this.shortCode &&
          other.category == this.category &&
          other.density15KgM3 == this.density15KgM3 &&
          other.colorHex == this.colorHex &&
          other.isActive == this.isActive &&
          other.isDemo == this.isDemo &&
          other.erpReportGroup == this.erpReportGroup &&
          other.sortOrder == this.sortOrder &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<ProductRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> shortCode;
  final Value<String> category;
  final Value<double?> density15KgM3;
  final Value<String> colorHex;
  final Value<bool> isActive;
  final Value<bool> isDemo;
  final Value<String> erpReportGroup;
  final Value<int> sortOrder;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.shortCode = const Value.absent(),
    this.category = const Value.absent(),
    this.density15KgM3 = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.erpReportGroup = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductsCompanion.insert({
    required String id,
    required String name,
    required String shortCode,
    this.category = const Value.absent(),
    this.density15KgM3 = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.erpReportGroup = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       shortCode = Value(shortCode);
  static Insertable<ProductRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? shortCode,
    Expression<String>? category,
    Expression<double>? density15KgM3,
    Expression<String>? colorHex,
    Expression<bool>? isActive,
    Expression<bool>? isDemo,
    Expression<String>? erpReportGroup,
    Expression<int>? sortOrder,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (shortCode != null) 'short_code': shortCode,
      if (category != null) 'category': category,
      if (density15KgM3 != null) 'density15_kg_m3': density15KgM3,
      if (colorHex != null) 'color_hex': colorHex,
      if (isActive != null) 'is_active': isActive,
      if (isDemo != null) 'is_demo': isDemo,
      if (erpReportGroup != null) 'erp_report_group': erpReportGroup,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? shortCode,
    Value<String>? category,
    Value<double?>? density15KgM3,
    Value<String>? colorHex,
    Value<bool>? isActive,
    Value<bool>? isDemo,
    Value<String>? erpReportGroup,
    Value<int>? sortOrder,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      shortCode: shortCode ?? this.shortCode,
      category: category ?? this.category,
      density15KgM3: density15KgM3 ?? this.density15KgM3,
      colorHex: colorHex ?? this.colorHex,
      isActive: isActive ?? this.isActive,
      isDemo: isDemo ?? this.isDemo,
      erpReportGroup: erpReportGroup ?? this.erpReportGroup,
      sortOrder: sortOrder ?? this.sortOrder,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (shortCode.present) {
      map['short_code'] = Variable<String>(shortCode.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (density15KgM3.present) {
      map['density15_kg_m3'] = Variable<double>(density15KgM3.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (erpReportGroup.present) {
      map['erp_report_group'] = Variable<String>(erpReportGroup.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shortCode: $shortCode, ')
          ..write('category: $category, ')
          ..write('density15KgM3: $density15KgM3, ')
          ..write('colorHex: $colorHex, ')
          ..write('isActive: $isActive, ')
          ..write('isDemo: $isDemo, ')
          ..write('erpReportGroup: $erpReportGroup, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TanksTable extends Tanks with TableInfo<$TanksTable, TankRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TanksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PRODUCT'),
  );
  static const VerificationMeta _shapeMeta = const VerificationMeta('shape');
  @override
  late final GeneratedColumn<String> shape = GeneratedColumn<String>(
    'shape',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('VERTICAL'),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _maxVolumeLitersMeta = const VerificationMeta(
    'maxVolumeLiters',
  );
  @override
  late final GeneratedColumn<double> maxVolumeLiters = GeneratedColumn<double>(
    'max_volume_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    shape,
    productId,
    maxVolumeLiters,
    isDemo,
    sortOrder,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tanks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TankRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('shape')) {
      context.handle(
        _shapeMeta,
        shape.isAcceptableOrUnknown(data['shape']!, _shapeMeta),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('max_volume_liters')) {
      context.handle(
        _maxVolumeLitersMeta,
        maxVolumeLiters.isAcceptableOrUnknown(
          data['max_volume_liters']!,
          _maxVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TankRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TankRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      shape: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shape'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      maxVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_volume_liters'],
      ),
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TanksTable createAlias(String alias) {
    return $TanksTable(attachedDatabase, alias);
  }
}

class TankRow extends DataClass implements Insertable<TankRow> {
  final String id;
  final String name;
  final String type;
  final String shape;
  final String? productId;
  final double? maxVolumeLiters;
  final bool isDemo;
  final int sortOrder;
  final DateTime updatedAt;
  const TankRow({
    required this.id,
    required this.name,
    required this.type,
    required this.shape,
    this.productId,
    this.maxVolumeLiters,
    required this.isDemo,
    required this.sortOrder,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['shape'] = Variable<String>(shape);
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || maxVolumeLiters != null) {
      map['max_volume_liters'] = Variable<double>(maxVolumeLiters);
    }
    map['is_demo'] = Variable<bool>(isDemo);
    map['sort_order'] = Variable<int>(sortOrder);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TanksCompanion toCompanion(bool nullToAbsent) {
    return TanksCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      shape: Value(shape),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      maxVolumeLiters: maxVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(maxVolumeLiters),
      isDemo: Value(isDemo),
      sortOrder: Value(sortOrder),
      updatedAt: Value(updatedAt),
    );
  }

  factory TankRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TankRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      shape: serializer.fromJson<String>(json['shape']),
      productId: serializer.fromJson<String?>(json['productId']),
      maxVolumeLiters: serializer.fromJson<double?>(json['maxVolumeLiters']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'shape': serializer.toJson<String>(shape),
      'productId': serializer.toJson<String?>(productId),
      'maxVolumeLiters': serializer.toJson<double?>(maxVolumeLiters),
      'isDemo': serializer.toJson<bool>(isDemo),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TankRow copyWith({
    String? id,
    String? name,
    String? type,
    String? shape,
    Value<String?> productId = const Value.absent(),
    Value<double?> maxVolumeLiters = const Value.absent(),
    bool? isDemo,
    int? sortOrder,
    DateTime? updatedAt,
  }) => TankRow(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    shape: shape ?? this.shape,
    productId: productId.present ? productId.value : this.productId,
    maxVolumeLiters: maxVolumeLiters.present
        ? maxVolumeLiters.value
        : this.maxVolumeLiters,
    isDemo: isDemo ?? this.isDemo,
    sortOrder: sortOrder ?? this.sortOrder,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TankRow copyWithCompanion(TanksCompanion data) {
    return TankRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      shape: data.shape.present ? data.shape.value : this.shape,
      productId: data.productId.present ? data.productId.value : this.productId,
      maxVolumeLiters: data.maxVolumeLiters.present
          ? data.maxVolumeLiters.value
          : this.maxVolumeLiters,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TankRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('shape: $shape, ')
          ..write('productId: $productId, ')
          ..write('maxVolumeLiters: $maxVolumeLiters, ')
          ..write('isDemo: $isDemo, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    shape,
    productId,
    maxVolumeLiters,
    isDemo,
    sortOrder,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TankRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.shape == this.shape &&
          other.productId == this.productId &&
          other.maxVolumeLiters == this.maxVolumeLiters &&
          other.isDemo == this.isDemo &&
          other.sortOrder == this.sortOrder &&
          other.updatedAt == this.updatedAt);
}

class TanksCompanion extends UpdateCompanion<TankRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> shape;
  final Value<String?> productId;
  final Value<double?> maxVolumeLiters;
  final Value<bool> isDemo;
  final Value<int> sortOrder;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TanksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.shape = const Value.absent(),
    this.productId = const Value.absent(),
    this.maxVolumeLiters = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TanksCompanion.insert({
    required String id,
    required String name,
    this.type = const Value.absent(),
    this.shape = const Value.absent(),
    this.productId = const Value.absent(),
    this.maxVolumeLiters = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<TankRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? shape,
    Expression<String>? productId,
    Expression<double>? maxVolumeLiters,
    Expression<bool>? isDemo,
    Expression<int>? sortOrder,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (shape != null) 'shape': shape,
      if (productId != null) 'product_id': productId,
      if (maxVolumeLiters != null) 'max_volume_liters': maxVolumeLiters,
      if (isDemo != null) 'is_demo': isDemo,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TanksCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? shape,
    Value<String?>? productId,
    Value<double?>? maxVolumeLiters,
    Value<bool>? isDemo,
    Value<int>? sortOrder,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TanksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      shape: shape ?? this.shape,
      productId: productId ?? this.productId,
      maxVolumeLiters: maxVolumeLiters ?? this.maxVolumeLiters,
      isDemo: isDemo ?? this.isDemo,
      sortOrder: sortOrder ?? this.sortOrder,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (shape.present) {
      map['shape'] = Variable<String>(shape.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (maxVolumeLiters.present) {
      map['max_volume_liters'] = Variable<double>(maxVolumeLiters.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TanksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('shape: $shape, ')
          ..write('productId: $productId, ')
          ..write('maxVolumeLiters: $maxVolumeLiters, ')
          ..write('isDemo: $isDemo, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalibrationRowsTable extends CalibrationRows
    with TableInfo<$CalibrationRowsTable, CalibrationRowData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalibrationRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tanks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dipMmMeta = const VerificationMeta('dipMm');
  @override
  late final GeneratedColumn<double> dipMm = GeneratedColumn<double>(
    'dip_mm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeLitersMeta = const VerificationMeta(
    'volumeLiters',
  );
  @override
  late final GeneratedColumn<double> volumeLiters = GeneratedColumn<double>(
    'volume_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, tankId, dipMm, volumeLiters];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calibration_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalibrationRowData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('dip_mm')) {
      context.handle(
        _dipMmMeta,
        dipMm.isAcceptableOrUnknown(data['dip_mm']!, _dipMmMeta),
      );
    } else if (isInserting) {
      context.missing(_dipMmMeta);
    }
    if (data.containsKey('volume_liters')) {
      context.handle(
        _volumeLitersMeta,
        volumeLiters.isAcceptableOrUnknown(
          data['volume_liters']!,
          _volumeLitersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_volumeLitersMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tankId, dipMm},
  ];
  @override
  CalibrationRowData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalibrationRowData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      dipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dip_mm'],
      )!,
      volumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_liters'],
      )!,
    );
  }

  @override
  $CalibrationRowsTable createAlias(String alias) {
    return $CalibrationRowsTable(attachedDatabase, alias);
  }
}

class CalibrationRowData extends DataClass
    implements Insertable<CalibrationRowData> {
  final int id;
  final String tankId;
  final double dipMm;
  final double volumeLiters;
  const CalibrationRowData({
    required this.id,
    required this.tankId,
    required this.dipMm,
    required this.volumeLiters,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tank_id'] = Variable<String>(tankId);
    map['dip_mm'] = Variable<double>(dipMm);
    map['volume_liters'] = Variable<double>(volumeLiters);
    return map;
  }

  CalibrationRowsCompanion toCompanion(bool nullToAbsent) {
    return CalibrationRowsCompanion(
      id: Value(id),
      tankId: Value(tankId),
      dipMm: Value(dipMm),
      volumeLiters: Value(volumeLiters),
    );
  }

  factory CalibrationRowData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalibrationRowData(
      id: serializer.fromJson<int>(json['id']),
      tankId: serializer.fromJson<String>(json['tankId']),
      dipMm: serializer.fromJson<double>(json['dipMm']),
      volumeLiters: serializer.fromJson<double>(json['volumeLiters']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tankId': serializer.toJson<String>(tankId),
      'dipMm': serializer.toJson<double>(dipMm),
      'volumeLiters': serializer.toJson<double>(volumeLiters),
    };
  }

  CalibrationRowData copyWith({
    int? id,
    String? tankId,
    double? dipMm,
    double? volumeLiters,
  }) => CalibrationRowData(
    id: id ?? this.id,
    tankId: tankId ?? this.tankId,
    dipMm: dipMm ?? this.dipMm,
    volumeLiters: volumeLiters ?? this.volumeLiters,
  );
  CalibrationRowData copyWithCompanion(CalibrationRowsCompanion data) {
    return CalibrationRowData(
      id: data.id.present ? data.id.value : this.id,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      dipMm: data.dipMm.present ? data.dipMm.value : this.dipMm,
      volumeLiters: data.volumeLiters.present
          ? data.volumeLiters.value
          : this.volumeLiters,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationRowData(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('dipMm: $dipMm, ')
          ..write('volumeLiters: $volumeLiters')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tankId, dipMm, volumeLiters);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalibrationRowData &&
          other.id == this.id &&
          other.tankId == this.tankId &&
          other.dipMm == this.dipMm &&
          other.volumeLiters == this.volumeLiters);
}

class CalibrationRowsCompanion extends UpdateCompanion<CalibrationRowData> {
  final Value<int> id;
  final Value<String> tankId;
  final Value<double> dipMm;
  final Value<double> volumeLiters;
  const CalibrationRowsCompanion({
    this.id = const Value.absent(),
    this.tankId = const Value.absent(),
    this.dipMm = const Value.absent(),
    this.volumeLiters = const Value.absent(),
  });
  CalibrationRowsCompanion.insert({
    this.id = const Value.absent(),
    required String tankId,
    required double dipMm,
    required double volumeLiters,
  }) : tankId = Value(tankId),
       dipMm = Value(dipMm),
       volumeLiters = Value(volumeLiters);
  static Insertable<CalibrationRowData> custom({
    Expression<int>? id,
    Expression<String>? tankId,
    Expression<double>? dipMm,
    Expression<double>? volumeLiters,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankId != null) 'tank_id': tankId,
      if (dipMm != null) 'dip_mm': dipMm,
      if (volumeLiters != null) 'volume_liters': volumeLiters,
    });
  }

  CalibrationRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? tankId,
    Value<double>? dipMm,
    Value<double>? volumeLiters,
  }) {
    return CalibrationRowsCompanion(
      id: id ?? this.id,
      tankId: tankId ?? this.tankId,
      dipMm: dipMm ?? this.dipMm,
      volumeLiters: volumeLiters ?? this.volumeLiters,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (dipMm.present) {
      map['dip_mm'] = Variable<double>(dipMm.value);
    }
    if (volumeLiters.present) {
      map['volume_liters'] = Variable<double>(volumeLiters.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationRowsCompanion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('dipMm: $dipMm, ')
          ..write('volumeLiters: $volumeLiters')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BulkDipSheetsTable extends BulkDipSheets
    with TableInfo<$BulkDipSheetsTable, BulkDipSheetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BulkDipSheetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateStrMeta = const VerificationMeta(
    'dateStr',
  );
  @override
  late final GeneratedColumn<String> dateStr = GeneratedColumn<String>(
    'date_str',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, dateStr, title, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bulk_dip_sheets';
  @override
  VerificationContext validateIntegrity(
    Insertable<BulkDipSheetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_str')) {
      context.handle(
        _dateStrMeta,
        dateStr.isAcceptableOrUnknown(data['date_str']!, _dateStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateStrMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BulkDipSheetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BulkDipSheetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_str'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BulkDipSheetsTable createAlias(String alias) {
    return $BulkDipSheetsTable(attachedDatabase, alias);
  }
}

class BulkDipSheetRow extends DataClass implements Insertable<BulkDipSheetRow> {
  final String id;
  final String dateStr;
  final String title;
  final DateTime updatedAt;
  const BulkDipSheetRow({
    required this.id,
    required this.dateStr,
    required this.title,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_str'] = Variable<String>(dateStr);
    map['title'] = Variable<String>(title);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BulkDipSheetsCompanion toCompanion(bool nullToAbsent) {
    return BulkDipSheetsCompanion(
      id: Value(id),
      dateStr: Value(dateStr),
      title: Value(title),
      updatedAt: Value(updatedAt),
    );
  }

  factory BulkDipSheetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BulkDipSheetRow(
      id: serializer.fromJson<String>(json['id']),
      dateStr: serializer.fromJson<String>(json['dateStr']),
      title: serializer.fromJson<String>(json['title']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateStr': serializer.toJson<String>(dateStr),
      'title': serializer.toJson<String>(title),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BulkDipSheetRow copyWith({
    String? id,
    String? dateStr,
    String? title,
    DateTime? updatedAt,
  }) => BulkDipSheetRow(
    id: id ?? this.id,
    dateStr: dateStr ?? this.dateStr,
    title: title ?? this.title,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BulkDipSheetRow copyWithCompanion(BulkDipSheetsCompanion data) {
    return BulkDipSheetRow(
      id: data.id.present ? data.id.value : this.id,
      dateStr: data.dateStr.present ? data.dateStr.value : this.dateStr,
      title: data.title.present ? data.title.value : this.title,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BulkDipSheetRow(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('title: $title, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dateStr, title, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BulkDipSheetRow &&
          other.id == this.id &&
          other.dateStr == this.dateStr &&
          other.title == this.title &&
          other.updatedAt == this.updatedAt);
}

class BulkDipSheetsCompanion extends UpdateCompanion<BulkDipSheetRow> {
  final Value<String> id;
  final Value<String> dateStr;
  final Value<String> title;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const BulkDipSheetsCompanion({
    this.id = const Value.absent(),
    this.dateStr = const Value.absent(),
    this.title = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BulkDipSheetsCompanion.insert({
    required String id,
    required String dateStr,
    this.title = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateStr = Value(dateStr);
  static Insertable<BulkDipSheetRow> custom({
    Expression<String>? id,
    Expression<String>? dateStr,
    Expression<String>? title,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateStr != null) 'date_str': dateStr,
      if (title != null) 'title': title,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BulkDipSheetsCompanion copyWith({
    Value<String>? id,
    Value<String>? dateStr,
    Value<String>? title,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return BulkDipSheetsCompanion(
      id: id ?? this.id,
      dateStr: dateStr ?? this.dateStr,
      title: title ?? this.title,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateStr.present) {
      map['date_str'] = Variable<String>(dateStr.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BulkDipSheetsCompanion(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('title: $title, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BulkDipEntriesTable extends BulkDipEntries
    with TableInfo<$BulkDipEntriesTable, BulkDipEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BulkDipEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sheetIdMeta = const VerificationMeta(
    'sheetId',
  );
  @override
  late final GeneratedColumn<String> sheetId = GeneratedColumn<String>(
    'sheet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bulk_dip_sheets (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dipMmMeta = const VerificationMeta('dipMm');
  @override
  late final GeneratedColumn<double> dipMm = GeneratedColumn<double>(
    'dip_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterDipMmMeta = const VerificationMeta(
    'waterDipMm',
  );
  @override
  late final GeneratedColumn<double> waterDipMm = GeneratedColumn<double>(
    'water_dip_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumeLitersMeta = const VerificationMeta(
    'volumeLiters',
  );
  @override
  late final GeneratedColumn<double> volumeLiters = GeneratedColumn<double>(
    'volume_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterVolumeLitersMeta = const VerificationMeta(
    'waterVolumeLiters',
  );
  @override
  late final GeneratedColumn<double> waterVolumeLiters =
      GeneratedColumn<double>(
        'water_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _netVolumeLitersMeta = const VerificationMeta(
    'netVolumeLiters',
  );
  @override
  late final GeneratedColumn<double> netVolumeLiters = GeneratedColumn<double>(
    'net_volume_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ok'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sheetId,
    tankId,
    tankName,
    productName,
    dipMm,
    waterDipMm,
    volumeLiters,
    waterVolumeLiters,
    netVolumeLiters,
    status,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bulk_dip_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<BulkDipEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sheet_id')) {
      context.handle(
        _sheetIdMeta,
        sheetId.isAcceptableOrUnknown(data['sheet_id']!, _sheetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sheetIdMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNameMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    }
    if (data.containsKey('dip_mm')) {
      context.handle(
        _dipMmMeta,
        dipMm.isAcceptableOrUnknown(data['dip_mm']!, _dipMmMeta),
      );
    }
    if (data.containsKey('water_dip_mm')) {
      context.handle(
        _waterDipMmMeta,
        waterDipMm.isAcceptableOrUnknown(
          data['water_dip_mm']!,
          _waterDipMmMeta,
        ),
      );
    }
    if (data.containsKey('volume_liters')) {
      context.handle(
        _volumeLitersMeta,
        volumeLiters.isAcceptableOrUnknown(
          data['volume_liters']!,
          _volumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('water_volume_liters')) {
      context.handle(
        _waterVolumeLitersMeta,
        waterVolumeLiters.isAcceptableOrUnknown(
          data['water_volume_liters']!,
          _waterVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('net_volume_liters')) {
      context.handle(
        _netVolumeLitersMeta,
        netVolumeLiters.isAcceptableOrUnknown(
          data['net_volume_liters']!,
          _netVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sheetId, tankId},
  ];
  @override
  BulkDipEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BulkDipEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sheetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sheet_id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      ),
      dipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dip_mm'],
      ),
      waterDipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_dip_mm'],
      ),
      volumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_liters'],
      ),
      waterVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_volume_liters'],
      ),
      netVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_volume_liters'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $BulkDipEntriesTable createAlias(String alias) {
    return $BulkDipEntriesTable(attachedDatabase, alias);
  }
}

class BulkDipEntryRow extends DataClass implements Insertable<BulkDipEntryRow> {
  final int id;
  final String sheetId;

  /// Tank id at save time; name is kept so history survives tank edits.
  final String tankId;
  final String tankName;
  final String? productName;
  final double? dipMm;
  final double? waterDipMm;
  final double? volumeLiters;
  final double? waterVolumeLiters;
  final double? netVolumeLiters;
  final String status;
  final int sortOrder;
  const BulkDipEntryRow({
    required this.id,
    required this.sheetId,
    required this.tankId,
    required this.tankName,
    this.productName,
    this.dipMm,
    this.waterDipMm,
    this.volumeLiters,
    this.waterVolumeLiters,
    this.netVolumeLiters,
    required this.status,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sheet_id'] = Variable<String>(sheetId);
    map['tank_id'] = Variable<String>(tankId);
    map['tank_name'] = Variable<String>(tankName);
    if (!nullToAbsent || productName != null) {
      map['product_name'] = Variable<String>(productName);
    }
    if (!nullToAbsent || dipMm != null) {
      map['dip_mm'] = Variable<double>(dipMm);
    }
    if (!nullToAbsent || waterDipMm != null) {
      map['water_dip_mm'] = Variable<double>(waterDipMm);
    }
    if (!nullToAbsent || volumeLiters != null) {
      map['volume_liters'] = Variable<double>(volumeLiters);
    }
    if (!nullToAbsent || waterVolumeLiters != null) {
      map['water_volume_liters'] = Variable<double>(waterVolumeLiters);
    }
    if (!nullToAbsent || netVolumeLiters != null) {
      map['net_volume_liters'] = Variable<double>(netVolumeLiters);
    }
    map['status'] = Variable<String>(status);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  BulkDipEntriesCompanion toCompanion(bool nullToAbsent) {
    return BulkDipEntriesCompanion(
      id: Value(id),
      sheetId: Value(sheetId),
      tankId: Value(tankId),
      tankName: Value(tankName),
      productName: productName == null && nullToAbsent
          ? const Value.absent()
          : Value(productName),
      dipMm: dipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(dipMm),
      waterDipMm: waterDipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(waterDipMm),
      volumeLiters: volumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(volumeLiters),
      waterVolumeLiters: waterVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(waterVolumeLiters),
      netVolumeLiters: netVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(netVolumeLiters),
      status: Value(status),
      sortOrder: Value(sortOrder),
    );
  }

  factory BulkDipEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BulkDipEntryRow(
      id: serializer.fromJson<int>(json['id']),
      sheetId: serializer.fromJson<String>(json['sheetId']),
      tankId: serializer.fromJson<String>(json['tankId']),
      tankName: serializer.fromJson<String>(json['tankName']),
      productName: serializer.fromJson<String?>(json['productName']),
      dipMm: serializer.fromJson<double?>(json['dipMm']),
      waterDipMm: serializer.fromJson<double?>(json['waterDipMm']),
      volumeLiters: serializer.fromJson<double?>(json['volumeLiters']),
      waterVolumeLiters: serializer.fromJson<double?>(
        json['waterVolumeLiters'],
      ),
      netVolumeLiters: serializer.fromJson<double?>(json['netVolumeLiters']),
      status: serializer.fromJson<String>(json['status']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sheetId': serializer.toJson<String>(sheetId),
      'tankId': serializer.toJson<String>(tankId),
      'tankName': serializer.toJson<String>(tankName),
      'productName': serializer.toJson<String?>(productName),
      'dipMm': serializer.toJson<double?>(dipMm),
      'waterDipMm': serializer.toJson<double?>(waterDipMm),
      'volumeLiters': serializer.toJson<double?>(volumeLiters),
      'waterVolumeLiters': serializer.toJson<double?>(waterVolumeLiters),
      'netVolumeLiters': serializer.toJson<double?>(netVolumeLiters),
      'status': serializer.toJson<String>(status),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  BulkDipEntryRow copyWith({
    int? id,
    String? sheetId,
    String? tankId,
    String? tankName,
    Value<String?> productName = const Value.absent(),
    Value<double?> dipMm = const Value.absent(),
    Value<double?> waterDipMm = const Value.absent(),
    Value<double?> volumeLiters = const Value.absent(),
    Value<double?> waterVolumeLiters = const Value.absent(),
    Value<double?> netVolumeLiters = const Value.absent(),
    String? status,
    int? sortOrder,
  }) => BulkDipEntryRow(
    id: id ?? this.id,
    sheetId: sheetId ?? this.sheetId,
    tankId: tankId ?? this.tankId,
    tankName: tankName ?? this.tankName,
    productName: productName.present ? productName.value : this.productName,
    dipMm: dipMm.present ? dipMm.value : this.dipMm,
    waterDipMm: waterDipMm.present ? waterDipMm.value : this.waterDipMm,
    volumeLiters: volumeLiters.present ? volumeLiters.value : this.volumeLiters,
    waterVolumeLiters: waterVolumeLiters.present
        ? waterVolumeLiters.value
        : this.waterVolumeLiters,
    netVolumeLiters: netVolumeLiters.present
        ? netVolumeLiters.value
        : this.netVolumeLiters,
    status: status ?? this.status,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  BulkDipEntryRow copyWithCompanion(BulkDipEntriesCompanion data) {
    return BulkDipEntryRow(
      id: data.id.present ? data.id.value : this.id,
      sheetId: data.sheetId.present ? data.sheetId.value : this.sheetId,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      dipMm: data.dipMm.present ? data.dipMm.value : this.dipMm,
      waterDipMm: data.waterDipMm.present
          ? data.waterDipMm.value
          : this.waterDipMm,
      volumeLiters: data.volumeLiters.present
          ? data.volumeLiters.value
          : this.volumeLiters,
      waterVolumeLiters: data.waterVolumeLiters.present
          ? data.waterVolumeLiters.value
          : this.waterVolumeLiters,
      netVolumeLiters: data.netVolumeLiters.present
          ? data.netVolumeLiters.value
          : this.netVolumeLiters,
      status: data.status.present ? data.status.value : this.status,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BulkDipEntryRow(')
          ..write('id: $id, ')
          ..write('sheetId: $sheetId, ')
          ..write('tankId: $tankId, ')
          ..write('tankName: $tankName, ')
          ..write('productName: $productName, ')
          ..write('dipMm: $dipMm, ')
          ..write('waterDipMm: $waterDipMm, ')
          ..write('volumeLiters: $volumeLiters, ')
          ..write('waterVolumeLiters: $waterVolumeLiters, ')
          ..write('netVolumeLiters: $netVolumeLiters, ')
          ..write('status: $status, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sheetId,
    tankId,
    tankName,
    productName,
    dipMm,
    waterDipMm,
    volumeLiters,
    waterVolumeLiters,
    netVolumeLiters,
    status,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BulkDipEntryRow &&
          other.id == this.id &&
          other.sheetId == this.sheetId &&
          other.tankId == this.tankId &&
          other.tankName == this.tankName &&
          other.productName == this.productName &&
          other.dipMm == this.dipMm &&
          other.waterDipMm == this.waterDipMm &&
          other.volumeLiters == this.volumeLiters &&
          other.waterVolumeLiters == this.waterVolumeLiters &&
          other.netVolumeLiters == this.netVolumeLiters &&
          other.status == this.status &&
          other.sortOrder == this.sortOrder);
}

class BulkDipEntriesCompanion extends UpdateCompanion<BulkDipEntryRow> {
  final Value<int> id;
  final Value<String> sheetId;
  final Value<String> tankId;
  final Value<String> tankName;
  final Value<String?> productName;
  final Value<double?> dipMm;
  final Value<double?> waterDipMm;
  final Value<double?> volumeLiters;
  final Value<double?> waterVolumeLiters;
  final Value<double?> netVolumeLiters;
  final Value<String> status;
  final Value<int> sortOrder;
  const BulkDipEntriesCompanion({
    this.id = const Value.absent(),
    this.sheetId = const Value.absent(),
    this.tankId = const Value.absent(),
    this.tankName = const Value.absent(),
    this.productName = const Value.absent(),
    this.dipMm = const Value.absent(),
    this.waterDipMm = const Value.absent(),
    this.volumeLiters = const Value.absent(),
    this.waterVolumeLiters = const Value.absent(),
    this.netVolumeLiters = const Value.absent(),
    this.status = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  BulkDipEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String sheetId,
    required String tankId,
    required String tankName,
    this.productName = const Value.absent(),
    this.dipMm = const Value.absent(),
    this.waterDipMm = const Value.absent(),
    this.volumeLiters = const Value.absent(),
    this.waterVolumeLiters = const Value.absent(),
    this.netVolumeLiters = const Value.absent(),
    this.status = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : sheetId = Value(sheetId),
       tankId = Value(tankId),
       tankName = Value(tankName);
  static Insertable<BulkDipEntryRow> custom({
    Expression<int>? id,
    Expression<String>? sheetId,
    Expression<String>? tankId,
    Expression<String>? tankName,
    Expression<String>? productName,
    Expression<double>? dipMm,
    Expression<double>? waterDipMm,
    Expression<double>? volumeLiters,
    Expression<double>? waterVolumeLiters,
    Expression<double>? netVolumeLiters,
    Expression<String>? status,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sheetId != null) 'sheet_id': sheetId,
      if (tankId != null) 'tank_id': tankId,
      if (tankName != null) 'tank_name': tankName,
      if (productName != null) 'product_name': productName,
      if (dipMm != null) 'dip_mm': dipMm,
      if (waterDipMm != null) 'water_dip_mm': waterDipMm,
      if (volumeLiters != null) 'volume_liters': volumeLiters,
      if (waterVolumeLiters != null) 'water_volume_liters': waterVolumeLiters,
      if (netVolumeLiters != null) 'net_volume_liters': netVolumeLiters,
      if (status != null) 'status': status,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  BulkDipEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? sheetId,
    Value<String>? tankId,
    Value<String>? tankName,
    Value<String?>? productName,
    Value<double?>? dipMm,
    Value<double?>? waterDipMm,
    Value<double?>? volumeLiters,
    Value<double?>? waterVolumeLiters,
    Value<double?>? netVolumeLiters,
    Value<String>? status,
    Value<int>? sortOrder,
  }) {
    return BulkDipEntriesCompanion(
      id: id ?? this.id,
      sheetId: sheetId ?? this.sheetId,
      tankId: tankId ?? this.tankId,
      tankName: tankName ?? this.tankName,
      productName: productName ?? this.productName,
      dipMm: dipMm ?? this.dipMm,
      waterDipMm: waterDipMm ?? this.waterDipMm,
      volumeLiters: volumeLiters ?? this.volumeLiters,
      waterVolumeLiters: waterVolumeLiters ?? this.waterVolumeLiters,
      netVolumeLiters: netVolumeLiters ?? this.netVolumeLiters,
      status: status ?? this.status,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sheetId.present) {
      map['sheet_id'] = Variable<String>(sheetId.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (dipMm.present) {
      map['dip_mm'] = Variable<double>(dipMm.value);
    }
    if (waterDipMm.present) {
      map['water_dip_mm'] = Variable<double>(waterDipMm.value);
    }
    if (volumeLiters.present) {
      map['volume_liters'] = Variable<double>(volumeLiters.value);
    }
    if (waterVolumeLiters.present) {
      map['water_volume_liters'] = Variable<double>(waterVolumeLiters.value);
    }
    if (netVolumeLiters.present) {
      map['net_volume_liters'] = Variable<double>(netVolumeLiters.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BulkDipEntriesCompanion(')
          ..write('id: $id, ')
          ..write('sheetId: $sheetId, ')
          ..write('tankId: $tankId, ')
          ..write('tankName: $tankName, ')
          ..write('productName: $productName, ')
          ..write('dipMm: $dipMm, ')
          ..write('waterDipMm: $waterDipMm, ')
          ..write('volumeLiters: $volumeLiters, ')
          ..write('waterVolumeLiters: $waterVolumeLiters, ')
          ..write('netVolumeLiters: $netVolumeLiters, ')
          ..write('status: $status, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $TransferLogsTable extends TransferLogs
    with TableInfo<$TransferLogsTable, TransferLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransferLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'date_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTankIdMeta = const VerificationMeta(
    'sourceTankId',
  );
  @override
  late final GeneratedColumn<String> sourceTankId = GeneratedColumn<String>(
    'source_tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTankNameMeta = const VerificationMeta(
    'sourceTankName',
  );
  @override
  late final GeneratedColumn<String> sourceTankName = GeneratedColumn<String>(
    'source_tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destTankIdMeta = const VerificationMeta(
    'destTankId',
  );
  @override
  late final GeneratedColumn<String> destTankId = GeneratedColumn<String>(
    'dest_tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destTankNameMeta = const VerificationMeta(
    'destTankName',
  );
  @override
  late final GeneratedColumn<String> destTankName = GeneratedColumn<String>(
    'dest_tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DIP'),
  );
  static const VerificationMeta _sourceBeforeDipMmMeta = const VerificationMeta(
    'sourceBeforeDipMm',
  );
  @override
  late final GeneratedColumn<double> sourceBeforeDipMm =
      GeneratedColumn<double>(
        'source_before_dip_mm',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceAfterDipMmMeta = const VerificationMeta(
    'sourceAfterDipMm',
  );
  @override
  late final GeneratedColumn<double> sourceAfterDipMm = GeneratedColumn<double>(
    'source_after_dip_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceBeforeVolumeLitersMeta =
      const VerificationMeta('sourceBeforeVolumeLiters');
  @override
  late final GeneratedColumn<double> sourceBeforeVolumeLiters =
      GeneratedColumn<double>(
        'source_before_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceAfterVolumeLitersMeta =
      const VerificationMeta('sourceAfterVolumeLiters');
  @override
  late final GeneratedColumn<double> sourceAfterVolumeLiters =
      GeneratedColumn<double>(
        'source_after_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _destBeforeDipMmMeta = const VerificationMeta(
    'destBeforeDipMm',
  );
  @override
  late final GeneratedColumn<double> destBeforeDipMm = GeneratedColumn<double>(
    'dest_before_dip_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destAfterDipMmMeta = const VerificationMeta(
    'destAfterDipMm',
  );
  @override
  late final GeneratedColumn<double> destAfterDipMm = GeneratedColumn<double>(
    'dest_after_dip_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destBeforeVolumeLitersMeta =
      const VerificationMeta('destBeforeVolumeLiters');
  @override
  late final GeneratedColumn<double> destBeforeVolumeLiters =
      GeneratedColumn<double>(
        'dest_before_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _destAfterVolumeLitersMeta =
      const VerificationMeta('destAfterVolumeLiters');
  @override
  late final GeneratedColumn<double> destAfterVolumeLiters =
      GeneratedColumn<double>(
        'dest_after_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _quantityOutLitersMeta = const VerificationMeta(
    'quantityOutLiters',
  );
  @override
  late final GeneratedColumn<double> quantityOutLiters =
      GeneratedColumn<double>(
        'quantity_out_liters',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _quantityInLitersMeta = const VerificationMeta(
    'quantityInLiters',
  );
  @override
  late final GeneratedColumn<double> quantityInLiters = GeneratedColumn<double>(
    'quantity_in_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _differenceLitersMeta = const VerificationMeta(
    'differenceLiters',
  );
  @override
  late final GeneratedColumn<double> differenceLiters = GeneratedColumn<double>(
    'difference_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    occurredAt,
    sourceTankId,
    sourceTankName,
    destTankId,
    destTankName,
    productName,
    mode,
    sourceBeforeDipMm,
    sourceAfterDipMm,
    sourceBeforeVolumeLiters,
    sourceAfterVolumeLiters,
    destBeforeDipMm,
    destAfterDipMm,
    destBeforeVolumeLiters,
    destAfterVolumeLiters,
    quantityOutLiters,
    quantityInLiters,
    differenceLiters,
    remarks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transfer_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransferLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_time')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['date_time']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('source_tank_id')) {
      context.handle(
        _sourceTankIdMeta,
        sourceTankId.isAcceptableOrUnknown(
          data['source_tank_id']!,
          _sourceTankIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTankIdMeta);
    }
    if (data.containsKey('source_tank_name')) {
      context.handle(
        _sourceTankNameMeta,
        sourceTankName.isAcceptableOrUnknown(
          data['source_tank_name']!,
          _sourceTankNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTankNameMeta);
    }
    if (data.containsKey('dest_tank_id')) {
      context.handle(
        _destTankIdMeta,
        destTankId.isAcceptableOrUnknown(
          data['dest_tank_id']!,
          _destTankIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destTankIdMeta);
    }
    if (data.containsKey('dest_tank_name')) {
      context.handle(
        _destTankNameMeta,
        destTankName.isAcceptableOrUnknown(
          data['dest_tank_name']!,
          _destTankNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destTankNameMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('source_before_dip_mm')) {
      context.handle(
        _sourceBeforeDipMmMeta,
        sourceBeforeDipMm.isAcceptableOrUnknown(
          data['source_before_dip_mm']!,
          _sourceBeforeDipMmMeta,
        ),
      );
    }
    if (data.containsKey('source_after_dip_mm')) {
      context.handle(
        _sourceAfterDipMmMeta,
        sourceAfterDipMm.isAcceptableOrUnknown(
          data['source_after_dip_mm']!,
          _sourceAfterDipMmMeta,
        ),
      );
    }
    if (data.containsKey('source_before_volume_liters')) {
      context.handle(
        _sourceBeforeVolumeLitersMeta,
        sourceBeforeVolumeLiters.isAcceptableOrUnknown(
          data['source_before_volume_liters']!,
          _sourceBeforeVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('source_after_volume_liters')) {
      context.handle(
        _sourceAfterVolumeLitersMeta,
        sourceAfterVolumeLiters.isAcceptableOrUnknown(
          data['source_after_volume_liters']!,
          _sourceAfterVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('dest_before_dip_mm')) {
      context.handle(
        _destBeforeDipMmMeta,
        destBeforeDipMm.isAcceptableOrUnknown(
          data['dest_before_dip_mm']!,
          _destBeforeDipMmMeta,
        ),
      );
    }
    if (data.containsKey('dest_after_dip_mm')) {
      context.handle(
        _destAfterDipMmMeta,
        destAfterDipMm.isAcceptableOrUnknown(
          data['dest_after_dip_mm']!,
          _destAfterDipMmMeta,
        ),
      );
    }
    if (data.containsKey('dest_before_volume_liters')) {
      context.handle(
        _destBeforeVolumeLitersMeta,
        destBeforeVolumeLiters.isAcceptableOrUnknown(
          data['dest_before_volume_liters']!,
          _destBeforeVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('dest_after_volume_liters')) {
      context.handle(
        _destAfterVolumeLitersMeta,
        destAfterVolumeLiters.isAcceptableOrUnknown(
          data['dest_after_volume_liters']!,
          _destAfterVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('quantity_out_liters')) {
      context.handle(
        _quantityOutLitersMeta,
        quantityOutLiters.isAcceptableOrUnknown(
          data['quantity_out_liters']!,
          _quantityOutLitersMeta,
        ),
      );
    }
    if (data.containsKey('quantity_in_liters')) {
      context.handle(
        _quantityInLitersMeta,
        quantityInLiters.isAcceptableOrUnknown(
          data['quantity_in_liters']!,
          _quantityInLitersMeta,
        ),
      );
    }
    if (data.containsKey('difference_liters')) {
      context.handle(
        _differenceLitersMeta,
        differenceLiters.isAcceptableOrUnknown(
          data['difference_liters']!,
          _differenceLitersMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransferLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransferLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_time'],
      )!,
      sourceTankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_tank_id'],
      )!,
      sourceTankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_tank_name'],
      )!,
      destTankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dest_tank_id'],
      )!,
      destTankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dest_tank_name'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      sourceBeforeDipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}source_before_dip_mm'],
      ),
      sourceAfterDipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}source_after_dip_mm'],
      ),
      sourceBeforeVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}source_before_volume_liters'],
      ),
      sourceAfterVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}source_after_volume_liters'],
      ),
      destBeforeDipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dest_before_dip_mm'],
      ),
      destAfterDipMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dest_after_dip_mm'],
      ),
      destBeforeVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dest_before_volume_liters'],
      ),
      destAfterVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dest_after_volume_liters'],
      ),
      quantityOutLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_out_liters'],
      )!,
      quantityInLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_in_liters'],
      )!,
      differenceLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}difference_liters'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      )!,
    );
  }

  @override
  $TransferLogsTable createAlias(String alias) {
    return $TransferLogsTable(attachedDatabase, alias);
  }
}

class TransferLogRow extends DataClass implements Insertable<TransferLogRow> {
  final String id;
  final DateTime occurredAt;
  final String sourceTankId;
  final String sourceTankName;
  final String destTankId;
  final String destTankName;
  final String? productName;
  final String mode;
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
  final double differenceLiters;
  final String remarks;
  const TransferLogRow({
    required this.id,
    required this.occurredAt,
    required this.sourceTankId,
    required this.sourceTankName,
    required this.destTankId,
    required this.destTankName,
    this.productName,
    required this.mode,
    this.sourceBeforeDipMm,
    this.sourceAfterDipMm,
    this.sourceBeforeVolumeLiters,
    this.sourceAfterVolumeLiters,
    this.destBeforeDipMm,
    this.destAfterDipMm,
    this.destBeforeVolumeLiters,
    this.destAfterVolumeLiters,
    required this.quantityOutLiters,
    required this.quantityInLiters,
    required this.differenceLiters,
    required this.remarks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_time'] = Variable<DateTime>(occurredAt);
    map['source_tank_id'] = Variable<String>(sourceTankId);
    map['source_tank_name'] = Variable<String>(sourceTankName);
    map['dest_tank_id'] = Variable<String>(destTankId);
    map['dest_tank_name'] = Variable<String>(destTankName);
    if (!nullToAbsent || productName != null) {
      map['product_name'] = Variable<String>(productName);
    }
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || sourceBeforeDipMm != null) {
      map['source_before_dip_mm'] = Variable<double>(sourceBeforeDipMm);
    }
    if (!nullToAbsent || sourceAfterDipMm != null) {
      map['source_after_dip_mm'] = Variable<double>(sourceAfterDipMm);
    }
    if (!nullToAbsent || sourceBeforeVolumeLiters != null) {
      map['source_before_volume_liters'] = Variable<double>(
        sourceBeforeVolumeLiters,
      );
    }
    if (!nullToAbsent || sourceAfterVolumeLiters != null) {
      map['source_after_volume_liters'] = Variable<double>(
        sourceAfterVolumeLiters,
      );
    }
    if (!nullToAbsent || destBeforeDipMm != null) {
      map['dest_before_dip_mm'] = Variable<double>(destBeforeDipMm);
    }
    if (!nullToAbsent || destAfterDipMm != null) {
      map['dest_after_dip_mm'] = Variable<double>(destAfterDipMm);
    }
    if (!nullToAbsent || destBeforeVolumeLiters != null) {
      map['dest_before_volume_liters'] = Variable<double>(
        destBeforeVolumeLiters,
      );
    }
    if (!nullToAbsent || destAfterVolumeLiters != null) {
      map['dest_after_volume_liters'] = Variable<double>(destAfterVolumeLiters);
    }
    map['quantity_out_liters'] = Variable<double>(quantityOutLiters);
    map['quantity_in_liters'] = Variable<double>(quantityInLiters);
    map['difference_liters'] = Variable<double>(differenceLiters);
    map['remarks'] = Variable<String>(remarks);
    return map;
  }

  TransferLogsCompanion toCompanion(bool nullToAbsent) {
    return TransferLogsCompanion(
      id: Value(id),
      occurredAt: Value(occurredAt),
      sourceTankId: Value(sourceTankId),
      sourceTankName: Value(sourceTankName),
      destTankId: Value(destTankId),
      destTankName: Value(destTankName),
      productName: productName == null && nullToAbsent
          ? const Value.absent()
          : Value(productName),
      mode: Value(mode),
      sourceBeforeDipMm: sourceBeforeDipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceBeforeDipMm),
      sourceAfterDipMm: sourceAfterDipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAfterDipMm),
      sourceBeforeVolumeLiters: sourceBeforeVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceBeforeVolumeLiters),
      sourceAfterVolumeLiters: sourceAfterVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAfterVolumeLiters),
      destBeforeDipMm: destBeforeDipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(destBeforeDipMm),
      destAfterDipMm: destAfterDipMm == null && nullToAbsent
          ? const Value.absent()
          : Value(destAfterDipMm),
      destBeforeVolumeLiters: destBeforeVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(destBeforeVolumeLiters),
      destAfterVolumeLiters: destAfterVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(destAfterVolumeLiters),
      quantityOutLiters: Value(quantityOutLiters),
      quantityInLiters: Value(quantityInLiters),
      differenceLiters: Value(differenceLiters),
      remarks: Value(remarks),
    );
  }

  factory TransferLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransferLogRow(
      id: serializer.fromJson<String>(json['id']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      sourceTankId: serializer.fromJson<String>(json['sourceTankId']),
      sourceTankName: serializer.fromJson<String>(json['sourceTankName']),
      destTankId: serializer.fromJson<String>(json['destTankId']),
      destTankName: serializer.fromJson<String>(json['destTankName']),
      productName: serializer.fromJson<String?>(json['productName']),
      mode: serializer.fromJson<String>(json['mode']),
      sourceBeforeDipMm: serializer.fromJson<double?>(
        json['sourceBeforeDipMm'],
      ),
      sourceAfterDipMm: serializer.fromJson<double?>(json['sourceAfterDipMm']),
      sourceBeforeVolumeLiters: serializer.fromJson<double?>(
        json['sourceBeforeVolumeLiters'],
      ),
      sourceAfterVolumeLiters: serializer.fromJson<double?>(
        json['sourceAfterVolumeLiters'],
      ),
      destBeforeDipMm: serializer.fromJson<double?>(json['destBeforeDipMm']),
      destAfterDipMm: serializer.fromJson<double?>(json['destAfterDipMm']),
      destBeforeVolumeLiters: serializer.fromJson<double?>(
        json['destBeforeVolumeLiters'],
      ),
      destAfterVolumeLiters: serializer.fromJson<double?>(
        json['destAfterVolumeLiters'],
      ),
      quantityOutLiters: serializer.fromJson<double>(json['quantityOutLiters']),
      quantityInLiters: serializer.fromJson<double>(json['quantityInLiters']),
      differenceLiters: serializer.fromJson<double>(json['differenceLiters']),
      remarks: serializer.fromJson<String>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'sourceTankId': serializer.toJson<String>(sourceTankId),
      'sourceTankName': serializer.toJson<String>(sourceTankName),
      'destTankId': serializer.toJson<String>(destTankId),
      'destTankName': serializer.toJson<String>(destTankName),
      'productName': serializer.toJson<String?>(productName),
      'mode': serializer.toJson<String>(mode),
      'sourceBeforeDipMm': serializer.toJson<double?>(sourceBeforeDipMm),
      'sourceAfterDipMm': serializer.toJson<double?>(sourceAfterDipMm),
      'sourceBeforeVolumeLiters': serializer.toJson<double?>(
        sourceBeforeVolumeLiters,
      ),
      'sourceAfterVolumeLiters': serializer.toJson<double?>(
        sourceAfterVolumeLiters,
      ),
      'destBeforeDipMm': serializer.toJson<double?>(destBeforeDipMm),
      'destAfterDipMm': serializer.toJson<double?>(destAfterDipMm),
      'destBeforeVolumeLiters': serializer.toJson<double?>(
        destBeforeVolumeLiters,
      ),
      'destAfterVolumeLiters': serializer.toJson<double?>(
        destAfterVolumeLiters,
      ),
      'quantityOutLiters': serializer.toJson<double>(quantityOutLiters),
      'quantityInLiters': serializer.toJson<double>(quantityInLiters),
      'differenceLiters': serializer.toJson<double>(differenceLiters),
      'remarks': serializer.toJson<String>(remarks),
    };
  }

  TransferLogRow copyWith({
    String? id,
    DateTime? occurredAt,
    String? sourceTankId,
    String? sourceTankName,
    String? destTankId,
    String? destTankName,
    Value<String?> productName = const Value.absent(),
    String? mode,
    Value<double?> sourceBeforeDipMm = const Value.absent(),
    Value<double?> sourceAfterDipMm = const Value.absent(),
    Value<double?> sourceBeforeVolumeLiters = const Value.absent(),
    Value<double?> sourceAfterVolumeLiters = const Value.absent(),
    Value<double?> destBeforeDipMm = const Value.absent(),
    Value<double?> destAfterDipMm = const Value.absent(),
    Value<double?> destBeforeVolumeLiters = const Value.absent(),
    Value<double?> destAfterVolumeLiters = const Value.absent(),
    double? quantityOutLiters,
    double? quantityInLiters,
    double? differenceLiters,
    String? remarks,
  }) => TransferLogRow(
    id: id ?? this.id,
    occurredAt: occurredAt ?? this.occurredAt,
    sourceTankId: sourceTankId ?? this.sourceTankId,
    sourceTankName: sourceTankName ?? this.sourceTankName,
    destTankId: destTankId ?? this.destTankId,
    destTankName: destTankName ?? this.destTankName,
    productName: productName.present ? productName.value : this.productName,
    mode: mode ?? this.mode,
    sourceBeforeDipMm: sourceBeforeDipMm.present
        ? sourceBeforeDipMm.value
        : this.sourceBeforeDipMm,
    sourceAfterDipMm: sourceAfterDipMm.present
        ? sourceAfterDipMm.value
        : this.sourceAfterDipMm,
    sourceBeforeVolumeLiters: sourceBeforeVolumeLiters.present
        ? sourceBeforeVolumeLiters.value
        : this.sourceBeforeVolumeLiters,
    sourceAfterVolumeLiters: sourceAfterVolumeLiters.present
        ? sourceAfterVolumeLiters.value
        : this.sourceAfterVolumeLiters,
    destBeforeDipMm: destBeforeDipMm.present
        ? destBeforeDipMm.value
        : this.destBeforeDipMm,
    destAfterDipMm: destAfterDipMm.present
        ? destAfterDipMm.value
        : this.destAfterDipMm,
    destBeforeVolumeLiters: destBeforeVolumeLiters.present
        ? destBeforeVolumeLiters.value
        : this.destBeforeVolumeLiters,
    destAfterVolumeLiters: destAfterVolumeLiters.present
        ? destAfterVolumeLiters.value
        : this.destAfterVolumeLiters,
    quantityOutLiters: quantityOutLiters ?? this.quantityOutLiters,
    quantityInLiters: quantityInLiters ?? this.quantityInLiters,
    differenceLiters: differenceLiters ?? this.differenceLiters,
    remarks: remarks ?? this.remarks,
  );
  TransferLogRow copyWithCompanion(TransferLogsCompanion data) {
    return TransferLogRow(
      id: data.id.present ? data.id.value : this.id,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      sourceTankId: data.sourceTankId.present
          ? data.sourceTankId.value
          : this.sourceTankId,
      sourceTankName: data.sourceTankName.present
          ? data.sourceTankName.value
          : this.sourceTankName,
      destTankId: data.destTankId.present
          ? data.destTankId.value
          : this.destTankId,
      destTankName: data.destTankName.present
          ? data.destTankName.value
          : this.destTankName,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      mode: data.mode.present ? data.mode.value : this.mode,
      sourceBeforeDipMm: data.sourceBeforeDipMm.present
          ? data.sourceBeforeDipMm.value
          : this.sourceBeforeDipMm,
      sourceAfterDipMm: data.sourceAfterDipMm.present
          ? data.sourceAfterDipMm.value
          : this.sourceAfterDipMm,
      sourceBeforeVolumeLiters: data.sourceBeforeVolumeLiters.present
          ? data.sourceBeforeVolumeLiters.value
          : this.sourceBeforeVolumeLiters,
      sourceAfterVolumeLiters: data.sourceAfterVolumeLiters.present
          ? data.sourceAfterVolumeLiters.value
          : this.sourceAfterVolumeLiters,
      destBeforeDipMm: data.destBeforeDipMm.present
          ? data.destBeforeDipMm.value
          : this.destBeforeDipMm,
      destAfterDipMm: data.destAfterDipMm.present
          ? data.destAfterDipMm.value
          : this.destAfterDipMm,
      destBeforeVolumeLiters: data.destBeforeVolumeLiters.present
          ? data.destBeforeVolumeLiters.value
          : this.destBeforeVolumeLiters,
      destAfterVolumeLiters: data.destAfterVolumeLiters.present
          ? data.destAfterVolumeLiters.value
          : this.destAfterVolumeLiters,
      quantityOutLiters: data.quantityOutLiters.present
          ? data.quantityOutLiters.value
          : this.quantityOutLiters,
      quantityInLiters: data.quantityInLiters.present
          ? data.quantityInLiters.value
          : this.quantityInLiters,
      differenceLiters: data.differenceLiters.present
          ? data.differenceLiters.value
          : this.differenceLiters,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransferLogRow(')
          ..write('id: $id, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('sourceTankId: $sourceTankId, ')
          ..write('sourceTankName: $sourceTankName, ')
          ..write('destTankId: $destTankId, ')
          ..write('destTankName: $destTankName, ')
          ..write('productName: $productName, ')
          ..write('mode: $mode, ')
          ..write('sourceBeforeDipMm: $sourceBeforeDipMm, ')
          ..write('sourceAfterDipMm: $sourceAfterDipMm, ')
          ..write('sourceBeforeVolumeLiters: $sourceBeforeVolumeLiters, ')
          ..write('sourceAfterVolumeLiters: $sourceAfterVolumeLiters, ')
          ..write('destBeforeDipMm: $destBeforeDipMm, ')
          ..write('destAfterDipMm: $destAfterDipMm, ')
          ..write('destBeforeVolumeLiters: $destBeforeVolumeLiters, ')
          ..write('destAfterVolumeLiters: $destAfterVolumeLiters, ')
          ..write('quantityOutLiters: $quantityOutLiters, ')
          ..write('quantityInLiters: $quantityInLiters, ')
          ..write('differenceLiters: $differenceLiters, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    occurredAt,
    sourceTankId,
    sourceTankName,
    destTankId,
    destTankName,
    productName,
    mode,
    sourceBeforeDipMm,
    sourceAfterDipMm,
    sourceBeforeVolumeLiters,
    sourceAfterVolumeLiters,
    destBeforeDipMm,
    destAfterDipMm,
    destBeforeVolumeLiters,
    destAfterVolumeLiters,
    quantityOutLiters,
    quantityInLiters,
    differenceLiters,
    remarks,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransferLogRow &&
          other.id == this.id &&
          other.occurredAt == this.occurredAt &&
          other.sourceTankId == this.sourceTankId &&
          other.sourceTankName == this.sourceTankName &&
          other.destTankId == this.destTankId &&
          other.destTankName == this.destTankName &&
          other.productName == this.productName &&
          other.mode == this.mode &&
          other.sourceBeforeDipMm == this.sourceBeforeDipMm &&
          other.sourceAfterDipMm == this.sourceAfterDipMm &&
          other.sourceBeforeVolumeLiters == this.sourceBeforeVolumeLiters &&
          other.sourceAfterVolumeLiters == this.sourceAfterVolumeLiters &&
          other.destBeforeDipMm == this.destBeforeDipMm &&
          other.destAfterDipMm == this.destAfterDipMm &&
          other.destBeforeVolumeLiters == this.destBeforeVolumeLiters &&
          other.destAfterVolumeLiters == this.destAfterVolumeLiters &&
          other.quantityOutLiters == this.quantityOutLiters &&
          other.quantityInLiters == this.quantityInLiters &&
          other.differenceLiters == this.differenceLiters &&
          other.remarks == this.remarks);
}

class TransferLogsCompanion extends UpdateCompanion<TransferLogRow> {
  final Value<String> id;
  final Value<DateTime> occurredAt;
  final Value<String> sourceTankId;
  final Value<String> sourceTankName;
  final Value<String> destTankId;
  final Value<String> destTankName;
  final Value<String?> productName;
  final Value<String> mode;
  final Value<double?> sourceBeforeDipMm;
  final Value<double?> sourceAfterDipMm;
  final Value<double?> sourceBeforeVolumeLiters;
  final Value<double?> sourceAfterVolumeLiters;
  final Value<double?> destBeforeDipMm;
  final Value<double?> destAfterDipMm;
  final Value<double?> destBeforeVolumeLiters;
  final Value<double?> destAfterVolumeLiters;
  final Value<double> quantityOutLiters;
  final Value<double> quantityInLiters;
  final Value<double> differenceLiters;
  final Value<String> remarks;
  final Value<int> rowid;
  const TransferLogsCompanion({
    this.id = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.sourceTankId = const Value.absent(),
    this.sourceTankName = const Value.absent(),
    this.destTankId = const Value.absent(),
    this.destTankName = const Value.absent(),
    this.productName = const Value.absent(),
    this.mode = const Value.absent(),
    this.sourceBeforeDipMm = const Value.absent(),
    this.sourceAfterDipMm = const Value.absent(),
    this.sourceBeforeVolumeLiters = const Value.absent(),
    this.sourceAfterVolumeLiters = const Value.absent(),
    this.destBeforeDipMm = const Value.absent(),
    this.destAfterDipMm = const Value.absent(),
    this.destBeforeVolumeLiters = const Value.absent(),
    this.destAfterVolumeLiters = const Value.absent(),
    this.quantityOutLiters = const Value.absent(),
    this.quantityInLiters = const Value.absent(),
    this.differenceLiters = const Value.absent(),
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransferLogsCompanion.insert({
    required String id,
    required DateTime occurredAt,
    required String sourceTankId,
    required String sourceTankName,
    required String destTankId,
    required String destTankName,
    this.productName = const Value.absent(),
    this.mode = const Value.absent(),
    this.sourceBeforeDipMm = const Value.absent(),
    this.sourceAfterDipMm = const Value.absent(),
    this.sourceBeforeVolumeLiters = const Value.absent(),
    this.sourceAfterVolumeLiters = const Value.absent(),
    this.destBeforeDipMm = const Value.absent(),
    this.destAfterDipMm = const Value.absent(),
    this.destBeforeVolumeLiters = const Value.absent(),
    this.destAfterVolumeLiters = const Value.absent(),
    this.quantityOutLiters = const Value.absent(),
    this.quantityInLiters = const Value.absent(),
    this.differenceLiters = const Value.absent(),
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       occurredAt = Value(occurredAt),
       sourceTankId = Value(sourceTankId),
       sourceTankName = Value(sourceTankName),
       destTankId = Value(destTankId),
       destTankName = Value(destTankName);
  static Insertable<TransferLogRow> custom({
    Expression<String>? id,
    Expression<DateTime>? occurredAt,
    Expression<String>? sourceTankId,
    Expression<String>? sourceTankName,
    Expression<String>? destTankId,
    Expression<String>? destTankName,
    Expression<String>? productName,
    Expression<String>? mode,
    Expression<double>? sourceBeforeDipMm,
    Expression<double>? sourceAfterDipMm,
    Expression<double>? sourceBeforeVolumeLiters,
    Expression<double>? sourceAfterVolumeLiters,
    Expression<double>? destBeforeDipMm,
    Expression<double>? destAfterDipMm,
    Expression<double>? destBeforeVolumeLiters,
    Expression<double>? destAfterVolumeLiters,
    Expression<double>? quantityOutLiters,
    Expression<double>? quantityInLiters,
    Expression<double>? differenceLiters,
    Expression<String>? remarks,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (occurredAt != null) 'date_time': occurredAt,
      if (sourceTankId != null) 'source_tank_id': sourceTankId,
      if (sourceTankName != null) 'source_tank_name': sourceTankName,
      if (destTankId != null) 'dest_tank_id': destTankId,
      if (destTankName != null) 'dest_tank_name': destTankName,
      if (productName != null) 'product_name': productName,
      if (mode != null) 'mode': mode,
      if (sourceBeforeDipMm != null) 'source_before_dip_mm': sourceBeforeDipMm,
      if (sourceAfterDipMm != null) 'source_after_dip_mm': sourceAfterDipMm,
      if (sourceBeforeVolumeLiters != null)
        'source_before_volume_liters': sourceBeforeVolumeLiters,
      if (sourceAfterVolumeLiters != null)
        'source_after_volume_liters': sourceAfterVolumeLiters,
      if (destBeforeDipMm != null) 'dest_before_dip_mm': destBeforeDipMm,
      if (destAfterDipMm != null) 'dest_after_dip_mm': destAfterDipMm,
      if (destBeforeVolumeLiters != null)
        'dest_before_volume_liters': destBeforeVolumeLiters,
      if (destAfterVolumeLiters != null)
        'dest_after_volume_liters': destAfterVolumeLiters,
      if (quantityOutLiters != null) 'quantity_out_liters': quantityOutLiters,
      if (quantityInLiters != null) 'quantity_in_liters': quantityInLiters,
      if (differenceLiters != null) 'difference_liters': differenceLiters,
      if (remarks != null) 'remarks': remarks,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransferLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? occurredAt,
    Value<String>? sourceTankId,
    Value<String>? sourceTankName,
    Value<String>? destTankId,
    Value<String>? destTankName,
    Value<String?>? productName,
    Value<String>? mode,
    Value<double?>? sourceBeforeDipMm,
    Value<double?>? sourceAfterDipMm,
    Value<double?>? sourceBeforeVolumeLiters,
    Value<double?>? sourceAfterVolumeLiters,
    Value<double?>? destBeforeDipMm,
    Value<double?>? destAfterDipMm,
    Value<double?>? destBeforeVolumeLiters,
    Value<double?>? destAfterVolumeLiters,
    Value<double>? quantityOutLiters,
    Value<double>? quantityInLiters,
    Value<double>? differenceLiters,
    Value<String>? remarks,
    Value<int>? rowid,
  }) {
    return TransferLogsCompanion(
      id: id ?? this.id,
      occurredAt: occurredAt ?? this.occurredAt,
      sourceTankId: sourceTankId ?? this.sourceTankId,
      sourceTankName: sourceTankName ?? this.sourceTankName,
      destTankId: destTankId ?? this.destTankId,
      destTankName: destTankName ?? this.destTankName,
      productName: productName ?? this.productName,
      mode: mode ?? this.mode,
      sourceBeforeDipMm: sourceBeforeDipMm ?? this.sourceBeforeDipMm,
      sourceAfterDipMm: sourceAfterDipMm ?? this.sourceAfterDipMm,
      sourceBeforeVolumeLiters:
          sourceBeforeVolumeLiters ?? this.sourceBeforeVolumeLiters,
      sourceAfterVolumeLiters:
          sourceAfterVolumeLiters ?? this.sourceAfterVolumeLiters,
      destBeforeDipMm: destBeforeDipMm ?? this.destBeforeDipMm,
      destAfterDipMm: destAfterDipMm ?? this.destAfterDipMm,
      destBeforeVolumeLiters:
          destBeforeVolumeLiters ?? this.destBeforeVolumeLiters,
      destAfterVolumeLiters:
          destAfterVolumeLiters ?? this.destAfterVolumeLiters,
      quantityOutLiters: quantityOutLiters ?? this.quantityOutLiters,
      quantityInLiters: quantityInLiters ?? this.quantityInLiters,
      differenceLiters: differenceLiters ?? this.differenceLiters,
      remarks: remarks ?? this.remarks,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (occurredAt.present) {
      map['date_time'] = Variable<DateTime>(occurredAt.value);
    }
    if (sourceTankId.present) {
      map['source_tank_id'] = Variable<String>(sourceTankId.value);
    }
    if (sourceTankName.present) {
      map['source_tank_name'] = Variable<String>(sourceTankName.value);
    }
    if (destTankId.present) {
      map['dest_tank_id'] = Variable<String>(destTankId.value);
    }
    if (destTankName.present) {
      map['dest_tank_name'] = Variable<String>(destTankName.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (sourceBeforeDipMm.present) {
      map['source_before_dip_mm'] = Variable<double>(sourceBeforeDipMm.value);
    }
    if (sourceAfterDipMm.present) {
      map['source_after_dip_mm'] = Variable<double>(sourceAfterDipMm.value);
    }
    if (sourceBeforeVolumeLiters.present) {
      map['source_before_volume_liters'] = Variable<double>(
        sourceBeforeVolumeLiters.value,
      );
    }
    if (sourceAfterVolumeLiters.present) {
      map['source_after_volume_liters'] = Variable<double>(
        sourceAfterVolumeLiters.value,
      );
    }
    if (destBeforeDipMm.present) {
      map['dest_before_dip_mm'] = Variable<double>(destBeforeDipMm.value);
    }
    if (destAfterDipMm.present) {
      map['dest_after_dip_mm'] = Variable<double>(destAfterDipMm.value);
    }
    if (destBeforeVolumeLiters.present) {
      map['dest_before_volume_liters'] = Variable<double>(
        destBeforeVolumeLiters.value,
      );
    }
    if (destAfterVolumeLiters.present) {
      map['dest_after_volume_liters'] = Variable<double>(
        destAfterVolumeLiters.value,
      );
    }
    if (quantityOutLiters.present) {
      map['quantity_out_liters'] = Variable<double>(quantityOutLiters.value);
    }
    if (quantityInLiters.present) {
      map['quantity_in_liters'] = Variable<double>(quantityInLiters.value);
    }
    if (differenceLiters.present) {
      map['difference_liters'] = Variable<double>(differenceLiters.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransferLogsCompanion(')
          ..write('id: $id, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('sourceTankId: $sourceTankId, ')
          ..write('sourceTankName: $sourceTankName, ')
          ..write('destTankId: $destTankId, ')
          ..write('destTankName: $destTankName, ')
          ..write('productName: $productName, ')
          ..write('mode: $mode, ')
          ..write('sourceBeforeDipMm: $sourceBeforeDipMm, ')
          ..write('sourceAfterDipMm: $sourceAfterDipMm, ')
          ..write('sourceBeforeVolumeLiters: $sourceBeforeVolumeLiters, ')
          ..write('sourceAfterVolumeLiters: $sourceAfterVolumeLiters, ')
          ..write('destBeforeDipMm: $destBeforeDipMm, ')
          ..write('destAfterDipMm: $destAfterDipMm, ')
          ..write('destBeforeVolumeLiters: $destBeforeVolumeLiters, ')
          ..write('destAfterVolumeLiters: $destAfterVolumeLiters, ')
          ..write('quantityOutLiters: $quantityOutLiters, ')
          ..write('quantityInLiters: $quantityInLiters, ')
          ..write('differenceLiters: $differenceLiters, ')
          ..write('remarks: $remarks, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BlendProgramsTable extends BlendPrograms
    with TableInfo<$BlendProgramsTable, BlendProgramRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlendProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _targetVolumeLitersMeta =
      const VerificationMeta('targetVolumeLiters');
  @override
  late final GeneratedColumn<double> targetVolumeLiters =
      GeneratedColumn<double>(
        'target_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _targetDensity15KgM3Meta =
      const VerificationMeta('targetDensity15KgM3');
  @override
  late final GeneratedColumn<double> targetDensity15KgM3 =
      GeneratedColumn<double>(
        'target_density15_kg_m3',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    tankId,
    tankName,
    targetVolumeLiters,
    targetDensity15KgM3,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blend_programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlendProgramRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    }
    if (data.containsKey('target_volume_liters')) {
      context.handle(
        _targetVolumeLitersMeta,
        targetVolumeLiters.isAcceptableOrUnknown(
          data['target_volume_liters']!,
          _targetVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('target_density15_kg_m3')) {
      context.handle(
        _targetDensity15KgM3Meta,
        targetDensity15KgM3.isAcceptableOrUnknown(
          data['target_density15_kg_m3']!,
          _targetDensity15KgM3Meta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlendProgramRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlendProgramRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      ),
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      targetVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_volume_liters'],
      ),
      targetDensity15KgM3: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_density15_kg_m3'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BlendProgramsTable createAlias(String alias) {
    return $BlendProgramsTable(attachedDatabase, alias);
  }
}

class BlendProgramRow extends DataClass implements Insertable<BlendProgramRow> {
  final String id;
  final String name;
  final String? tankId;
  final String tankName;
  final double? targetVolumeLiters;
  final double? targetDensity15KgM3;
  final DateTime updatedAt;
  const BlendProgramRow({
    required this.id,
    required this.name,
    this.tankId,
    required this.tankName,
    this.targetVolumeLiters,
    this.targetDensity15KgM3,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || tankId != null) {
      map['tank_id'] = Variable<String>(tankId);
    }
    map['tank_name'] = Variable<String>(tankName);
    if (!nullToAbsent || targetVolumeLiters != null) {
      map['target_volume_liters'] = Variable<double>(targetVolumeLiters);
    }
    if (!nullToAbsent || targetDensity15KgM3 != null) {
      map['target_density15_kg_m3'] = Variable<double>(targetDensity15KgM3);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BlendProgramsCompanion toCompanion(bool nullToAbsent) {
    return BlendProgramsCompanion(
      id: Value(id),
      name: Value(name),
      tankId: tankId == null && nullToAbsent
          ? const Value.absent()
          : Value(tankId),
      tankName: Value(tankName),
      targetVolumeLiters: targetVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(targetVolumeLiters),
      targetDensity15KgM3: targetDensity15KgM3 == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDensity15KgM3),
      updatedAt: Value(updatedAt),
    );
  }

  factory BlendProgramRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlendProgramRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      tankId: serializer.fromJson<String?>(json['tankId']),
      tankName: serializer.fromJson<String>(json['tankName']),
      targetVolumeLiters: serializer.fromJson<double?>(
        json['targetVolumeLiters'],
      ),
      targetDensity15KgM3: serializer.fromJson<double?>(
        json['targetDensity15KgM3'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'tankId': serializer.toJson<String?>(tankId),
      'tankName': serializer.toJson<String>(tankName),
      'targetVolumeLiters': serializer.toJson<double?>(targetVolumeLiters),
      'targetDensity15KgM3': serializer.toJson<double?>(targetDensity15KgM3),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BlendProgramRow copyWith({
    String? id,
    String? name,
    Value<String?> tankId = const Value.absent(),
    String? tankName,
    Value<double?> targetVolumeLiters = const Value.absent(),
    Value<double?> targetDensity15KgM3 = const Value.absent(),
    DateTime? updatedAt,
  }) => BlendProgramRow(
    id: id ?? this.id,
    name: name ?? this.name,
    tankId: tankId.present ? tankId.value : this.tankId,
    tankName: tankName ?? this.tankName,
    targetVolumeLiters: targetVolumeLiters.present
        ? targetVolumeLiters.value
        : this.targetVolumeLiters,
    targetDensity15KgM3: targetDensity15KgM3.present
        ? targetDensity15KgM3.value
        : this.targetDensity15KgM3,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BlendProgramRow copyWithCompanion(BlendProgramsCompanion data) {
    return BlendProgramRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      targetVolumeLiters: data.targetVolumeLiters.present
          ? data.targetVolumeLiters.value
          : this.targetVolumeLiters,
      targetDensity15KgM3: data.targetDensity15KgM3.present
          ? data.targetDensity15KgM3.value
          : this.targetDensity15KgM3,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlendProgramRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('tankId: $tankId, ')
          ..write('tankName: $tankName, ')
          ..write('targetVolumeLiters: $targetVolumeLiters, ')
          ..write('targetDensity15KgM3: $targetDensity15KgM3, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    tankId,
    tankName,
    targetVolumeLiters,
    targetDensity15KgM3,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlendProgramRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.tankId == this.tankId &&
          other.tankName == this.tankName &&
          other.targetVolumeLiters == this.targetVolumeLiters &&
          other.targetDensity15KgM3 == this.targetDensity15KgM3 &&
          other.updatedAt == this.updatedAt);
}

class BlendProgramsCompanion extends UpdateCompanion<BlendProgramRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> tankId;
  final Value<String> tankName;
  final Value<double?> targetVolumeLiters;
  final Value<double?> targetDensity15KgM3;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const BlendProgramsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.tankId = const Value.absent(),
    this.tankName = const Value.absent(),
    this.targetVolumeLiters = const Value.absent(),
    this.targetDensity15KgM3 = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BlendProgramsCompanion.insert({
    required String id,
    required String name,
    this.tankId = const Value.absent(),
    this.tankName = const Value.absent(),
    this.targetVolumeLiters = const Value.absent(),
    this.targetDensity15KgM3 = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<BlendProgramRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? tankId,
    Expression<String>? tankName,
    Expression<double>? targetVolumeLiters,
    Expression<double>? targetDensity15KgM3,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (tankId != null) 'tank_id': tankId,
      if (tankName != null) 'tank_name': tankName,
      if (targetVolumeLiters != null)
        'target_volume_liters': targetVolumeLiters,
      if (targetDensity15KgM3 != null)
        'target_density15_kg_m3': targetDensity15KgM3,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BlendProgramsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? tankId,
    Value<String>? tankName,
    Value<double?>? targetVolumeLiters,
    Value<double?>? targetDensity15KgM3,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return BlendProgramsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      tankId: tankId ?? this.tankId,
      tankName: tankName ?? this.tankName,
      targetVolumeLiters: targetVolumeLiters ?? this.targetVolumeLiters,
      targetDensity15KgM3: targetDensity15KgM3 ?? this.targetDensity15KgM3,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (targetVolumeLiters.present) {
      map['target_volume_liters'] = Variable<double>(targetVolumeLiters.value);
    }
    if (targetDensity15KgM3.present) {
      map['target_density15_kg_m3'] = Variable<double>(
        targetDensity15KgM3.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlendProgramsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('tankId: $tankId, ')
          ..write('tankName: $tankName, ')
          ..write('targetVolumeLiters: $targetVolumeLiters, ')
          ..write('targetDensity15KgM3: $targetDensity15KgM3, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BlendComponentsTable extends BlendComponents
    with TableInfo<$BlendComponentsTable, BlendComponentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlendComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<String> programId = GeneratedColumn<String>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blend_programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _componentKeyMeta = const VerificationMeta(
    'componentKey',
  );
  @override
  late final GeneratedColumn<String> componentKey = GeneratedColumn<String>(
    'component_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTankNameMeta = const VerificationMeta(
    'sourceTankName',
  );
  @override
  late final GeneratedColumn<String> sourceTankName = GeneratedColumn<String>(
    'source_tank_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratioPercentMeta = const VerificationMeta(
    'ratioPercent',
  );
  @override
  late final GeneratedColumn<double> ratioPercent = GeneratedColumn<double>(
    'ratio_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _density15KgM3Meta = const VerificationMeta(
    'density15KgM3',
  );
  @override
  late final GeneratedColumn<double> density15KgM3 = GeneratedColumn<double>(
    'density15_kg_m3',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityLitersMeta = const VerificationMeta(
    'quantityLiters',
  );
  @override
  late final GeneratedColumn<double> quantityLiters = GeneratedColumn<double>(
    'quantity_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programId,
    componentKey,
    name,
    sourceTankName,
    productId,
    ratioPercent,
    density15KgM3,
    quantityLiters,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blend_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlendComponentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('component_key')) {
      context.handle(
        _componentKeyMeta,
        componentKey.isAcceptableOrUnknown(
          data['component_key']!,
          _componentKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentKeyMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source_tank_name')) {
      context.handle(
        _sourceTankNameMeta,
        sourceTankName.isAcceptableOrUnknown(
          data['source_tank_name']!,
          _sourceTankNameMeta,
        ),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('ratio_percent')) {
      context.handle(
        _ratioPercentMeta,
        ratioPercent.isAcceptableOrUnknown(
          data['ratio_percent']!,
          _ratioPercentMeta,
        ),
      );
    }
    if (data.containsKey('density15_kg_m3')) {
      context.handle(
        _density15KgM3Meta,
        density15KgM3.isAcceptableOrUnknown(
          data['density15_kg_m3']!,
          _density15KgM3Meta,
        ),
      );
    }
    if (data.containsKey('quantity_liters')) {
      context.handle(
        _quantityLitersMeta,
        quantityLiters.isAcceptableOrUnknown(
          data['quantity_liters']!,
          _quantityLitersMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlendComponentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlendComponentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_id'],
      )!,
      componentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}component_key'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sourceTankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_tank_name'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      ratioPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ratio_percent'],
      )!,
      density15KgM3: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}density15_kg_m3'],
      ),
      quantityLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_liters'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $BlendComponentsTable createAlias(String alias) {
    return $BlendComponentsTable(attachedDatabase, alias);
  }
}

class BlendComponentRow extends DataClass
    implements Insertable<BlendComponentRow> {
  final int id;
  final String programId;
  final String componentKey;
  final String name;
  final String? sourceTankName;
  final String? productId;
  final double ratioPercent;
  final double? density15KgM3;
  final double? quantityLiters;
  final int sortOrder;
  const BlendComponentRow({
    required this.id,
    required this.programId,
    required this.componentKey,
    required this.name,
    this.sourceTankName,
    this.productId,
    required this.ratioPercent,
    this.density15KgM3,
    this.quantityLiters,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<String>(programId);
    map['component_key'] = Variable<String>(componentKey);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || sourceTankName != null) {
      map['source_tank_name'] = Variable<String>(sourceTankName);
    }
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    map['ratio_percent'] = Variable<double>(ratioPercent);
    if (!nullToAbsent || density15KgM3 != null) {
      map['density15_kg_m3'] = Variable<double>(density15KgM3);
    }
    if (!nullToAbsent || quantityLiters != null) {
      map['quantity_liters'] = Variable<double>(quantityLiters);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  BlendComponentsCompanion toCompanion(bool nullToAbsent) {
    return BlendComponentsCompanion(
      id: Value(id),
      programId: Value(programId),
      componentKey: Value(componentKey),
      name: Value(name),
      sourceTankName: sourceTankName == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceTankName),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      ratioPercent: Value(ratioPercent),
      density15KgM3: density15KgM3 == null && nullToAbsent
          ? const Value.absent()
          : Value(density15KgM3),
      quantityLiters: quantityLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(quantityLiters),
      sortOrder: Value(sortOrder),
    );
  }

  factory BlendComponentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlendComponentRow(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<String>(json['programId']),
      componentKey: serializer.fromJson<String>(json['componentKey']),
      name: serializer.fromJson<String>(json['name']),
      sourceTankName: serializer.fromJson<String?>(json['sourceTankName']),
      productId: serializer.fromJson<String?>(json['productId']),
      ratioPercent: serializer.fromJson<double>(json['ratioPercent']),
      density15KgM3: serializer.fromJson<double?>(json['density15KgM3']),
      quantityLiters: serializer.fromJson<double?>(json['quantityLiters']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<String>(programId),
      'componentKey': serializer.toJson<String>(componentKey),
      'name': serializer.toJson<String>(name),
      'sourceTankName': serializer.toJson<String?>(sourceTankName),
      'productId': serializer.toJson<String?>(productId),
      'ratioPercent': serializer.toJson<double>(ratioPercent),
      'density15KgM3': serializer.toJson<double?>(density15KgM3),
      'quantityLiters': serializer.toJson<double?>(quantityLiters),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  BlendComponentRow copyWith({
    int? id,
    String? programId,
    String? componentKey,
    String? name,
    Value<String?> sourceTankName = const Value.absent(),
    Value<String?> productId = const Value.absent(),
    double? ratioPercent,
    Value<double?> density15KgM3 = const Value.absent(),
    Value<double?> quantityLiters = const Value.absent(),
    int? sortOrder,
  }) => BlendComponentRow(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    componentKey: componentKey ?? this.componentKey,
    name: name ?? this.name,
    sourceTankName: sourceTankName.present
        ? sourceTankName.value
        : this.sourceTankName,
    productId: productId.present ? productId.value : this.productId,
    ratioPercent: ratioPercent ?? this.ratioPercent,
    density15KgM3: density15KgM3.present
        ? density15KgM3.value
        : this.density15KgM3,
    quantityLiters: quantityLiters.present
        ? quantityLiters.value
        : this.quantityLiters,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  BlendComponentRow copyWithCompanion(BlendComponentsCompanion data) {
    return BlendComponentRow(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      componentKey: data.componentKey.present
          ? data.componentKey.value
          : this.componentKey,
      name: data.name.present ? data.name.value : this.name,
      sourceTankName: data.sourceTankName.present
          ? data.sourceTankName.value
          : this.sourceTankName,
      productId: data.productId.present ? data.productId.value : this.productId,
      ratioPercent: data.ratioPercent.present
          ? data.ratioPercent.value
          : this.ratioPercent,
      density15KgM3: data.density15KgM3.present
          ? data.density15KgM3.value
          : this.density15KgM3,
      quantityLiters: data.quantityLiters.present
          ? data.quantityLiters.value
          : this.quantityLiters,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlendComponentRow(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('componentKey: $componentKey, ')
          ..write('name: $name, ')
          ..write('sourceTankName: $sourceTankName, ')
          ..write('productId: $productId, ')
          ..write('ratioPercent: $ratioPercent, ')
          ..write('density15KgM3: $density15KgM3, ')
          ..write('quantityLiters: $quantityLiters, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programId,
    componentKey,
    name,
    sourceTankName,
    productId,
    ratioPercent,
    density15KgM3,
    quantityLiters,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlendComponentRow &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.componentKey == this.componentKey &&
          other.name == this.name &&
          other.sourceTankName == this.sourceTankName &&
          other.productId == this.productId &&
          other.ratioPercent == this.ratioPercent &&
          other.density15KgM3 == this.density15KgM3 &&
          other.quantityLiters == this.quantityLiters &&
          other.sortOrder == this.sortOrder);
}

class BlendComponentsCompanion extends UpdateCompanion<BlendComponentRow> {
  final Value<int> id;
  final Value<String> programId;
  final Value<String> componentKey;
  final Value<String> name;
  final Value<String?> sourceTankName;
  final Value<String?> productId;
  final Value<double> ratioPercent;
  final Value<double?> density15KgM3;
  final Value<double?> quantityLiters;
  final Value<int> sortOrder;
  const BlendComponentsCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.componentKey = const Value.absent(),
    this.name = const Value.absent(),
    this.sourceTankName = const Value.absent(),
    this.productId = const Value.absent(),
    this.ratioPercent = const Value.absent(),
    this.density15KgM3 = const Value.absent(),
    this.quantityLiters = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  BlendComponentsCompanion.insert({
    this.id = const Value.absent(),
    required String programId,
    required String componentKey,
    required String name,
    this.sourceTankName = const Value.absent(),
    this.productId = const Value.absent(),
    this.ratioPercent = const Value.absent(),
    this.density15KgM3 = const Value.absent(),
    this.quantityLiters = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : programId = Value(programId),
       componentKey = Value(componentKey),
       name = Value(name);
  static Insertable<BlendComponentRow> custom({
    Expression<int>? id,
    Expression<String>? programId,
    Expression<String>? componentKey,
    Expression<String>? name,
    Expression<String>? sourceTankName,
    Expression<String>? productId,
    Expression<double>? ratioPercent,
    Expression<double>? density15KgM3,
    Expression<double>? quantityLiters,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (componentKey != null) 'component_key': componentKey,
      if (name != null) 'name': name,
      if (sourceTankName != null) 'source_tank_name': sourceTankName,
      if (productId != null) 'product_id': productId,
      if (ratioPercent != null) 'ratio_percent': ratioPercent,
      if (density15KgM3 != null) 'density15_kg_m3': density15KgM3,
      if (quantityLiters != null) 'quantity_liters': quantityLiters,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  BlendComponentsCompanion copyWith({
    Value<int>? id,
    Value<String>? programId,
    Value<String>? componentKey,
    Value<String>? name,
    Value<String?>? sourceTankName,
    Value<String?>? productId,
    Value<double>? ratioPercent,
    Value<double?>? density15KgM3,
    Value<double?>? quantityLiters,
    Value<int>? sortOrder,
  }) {
    return BlendComponentsCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      componentKey: componentKey ?? this.componentKey,
      name: name ?? this.name,
      sourceTankName: sourceTankName ?? this.sourceTankName,
      productId: productId ?? this.productId,
      ratioPercent: ratioPercent ?? this.ratioPercent,
      density15KgM3: density15KgM3 ?? this.density15KgM3,
      quantityLiters: quantityLiters ?? this.quantityLiters,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<String>(programId.value);
    }
    if (componentKey.present) {
      map['component_key'] = Variable<String>(componentKey.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sourceTankName.present) {
      map['source_tank_name'] = Variable<String>(sourceTankName.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (ratioPercent.present) {
      map['ratio_percent'] = Variable<double>(ratioPercent.value);
    }
    if (density15KgM3.present) {
      map['density15_kg_m3'] = Variable<double>(density15KgM3.value);
    }
    if (quantityLiters.present) {
      map['quantity_liters'] = Variable<double>(quantityLiters.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlendComponentsCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('componentKey: $componentKey, ')
          ..write('name: $name, ')
          ..write('sourceTankName: $sourceTankName, ')
          ..write('productId: $productId, ')
          ..write('ratioPercent: $ratioPercent, ')
          ..write('density15KgM3: $density15KgM3, ')
          ..write('quantityLiters: $quantityLiters, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $SavedDraftsTable extends SavedDrafts
    with TableInfo<$SavedDraftsTable, SavedDraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleKeyMeta = const VerificationMeta(
    'moduleKey',
  );
  @override
  late final GeneratedColumn<String> moduleKey = GeneratedColumn<String>(
    'module_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleTitleMeta = const VerificationMeta(
    'moduleTitle',
  );
  @override
  late final GeneratedColumn<String> moduleTitle = GeneratedColumn<String>(
    'module_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contextKeyMeta = const VerificationMeta(
    'contextKey',
  );
  @override
  late final GeneratedColumn<String> contextKey = GeneratedColumn<String>(
    'context_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moduleKey,
    moduleTitle,
    contextKey,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedDraftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('module_key')) {
      context.handle(
        _moduleKeyMeta,
        moduleKey.isAcceptableOrUnknown(data['module_key']!, _moduleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleKeyMeta);
    }
    if (data.containsKey('module_title')) {
      context.handle(
        _moduleTitleMeta,
        moduleTitle.isAcceptableOrUnknown(
          data['module_title']!,
          _moduleTitleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_moduleTitleMeta);
    }
    if (data.containsKey('context_key')) {
      context.handle(
        _contextKeyMeta,
        contextKey.isAcceptableOrUnknown(data['context_key']!, _contextKeyMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {moduleKey, contextKey},
  ];
  @override
  SavedDraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedDraftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      moduleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_key'],
      )!,
      moduleTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_title'],
      )!,
      contextKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SavedDraftsTable createAlias(String alias) {
    return $SavedDraftsTable(attachedDatabase, alias);
  }
}

class SavedDraftRow extends DataClass implements Insertable<SavedDraftRow> {
  final String id;
  final String moduleKey;
  final String moduleTitle;
  final String contextKey;
  final String payloadJson;
  final DateTime updatedAt;
  const SavedDraftRow({
    required this.id,
    required this.moduleKey,
    required this.moduleTitle,
    required this.contextKey,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['module_key'] = Variable<String>(moduleKey);
    map['module_title'] = Variable<String>(moduleTitle);
    map['context_key'] = Variable<String>(contextKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SavedDraftsCompanion toCompanion(bool nullToAbsent) {
    return SavedDraftsCompanion(
      id: Value(id),
      moduleKey: Value(moduleKey),
      moduleTitle: Value(moduleTitle),
      contextKey: Value(contextKey),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory SavedDraftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedDraftRow(
      id: serializer.fromJson<String>(json['id']),
      moduleKey: serializer.fromJson<String>(json['moduleKey']),
      moduleTitle: serializer.fromJson<String>(json['moduleTitle']),
      contextKey: serializer.fromJson<String>(json['contextKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'moduleKey': serializer.toJson<String>(moduleKey),
      'moduleTitle': serializer.toJson<String>(moduleTitle),
      'contextKey': serializer.toJson<String>(contextKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SavedDraftRow copyWith({
    String? id,
    String? moduleKey,
    String? moduleTitle,
    String? contextKey,
    String? payloadJson,
    DateTime? updatedAt,
  }) => SavedDraftRow(
    id: id ?? this.id,
    moduleKey: moduleKey ?? this.moduleKey,
    moduleTitle: moduleTitle ?? this.moduleTitle,
    contextKey: contextKey ?? this.contextKey,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SavedDraftRow copyWithCompanion(SavedDraftsCompanion data) {
    return SavedDraftRow(
      id: data.id.present ? data.id.value : this.id,
      moduleKey: data.moduleKey.present ? data.moduleKey.value : this.moduleKey,
      moduleTitle: data.moduleTitle.present
          ? data.moduleTitle.value
          : this.moduleTitle,
      contextKey: data.contextKey.present
          ? data.contextKey.value
          : this.contextKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedDraftRow(')
          ..write('id: $id, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('moduleTitle: $moduleTitle, ')
          ..write('contextKey: $contextKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moduleKey,
    moduleTitle,
    contextKey,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedDraftRow &&
          other.id == this.id &&
          other.moduleKey == this.moduleKey &&
          other.moduleTitle == this.moduleTitle &&
          other.contextKey == this.contextKey &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class SavedDraftsCompanion extends UpdateCompanion<SavedDraftRow> {
  final Value<String> id;
  final Value<String> moduleKey;
  final Value<String> moduleTitle;
  final Value<String> contextKey;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SavedDraftsCompanion({
    this.id = const Value.absent(),
    this.moduleKey = const Value.absent(),
    this.moduleTitle = const Value.absent(),
    this.contextKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedDraftsCompanion.insert({
    required String id,
    required String moduleKey,
    required String moduleTitle,
    this.contextKey = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       moduleKey = Value(moduleKey),
       moduleTitle = Value(moduleTitle),
       payloadJson = Value(payloadJson);
  static Insertable<SavedDraftRow> custom({
    Expression<String>? id,
    Expression<String>? moduleKey,
    Expression<String>? moduleTitle,
    Expression<String>? contextKey,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moduleKey != null) 'module_key': moduleKey,
      if (moduleTitle != null) 'module_title': moduleTitle,
      if (contextKey != null) 'context_key': contextKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedDraftsCompanion copyWith({
    Value<String>? id,
    Value<String>? moduleKey,
    Value<String>? moduleTitle,
    Value<String>? contextKey,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SavedDraftsCompanion(
      id: id ?? this.id,
      moduleKey: moduleKey ?? this.moduleKey,
      moduleTitle: moduleTitle ?? this.moduleTitle,
      contextKey: contextKey ?? this.contextKey,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (moduleKey.present) {
      map['module_key'] = Variable<String>(moduleKey.value);
    }
    if (moduleTitle.present) {
      map['module_title'] = Variable<String>(moduleTitle.value);
    }
    if (contextKey.present) {
      map['context_key'] = Variable<String>(contextKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedDraftsCompanion(')
          ..write('id: $id, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('moduleTitle: $moduleTitle, ')
          ..write('contextKey: $contextKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductionDaysTable extends ProductionDays
    with TableInfo<$ProductionDaysTable, ProductionDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductionDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateStrMeta = const VerificationMeta(
    'dateStr',
  );
  @override
  late final GeneratedColumn<String> dateStr = GeneratedColumn<String>(
    'date_str',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _basisMeta = const VerificationMeta('basis');
  @override
  late final GeneratedColumn<String> basis = GeneratedColumn<String>(
    'basis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('NATURAL'),
  );
  static const VerificationMeta _totalFeedLitersMeta = const VerificationMeta(
    'totalFeedLiters',
  );
  @override
  late final GeneratedColumn<double> totalFeedLiters = GeneratedColumn<double>(
    'total_feed_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalProductLitersMeta =
      const VerificationMeta('totalProductLiters');
  @override
  late final GeneratedColumn<double> totalProductLiters =
      GeneratedColumn<double>(
        'total_product_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lossPercentMeta = const VerificationMeta(
    'lossPercent',
  );
  @override
  late final GeneratedColumn<double> lossPercent = GeneratedColumn<double>(
    'loss_percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateStr,
    basis,
    totalFeedLiters,
    totalProductLiters,
    lossPercent,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'production_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductionDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_str')) {
      context.handle(
        _dateStrMeta,
        dateStr.isAcceptableOrUnknown(data['date_str']!, _dateStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateStrMeta);
    }
    if (data.containsKey('basis')) {
      context.handle(
        _basisMeta,
        basis.isAcceptableOrUnknown(data['basis']!, _basisMeta),
      );
    }
    if (data.containsKey('total_feed_liters')) {
      context.handle(
        _totalFeedLitersMeta,
        totalFeedLiters.isAcceptableOrUnknown(
          data['total_feed_liters']!,
          _totalFeedLitersMeta,
        ),
      );
    }
    if (data.containsKey('total_product_liters')) {
      context.handle(
        _totalProductLitersMeta,
        totalProductLiters.isAcceptableOrUnknown(
          data['total_product_liters']!,
          _totalProductLitersMeta,
        ),
      );
    }
    if (data.containsKey('loss_percent')) {
      context.handle(
        _lossPercentMeta,
        lossPercent.isAcceptableOrUnknown(
          data['loss_percent']!,
          _lossPercentMeta,
        ),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductionDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductionDayRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_str'],
      )!,
      basis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis'],
      )!,
      totalFeedLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_feed_liters'],
      ),
      totalProductLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_product_liters'],
      ),
      lossPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}loss_percent'],
      ),
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductionDaysTable createAlias(String alias) {
    return $ProductionDaysTable(attachedDatabase, alias);
  }
}

class ProductionDayRow extends DataClass
    implements Insertable<ProductionDayRow> {
  final String id;
  final String dateStr;
  final String basis;
  final double? totalFeedLiters;
  final double? totalProductLiters;
  final double? lossPercent;
  final String payloadJson;
  final DateTime updatedAt;
  const ProductionDayRow({
    required this.id,
    required this.dateStr,
    required this.basis,
    this.totalFeedLiters,
    this.totalProductLiters,
    this.lossPercent,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_str'] = Variable<String>(dateStr);
    map['basis'] = Variable<String>(basis);
    if (!nullToAbsent || totalFeedLiters != null) {
      map['total_feed_liters'] = Variable<double>(totalFeedLiters);
    }
    if (!nullToAbsent || totalProductLiters != null) {
      map['total_product_liters'] = Variable<double>(totalProductLiters);
    }
    if (!nullToAbsent || lossPercent != null) {
      map['loss_percent'] = Variable<double>(lossPercent);
    }
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProductionDaysCompanion toCompanion(bool nullToAbsent) {
    return ProductionDaysCompanion(
      id: Value(id),
      dateStr: Value(dateStr),
      basis: Value(basis),
      totalFeedLiters: totalFeedLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(totalFeedLiters),
      totalProductLiters: totalProductLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(totalProductLiters),
      lossPercent: lossPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(lossPercent),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductionDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductionDayRow(
      id: serializer.fromJson<String>(json['id']),
      dateStr: serializer.fromJson<String>(json['dateStr']),
      basis: serializer.fromJson<String>(json['basis']),
      totalFeedLiters: serializer.fromJson<double?>(json['totalFeedLiters']),
      totalProductLiters: serializer.fromJson<double?>(
        json['totalProductLiters'],
      ),
      lossPercent: serializer.fromJson<double?>(json['lossPercent']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateStr': serializer.toJson<String>(dateStr),
      'basis': serializer.toJson<String>(basis),
      'totalFeedLiters': serializer.toJson<double?>(totalFeedLiters),
      'totalProductLiters': serializer.toJson<double?>(totalProductLiters),
      'lossPercent': serializer.toJson<double?>(lossPercent),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProductionDayRow copyWith({
    String? id,
    String? dateStr,
    String? basis,
    Value<double?> totalFeedLiters = const Value.absent(),
    Value<double?> totalProductLiters = const Value.absent(),
    Value<double?> lossPercent = const Value.absent(),
    String? payloadJson,
    DateTime? updatedAt,
  }) => ProductionDayRow(
    id: id ?? this.id,
    dateStr: dateStr ?? this.dateStr,
    basis: basis ?? this.basis,
    totalFeedLiters: totalFeedLiters.present
        ? totalFeedLiters.value
        : this.totalFeedLiters,
    totalProductLiters: totalProductLiters.present
        ? totalProductLiters.value
        : this.totalProductLiters,
    lossPercent: lossPercent.present ? lossPercent.value : this.lossPercent,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductionDayRow copyWithCompanion(ProductionDaysCompanion data) {
    return ProductionDayRow(
      id: data.id.present ? data.id.value : this.id,
      dateStr: data.dateStr.present ? data.dateStr.value : this.dateStr,
      basis: data.basis.present ? data.basis.value : this.basis,
      totalFeedLiters: data.totalFeedLiters.present
          ? data.totalFeedLiters.value
          : this.totalFeedLiters,
      totalProductLiters: data.totalProductLiters.present
          ? data.totalProductLiters.value
          : this.totalProductLiters,
      lossPercent: data.lossPercent.present
          ? data.lossPercent.value
          : this.lossPercent,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductionDayRow(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('basis: $basis, ')
          ..write('totalFeedLiters: $totalFeedLiters, ')
          ..write('totalProductLiters: $totalProductLiters, ')
          ..write('lossPercent: $lossPercent, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateStr,
    basis,
    totalFeedLiters,
    totalProductLiters,
    lossPercent,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductionDayRow &&
          other.id == this.id &&
          other.dateStr == this.dateStr &&
          other.basis == this.basis &&
          other.totalFeedLiters == this.totalFeedLiters &&
          other.totalProductLiters == this.totalProductLiters &&
          other.lossPercent == this.lossPercent &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class ProductionDaysCompanion extends UpdateCompanion<ProductionDayRow> {
  final Value<String> id;
  final Value<String> dateStr;
  final Value<String> basis;
  final Value<double?> totalFeedLiters;
  final Value<double?> totalProductLiters;
  final Value<double?> lossPercent;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProductionDaysCompanion({
    this.id = const Value.absent(),
    this.dateStr = const Value.absent(),
    this.basis = const Value.absent(),
    this.totalFeedLiters = const Value.absent(),
    this.totalProductLiters = const Value.absent(),
    this.lossPercent = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductionDaysCompanion.insert({
    required String id,
    required String dateStr,
    this.basis = const Value.absent(),
    this.totalFeedLiters = const Value.absent(),
    this.totalProductLiters = const Value.absent(),
    this.lossPercent = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateStr = Value(dateStr),
       payloadJson = Value(payloadJson);
  static Insertable<ProductionDayRow> custom({
    Expression<String>? id,
    Expression<String>? dateStr,
    Expression<String>? basis,
    Expression<double>? totalFeedLiters,
    Expression<double>? totalProductLiters,
    Expression<double>? lossPercent,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateStr != null) 'date_str': dateStr,
      if (basis != null) 'basis': basis,
      if (totalFeedLiters != null) 'total_feed_liters': totalFeedLiters,
      if (totalProductLiters != null)
        'total_product_liters': totalProductLiters,
      if (lossPercent != null) 'loss_percent': lossPercent,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductionDaysCompanion copyWith({
    Value<String>? id,
    Value<String>? dateStr,
    Value<String>? basis,
    Value<double?>? totalFeedLiters,
    Value<double?>? totalProductLiters,
    Value<double?>? lossPercent,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProductionDaysCompanion(
      id: id ?? this.id,
      dateStr: dateStr ?? this.dateStr,
      basis: basis ?? this.basis,
      totalFeedLiters: totalFeedLiters ?? this.totalFeedLiters,
      totalProductLiters: totalProductLiters ?? this.totalProductLiters,
      lossPercent: lossPercent ?? this.lossPercent,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateStr.present) {
      map['date_str'] = Variable<String>(dateStr.value);
    }
    if (basis.present) {
      map['basis'] = Variable<String>(basis.value);
    }
    if (totalFeedLiters.present) {
      map['total_feed_liters'] = Variable<double>(totalFeedLiters.value);
    }
    if (totalProductLiters.present) {
      map['total_product_liters'] = Variable<double>(totalProductLiters.value);
    }
    if (lossPercent.present) {
      map['loss_percent'] = Variable<double>(lossPercent.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductionDaysCompanion(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('basis: $basis, ')
          ..write('totalFeedLiters: $totalFeedLiters, ')
          ..write('totalProductLiters: $totalProductLiters, ')
          ..write('lossPercent: $lossPercent, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LossReportsTable extends LossReports
    with TableInfo<$LossReportsTable, LossReportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LossReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<String> startTime = GeneratedColumn<String>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<String> endTime = GeneratedColumn<String>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('NORMAL'),
  );
  static const VerificationMeta _totalFeedLitersMeta = const VerificationMeta(
    'totalFeedLiters',
  );
  @override
  late final GeneratedColumn<double> totalFeedLiters = GeneratedColumn<double>(
    'total_feed_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalProductLitersMeta =
      const VerificationMeta('totalProductLiters');
  @override
  late final GeneratedColumn<double> totalProductLiters =
      GeneratedColumn<double>(
        'total_product_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lossPercentMeta = const VerificationMeta(
    'lossPercent',
  );
  @override
  late final GeneratedColumn<double> lossPercent = GeneratedColumn<double>(
    'loss_percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flagMeta = const VerificationMeta('flag');
  @override
  late final GeneratedColumn<String> flag = GeneratedColumn<String>(
    'flag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startTime,
    endTime,
    mode,
    totalFeedLiters,
    totalProductLiters,
    lossPercent,
    flag,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loss_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<LossReportRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('total_feed_liters')) {
      context.handle(
        _totalFeedLitersMeta,
        totalFeedLiters.isAcceptableOrUnknown(
          data['total_feed_liters']!,
          _totalFeedLitersMeta,
        ),
      );
    }
    if (data.containsKey('total_product_liters')) {
      context.handle(
        _totalProductLitersMeta,
        totalProductLiters.isAcceptableOrUnknown(
          data['total_product_liters']!,
          _totalProductLitersMeta,
        ),
      );
    }
    if (data.containsKey('loss_percent')) {
      context.handle(
        _lossPercentMeta,
        lossPercent.isAcceptableOrUnknown(
          data['loss_percent']!,
          _lossPercentMeta,
        ),
      );
    }
    if (data.containsKey('flag')) {
      context.handle(
        _flagMeta,
        flag.isAcceptableOrUnknown(data['flag']!, _flagMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LossReportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LossReportRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_time'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      totalFeedLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_feed_liters'],
      ),
      totalProductLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_product_liters'],
      ),
      lossPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}loss_percent'],
      ),
      flag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flag'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LossReportsTable createAlias(String alias) {
    return $LossReportsTable(attachedDatabase, alias);
  }
}

class LossReportRow extends DataClass implements Insertable<LossReportRow> {
  final String id;
  final String startTime;
  final String endTime;
  final String mode;
  final double? totalFeedLiters;
  final double? totalProductLiters;
  final double? lossPercent;
  final String flag;
  final String payloadJson;
  final DateTime updatedAt;
  const LossReportRow({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.mode,
    this.totalFeedLiters,
    this.totalProductLiters,
    this.lossPercent,
    required this.flag,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_time'] = Variable<String>(startTime);
    map['end_time'] = Variable<String>(endTime);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || totalFeedLiters != null) {
      map['total_feed_liters'] = Variable<double>(totalFeedLiters);
    }
    if (!nullToAbsent || totalProductLiters != null) {
      map['total_product_liters'] = Variable<double>(totalProductLiters);
    }
    if (!nullToAbsent || lossPercent != null) {
      map['loss_percent'] = Variable<double>(lossPercent);
    }
    map['flag'] = Variable<String>(flag);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LossReportsCompanion toCompanion(bool nullToAbsent) {
    return LossReportsCompanion(
      id: Value(id),
      startTime: Value(startTime),
      endTime: Value(endTime),
      mode: Value(mode),
      totalFeedLiters: totalFeedLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(totalFeedLiters),
      totalProductLiters: totalProductLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(totalProductLiters),
      lossPercent: lossPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(lossPercent),
      flag: Value(flag),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory LossReportRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LossReportRow(
      id: serializer.fromJson<String>(json['id']),
      startTime: serializer.fromJson<String>(json['startTime']),
      endTime: serializer.fromJson<String>(json['endTime']),
      mode: serializer.fromJson<String>(json['mode']),
      totalFeedLiters: serializer.fromJson<double?>(json['totalFeedLiters']),
      totalProductLiters: serializer.fromJson<double?>(
        json['totalProductLiters'],
      ),
      lossPercent: serializer.fromJson<double?>(json['lossPercent']),
      flag: serializer.fromJson<String>(json['flag']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startTime': serializer.toJson<String>(startTime),
      'endTime': serializer.toJson<String>(endTime),
      'mode': serializer.toJson<String>(mode),
      'totalFeedLiters': serializer.toJson<double?>(totalFeedLiters),
      'totalProductLiters': serializer.toJson<double?>(totalProductLiters),
      'lossPercent': serializer.toJson<double?>(lossPercent),
      'flag': serializer.toJson<String>(flag),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LossReportRow copyWith({
    String? id,
    String? startTime,
    String? endTime,
    String? mode,
    Value<double?> totalFeedLiters = const Value.absent(),
    Value<double?> totalProductLiters = const Value.absent(),
    Value<double?> lossPercent = const Value.absent(),
    String? flag,
    String? payloadJson,
    DateTime? updatedAt,
  }) => LossReportRow(
    id: id ?? this.id,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    mode: mode ?? this.mode,
    totalFeedLiters: totalFeedLiters.present
        ? totalFeedLiters.value
        : this.totalFeedLiters,
    totalProductLiters: totalProductLiters.present
        ? totalProductLiters.value
        : this.totalProductLiters,
    lossPercent: lossPercent.present ? lossPercent.value : this.lossPercent,
    flag: flag ?? this.flag,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LossReportRow copyWithCompanion(LossReportsCompanion data) {
    return LossReportRow(
      id: data.id.present ? data.id.value : this.id,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      mode: data.mode.present ? data.mode.value : this.mode,
      totalFeedLiters: data.totalFeedLiters.present
          ? data.totalFeedLiters.value
          : this.totalFeedLiters,
      totalProductLiters: data.totalProductLiters.present
          ? data.totalProductLiters.value
          : this.totalProductLiters,
      lossPercent: data.lossPercent.present
          ? data.lossPercent.value
          : this.lossPercent,
      flag: data.flag.present ? data.flag.value : this.flag,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LossReportRow(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('mode: $mode, ')
          ..write('totalFeedLiters: $totalFeedLiters, ')
          ..write('totalProductLiters: $totalProductLiters, ')
          ..write('lossPercent: $lossPercent, ')
          ..write('flag: $flag, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startTime,
    endTime,
    mode,
    totalFeedLiters,
    totalProductLiters,
    lossPercent,
    flag,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LossReportRow &&
          other.id == this.id &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.mode == this.mode &&
          other.totalFeedLiters == this.totalFeedLiters &&
          other.totalProductLiters == this.totalProductLiters &&
          other.lossPercent == this.lossPercent &&
          other.flag == this.flag &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class LossReportsCompanion extends UpdateCompanion<LossReportRow> {
  final Value<String> id;
  final Value<String> startTime;
  final Value<String> endTime;
  final Value<String> mode;
  final Value<double?> totalFeedLiters;
  final Value<double?> totalProductLiters;
  final Value<double?> lossPercent;
  final Value<String> flag;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LossReportsCompanion({
    this.id = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.mode = const Value.absent(),
    this.totalFeedLiters = const Value.absent(),
    this.totalProductLiters = const Value.absent(),
    this.lossPercent = const Value.absent(),
    this.flag = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LossReportsCompanion.insert({
    required String id,
    required String startTime,
    required String endTime,
    this.mode = const Value.absent(),
    this.totalFeedLiters = const Value.absent(),
    this.totalProductLiters = const Value.absent(),
    this.lossPercent = const Value.absent(),
    this.flag = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startTime = Value(startTime),
       endTime = Value(endTime),
       payloadJson = Value(payloadJson);
  static Insertable<LossReportRow> custom({
    Expression<String>? id,
    Expression<String>? startTime,
    Expression<String>? endTime,
    Expression<String>? mode,
    Expression<double>? totalFeedLiters,
    Expression<double>? totalProductLiters,
    Expression<double>? lossPercent,
    Expression<String>? flag,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (mode != null) 'mode': mode,
      if (totalFeedLiters != null) 'total_feed_liters': totalFeedLiters,
      if (totalProductLiters != null)
        'total_product_liters': totalProductLiters,
      if (lossPercent != null) 'loss_percent': lossPercent,
      if (flag != null) 'flag': flag,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LossReportsCompanion copyWith({
    Value<String>? id,
    Value<String>? startTime,
    Value<String>? endTime,
    Value<String>? mode,
    Value<double?>? totalFeedLiters,
    Value<double?>? totalProductLiters,
    Value<double?>? lossPercent,
    Value<String>? flag,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LossReportsCompanion(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      mode: mode ?? this.mode,
      totalFeedLiters: totalFeedLiters ?? this.totalFeedLiters,
      totalProductLiters: totalProductLiters ?? this.totalProductLiters,
      lossPercent: lossPercent ?? this.lossPercent,
      flag: flag ?? this.flag,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<String>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<String>(endTime.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (totalFeedLiters.present) {
      map['total_feed_liters'] = Variable<double>(totalFeedLiters.value);
    }
    if (totalProductLiters.present) {
      map['total_product_liters'] = Variable<double>(totalProductLiters.value);
    }
    if (lossPercent.present) {
      map['loss_percent'] = Variable<double>(lossPercent.value);
    }
    if (flag.present) {
      map['flag'] = Variable<String>(flag.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LossReportsCompanion(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('mode: $mode, ')
          ..write('totalFeedLiters: $totalFeedLiters, ')
          ..write('totalProductLiters: $totalProductLiters, ')
          ..write('lossPercent: $lossPercent, ')
          ..write('flag: $flag, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChemicalsTable extends Chemicals
    with TableInfo<$ChemicalsTable, ChemicalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChemicalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _densityKgLMeta = const VerificationMeta(
    'densityKgL',
  );
  @override
  late final GeneratedColumn<double> densityKgL = GeneratedColumn<double>(
    'density_kg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeFractionPercentMeta =
      const VerificationMeta('activeFractionPercent');
  @override
  late final GeneratedColumn<double> activeFractionPercent =
      GeneratedColumn<double>(
        'active_fraction_percent',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _elementFactorMeta = const VerificationMeta(
    'elementFactor',
  );
  @override
  late final GeneratedColumn<double> elementFactor = GeneratedColumn<double>(
    'element_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _basisStreamNameMeta = const VerificationMeta(
    'basisStreamName',
  );
  @override
  late final GeneratedColumn<String> basisStreamName = GeneratedColumn<String>(
    'basis_stream_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _targetWtPpmMeta = const VerificationMeta(
    'targetWtPpm',
  );
  @override
  late final GeneratedColumn<double> targetWtPpm = GeneratedColumn<double>(
    'target_wt_ppm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minPpmMeta = const VerificationMeta('minPpm');
  @override
  late final GeneratedColumn<double> minPpm = GeneratedColumn<double>(
    'min_ppm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxPpmMeta = const VerificationMeta('maxPpm');
  @override
  late final GeneratedColumn<double> maxPpm = GeneratedColumn<double>(
    'max_ppm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    densityKgL,
    activeFractionPercent,
    elementFactor,
    basisStreamName,
    targetWtPpm,
    minPpm,
    maxPpm,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chemicals';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChemicalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('density_kg_l')) {
      context.handle(
        _densityKgLMeta,
        densityKgL.isAcceptableOrUnknown(
          data['density_kg_l']!,
          _densityKgLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_densityKgLMeta);
    }
    if (data.containsKey('active_fraction_percent')) {
      context.handle(
        _activeFractionPercentMeta,
        activeFractionPercent.isAcceptableOrUnknown(
          data['active_fraction_percent']!,
          _activeFractionPercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activeFractionPercentMeta);
    }
    if (data.containsKey('element_factor')) {
      context.handle(
        _elementFactorMeta,
        elementFactor.isAcceptableOrUnknown(
          data['element_factor']!,
          _elementFactorMeta,
        ),
      );
    }
    if (data.containsKey('basis_stream_name')) {
      context.handle(
        _basisStreamNameMeta,
        basisStreamName.isAcceptableOrUnknown(
          data['basis_stream_name']!,
          _basisStreamNameMeta,
        ),
      );
    }
    if (data.containsKey('target_wt_ppm')) {
      context.handle(
        _targetWtPpmMeta,
        targetWtPpm.isAcceptableOrUnknown(
          data['target_wt_ppm']!,
          _targetWtPpmMeta,
        ),
      );
    }
    if (data.containsKey('min_ppm')) {
      context.handle(
        _minPpmMeta,
        minPpm.isAcceptableOrUnknown(data['min_ppm']!, _minPpmMeta),
      );
    }
    if (data.containsKey('max_ppm')) {
      context.handle(
        _maxPpmMeta,
        maxPpm.isAcceptableOrUnknown(data['max_ppm']!, _maxPpmMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChemicalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChemicalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      densityKgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}density_kg_l'],
      )!,
      activeFractionPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}active_fraction_percent'],
      )!,
      elementFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}element_factor'],
      )!,
      basisStreamName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis_stream_name'],
      )!,
      targetWtPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_wt_ppm'],
      )!,
      minPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_ppm'],
      )!,
      maxPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_ppm'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $ChemicalsTable createAlias(String alias) {
    return $ChemicalsTable(attachedDatabase, alias);
  }
}

class ChemicalRow extends DataClass implements Insertable<ChemicalRow> {
  final String id;
  final String name;
  final double densityKgL;
  final double activeFractionPercent;
  final double elementFactor;
  final String basisStreamName;
  final double targetWtPpm;
  final double minPpm;
  final double maxPpm;
  final String payloadJson;
  const ChemicalRow({
    required this.id,
    required this.name,
    required this.densityKgL,
    required this.activeFractionPercent,
    required this.elementFactor,
    required this.basisStreamName,
    required this.targetWtPpm,
    required this.minPpm,
    required this.maxPpm,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['density_kg_l'] = Variable<double>(densityKgL);
    map['active_fraction_percent'] = Variable<double>(activeFractionPercent);
    map['element_factor'] = Variable<double>(elementFactor);
    map['basis_stream_name'] = Variable<String>(basisStreamName);
    map['target_wt_ppm'] = Variable<double>(targetWtPpm);
    map['min_ppm'] = Variable<double>(minPpm);
    map['max_ppm'] = Variable<double>(maxPpm);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  ChemicalsCompanion toCompanion(bool nullToAbsent) {
    return ChemicalsCompanion(
      id: Value(id),
      name: Value(name),
      densityKgL: Value(densityKgL),
      activeFractionPercent: Value(activeFractionPercent),
      elementFactor: Value(elementFactor),
      basisStreamName: Value(basisStreamName),
      targetWtPpm: Value(targetWtPpm),
      minPpm: Value(minPpm),
      maxPpm: Value(maxPpm),
      payloadJson: Value(payloadJson),
    );
  }

  factory ChemicalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChemicalRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      densityKgL: serializer.fromJson<double>(json['densityKgL']),
      activeFractionPercent: serializer.fromJson<double>(
        json['activeFractionPercent'],
      ),
      elementFactor: serializer.fromJson<double>(json['elementFactor']),
      basisStreamName: serializer.fromJson<String>(json['basisStreamName']),
      targetWtPpm: serializer.fromJson<double>(json['targetWtPpm']),
      minPpm: serializer.fromJson<double>(json['minPpm']),
      maxPpm: serializer.fromJson<double>(json['maxPpm']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'densityKgL': serializer.toJson<double>(densityKgL),
      'activeFractionPercent': serializer.toJson<double>(activeFractionPercent),
      'elementFactor': serializer.toJson<double>(elementFactor),
      'basisStreamName': serializer.toJson<String>(basisStreamName),
      'targetWtPpm': serializer.toJson<double>(targetWtPpm),
      'minPpm': serializer.toJson<double>(minPpm),
      'maxPpm': serializer.toJson<double>(maxPpm),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  ChemicalRow copyWith({
    String? id,
    String? name,
    double? densityKgL,
    double? activeFractionPercent,
    double? elementFactor,
    String? basisStreamName,
    double? targetWtPpm,
    double? minPpm,
    double? maxPpm,
    String? payloadJson,
  }) => ChemicalRow(
    id: id ?? this.id,
    name: name ?? this.name,
    densityKgL: densityKgL ?? this.densityKgL,
    activeFractionPercent: activeFractionPercent ?? this.activeFractionPercent,
    elementFactor: elementFactor ?? this.elementFactor,
    basisStreamName: basisStreamName ?? this.basisStreamName,
    targetWtPpm: targetWtPpm ?? this.targetWtPpm,
    minPpm: minPpm ?? this.minPpm,
    maxPpm: maxPpm ?? this.maxPpm,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  ChemicalRow copyWithCompanion(ChemicalsCompanion data) {
    return ChemicalRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      densityKgL: data.densityKgL.present
          ? data.densityKgL.value
          : this.densityKgL,
      activeFractionPercent: data.activeFractionPercent.present
          ? data.activeFractionPercent.value
          : this.activeFractionPercent,
      elementFactor: data.elementFactor.present
          ? data.elementFactor.value
          : this.elementFactor,
      basisStreamName: data.basisStreamName.present
          ? data.basisStreamName.value
          : this.basisStreamName,
      targetWtPpm: data.targetWtPpm.present
          ? data.targetWtPpm.value
          : this.targetWtPpm,
      minPpm: data.minPpm.present ? data.minPpm.value : this.minPpm,
      maxPpm: data.maxPpm.present ? data.maxPpm.value : this.maxPpm,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChemicalRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('densityKgL: $densityKgL, ')
          ..write('activeFractionPercent: $activeFractionPercent, ')
          ..write('elementFactor: $elementFactor, ')
          ..write('basisStreamName: $basisStreamName, ')
          ..write('targetWtPpm: $targetWtPpm, ')
          ..write('minPpm: $minPpm, ')
          ..write('maxPpm: $maxPpm, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    densityKgL,
    activeFractionPercent,
    elementFactor,
    basisStreamName,
    targetWtPpm,
    minPpm,
    maxPpm,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChemicalRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.densityKgL == this.densityKgL &&
          other.activeFractionPercent == this.activeFractionPercent &&
          other.elementFactor == this.elementFactor &&
          other.basisStreamName == this.basisStreamName &&
          other.targetWtPpm == this.targetWtPpm &&
          other.minPpm == this.minPpm &&
          other.maxPpm == this.maxPpm &&
          other.payloadJson == this.payloadJson);
}

class ChemicalsCompanion extends UpdateCompanion<ChemicalRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> densityKgL;
  final Value<double> activeFractionPercent;
  final Value<double> elementFactor;
  final Value<String> basisStreamName;
  final Value<double> targetWtPpm;
  final Value<double> minPpm;
  final Value<double> maxPpm;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const ChemicalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.densityKgL = const Value.absent(),
    this.activeFractionPercent = const Value.absent(),
    this.elementFactor = const Value.absent(),
    this.basisStreamName = const Value.absent(),
    this.targetWtPpm = const Value.absent(),
    this.minPpm = const Value.absent(),
    this.maxPpm = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChemicalsCompanion.insert({
    required String id,
    required String name,
    required double densityKgL,
    required double activeFractionPercent,
    this.elementFactor = const Value.absent(),
    this.basisStreamName = const Value.absent(),
    this.targetWtPpm = const Value.absent(),
    this.minPpm = const Value.absent(),
    this.maxPpm = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       densityKgL = Value(densityKgL),
       activeFractionPercent = Value(activeFractionPercent);
  static Insertable<ChemicalRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? densityKgL,
    Expression<double>? activeFractionPercent,
    Expression<double>? elementFactor,
    Expression<String>? basisStreamName,
    Expression<double>? targetWtPpm,
    Expression<double>? minPpm,
    Expression<double>? maxPpm,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (densityKgL != null) 'density_kg_l': densityKgL,
      if (activeFractionPercent != null)
        'active_fraction_percent': activeFractionPercent,
      if (elementFactor != null) 'element_factor': elementFactor,
      if (basisStreamName != null) 'basis_stream_name': basisStreamName,
      if (targetWtPpm != null) 'target_wt_ppm': targetWtPpm,
      if (minPpm != null) 'min_ppm': minPpm,
      if (maxPpm != null) 'max_ppm': maxPpm,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChemicalsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<double>? densityKgL,
    Value<double>? activeFractionPercent,
    Value<double>? elementFactor,
    Value<String>? basisStreamName,
    Value<double>? targetWtPpm,
    Value<double>? minPpm,
    Value<double>? maxPpm,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return ChemicalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      densityKgL: densityKgL ?? this.densityKgL,
      activeFractionPercent:
          activeFractionPercent ?? this.activeFractionPercent,
      elementFactor: elementFactor ?? this.elementFactor,
      basisStreamName: basisStreamName ?? this.basisStreamName,
      targetWtPpm: targetWtPpm ?? this.targetWtPpm,
      minPpm: minPpm ?? this.minPpm,
      maxPpm: maxPpm ?? this.maxPpm,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (densityKgL.present) {
      map['density_kg_l'] = Variable<double>(densityKgL.value);
    }
    if (activeFractionPercent.present) {
      map['active_fraction_percent'] = Variable<double>(
        activeFractionPercent.value,
      );
    }
    if (elementFactor.present) {
      map['element_factor'] = Variable<double>(elementFactor.value);
    }
    if (basisStreamName.present) {
      map['basis_stream_name'] = Variable<String>(basisStreamName.value);
    }
    if (targetWtPpm.present) {
      map['target_wt_ppm'] = Variable<double>(targetWtPpm.value);
    }
    if (minPpm.present) {
      map['min_ppm'] = Variable<double>(minPpm.value);
    }
    if (maxPpm.present) {
      map['max_ppm'] = Variable<double>(maxPpm.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChemicalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('densityKgL: $densityKgL, ')
          ..write('activeFractionPercent: $activeFractionPercent, ')
          ..write('elementFactor: $elementFactor, ')
          ..write('basisStreamName: $basisStreamName, ')
          ..write('targetWtPpm: $targetWtPpm, ')
          ..write('minPpm: $minPpm, ')
          ..write('maxPpm: $maxPpm, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DosingTanksTable extends DosingTanks
    with TableInfo<$DosingTanksTable, DosingTankRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DosingTanksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diameterMmMeta = const VerificationMeta(
    'diameterMm',
  );
  @override
  late final GeneratedColumn<double> diameterMm = GeneratedColumn<double>(
    'diameter_mm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMmMeta = const VerificationMeta(
    'heightMm',
  );
  @override
  late final GeneratedColumn<double> heightMm = GeneratedColumn<double>(
    'height_mm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overrideLitresPerMmMeta =
      const VerificationMeta('overrideLitresPerMm');
  @override
  late final GeneratedColumn<double> overrideLitresPerMm =
      GeneratedColumn<double>(
        'override_litres_per_mm',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _linkedChemicalNameMeta =
      const VerificationMeta('linkedChemicalName');
  @override
  late final GeneratedColumn<String> linkedChemicalName =
      GeneratedColumn<String>(
        'linked_chemical_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    diameterMm,
    heightMm,
    overrideLitresPerMm,
    linkedChemicalName,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dosing_tanks';
  @override
  VerificationContext validateIntegrity(
    Insertable<DosingTankRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('diameter_mm')) {
      context.handle(
        _diameterMmMeta,
        diameterMm.isAcceptableOrUnknown(data['diameter_mm']!, _diameterMmMeta),
      );
    } else if (isInserting) {
      context.missing(_diameterMmMeta);
    }
    if (data.containsKey('height_mm')) {
      context.handle(
        _heightMmMeta,
        heightMm.isAcceptableOrUnknown(data['height_mm']!, _heightMmMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMmMeta);
    }
    if (data.containsKey('override_litres_per_mm')) {
      context.handle(
        _overrideLitresPerMmMeta,
        overrideLitresPerMm.isAcceptableOrUnknown(
          data['override_litres_per_mm']!,
          _overrideLitresPerMmMeta,
        ),
      );
    }
    if (data.containsKey('linked_chemical_name')) {
      context.handle(
        _linkedChemicalNameMeta,
        linkedChemicalName.isAcceptableOrUnknown(
          data['linked_chemical_name']!,
          _linkedChemicalNameMeta,
        ),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DosingTankRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DosingTankRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      diameterMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}diameter_mm'],
      )!,
      heightMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_mm'],
      )!,
      overrideLitresPerMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}override_litres_per_mm'],
      ),
      linkedChemicalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_chemical_name'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $DosingTanksTable createAlias(String alias) {
    return $DosingTanksTable(attachedDatabase, alias);
  }
}

class DosingTankRow extends DataClass implements Insertable<DosingTankRow> {
  final String id;
  final String name;
  final double diameterMm;
  final double heightMm;
  final double? overrideLitresPerMm;
  final String linkedChemicalName;
  final String payloadJson;
  const DosingTankRow({
    required this.id,
    required this.name,
    required this.diameterMm,
    required this.heightMm,
    this.overrideLitresPerMm,
    required this.linkedChemicalName,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['diameter_mm'] = Variable<double>(diameterMm);
    map['height_mm'] = Variable<double>(heightMm);
    if (!nullToAbsent || overrideLitresPerMm != null) {
      map['override_litres_per_mm'] = Variable<double>(overrideLitresPerMm);
    }
    map['linked_chemical_name'] = Variable<String>(linkedChemicalName);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  DosingTanksCompanion toCompanion(bool nullToAbsent) {
    return DosingTanksCompanion(
      id: Value(id),
      name: Value(name),
      diameterMm: Value(diameterMm),
      heightMm: Value(heightMm),
      overrideLitresPerMm: overrideLitresPerMm == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideLitresPerMm),
      linkedChemicalName: Value(linkedChemicalName),
      payloadJson: Value(payloadJson),
    );
  }

  factory DosingTankRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DosingTankRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      diameterMm: serializer.fromJson<double>(json['diameterMm']),
      heightMm: serializer.fromJson<double>(json['heightMm']),
      overrideLitresPerMm: serializer.fromJson<double?>(
        json['overrideLitresPerMm'],
      ),
      linkedChemicalName: serializer.fromJson<String>(
        json['linkedChemicalName'],
      ),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'diameterMm': serializer.toJson<double>(diameterMm),
      'heightMm': serializer.toJson<double>(heightMm),
      'overrideLitresPerMm': serializer.toJson<double?>(overrideLitresPerMm),
      'linkedChemicalName': serializer.toJson<String>(linkedChemicalName),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  DosingTankRow copyWith({
    String? id,
    String? name,
    double? diameterMm,
    double? heightMm,
    Value<double?> overrideLitresPerMm = const Value.absent(),
    String? linkedChemicalName,
    String? payloadJson,
  }) => DosingTankRow(
    id: id ?? this.id,
    name: name ?? this.name,
    diameterMm: diameterMm ?? this.diameterMm,
    heightMm: heightMm ?? this.heightMm,
    overrideLitresPerMm: overrideLitresPerMm.present
        ? overrideLitresPerMm.value
        : this.overrideLitresPerMm,
    linkedChemicalName: linkedChemicalName ?? this.linkedChemicalName,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  DosingTankRow copyWithCompanion(DosingTanksCompanion data) {
    return DosingTankRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      diameterMm: data.diameterMm.present
          ? data.diameterMm.value
          : this.diameterMm,
      heightMm: data.heightMm.present ? data.heightMm.value : this.heightMm,
      overrideLitresPerMm: data.overrideLitresPerMm.present
          ? data.overrideLitresPerMm.value
          : this.overrideLitresPerMm,
      linkedChemicalName: data.linkedChemicalName.present
          ? data.linkedChemicalName.value
          : this.linkedChemicalName,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DosingTankRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('diameterMm: $diameterMm, ')
          ..write('heightMm: $heightMm, ')
          ..write('overrideLitresPerMm: $overrideLitresPerMm, ')
          ..write('linkedChemicalName: $linkedChemicalName, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    diameterMm,
    heightMm,
    overrideLitresPerMm,
    linkedChemicalName,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DosingTankRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.diameterMm == this.diameterMm &&
          other.heightMm == this.heightMm &&
          other.overrideLitresPerMm == this.overrideLitresPerMm &&
          other.linkedChemicalName == this.linkedChemicalName &&
          other.payloadJson == this.payloadJson);
}

class DosingTanksCompanion extends UpdateCompanion<DosingTankRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> diameterMm;
  final Value<double> heightMm;
  final Value<double?> overrideLitresPerMm;
  final Value<String> linkedChemicalName;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const DosingTanksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.diameterMm = const Value.absent(),
    this.heightMm = const Value.absent(),
    this.overrideLitresPerMm = const Value.absent(),
    this.linkedChemicalName = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DosingTanksCompanion.insert({
    required String id,
    required String name,
    required double diameterMm,
    required double heightMm,
    this.overrideLitresPerMm = const Value.absent(),
    this.linkedChemicalName = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       diameterMm = Value(diameterMm),
       heightMm = Value(heightMm);
  static Insertable<DosingTankRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? diameterMm,
    Expression<double>? heightMm,
    Expression<double>? overrideLitresPerMm,
    Expression<String>? linkedChemicalName,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (diameterMm != null) 'diameter_mm': diameterMm,
      if (heightMm != null) 'height_mm': heightMm,
      if (overrideLitresPerMm != null)
        'override_litres_per_mm': overrideLitresPerMm,
      if (linkedChemicalName != null)
        'linked_chemical_name': linkedChemicalName,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DosingTanksCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<double>? diameterMm,
    Value<double>? heightMm,
    Value<double?>? overrideLitresPerMm,
    Value<String>? linkedChemicalName,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return DosingTanksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      diameterMm: diameterMm ?? this.diameterMm,
      heightMm: heightMm ?? this.heightMm,
      overrideLitresPerMm: overrideLitresPerMm ?? this.overrideLitresPerMm,
      linkedChemicalName: linkedChemicalName ?? this.linkedChemicalName,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (diameterMm.present) {
      map['diameter_mm'] = Variable<double>(diameterMm.value);
    }
    if (heightMm.present) {
      map['height_mm'] = Variable<double>(heightMm.value);
    }
    if (overrideLitresPerMm.present) {
      map['override_litres_per_mm'] = Variable<double>(
        overrideLitresPerMm.value,
      );
    }
    if (linkedChemicalName.present) {
      map['linked_chemical_name'] = Variable<String>(linkedChemicalName.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DosingTanksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('diameterMm: $diameterMm, ')
          ..write('heightMm: $heightMm, ')
          ..write('overrideLitresPerMm: $overrideLitresPerMm, ')
          ..write('linkedChemicalName: $linkedChemicalName, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InjectionRecordsTable extends InjectionRecords
    with TableInfo<$InjectionRecordsTable, InjectionRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InjectionRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateStrMeta = const VerificationMeta(
    'dateStr',
  );
  @override
  late final GeneratedColumn<String> dateStr = GeneratedColumn<String>(
    'date_str',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chemicalNameMeta = const VerificationMeta(
    'chemicalName',
  );
  @override
  late final GeneratedColumn<String> chemicalName = GeneratedColumn<String>(
    'chemical_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosingLitersPerHourMeta =
      const VerificationMeta('dosingLitersPerHour');
  @override
  late final GeneratedColumn<double> dosingLitersPerHour =
      GeneratedColumn<double>(
        'dosing_liters_per_hour',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dosingMmPerDayMeta = const VerificationMeta(
    'dosingMmPerDay',
  );
  @override
  late final GeneratedColumn<double> dosingMmPerDay = GeneratedColumn<double>(
    'dosing_mm_per_day',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _basisStreamKgHrMeta = const VerificationMeta(
    'basisStreamKgHr',
  );
  @override
  late final GeneratedColumn<double> basisStreamKgHr = GeneratedColumn<double>(
    'basis_stream_kg_hr',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wtPpmMeta = const VerificationMeta('wtPpm');
  @override
  late final GeneratedColumn<double> wtPpm = GeneratedColumn<double>(
    'wt_ppm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateStr,
    chemicalName,
    tankName,
    dosingLitersPerHour,
    dosingMmPerDay,
    basisStreamKgHr,
    wtPpm,
    status,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'injection_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<InjectionRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_str')) {
      context.handle(
        _dateStrMeta,
        dateStr.isAcceptableOrUnknown(data['date_str']!, _dateStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateStrMeta);
    }
    if (data.containsKey('chemical_name')) {
      context.handle(
        _chemicalNameMeta,
        chemicalName.isAcceptableOrUnknown(
          data['chemical_name']!,
          _chemicalNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chemicalNameMeta);
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNameMeta);
    }
    if (data.containsKey('dosing_liters_per_hour')) {
      context.handle(
        _dosingLitersPerHourMeta,
        dosingLitersPerHour.isAcceptableOrUnknown(
          data['dosing_liters_per_hour']!,
          _dosingLitersPerHourMeta,
        ),
      );
    }
    if (data.containsKey('dosing_mm_per_day')) {
      context.handle(
        _dosingMmPerDayMeta,
        dosingMmPerDay.isAcceptableOrUnknown(
          data['dosing_mm_per_day']!,
          _dosingMmPerDayMeta,
        ),
      );
    }
    if (data.containsKey('basis_stream_kg_hr')) {
      context.handle(
        _basisStreamKgHrMeta,
        basisStreamKgHr.isAcceptableOrUnknown(
          data['basis_stream_kg_hr']!,
          _basisStreamKgHrMeta,
        ),
      );
    }
    if (data.containsKey('wt_ppm')) {
      context.handle(
        _wtPpmMeta,
        wtPpm.isAcceptableOrUnknown(data['wt_ppm']!, _wtPpmMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InjectionRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InjectionRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_str'],
      )!,
      chemicalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chemical_name'],
      )!,
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      dosingLitersPerHour: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dosing_liters_per_hour'],
      ),
      dosingMmPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dosing_mm_per_day'],
      ),
      basisStreamKgHr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}basis_stream_kg_hr'],
      ),
      wtPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wt_ppm'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $InjectionRecordsTable createAlias(String alias) {
    return $InjectionRecordsTable(attachedDatabase, alias);
  }
}

class InjectionRecordRow extends DataClass
    implements Insertable<InjectionRecordRow> {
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
  final DateTime updatedAt;
  const InjectionRecordRow({
    required this.id,
    required this.dateStr,
    required this.chemicalName,
    required this.tankName,
    this.dosingLitersPerHour,
    this.dosingMmPerDay,
    this.basisStreamKgHr,
    this.wtPpm,
    required this.status,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_str'] = Variable<String>(dateStr);
    map['chemical_name'] = Variable<String>(chemicalName);
    map['tank_name'] = Variable<String>(tankName);
    if (!nullToAbsent || dosingLitersPerHour != null) {
      map['dosing_liters_per_hour'] = Variable<double>(dosingLitersPerHour);
    }
    if (!nullToAbsent || dosingMmPerDay != null) {
      map['dosing_mm_per_day'] = Variable<double>(dosingMmPerDay);
    }
    if (!nullToAbsent || basisStreamKgHr != null) {
      map['basis_stream_kg_hr'] = Variable<double>(basisStreamKgHr);
    }
    if (!nullToAbsent || wtPpm != null) {
      map['wt_ppm'] = Variable<double>(wtPpm);
    }
    map['status'] = Variable<String>(status);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InjectionRecordsCompanion toCompanion(bool nullToAbsent) {
    return InjectionRecordsCompanion(
      id: Value(id),
      dateStr: Value(dateStr),
      chemicalName: Value(chemicalName),
      tankName: Value(tankName),
      dosingLitersPerHour: dosingLitersPerHour == null && nullToAbsent
          ? const Value.absent()
          : Value(dosingLitersPerHour),
      dosingMmPerDay: dosingMmPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(dosingMmPerDay),
      basisStreamKgHr: basisStreamKgHr == null && nullToAbsent
          ? const Value.absent()
          : Value(basisStreamKgHr),
      wtPpm: wtPpm == null && nullToAbsent
          ? const Value.absent()
          : Value(wtPpm),
      status: Value(status),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory InjectionRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InjectionRecordRow(
      id: serializer.fromJson<String>(json['id']),
      dateStr: serializer.fromJson<String>(json['dateStr']),
      chemicalName: serializer.fromJson<String>(json['chemicalName']),
      tankName: serializer.fromJson<String>(json['tankName']),
      dosingLitersPerHour: serializer.fromJson<double?>(
        json['dosingLitersPerHour'],
      ),
      dosingMmPerDay: serializer.fromJson<double?>(json['dosingMmPerDay']),
      basisStreamKgHr: serializer.fromJson<double?>(json['basisStreamKgHr']),
      wtPpm: serializer.fromJson<double?>(json['wtPpm']),
      status: serializer.fromJson<String>(json['status']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateStr': serializer.toJson<String>(dateStr),
      'chemicalName': serializer.toJson<String>(chemicalName),
      'tankName': serializer.toJson<String>(tankName),
      'dosingLitersPerHour': serializer.toJson<double?>(dosingLitersPerHour),
      'dosingMmPerDay': serializer.toJson<double?>(dosingMmPerDay),
      'basisStreamKgHr': serializer.toJson<double?>(basisStreamKgHr),
      'wtPpm': serializer.toJson<double?>(wtPpm),
      'status': serializer.toJson<String>(status),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  InjectionRecordRow copyWith({
    String? id,
    String? dateStr,
    String? chemicalName,
    String? tankName,
    Value<double?> dosingLitersPerHour = const Value.absent(),
    Value<double?> dosingMmPerDay = const Value.absent(),
    Value<double?> basisStreamKgHr = const Value.absent(),
    Value<double?> wtPpm = const Value.absent(),
    String? status,
    String? payloadJson,
    DateTime? updatedAt,
  }) => InjectionRecordRow(
    id: id ?? this.id,
    dateStr: dateStr ?? this.dateStr,
    chemicalName: chemicalName ?? this.chemicalName,
    tankName: tankName ?? this.tankName,
    dosingLitersPerHour: dosingLitersPerHour.present
        ? dosingLitersPerHour.value
        : this.dosingLitersPerHour,
    dosingMmPerDay: dosingMmPerDay.present
        ? dosingMmPerDay.value
        : this.dosingMmPerDay,
    basisStreamKgHr: basisStreamKgHr.present
        ? basisStreamKgHr.value
        : this.basisStreamKgHr,
    wtPpm: wtPpm.present ? wtPpm.value : this.wtPpm,
    status: status ?? this.status,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InjectionRecordRow copyWithCompanion(InjectionRecordsCompanion data) {
    return InjectionRecordRow(
      id: data.id.present ? data.id.value : this.id,
      dateStr: data.dateStr.present ? data.dateStr.value : this.dateStr,
      chemicalName: data.chemicalName.present
          ? data.chemicalName.value
          : this.chemicalName,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      dosingLitersPerHour: data.dosingLitersPerHour.present
          ? data.dosingLitersPerHour.value
          : this.dosingLitersPerHour,
      dosingMmPerDay: data.dosingMmPerDay.present
          ? data.dosingMmPerDay.value
          : this.dosingMmPerDay,
      basisStreamKgHr: data.basisStreamKgHr.present
          ? data.basisStreamKgHr.value
          : this.basisStreamKgHr,
      wtPpm: data.wtPpm.present ? data.wtPpm.value : this.wtPpm,
      status: data.status.present ? data.status.value : this.status,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InjectionRecordRow(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('chemicalName: $chemicalName, ')
          ..write('tankName: $tankName, ')
          ..write('dosingLitersPerHour: $dosingLitersPerHour, ')
          ..write('dosingMmPerDay: $dosingMmPerDay, ')
          ..write('basisStreamKgHr: $basisStreamKgHr, ')
          ..write('wtPpm: $wtPpm, ')
          ..write('status: $status, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateStr,
    chemicalName,
    tankName,
    dosingLitersPerHour,
    dosingMmPerDay,
    basisStreamKgHr,
    wtPpm,
    status,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InjectionRecordRow &&
          other.id == this.id &&
          other.dateStr == this.dateStr &&
          other.chemicalName == this.chemicalName &&
          other.tankName == this.tankName &&
          other.dosingLitersPerHour == this.dosingLitersPerHour &&
          other.dosingMmPerDay == this.dosingMmPerDay &&
          other.basisStreamKgHr == this.basisStreamKgHr &&
          other.wtPpm == this.wtPpm &&
          other.status == this.status &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class InjectionRecordsCompanion extends UpdateCompanion<InjectionRecordRow> {
  final Value<String> id;
  final Value<String> dateStr;
  final Value<String> chemicalName;
  final Value<String> tankName;
  final Value<double?> dosingLitersPerHour;
  final Value<double?> dosingMmPerDay;
  final Value<double?> basisStreamKgHr;
  final Value<double?> wtPpm;
  final Value<String> status;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const InjectionRecordsCompanion({
    this.id = const Value.absent(),
    this.dateStr = const Value.absent(),
    this.chemicalName = const Value.absent(),
    this.tankName = const Value.absent(),
    this.dosingLitersPerHour = const Value.absent(),
    this.dosingMmPerDay = const Value.absent(),
    this.basisStreamKgHr = const Value.absent(),
    this.wtPpm = const Value.absent(),
    this.status = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InjectionRecordsCompanion.insert({
    required String id,
    required String dateStr,
    required String chemicalName,
    required String tankName,
    this.dosingLitersPerHour = const Value.absent(),
    this.dosingMmPerDay = const Value.absent(),
    this.basisStreamKgHr = const Value.absent(),
    this.wtPpm = const Value.absent(),
    this.status = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateStr = Value(dateStr),
       chemicalName = Value(chemicalName),
       tankName = Value(tankName),
       payloadJson = Value(payloadJson);
  static Insertable<InjectionRecordRow> custom({
    Expression<String>? id,
    Expression<String>? dateStr,
    Expression<String>? chemicalName,
    Expression<String>? tankName,
    Expression<double>? dosingLitersPerHour,
    Expression<double>? dosingMmPerDay,
    Expression<double>? basisStreamKgHr,
    Expression<double>? wtPpm,
    Expression<String>? status,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateStr != null) 'date_str': dateStr,
      if (chemicalName != null) 'chemical_name': chemicalName,
      if (tankName != null) 'tank_name': tankName,
      if (dosingLitersPerHour != null)
        'dosing_liters_per_hour': dosingLitersPerHour,
      if (dosingMmPerDay != null) 'dosing_mm_per_day': dosingMmPerDay,
      if (basisStreamKgHr != null) 'basis_stream_kg_hr': basisStreamKgHr,
      if (wtPpm != null) 'wt_ppm': wtPpm,
      if (status != null) 'status': status,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InjectionRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? dateStr,
    Value<String>? chemicalName,
    Value<String>? tankName,
    Value<double?>? dosingLitersPerHour,
    Value<double?>? dosingMmPerDay,
    Value<double?>? basisStreamKgHr,
    Value<double?>? wtPpm,
    Value<String>? status,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return InjectionRecordsCompanion(
      id: id ?? this.id,
      dateStr: dateStr ?? this.dateStr,
      chemicalName: chemicalName ?? this.chemicalName,
      tankName: tankName ?? this.tankName,
      dosingLitersPerHour: dosingLitersPerHour ?? this.dosingLitersPerHour,
      dosingMmPerDay: dosingMmPerDay ?? this.dosingMmPerDay,
      basisStreamKgHr: basisStreamKgHr ?? this.basisStreamKgHr,
      wtPpm: wtPpm ?? this.wtPpm,
      status: status ?? this.status,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateStr.present) {
      map['date_str'] = Variable<String>(dateStr.value);
    }
    if (chemicalName.present) {
      map['chemical_name'] = Variable<String>(chemicalName.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (dosingLitersPerHour.present) {
      map['dosing_liters_per_hour'] = Variable<double>(
        dosingLitersPerHour.value,
      );
    }
    if (dosingMmPerDay.present) {
      map['dosing_mm_per_day'] = Variable<double>(dosingMmPerDay.value);
    }
    if (basisStreamKgHr.present) {
      map['basis_stream_kg_hr'] = Variable<double>(basisStreamKgHr.value);
    }
    if (wtPpm.present) {
      map['wt_ppm'] = Variable<double>(wtPpm.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InjectionRecordsCompanion(')
          ..write('id: $id, ')
          ..write('dateStr: $dateStr, ')
          ..write('chemicalName: $chemicalName, ')
          ..write('tankName: $tankName, ')
          ..write('dosingLitersPerHour: $dosingLitersPerHour, ')
          ..write('dosingMmPerDay: $dosingMmPerDay, ')
          ..write('basisStreamKgHr: $basisStreamKgHr, ')
          ..write('wtPpm: $wtPpm, ')
          ..write('status: $status, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SolutionPresetsTable extends SolutionPresets
    with TableInfo<$SolutionPresetsTable, SolutionPresetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolutionPresetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _neatChemicalNameMeta = const VerificationMeta(
    'neatChemicalName',
  );
  @override
  late final GeneratedColumn<String> neatChemicalName = GeneratedColumn<String>(
    'neat_chemical_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _neatDensityKgLMeta = const VerificationMeta(
    'neatDensityKgL',
  );
  @override
  late final GeneratedColumn<double> neatDensityKgL = GeneratedColumn<double>(
    'neat_density_kg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _solventNameMeta = const VerificationMeta(
    'solventName',
  );
  @override
  late final GeneratedColumn<String> solventName = GeneratedColumn<String>(
    'solvent_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strengthPercentMeta = const VerificationMeta(
    'strengthPercent',
  );
  @override
  late final GeneratedColumn<double> strengthPercent = GeneratedColumn<double>(
    'strength_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _basisMeta = const VerificationMeta('basis');
  @override
  late final GeneratedColumn<String> basis = GeneratedColumn<String>(
    'basis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('VOLUME'),
  );
  static const VerificationMeta _defaultTankNameMeta = const VerificationMeta(
    'defaultTankName',
  );
  @override
  late final GeneratedColumn<String> defaultTankName = GeneratedColumn<String>(
    'default_tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _drumSizeKgMeta = const VerificationMeta(
    'drumSizeKg',
  );
  @override
  late final GeneratedColumn<double> drumSizeKg = GeneratedColumn<double>(
    'drum_size_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(200),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    neatChemicalName,
    neatDensityKgL,
    solventName,
    strengthPercent,
    basis,
    defaultTankName,
    drumSizeKg,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solution_presets';
  @override
  VerificationContext validateIntegrity(
    Insertable<SolutionPresetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('neat_chemical_name')) {
      context.handle(
        _neatChemicalNameMeta,
        neatChemicalName.isAcceptableOrUnknown(
          data['neat_chemical_name']!,
          _neatChemicalNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_neatChemicalNameMeta);
    }
    if (data.containsKey('neat_density_kg_l')) {
      context.handle(
        _neatDensityKgLMeta,
        neatDensityKgL.isAcceptableOrUnknown(
          data['neat_density_kg_l']!,
          _neatDensityKgLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_neatDensityKgLMeta);
    }
    if (data.containsKey('solvent_name')) {
      context.handle(
        _solventNameMeta,
        solventName.isAcceptableOrUnknown(
          data['solvent_name']!,
          _solventNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_solventNameMeta);
    }
    if (data.containsKey('strength_percent')) {
      context.handle(
        _strengthPercentMeta,
        strengthPercent.isAcceptableOrUnknown(
          data['strength_percent']!,
          _strengthPercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_strengthPercentMeta);
    }
    if (data.containsKey('basis')) {
      context.handle(
        _basisMeta,
        basis.isAcceptableOrUnknown(data['basis']!, _basisMeta),
      );
    }
    if (data.containsKey('default_tank_name')) {
      context.handle(
        _defaultTankNameMeta,
        defaultTankName.isAcceptableOrUnknown(
          data['default_tank_name']!,
          _defaultTankNameMeta,
        ),
      );
    }
    if (data.containsKey('drum_size_kg')) {
      context.handle(
        _drumSizeKgMeta,
        drumSizeKg.isAcceptableOrUnknown(
          data['drum_size_kg']!,
          _drumSizeKgMeta,
        ),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SolutionPresetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SolutionPresetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      neatChemicalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}neat_chemical_name'],
      )!,
      neatDensityKgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}neat_density_kg_l'],
      )!,
      solventName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}solvent_name'],
      )!,
      strengthPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strength_percent'],
      )!,
      basis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis'],
      )!,
      defaultTankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_tank_name'],
      )!,
      drumSizeKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}drum_size_kg'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $SolutionPresetsTable createAlias(String alias) {
    return $SolutionPresetsTable(attachedDatabase, alias);
  }
}

class SolutionPresetRow extends DataClass
    implements Insertable<SolutionPresetRow> {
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
  const SolutionPresetRow({
    required this.id,
    required this.name,
    required this.neatChemicalName,
    required this.neatDensityKgL,
    required this.solventName,
    required this.strengthPercent,
    required this.basis,
    required this.defaultTankName,
    required this.drumSizeKg,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['neat_chemical_name'] = Variable<String>(neatChemicalName);
    map['neat_density_kg_l'] = Variable<double>(neatDensityKgL);
    map['solvent_name'] = Variable<String>(solventName);
    map['strength_percent'] = Variable<double>(strengthPercent);
    map['basis'] = Variable<String>(basis);
    map['default_tank_name'] = Variable<String>(defaultTankName);
    map['drum_size_kg'] = Variable<double>(drumSizeKg);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  SolutionPresetsCompanion toCompanion(bool nullToAbsent) {
    return SolutionPresetsCompanion(
      id: Value(id),
      name: Value(name),
      neatChemicalName: Value(neatChemicalName),
      neatDensityKgL: Value(neatDensityKgL),
      solventName: Value(solventName),
      strengthPercent: Value(strengthPercent),
      basis: Value(basis),
      defaultTankName: Value(defaultTankName),
      drumSizeKg: Value(drumSizeKg),
      payloadJson: Value(payloadJson),
    );
  }

  factory SolutionPresetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SolutionPresetRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      neatChemicalName: serializer.fromJson<String>(json['neatChemicalName']),
      neatDensityKgL: serializer.fromJson<double>(json['neatDensityKgL']),
      solventName: serializer.fromJson<String>(json['solventName']),
      strengthPercent: serializer.fromJson<double>(json['strengthPercent']),
      basis: serializer.fromJson<String>(json['basis']),
      defaultTankName: serializer.fromJson<String>(json['defaultTankName']),
      drumSizeKg: serializer.fromJson<double>(json['drumSizeKg']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'neatChemicalName': serializer.toJson<String>(neatChemicalName),
      'neatDensityKgL': serializer.toJson<double>(neatDensityKgL),
      'solventName': serializer.toJson<String>(solventName),
      'strengthPercent': serializer.toJson<double>(strengthPercent),
      'basis': serializer.toJson<String>(basis),
      'defaultTankName': serializer.toJson<String>(defaultTankName),
      'drumSizeKg': serializer.toJson<double>(drumSizeKg),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  SolutionPresetRow copyWith({
    String? id,
    String? name,
    String? neatChemicalName,
    double? neatDensityKgL,
    String? solventName,
    double? strengthPercent,
    String? basis,
    String? defaultTankName,
    double? drumSizeKg,
    String? payloadJson,
  }) => SolutionPresetRow(
    id: id ?? this.id,
    name: name ?? this.name,
    neatChemicalName: neatChemicalName ?? this.neatChemicalName,
    neatDensityKgL: neatDensityKgL ?? this.neatDensityKgL,
    solventName: solventName ?? this.solventName,
    strengthPercent: strengthPercent ?? this.strengthPercent,
    basis: basis ?? this.basis,
    defaultTankName: defaultTankName ?? this.defaultTankName,
    drumSizeKg: drumSizeKg ?? this.drumSizeKg,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  SolutionPresetRow copyWithCompanion(SolutionPresetsCompanion data) {
    return SolutionPresetRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      neatChemicalName: data.neatChemicalName.present
          ? data.neatChemicalName.value
          : this.neatChemicalName,
      neatDensityKgL: data.neatDensityKgL.present
          ? data.neatDensityKgL.value
          : this.neatDensityKgL,
      solventName: data.solventName.present
          ? data.solventName.value
          : this.solventName,
      strengthPercent: data.strengthPercent.present
          ? data.strengthPercent.value
          : this.strengthPercent,
      basis: data.basis.present ? data.basis.value : this.basis,
      defaultTankName: data.defaultTankName.present
          ? data.defaultTankName.value
          : this.defaultTankName,
      drumSizeKg: data.drumSizeKg.present
          ? data.drumSizeKg.value
          : this.drumSizeKg,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SolutionPresetRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('neatChemicalName: $neatChemicalName, ')
          ..write('neatDensityKgL: $neatDensityKgL, ')
          ..write('solventName: $solventName, ')
          ..write('strengthPercent: $strengthPercent, ')
          ..write('basis: $basis, ')
          ..write('defaultTankName: $defaultTankName, ')
          ..write('drumSizeKg: $drumSizeKg, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    neatChemicalName,
    neatDensityKgL,
    solventName,
    strengthPercent,
    basis,
    defaultTankName,
    drumSizeKg,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SolutionPresetRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.neatChemicalName == this.neatChemicalName &&
          other.neatDensityKgL == this.neatDensityKgL &&
          other.solventName == this.solventName &&
          other.strengthPercent == this.strengthPercent &&
          other.basis == this.basis &&
          other.defaultTankName == this.defaultTankName &&
          other.drumSizeKg == this.drumSizeKg &&
          other.payloadJson == this.payloadJson);
}

class SolutionPresetsCompanion extends UpdateCompanion<SolutionPresetRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> neatChemicalName;
  final Value<double> neatDensityKgL;
  final Value<String> solventName;
  final Value<double> strengthPercent;
  final Value<String> basis;
  final Value<String> defaultTankName;
  final Value<double> drumSizeKg;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const SolutionPresetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.neatChemicalName = const Value.absent(),
    this.neatDensityKgL = const Value.absent(),
    this.solventName = const Value.absent(),
    this.strengthPercent = const Value.absent(),
    this.basis = const Value.absent(),
    this.defaultTankName = const Value.absent(),
    this.drumSizeKg = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SolutionPresetsCompanion.insert({
    required String id,
    required String name,
    required String neatChemicalName,
    required double neatDensityKgL,
    required String solventName,
    required double strengthPercent,
    this.basis = const Value.absent(),
    this.defaultTankName = const Value.absent(),
    this.drumSizeKg = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       neatChemicalName = Value(neatChemicalName),
       neatDensityKgL = Value(neatDensityKgL),
       solventName = Value(solventName),
       strengthPercent = Value(strengthPercent);
  static Insertable<SolutionPresetRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? neatChemicalName,
    Expression<double>? neatDensityKgL,
    Expression<String>? solventName,
    Expression<double>? strengthPercent,
    Expression<String>? basis,
    Expression<String>? defaultTankName,
    Expression<double>? drumSizeKg,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (neatChemicalName != null) 'neat_chemical_name': neatChemicalName,
      if (neatDensityKgL != null) 'neat_density_kg_l': neatDensityKgL,
      if (solventName != null) 'solvent_name': solventName,
      if (strengthPercent != null) 'strength_percent': strengthPercent,
      if (basis != null) 'basis': basis,
      if (defaultTankName != null) 'default_tank_name': defaultTankName,
      if (drumSizeKg != null) 'drum_size_kg': drumSizeKg,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SolutionPresetsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? neatChemicalName,
    Value<double>? neatDensityKgL,
    Value<String>? solventName,
    Value<double>? strengthPercent,
    Value<String>? basis,
    Value<String>? defaultTankName,
    Value<double>? drumSizeKg,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return SolutionPresetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      neatChemicalName: neatChemicalName ?? this.neatChemicalName,
      neatDensityKgL: neatDensityKgL ?? this.neatDensityKgL,
      solventName: solventName ?? this.solventName,
      strengthPercent: strengthPercent ?? this.strengthPercent,
      basis: basis ?? this.basis,
      defaultTankName: defaultTankName ?? this.defaultTankName,
      drumSizeKg: drumSizeKg ?? this.drumSizeKg,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (neatChemicalName.present) {
      map['neat_chemical_name'] = Variable<String>(neatChemicalName.value);
    }
    if (neatDensityKgL.present) {
      map['neat_density_kg_l'] = Variable<double>(neatDensityKgL.value);
    }
    if (solventName.present) {
      map['solvent_name'] = Variable<String>(solventName.value);
    }
    if (strengthPercent.present) {
      map['strength_percent'] = Variable<double>(strengthPercent.value);
    }
    if (basis.present) {
      map['basis'] = Variable<String>(basis.value);
    }
    if (defaultTankName.present) {
      map['default_tank_name'] = Variable<String>(defaultTankName.value);
    }
    if (drumSizeKg.present) {
      map['drum_size_kg'] = Variable<double>(drumSizeKg.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolutionPresetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('neatChemicalName: $neatChemicalName, ')
          ..write('neatDensityKgL: $neatDensityKgL, ')
          ..write('solventName: $solventName, ')
          ..write('strengthPercent: $strengthPercent, ')
          ..write('basis: $basis, ')
          ..write('defaultTankName: $defaultTankName, ')
          ..write('drumSizeKg: $drumSizeKg, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SolutionBatchesTable extends SolutionBatches
    with TableInfo<$SolutionBatchesTable, SolutionBatchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolutionBatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateTimeStrMeta = const VerificationMeta(
    'dateTimeStr',
  );
  @override
  late final GeneratedColumn<String> dateTimeStr = GeneratedColumn<String>(
    'date_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _presetNameMeta = const VerificationMeta(
    'presetName',
  );
  @override
  late final GeneratedColumn<String> presetName = GeneratedColumn<String>(
    'preset_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedStrengthPercentMeta =
      const VerificationMeta('plannedStrengthPercent');
  @override
  late final GeneratedColumn<double> plannedStrengthPercent =
      GeneratedColumn<double>(
        'planned_strength_percent',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _actualStrengthPercentMeta =
      const VerificationMeta('actualStrengthPercent');
  @override
  late final GeneratedColumn<double> actualStrengthPercent =
      GeneratedColumn<double>(
        'actual_strength_percent',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _neatVolumeLitersMeta = const VerificationMeta(
    'neatVolumeLiters',
  );
  @override
  late final GeneratedColumn<double> neatVolumeLiters = GeneratedColumn<double>(
    'neat_volume_liters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _solventVolumeLitersMeta =
      const VerificationMeta('solventVolumeLiters');
  @override
  late final GeneratedColumn<double> solventVolumeLiters =
      GeneratedColumn<double>(
        'solvent_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _totalVolumeLitersMeta = const VerificationMeta(
    'totalVolumeLiters',
  );
  @override
  late final GeneratedColumn<double> totalVolumeLiters =
      GeneratedColumn<double>(
        'total_volume_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateTimeStr,
    presetName,
    plannedStrengthPercent,
    actualStrengthPercent,
    neatVolumeLiters,
    solventVolumeLiters,
    totalVolumeLiters,
    tankName,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solution_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<SolutionBatchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_time')) {
      context.handle(
        _dateTimeStrMeta,
        dateTimeStr.isAcceptableOrUnknown(data['date_time']!, _dateTimeStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateTimeStrMeta);
    }
    if (data.containsKey('preset_name')) {
      context.handle(
        _presetNameMeta,
        presetName.isAcceptableOrUnknown(data['preset_name']!, _presetNameMeta),
      );
    } else if (isInserting) {
      context.missing(_presetNameMeta);
    }
    if (data.containsKey('planned_strength_percent')) {
      context.handle(
        _plannedStrengthPercentMeta,
        plannedStrengthPercent.isAcceptableOrUnknown(
          data['planned_strength_percent']!,
          _plannedStrengthPercentMeta,
        ),
      );
    }
    if (data.containsKey('actual_strength_percent')) {
      context.handle(
        _actualStrengthPercentMeta,
        actualStrengthPercent.isAcceptableOrUnknown(
          data['actual_strength_percent']!,
          _actualStrengthPercentMeta,
        ),
      );
    }
    if (data.containsKey('neat_volume_liters')) {
      context.handle(
        _neatVolumeLitersMeta,
        neatVolumeLiters.isAcceptableOrUnknown(
          data['neat_volume_liters']!,
          _neatVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('solvent_volume_liters')) {
      context.handle(
        _solventVolumeLitersMeta,
        solventVolumeLiters.isAcceptableOrUnknown(
          data['solvent_volume_liters']!,
          _solventVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('total_volume_liters')) {
      context.handle(
        _totalVolumeLitersMeta,
        totalVolumeLiters.isAcceptableOrUnknown(
          data['total_volume_liters']!,
          _totalVolumeLitersMeta,
        ),
      );
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SolutionBatchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SolutionBatchRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateTimeStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_time'],
      )!,
      presetName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preset_name'],
      )!,
      plannedStrengthPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}planned_strength_percent'],
      ),
      actualStrengthPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_strength_percent'],
      ),
      neatVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}neat_volume_liters'],
      ),
      solventVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}solvent_volume_liters'],
      ),
      totalVolumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_volume_liters'],
      ),
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SolutionBatchesTable createAlias(String alias) {
    return $SolutionBatchesTable(attachedDatabase, alias);
  }
}

class SolutionBatchRow extends DataClass
    implements Insertable<SolutionBatchRow> {
  final String id;
  final String dateTimeStr;
  final String presetName;
  final double? plannedStrengthPercent;
  final double? actualStrengthPercent;
  final double? neatVolumeLiters;
  final double? solventVolumeLiters;
  final double? totalVolumeLiters;
  final String tankName;
  final String payloadJson;
  final DateTime updatedAt;
  const SolutionBatchRow({
    required this.id,
    required this.dateTimeStr,
    required this.presetName,
    this.plannedStrengthPercent,
    this.actualStrengthPercent,
    this.neatVolumeLiters,
    this.solventVolumeLiters,
    this.totalVolumeLiters,
    required this.tankName,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_time'] = Variable<String>(dateTimeStr);
    map['preset_name'] = Variable<String>(presetName);
    if (!nullToAbsent || plannedStrengthPercent != null) {
      map['planned_strength_percent'] = Variable<double>(
        plannedStrengthPercent,
      );
    }
    if (!nullToAbsent || actualStrengthPercent != null) {
      map['actual_strength_percent'] = Variable<double>(actualStrengthPercent);
    }
    if (!nullToAbsent || neatVolumeLiters != null) {
      map['neat_volume_liters'] = Variable<double>(neatVolumeLiters);
    }
    if (!nullToAbsent || solventVolumeLiters != null) {
      map['solvent_volume_liters'] = Variable<double>(solventVolumeLiters);
    }
    if (!nullToAbsent || totalVolumeLiters != null) {
      map['total_volume_liters'] = Variable<double>(totalVolumeLiters);
    }
    map['tank_name'] = Variable<String>(tankName);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SolutionBatchesCompanion toCompanion(bool nullToAbsent) {
    return SolutionBatchesCompanion(
      id: Value(id),
      dateTimeStr: Value(dateTimeStr),
      presetName: Value(presetName),
      plannedStrengthPercent: plannedStrengthPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedStrengthPercent),
      actualStrengthPercent: actualStrengthPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(actualStrengthPercent),
      neatVolumeLiters: neatVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(neatVolumeLiters),
      solventVolumeLiters: solventVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(solventVolumeLiters),
      totalVolumeLiters: totalVolumeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(totalVolumeLiters),
      tankName: Value(tankName),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory SolutionBatchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SolutionBatchRow(
      id: serializer.fromJson<String>(json['id']),
      dateTimeStr: serializer.fromJson<String>(json['dateTimeStr']),
      presetName: serializer.fromJson<String>(json['presetName']),
      plannedStrengthPercent: serializer.fromJson<double?>(
        json['plannedStrengthPercent'],
      ),
      actualStrengthPercent: serializer.fromJson<double?>(
        json['actualStrengthPercent'],
      ),
      neatVolumeLiters: serializer.fromJson<double?>(json['neatVolumeLiters']),
      solventVolumeLiters: serializer.fromJson<double?>(
        json['solventVolumeLiters'],
      ),
      totalVolumeLiters: serializer.fromJson<double?>(
        json['totalVolumeLiters'],
      ),
      tankName: serializer.fromJson<String>(json['tankName']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateTimeStr': serializer.toJson<String>(dateTimeStr),
      'presetName': serializer.toJson<String>(presetName),
      'plannedStrengthPercent': serializer.toJson<double?>(
        plannedStrengthPercent,
      ),
      'actualStrengthPercent': serializer.toJson<double?>(
        actualStrengthPercent,
      ),
      'neatVolumeLiters': serializer.toJson<double?>(neatVolumeLiters),
      'solventVolumeLiters': serializer.toJson<double?>(solventVolumeLiters),
      'totalVolumeLiters': serializer.toJson<double?>(totalVolumeLiters),
      'tankName': serializer.toJson<String>(tankName),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SolutionBatchRow copyWith({
    String? id,
    String? dateTimeStr,
    String? presetName,
    Value<double?> plannedStrengthPercent = const Value.absent(),
    Value<double?> actualStrengthPercent = const Value.absent(),
    Value<double?> neatVolumeLiters = const Value.absent(),
    Value<double?> solventVolumeLiters = const Value.absent(),
    Value<double?> totalVolumeLiters = const Value.absent(),
    String? tankName,
    String? payloadJson,
    DateTime? updatedAt,
  }) => SolutionBatchRow(
    id: id ?? this.id,
    dateTimeStr: dateTimeStr ?? this.dateTimeStr,
    presetName: presetName ?? this.presetName,
    plannedStrengthPercent: plannedStrengthPercent.present
        ? plannedStrengthPercent.value
        : this.plannedStrengthPercent,
    actualStrengthPercent: actualStrengthPercent.present
        ? actualStrengthPercent.value
        : this.actualStrengthPercent,
    neatVolumeLiters: neatVolumeLiters.present
        ? neatVolumeLiters.value
        : this.neatVolumeLiters,
    solventVolumeLiters: solventVolumeLiters.present
        ? solventVolumeLiters.value
        : this.solventVolumeLiters,
    totalVolumeLiters: totalVolumeLiters.present
        ? totalVolumeLiters.value
        : this.totalVolumeLiters,
    tankName: tankName ?? this.tankName,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SolutionBatchRow copyWithCompanion(SolutionBatchesCompanion data) {
    return SolutionBatchRow(
      id: data.id.present ? data.id.value : this.id,
      dateTimeStr: data.dateTimeStr.present
          ? data.dateTimeStr.value
          : this.dateTimeStr,
      presetName: data.presetName.present
          ? data.presetName.value
          : this.presetName,
      plannedStrengthPercent: data.plannedStrengthPercent.present
          ? data.plannedStrengthPercent.value
          : this.plannedStrengthPercent,
      actualStrengthPercent: data.actualStrengthPercent.present
          ? data.actualStrengthPercent.value
          : this.actualStrengthPercent,
      neatVolumeLiters: data.neatVolumeLiters.present
          ? data.neatVolumeLiters.value
          : this.neatVolumeLiters,
      solventVolumeLiters: data.solventVolumeLiters.present
          ? data.solventVolumeLiters.value
          : this.solventVolumeLiters,
      totalVolumeLiters: data.totalVolumeLiters.present
          ? data.totalVolumeLiters.value
          : this.totalVolumeLiters,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SolutionBatchRow(')
          ..write('id: $id, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('presetName: $presetName, ')
          ..write('plannedStrengthPercent: $plannedStrengthPercent, ')
          ..write('actualStrengthPercent: $actualStrengthPercent, ')
          ..write('neatVolumeLiters: $neatVolumeLiters, ')
          ..write('solventVolumeLiters: $solventVolumeLiters, ')
          ..write('totalVolumeLiters: $totalVolumeLiters, ')
          ..write('tankName: $tankName, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateTimeStr,
    presetName,
    plannedStrengthPercent,
    actualStrengthPercent,
    neatVolumeLiters,
    solventVolumeLiters,
    totalVolumeLiters,
    tankName,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SolutionBatchRow &&
          other.id == this.id &&
          other.dateTimeStr == this.dateTimeStr &&
          other.presetName == this.presetName &&
          other.plannedStrengthPercent == this.plannedStrengthPercent &&
          other.actualStrengthPercent == this.actualStrengthPercent &&
          other.neatVolumeLiters == this.neatVolumeLiters &&
          other.solventVolumeLiters == this.solventVolumeLiters &&
          other.totalVolumeLiters == this.totalVolumeLiters &&
          other.tankName == this.tankName &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class SolutionBatchesCompanion extends UpdateCompanion<SolutionBatchRow> {
  final Value<String> id;
  final Value<String> dateTimeStr;
  final Value<String> presetName;
  final Value<double?> plannedStrengthPercent;
  final Value<double?> actualStrengthPercent;
  final Value<double?> neatVolumeLiters;
  final Value<double?> solventVolumeLiters;
  final Value<double?> totalVolumeLiters;
  final Value<String> tankName;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SolutionBatchesCompanion({
    this.id = const Value.absent(),
    this.dateTimeStr = const Value.absent(),
    this.presetName = const Value.absent(),
    this.plannedStrengthPercent = const Value.absent(),
    this.actualStrengthPercent = const Value.absent(),
    this.neatVolumeLiters = const Value.absent(),
    this.solventVolumeLiters = const Value.absent(),
    this.totalVolumeLiters = const Value.absent(),
    this.tankName = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SolutionBatchesCompanion.insert({
    required String id,
    required String dateTimeStr,
    required String presetName,
    this.plannedStrengthPercent = const Value.absent(),
    this.actualStrengthPercent = const Value.absent(),
    this.neatVolumeLiters = const Value.absent(),
    this.solventVolumeLiters = const Value.absent(),
    this.totalVolumeLiters = const Value.absent(),
    this.tankName = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateTimeStr = Value(dateTimeStr),
       presetName = Value(presetName),
       payloadJson = Value(payloadJson);
  static Insertable<SolutionBatchRow> custom({
    Expression<String>? id,
    Expression<String>? dateTimeStr,
    Expression<String>? presetName,
    Expression<double>? plannedStrengthPercent,
    Expression<double>? actualStrengthPercent,
    Expression<double>? neatVolumeLiters,
    Expression<double>? solventVolumeLiters,
    Expression<double>? totalVolumeLiters,
    Expression<String>? tankName,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateTimeStr != null) 'date_time': dateTimeStr,
      if (presetName != null) 'preset_name': presetName,
      if (plannedStrengthPercent != null)
        'planned_strength_percent': plannedStrengthPercent,
      if (actualStrengthPercent != null)
        'actual_strength_percent': actualStrengthPercent,
      if (neatVolumeLiters != null) 'neat_volume_liters': neatVolumeLiters,
      if (solventVolumeLiters != null)
        'solvent_volume_liters': solventVolumeLiters,
      if (totalVolumeLiters != null) 'total_volume_liters': totalVolumeLiters,
      if (tankName != null) 'tank_name': tankName,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SolutionBatchesCompanion copyWith({
    Value<String>? id,
    Value<String>? dateTimeStr,
    Value<String>? presetName,
    Value<double?>? plannedStrengthPercent,
    Value<double?>? actualStrengthPercent,
    Value<double?>? neatVolumeLiters,
    Value<double?>? solventVolumeLiters,
    Value<double?>? totalVolumeLiters,
    Value<String>? tankName,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SolutionBatchesCompanion(
      id: id ?? this.id,
      dateTimeStr: dateTimeStr ?? this.dateTimeStr,
      presetName: presetName ?? this.presetName,
      plannedStrengthPercent:
          plannedStrengthPercent ?? this.plannedStrengthPercent,
      actualStrengthPercent:
          actualStrengthPercent ?? this.actualStrengthPercent,
      neatVolumeLiters: neatVolumeLiters ?? this.neatVolumeLiters,
      solventVolumeLiters: solventVolumeLiters ?? this.solventVolumeLiters,
      totalVolumeLiters: totalVolumeLiters ?? this.totalVolumeLiters,
      tankName: tankName ?? this.tankName,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateTimeStr.present) {
      map['date_time'] = Variable<String>(dateTimeStr.value);
    }
    if (presetName.present) {
      map['preset_name'] = Variable<String>(presetName.value);
    }
    if (plannedStrengthPercent.present) {
      map['planned_strength_percent'] = Variable<double>(
        plannedStrengthPercent.value,
      );
    }
    if (actualStrengthPercent.present) {
      map['actual_strength_percent'] = Variable<double>(
        actualStrengthPercent.value,
      );
    }
    if (neatVolumeLiters.present) {
      map['neat_volume_liters'] = Variable<double>(neatVolumeLiters.value);
    }
    if (solventVolumeLiters.present) {
      map['solvent_volume_liters'] = Variable<double>(
        solventVolumeLiters.value,
      );
    }
    if (totalVolumeLiters.present) {
      map['total_volume_liters'] = Variable<double>(totalVolumeLiters.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolutionBatchesCompanion(')
          ..write('id: $id, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('presetName: $presetName, ')
          ..write('plannedStrengthPercent: $plannedStrengthPercent, ')
          ..write('actualStrengthPercent: $actualStrengthPercent, ')
          ..write('neatVolumeLiters: $neatVolumeLiters, ')
          ..write('solventVolumeLiters: $solventVolumeLiters, ')
          ..write('totalVolumeLiters: $totalVolumeLiters, ')
          ..write('tankName: $tankName, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CruBedsTable extends CruBeds with TableInfo<$CruBedsTable, CruBedRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CruBedsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catalystWeightTonnesMeta =
      const VerificationMeta('catalystWeightTonnes');
  @override
  late final GeneratedColumn<double> catalystWeightTonnes =
      GeneratedColumn<double>(
        'catalyst_weight_tonnes',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _inletTempCMeta = const VerificationMeta(
    'inletTempC',
  );
  @override
  late final GeneratedColumn<double> inletTempC = GeneratedColumn<double>(
    'inlet_temp_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(490),
  );
  static const VerificationMeta _outletTempCMeta = const VerificationMeta(
    'outletTempC',
  );
  @override
  late final GeneratedColumn<double> outletTempC = GeneratedColumn<double>(
    'outlet_temp_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(430),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    catalystWeightTonnes,
    inletTempC,
    outletTempC,
    sortOrder,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cru_beds';
  @override
  VerificationContext validateIntegrity(
    Insertable<CruBedRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('catalyst_weight_tonnes')) {
      context.handle(
        _catalystWeightTonnesMeta,
        catalystWeightTonnes.isAcceptableOrUnknown(
          data['catalyst_weight_tonnes']!,
          _catalystWeightTonnesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_catalystWeightTonnesMeta);
    }
    if (data.containsKey('inlet_temp_c')) {
      context.handle(
        _inletTempCMeta,
        inletTempC.isAcceptableOrUnknown(
          data['inlet_temp_c']!,
          _inletTempCMeta,
        ),
      );
    }
    if (data.containsKey('outlet_temp_c')) {
      context.handle(
        _outletTempCMeta,
        outletTempC.isAcceptableOrUnknown(
          data['outlet_temp_c']!,
          _outletTempCMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CruBedRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CruBedRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      catalystWeightTonnes: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}catalyst_weight_tonnes'],
      )!,
      inletTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}inlet_temp_c'],
      )!,
      outletTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}outlet_temp_c'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $CruBedsTable createAlias(String alias) {
    return $CruBedsTable(attachedDatabase, alias);
  }
}

class CruBedRow extends DataClass implements Insertable<CruBedRow> {
  final String id;
  final String name;
  final double catalystWeightTonnes;
  final double inletTempC;
  final double outletTempC;
  final int sortOrder;
  final String payloadJson;
  const CruBedRow({
    required this.id,
    required this.name,
    required this.catalystWeightTonnes,
    required this.inletTempC,
    required this.outletTempC,
    required this.sortOrder,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['catalyst_weight_tonnes'] = Variable<double>(catalystWeightTonnes);
    map['inlet_temp_c'] = Variable<double>(inletTempC);
    map['outlet_temp_c'] = Variable<double>(outletTempC);
    map['sort_order'] = Variable<int>(sortOrder);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  CruBedsCompanion toCompanion(bool nullToAbsent) {
    return CruBedsCompanion(
      id: Value(id),
      name: Value(name),
      catalystWeightTonnes: Value(catalystWeightTonnes),
      inletTempC: Value(inletTempC),
      outletTempC: Value(outletTempC),
      sortOrder: Value(sortOrder),
      payloadJson: Value(payloadJson),
    );
  }

  factory CruBedRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CruBedRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      catalystWeightTonnes: serializer.fromJson<double>(
        json['catalystWeightTonnes'],
      ),
      inletTempC: serializer.fromJson<double>(json['inletTempC']),
      outletTempC: serializer.fromJson<double>(json['outletTempC']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'catalystWeightTonnes': serializer.toJson<double>(catalystWeightTonnes),
      'inletTempC': serializer.toJson<double>(inletTempC),
      'outletTempC': serializer.toJson<double>(outletTempC),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  CruBedRow copyWith({
    String? id,
    String? name,
    double? catalystWeightTonnes,
    double? inletTempC,
    double? outletTempC,
    int? sortOrder,
    String? payloadJson,
  }) => CruBedRow(
    id: id ?? this.id,
    name: name ?? this.name,
    catalystWeightTonnes: catalystWeightTonnes ?? this.catalystWeightTonnes,
    inletTempC: inletTempC ?? this.inletTempC,
    outletTempC: outletTempC ?? this.outletTempC,
    sortOrder: sortOrder ?? this.sortOrder,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  CruBedRow copyWithCompanion(CruBedsCompanion data) {
    return CruBedRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      catalystWeightTonnes: data.catalystWeightTonnes.present
          ? data.catalystWeightTonnes.value
          : this.catalystWeightTonnes,
      inletTempC: data.inletTempC.present
          ? data.inletTempC.value
          : this.inletTempC,
      outletTempC: data.outletTempC.present
          ? data.outletTempC.value
          : this.outletTempC,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CruBedRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('catalystWeightTonnes: $catalystWeightTonnes, ')
          ..write('inletTempC: $inletTempC, ')
          ..write('outletTempC: $outletTempC, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    catalystWeightTonnes,
    inletTempC,
    outletTempC,
    sortOrder,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CruBedRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.catalystWeightTonnes == this.catalystWeightTonnes &&
          other.inletTempC == this.inletTempC &&
          other.outletTempC == this.outletTempC &&
          other.sortOrder == this.sortOrder &&
          other.payloadJson == this.payloadJson);
}

class CruBedsCompanion extends UpdateCompanion<CruBedRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> catalystWeightTonnes;
  final Value<double> inletTempC;
  final Value<double> outletTempC;
  final Value<int> sortOrder;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const CruBedsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.catalystWeightTonnes = const Value.absent(),
    this.inletTempC = const Value.absent(),
    this.outletTempC = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CruBedsCompanion.insert({
    required String id,
    required String name,
    required double catalystWeightTonnes,
    this.inletTempC = const Value.absent(),
    this.outletTempC = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       catalystWeightTonnes = Value(catalystWeightTonnes);
  static Insertable<CruBedRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? catalystWeightTonnes,
    Expression<double>? inletTempC,
    Expression<double>? outletTempC,
    Expression<int>? sortOrder,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (catalystWeightTonnes != null)
        'catalyst_weight_tonnes': catalystWeightTonnes,
      if (inletTempC != null) 'inlet_temp_c': inletTempC,
      if (outletTempC != null) 'outlet_temp_c': outletTempC,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CruBedsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<double>? catalystWeightTonnes,
    Value<double>? inletTempC,
    Value<double>? outletTempC,
    Value<int>? sortOrder,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return CruBedsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      catalystWeightTonnes: catalystWeightTonnes ?? this.catalystWeightTonnes,
      inletTempC: inletTempC ?? this.inletTempC,
      outletTempC: outletTempC ?? this.outletTempC,
      sortOrder: sortOrder ?? this.sortOrder,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (catalystWeightTonnes.present) {
      map['catalyst_weight_tonnes'] = Variable<double>(
        catalystWeightTonnes.value,
      );
    }
    if (inletTempC.present) {
      map['inlet_temp_c'] = Variable<double>(inletTempC.value);
    }
    if (outletTempC.present) {
      map['outlet_temp_c'] = Variable<double>(outletTempC.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CruBedsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('catalystWeightTonnes: $catalystWeightTonnes, ')
          ..write('inletTempC: $inletTempC, ')
          ..write('outletTempC: $outletTempC, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CruRecordsTable extends CruRecords
    with TableInfo<$CruRecordsTable, CruRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CruRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateTimeStrMeta = const VerificationMeta(
    'dateTimeStr',
  );
  @override
  late final GeneratedColumn<String> dateTimeStr = GeneratedColumn<String>(
    'date_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ronClearMeta = const VerificationMeta(
    'ronClear',
  );
  @override
  late final GeneratedColumn<double> ronClear = GeneratedColumn<double>(
    'ron_clear',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualWaitMeta = const VerificationMeta(
    'actualWait',
  );
  @override
  late final GeneratedColumn<double> actualWait = GeneratedColumn<double>(
    'actual_wait',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _correctedSorWaitMeta = const VerificationMeta(
    'correctedSorWait',
  );
  @override
  late final GeneratedColumn<double> correctedSorWait = GeneratedColumn<double>(
    'corrected_sor_wait',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activityLossMeta = const VerificationMeta(
    'activityLoss',
  );
  @override
  late final GeneratedColumn<double> activityLoss = GeneratedColumn<double>(
    'activity_loss',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateTimeStr,
    ronClear,
    actualWait,
    correctedSorWait,
    activityLoss,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cru_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CruRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_time')) {
      context.handle(
        _dateTimeStrMeta,
        dateTimeStr.isAcceptableOrUnknown(data['date_time']!, _dateTimeStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateTimeStrMeta);
    }
    if (data.containsKey('ron_clear')) {
      context.handle(
        _ronClearMeta,
        ronClear.isAcceptableOrUnknown(data['ron_clear']!, _ronClearMeta),
      );
    }
    if (data.containsKey('actual_wait')) {
      context.handle(
        _actualWaitMeta,
        actualWait.isAcceptableOrUnknown(data['actual_wait']!, _actualWaitMeta),
      );
    }
    if (data.containsKey('corrected_sor_wait')) {
      context.handle(
        _correctedSorWaitMeta,
        correctedSorWait.isAcceptableOrUnknown(
          data['corrected_sor_wait']!,
          _correctedSorWaitMeta,
        ),
      );
    }
    if (data.containsKey('activity_loss')) {
      context.handle(
        _activityLossMeta,
        activityLoss.isAcceptableOrUnknown(
          data['activity_loss']!,
          _activityLossMeta,
        ),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CruRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CruRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateTimeStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_time'],
      )!,
      ronClear: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ron_clear'],
      ),
      actualWait: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_wait'],
      ),
      correctedSorWait: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}corrected_sor_wait'],
      ),
      activityLoss: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}activity_loss'],
      ),
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CruRecordsTable createAlias(String alias) {
    return $CruRecordsTable(attachedDatabase, alias);
  }
}

class CruRecordRow extends DataClass implements Insertable<CruRecordRow> {
  final String id;
  final String dateTimeStr;
  final double? ronClear;
  final double? actualWait;
  final double? correctedSorWait;
  final double? activityLoss;
  final String payloadJson;
  final DateTime updatedAt;
  const CruRecordRow({
    required this.id,
    required this.dateTimeStr,
    this.ronClear,
    this.actualWait,
    this.correctedSorWait,
    this.activityLoss,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_time'] = Variable<String>(dateTimeStr);
    if (!nullToAbsent || ronClear != null) {
      map['ron_clear'] = Variable<double>(ronClear);
    }
    if (!nullToAbsent || actualWait != null) {
      map['actual_wait'] = Variable<double>(actualWait);
    }
    if (!nullToAbsent || correctedSorWait != null) {
      map['corrected_sor_wait'] = Variable<double>(correctedSorWait);
    }
    if (!nullToAbsent || activityLoss != null) {
      map['activity_loss'] = Variable<double>(activityLoss);
    }
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CruRecordsCompanion toCompanion(bool nullToAbsent) {
    return CruRecordsCompanion(
      id: Value(id),
      dateTimeStr: Value(dateTimeStr),
      ronClear: ronClear == null && nullToAbsent
          ? const Value.absent()
          : Value(ronClear),
      actualWait: actualWait == null && nullToAbsent
          ? const Value.absent()
          : Value(actualWait),
      correctedSorWait: correctedSorWait == null && nullToAbsent
          ? const Value.absent()
          : Value(correctedSorWait),
      activityLoss: activityLoss == null && nullToAbsent
          ? const Value.absent()
          : Value(activityLoss),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory CruRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CruRecordRow(
      id: serializer.fromJson<String>(json['id']),
      dateTimeStr: serializer.fromJson<String>(json['dateTimeStr']),
      ronClear: serializer.fromJson<double?>(json['ronClear']),
      actualWait: serializer.fromJson<double?>(json['actualWait']),
      correctedSorWait: serializer.fromJson<double?>(json['correctedSorWait']),
      activityLoss: serializer.fromJson<double?>(json['activityLoss']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateTimeStr': serializer.toJson<String>(dateTimeStr),
      'ronClear': serializer.toJson<double?>(ronClear),
      'actualWait': serializer.toJson<double?>(actualWait),
      'correctedSorWait': serializer.toJson<double?>(correctedSorWait),
      'activityLoss': serializer.toJson<double?>(activityLoss),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CruRecordRow copyWith({
    String? id,
    String? dateTimeStr,
    Value<double?> ronClear = const Value.absent(),
    Value<double?> actualWait = const Value.absent(),
    Value<double?> correctedSorWait = const Value.absent(),
    Value<double?> activityLoss = const Value.absent(),
    String? payloadJson,
    DateTime? updatedAt,
  }) => CruRecordRow(
    id: id ?? this.id,
    dateTimeStr: dateTimeStr ?? this.dateTimeStr,
    ronClear: ronClear.present ? ronClear.value : this.ronClear,
    actualWait: actualWait.present ? actualWait.value : this.actualWait,
    correctedSorWait: correctedSorWait.present
        ? correctedSorWait.value
        : this.correctedSorWait,
    activityLoss: activityLoss.present ? activityLoss.value : this.activityLoss,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CruRecordRow copyWithCompanion(CruRecordsCompanion data) {
    return CruRecordRow(
      id: data.id.present ? data.id.value : this.id,
      dateTimeStr: data.dateTimeStr.present
          ? data.dateTimeStr.value
          : this.dateTimeStr,
      ronClear: data.ronClear.present ? data.ronClear.value : this.ronClear,
      actualWait: data.actualWait.present
          ? data.actualWait.value
          : this.actualWait,
      correctedSorWait: data.correctedSorWait.present
          ? data.correctedSorWait.value
          : this.correctedSorWait,
      activityLoss: data.activityLoss.present
          ? data.activityLoss.value
          : this.activityLoss,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CruRecordRow(')
          ..write('id: $id, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('ronClear: $ronClear, ')
          ..write('actualWait: $actualWait, ')
          ..write('correctedSorWait: $correctedSorWait, ')
          ..write('activityLoss: $activityLoss, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateTimeStr,
    ronClear,
    actualWait,
    correctedSorWait,
    activityLoss,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CruRecordRow &&
          other.id == this.id &&
          other.dateTimeStr == this.dateTimeStr &&
          other.ronClear == this.ronClear &&
          other.actualWait == this.actualWait &&
          other.correctedSorWait == this.correctedSorWait &&
          other.activityLoss == this.activityLoss &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class CruRecordsCompanion extends UpdateCompanion<CruRecordRow> {
  final Value<String> id;
  final Value<String> dateTimeStr;
  final Value<double?> ronClear;
  final Value<double?> actualWait;
  final Value<double?> correctedSorWait;
  final Value<double?> activityLoss;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CruRecordsCompanion({
    this.id = const Value.absent(),
    this.dateTimeStr = const Value.absent(),
    this.ronClear = const Value.absent(),
    this.actualWait = const Value.absent(),
    this.correctedSorWait = const Value.absent(),
    this.activityLoss = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CruRecordsCompanion.insert({
    required String id,
    required String dateTimeStr,
    this.ronClear = const Value.absent(),
    this.actualWait = const Value.absent(),
    this.correctedSorWait = const Value.absent(),
    this.activityLoss = const Value.absent(),
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateTimeStr = Value(dateTimeStr),
       payloadJson = Value(payloadJson);
  static Insertable<CruRecordRow> custom({
    Expression<String>? id,
    Expression<String>? dateTimeStr,
    Expression<double>? ronClear,
    Expression<double>? actualWait,
    Expression<double>? correctedSorWait,
    Expression<double>? activityLoss,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateTimeStr != null) 'date_time': dateTimeStr,
      if (ronClear != null) 'ron_clear': ronClear,
      if (actualWait != null) 'actual_wait': actualWait,
      if (correctedSorWait != null) 'corrected_sor_wait': correctedSorWait,
      if (activityLoss != null) 'activity_loss': activityLoss,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CruRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? dateTimeStr,
    Value<double?>? ronClear,
    Value<double?>? actualWait,
    Value<double?>? correctedSorWait,
    Value<double?>? activityLoss,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CruRecordsCompanion(
      id: id ?? this.id,
      dateTimeStr: dateTimeStr ?? this.dateTimeStr,
      ronClear: ronClear ?? this.ronClear,
      actualWait: actualWait ?? this.actualWait,
      correctedSorWait: correctedSorWait ?? this.correctedSorWait,
      activityLoss: activityLoss ?? this.activityLoss,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateTimeStr.present) {
      map['date_time'] = Variable<String>(dateTimeStr.value);
    }
    if (ronClear.present) {
      map['ron_clear'] = Variable<double>(ronClear.value);
    }
    if (actualWait.present) {
      map['actual_wait'] = Variable<double>(actualWait.value);
    }
    if (correctedSorWait.present) {
      map['corrected_sor_wait'] = Variable<double>(correctedSorWait.value);
    }
    if (activityLoss.present) {
      map['activity_loss'] = Variable<double>(activityLoss.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CruRecordsCompanion(')
          ..write('id: $id, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('ronClear: $ronClear, ')
          ..write('actualWait: $actualWait, ')
          ..write('correctedSorWait: $correctedSorWait, ')
          ..write('activityLoss: $activityLoss, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $N2ReadingsTable extends N2Readings
    with TableInfo<$N2ReadingsTable, N2ReadingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $N2ReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMmMeta = const VerificationMeta(
    'heightMm',
  );
  @override
  late final GeneratedColumn<double> heightMm = GeneratedColumn<double>(
    'height_mm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateTimeStrMeta = const VerificationMeta(
    'dateTimeStr',
  );
  @override
  late final GeneratedColumn<String> dateTimeStr = GeneratedColumn<String>(
    'date_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tankName,
    heightMm,
    volume,
    dateTimeStr,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'n2_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<N2ReadingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNameMeta);
    }
    if (data.containsKey('height_mm')) {
      context.handle(
        _heightMmMeta,
        heightMm.isAcceptableOrUnknown(data['height_mm']!, _heightMmMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMmMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMeta);
    }
    if (data.containsKey('date_time')) {
      context.handle(
        _dateTimeStrMeta,
        dateTimeStr.isAcceptableOrUnknown(data['date_time']!, _dateTimeStrMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  N2ReadingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return N2ReadingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      heightMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_mm'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      )!,
      dateTimeStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_time'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $N2ReadingsTable createAlias(String alias) {
    return $N2ReadingsTable(attachedDatabase, alias);
  }
}

class N2ReadingRow extends DataClass implements Insertable<N2ReadingRow> {
  final String id;
  final String tankName;
  final double heightMm;
  final double volume;
  final String dateTimeStr;
  final String payloadJson;
  final DateTime updatedAt;
  const N2ReadingRow({
    required this.id,
    required this.tankName,
    required this.heightMm,
    required this.volume,
    required this.dateTimeStr,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_name'] = Variable<String>(tankName);
    map['height_mm'] = Variable<double>(heightMm);
    map['volume'] = Variable<double>(volume);
    map['date_time'] = Variable<String>(dateTimeStr);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  N2ReadingsCompanion toCompanion(bool nullToAbsent) {
    return N2ReadingsCompanion(
      id: Value(id),
      tankName: Value(tankName),
      heightMm: Value(heightMm),
      volume: Value(volume),
      dateTimeStr: Value(dateTimeStr),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory N2ReadingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return N2ReadingRow(
      id: serializer.fromJson<String>(json['id']),
      tankName: serializer.fromJson<String>(json['tankName']),
      heightMm: serializer.fromJson<double>(json['heightMm']),
      volume: serializer.fromJson<double>(json['volume']),
      dateTimeStr: serializer.fromJson<String>(json['dateTimeStr']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankName': serializer.toJson<String>(tankName),
      'heightMm': serializer.toJson<double>(heightMm),
      'volume': serializer.toJson<double>(volume),
      'dateTimeStr': serializer.toJson<String>(dateTimeStr),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  N2ReadingRow copyWith({
    String? id,
    String? tankName,
    double? heightMm,
    double? volume,
    String? dateTimeStr,
    String? payloadJson,
    DateTime? updatedAt,
  }) => N2ReadingRow(
    id: id ?? this.id,
    tankName: tankName ?? this.tankName,
    heightMm: heightMm ?? this.heightMm,
    volume: volume ?? this.volume,
    dateTimeStr: dateTimeStr ?? this.dateTimeStr,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  N2ReadingRow copyWithCompanion(N2ReadingsCompanion data) {
    return N2ReadingRow(
      id: data.id.present ? data.id.value : this.id,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      heightMm: data.heightMm.present ? data.heightMm.value : this.heightMm,
      volume: data.volume.present ? data.volume.value : this.volume,
      dateTimeStr: data.dateTimeStr.present
          ? data.dateTimeStr.value
          : this.dateTimeStr,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('N2ReadingRow(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('heightMm: $heightMm, ')
          ..write('volume: $volume, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tankName,
    heightMm,
    volume,
    dateTimeStr,
    payloadJson,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is N2ReadingRow &&
          other.id == this.id &&
          other.tankName == this.tankName &&
          other.heightMm == this.heightMm &&
          other.volume == this.volume &&
          other.dateTimeStr == this.dateTimeStr &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class N2ReadingsCompanion extends UpdateCompanion<N2ReadingRow> {
  final Value<String> id;
  final Value<String> tankName;
  final Value<double> heightMm;
  final Value<double> volume;
  final Value<String> dateTimeStr;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const N2ReadingsCompanion({
    this.id = const Value.absent(),
    this.tankName = const Value.absent(),
    this.heightMm = const Value.absent(),
    this.volume = const Value.absent(),
    this.dateTimeStr = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  N2ReadingsCompanion.insert({
    required String id,
    required String tankName,
    required double heightMm,
    required double volume,
    this.dateTimeStr = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankName = Value(tankName),
       heightMm = Value(heightMm),
       volume = Value(volume);
  static Insertable<N2ReadingRow> custom({
    Expression<String>? id,
    Expression<String>? tankName,
    Expression<double>? heightMm,
    Expression<double>? volume,
    Expression<String>? dateTimeStr,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankName != null) 'tank_name': tankName,
      if (heightMm != null) 'height_mm': heightMm,
      if (volume != null) 'volume': volume,
      if (dateTimeStr != null) 'date_time': dateTimeStr,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  N2ReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankName,
    Value<double>? heightMm,
    Value<double>? volume,
    Value<String>? dateTimeStr,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return N2ReadingsCompanion(
      id: id ?? this.id,
      tankName: tankName ?? this.tankName,
      heightMm: heightMm ?? this.heightMm,
      volume: volume ?? this.volume,
      dateTimeStr: dateTimeStr ?? this.dateTimeStr,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (heightMm.present) {
      map['height_mm'] = Variable<double>(heightMm.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (dateTimeStr.present) {
      map['date_time'] = Variable<String>(dateTimeStr.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('N2ReadingsCompanion(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('heightMm: $heightMm, ')
          ..write('volume: $volume, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $N2CalibrationRowsTable extends N2CalibrationRows
    with TableInfo<$N2CalibrationRowsTable, N2CalibrationRowData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $N2CalibrationRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMmMeta = const VerificationMeta(
    'heightMm',
  );
  @override
  late final GeneratedColumn<double> heightMm = GeneratedColumn<double>(
    'height_mm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, tankName, heightMm, volume];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'n2_calibration_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<N2CalibrationRowData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNameMeta);
    }
    if (data.containsKey('height_mm')) {
      context.handle(
        _heightMmMeta,
        heightMm.isAcceptableOrUnknown(data['height_mm']!, _heightMmMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMmMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tankName, heightMm},
  ];
  @override
  N2CalibrationRowData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return N2CalibrationRowData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      heightMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_mm'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      )!,
    );
  }

  @override
  $N2CalibrationRowsTable createAlias(String alias) {
    return $N2CalibrationRowsTable(attachedDatabase, alias);
  }
}

class N2CalibrationRowData extends DataClass
    implements Insertable<N2CalibrationRowData> {
  final int id;
  final String tankName;
  final double heightMm;
  final double volume;
  const N2CalibrationRowData({
    required this.id,
    required this.tankName,
    required this.heightMm,
    required this.volume,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tank_name'] = Variable<String>(tankName);
    map['height_mm'] = Variable<double>(heightMm);
    map['volume'] = Variable<double>(volume);
    return map;
  }

  N2CalibrationRowsCompanion toCompanion(bool nullToAbsent) {
    return N2CalibrationRowsCompanion(
      id: Value(id),
      tankName: Value(tankName),
      heightMm: Value(heightMm),
      volume: Value(volume),
    );
  }

  factory N2CalibrationRowData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return N2CalibrationRowData(
      id: serializer.fromJson<int>(json['id']),
      tankName: serializer.fromJson<String>(json['tankName']),
      heightMm: serializer.fromJson<double>(json['heightMm']),
      volume: serializer.fromJson<double>(json['volume']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tankName': serializer.toJson<String>(tankName),
      'heightMm': serializer.toJson<double>(heightMm),
      'volume': serializer.toJson<double>(volume),
    };
  }

  N2CalibrationRowData copyWith({
    int? id,
    String? tankName,
    double? heightMm,
    double? volume,
  }) => N2CalibrationRowData(
    id: id ?? this.id,
    tankName: tankName ?? this.tankName,
    heightMm: heightMm ?? this.heightMm,
    volume: volume ?? this.volume,
  );
  N2CalibrationRowData copyWithCompanion(N2CalibrationRowsCompanion data) {
    return N2CalibrationRowData(
      id: data.id.present ? data.id.value : this.id,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      heightMm: data.heightMm.present ? data.heightMm.value : this.heightMm,
      volume: data.volume.present ? data.volume.value : this.volume,
    );
  }

  @override
  String toString() {
    return (StringBuffer('N2CalibrationRowData(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('heightMm: $heightMm, ')
          ..write('volume: $volume')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tankName, heightMm, volume);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is N2CalibrationRowData &&
          other.id == this.id &&
          other.tankName == this.tankName &&
          other.heightMm == this.heightMm &&
          other.volume == this.volume);
}

class N2CalibrationRowsCompanion extends UpdateCompanion<N2CalibrationRowData> {
  final Value<int> id;
  final Value<String> tankName;
  final Value<double> heightMm;
  final Value<double> volume;
  const N2CalibrationRowsCompanion({
    this.id = const Value.absent(),
    this.tankName = const Value.absent(),
    this.heightMm = const Value.absent(),
    this.volume = const Value.absent(),
  });
  N2CalibrationRowsCompanion.insert({
    this.id = const Value.absent(),
    required String tankName,
    required double heightMm,
    required double volume,
  }) : tankName = Value(tankName),
       heightMm = Value(heightMm),
       volume = Value(volume);
  static Insertable<N2CalibrationRowData> custom({
    Expression<int>? id,
    Expression<String>? tankName,
    Expression<double>? heightMm,
    Expression<double>? volume,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankName != null) 'tank_name': tankName,
      if (heightMm != null) 'height_mm': heightMm,
      if (volume != null) 'volume': volume,
    });
  }

  N2CalibrationRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? tankName,
    Value<double>? heightMm,
    Value<double>? volume,
  }) {
    return N2CalibrationRowsCompanion(
      id: id ?? this.id,
      tankName: tankName ?? this.tankName,
      heightMm: heightMm ?? this.heightMm,
      volume: volume ?? this.volume,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (heightMm.present) {
      map['height_mm'] = Variable<double>(heightMm.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('N2CalibrationRowsCompanion(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('heightMm: $heightMm, ')
          ..write('volume: $volume')
          ..write(')'))
        .toString();
  }
}

class $ReadingLogsTable extends ReadingLogs
    with TableInfo<$ReadingLogsTable, ReadingLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankNameMeta = const VerificationMeta(
    'tankName',
  );
  @override
  late final GeneratedColumn<String> tankName = GeneratedColumn<String>(
    'tank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateTimeStrMeta = const VerificationMeta(
    'dateTimeStr',
  );
  @override
  late final GeneratedColumn<String> dateTimeStr = GeneratedColumn<String>(
    'date_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tankName,
    dateTimeStr,
    payloadJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_name')) {
      context.handle(
        _tankNameMeta,
        tankName.isAcceptableOrUnknown(data['tank_name']!, _tankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNameMeta);
    }
    if (data.containsKey('date_time')) {
      context.handle(
        _dateTimeStrMeta,
        dateTimeStr.isAcceptableOrUnknown(data['date_time']!, _dateTimeStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateTimeStrMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReadingLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_name'],
      )!,
      dateTimeStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_time'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReadingLogsTable createAlias(String alias) {
    return $ReadingLogsTable(attachedDatabase, alias);
  }
}

class ReadingLogRow extends DataClass implements Insertable<ReadingLogRow> {
  final String id;
  final String tankName;
  final String dateTimeStr;
  final String payloadJson;
  final DateTime updatedAt;
  const ReadingLogRow({
    required this.id,
    required this.tankName,
    required this.dateTimeStr,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_name'] = Variable<String>(tankName);
    map['date_time'] = Variable<String>(dateTimeStr);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReadingLogsCompanion toCompanion(bool nullToAbsent) {
    return ReadingLogsCompanion(
      id: Value(id),
      tankName: Value(tankName),
      dateTimeStr: Value(dateTimeStr),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReadingLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingLogRow(
      id: serializer.fromJson<String>(json['id']),
      tankName: serializer.fromJson<String>(json['tankName']),
      dateTimeStr: serializer.fromJson<String>(json['dateTimeStr']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankName': serializer.toJson<String>(tankName),
      'dateTimeStr': serializer.toJson<String>(dateTimeStr),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReadingLogRow copyWith({
    String? id,
    String? tankName,
    String? dateTimeStr,
    String? payloadJson,
    DateTime? updatedAt,
  }) => ReadingLogRow(
    id: id ?? this.id,
    tankName: tankName ?? this.tankName,
    dateTimeStr: dateTimeStr ?? this.dateTimeStr,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReadingLogRow copyWithCompanion(ReadingLogsCompanion data) {
    return ReadingLogRow(
      id: data.id.present ? data.id.value : this.id,
      tankName: data.tankName.present ? data.tankName.value : this.tankName,
      dateTimeStr: data.dateTimeStr.present
          ? data.dateTimeStr.value
          : this.dateTimeStr,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingLogRow(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tankName, dateTimeStr, payloadJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingLogRow &&
          other.id == this.id &&
          other.tankName == this.tankName &&
          other.dateTimeStr == this.dateTimeStr &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class ReadingLogsCompanion extends UpdateCompanion<ReadingLogRow> {
  final Value<String> id;
  final Value<String> tankName;
  final Value<String> dateTimeStr;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReadingLogsCompanion({
    this.id = const Value.absent(),
    this.tankName = const Value.absent(),
    this.dateTimeStr = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingLogsCompanion.insert({
    required String id,
    required String tankName,
    required String dateTimeStr,
    required String payloadJson,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankName = Value(tankName),
       dateTimeStr = Value(dateTimeStr),
       payloadJson = Value(payloadJson);
  static Insertable<ReadingLogRow> custom({
    Expression<String>? id,
    Expression<String>? tankName,
    Expression<String>? dateTimeStr,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankName != null) 'tank_name': tankName,
      if (dateTimeStr != null) 'date_time': dateTimeStr,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankName,
    Value<String>? dateTimeStr,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReadingLogsCompanion(
      id: id ?? this.id,
      tankName: tankName ?? this.tankName,
      dateTimeStr: dateTimeStr ?? this.dateTimeStr,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankName.present) {
      map['tank_name'] = Variable<String>(tankName.value);
    }
    if (dateTimeStr.present) {
      map['date_time'] = Variable<String>(dateTimeStr.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingLogsCompanion(')
          ..write('id: $id, ')
          ..write('tankName: $tankName, ')
          ..write('dateTimeStr: $dateTimeStr, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $TanksTable tanks = $TanksTable(this);
  late final $CalibrationRowsTable calibrationRows = $CalibrationRowsTable(
    this,
  );
  late final $SettingsTable settings = $SettingsTable(this);
  late final $BulkDipSheetsTable bulkDipSheets = $BulkDipSheetsTable(this);
  late final $BulkDipEntriesTable bulkDipEntries = $BulkDipEntriesTable(this);
  late final $TransferLogsTable transferLogs = $TransferLogsTable(this);
  late final $BlendProgramsTable blendPrograms = $BlendProgramsTable(this);
  late final $BlendComponentsTable blendComponents = $BlendComponentsTable(
    this,
  );
  late final $SavedDraftsTable savedDrafts = $SavedDraftsTable(this);
  late final $ProductionDaysTable productionDays = $ProductionDaysTable(this);
  late final $LossReportsTable lossReports = $LossReportsTable(this);
  late final $ChemicalsTable chemicals = $ChemicalsTable(this);
  late final $DosingTanksTable dosingTanks = $DosingTanksTable(this);
  late final $InjectionRecordsTable injectionRecords = $InjectionRecordsTable(
    this,
  );
  late final $SolutionPresetsTable solutionPresets = $SolutionPresetsTable(
    this,
  );
  late final $SolutionBatchesTable solutionBatches = $SolutionBatchesTable(
    this,
  );
  late final $CruBedsTable cruBeds = $CruBedsTable(this);
  late final $CruRecordsTable cruRecords = $CruRecordsTable(this);
  late final $N2ReadingsTable n2Readings = $N2ReadingsTable(this);
  late final $N2CalibrationRowsTable n2CalibrationRows =
      $N2CalibrationRowsTable(this);
  late final $ReadingLogsTable readingLogs = $ReadingLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    products,
    tanks,
    calibrationRows,
    settings,
    bulkDipSheets,
    bulkDipEntries,
    transferLogs,
    blendPrograms,
    blendComponents,
    savedDrafts,
    productionDays,
    lossReports,
    chemicals,
    dosingTanks,
    injectionRecords,
    solutionPresets,
    solutionBatches,
    cruBeds,
    cruRecords,
    n2Readings,
    n2CalibrationRows,
    readingLogs,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tanks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tanks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('calibration_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bulk_dip_sheets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bulk_dip_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blend_programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('blend_components', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  required String id,
  required String name,
  required String shortCode,
  Value<String> category,
  Value<double?> density15KgM3,
  Value<String> colorHex,
  Value<bool> isActive,
  Value<bool> isDemo,
  Value<String> erpReportGroup,
  Value<int> sortOrder,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> shortCode,
  Value<String> category,
  Value<double?> density15KgM3,
  Value<String> colorHex,
  Value<bool> isActive,
  Value<bool> isDemo,
  Value<String> erpReportGroup,
  Value<int> sortOrder,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, ProductRow> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TanksTable, List<TankRow>> _tanksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tanks,
    aliasName: 'products__id__tanks__product_id',
  );

  $$TanksTableProcessedTableManager get tanksRefs {
    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tanksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shortCode => $composableBuilder(
    column: $table.shortCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get erpReportGroup => $composableBuilder(
    column: $table.erpReportGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> tanksRefs(
    Expression<bool> Function($$TanksTableFilterComposer f) f,
  ) {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shortCode => $composableBuilder(
    column: $table.shortCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get erpReportGroup => $composableBuilder(
    column: $table.erpReportGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get shortCode =>
      $composableBuilder(column: $table.shortCode, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  GeneratedColumn<String> get erpReportGroup => $composableBuilder(
    column: $table.erpReportGroup,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> tanksRefs<T extends Object>(
    Expression<T> Function($$TanksTableAnnotationComposer a) f,
  ) {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          ProductRow,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (ProductRow, $$ProductsTableReferences),
          ProductRow,
          PrefetchHooks Function({bool tanksRefs})
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> shortCode = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double?> density15KgM3 = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<String> erpReportGroup = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                name: name,
                shortCode: shortCode,
                category: category,
                density15KgM3: density15KgM3,
                colorHex: colorHex,
                isActive: isActive,
                isDemo: isDemo,
                erpReportGroup: erpReportGroup,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String shortCode,
                Value<String> category = const Value.absent(),
                Value<double?> density15KgM3 = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<String> erpReportGroup = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                name: name,
                shortCode: shortCode,
                category: category,
                density15KgM3: density15KgM3,
                colorHex: colorHex,
                isActive: isActive,
                isDemo: isDemo,
                erpReportGroup: erpReportGroup,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, ProductRow>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tanksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (tanksRefs) db.tanks],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (tanksRefs)
                    await $_getPrefetchedDataByColumns<
                      ProductRow,
                      $ProductsTable,
                      TankRow,
                      $TanksTable
                    >(
                      currentTable: table,
                      referencedTable: $$ProductsTableReferences
                          ._tanksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProductsTableReferences(db, table, p0).tanksRefs,
                      currentColumn: 'id',
                      referencedColumn: 'product_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      ProductRow,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (ProductRow, $$ProductsTableReferences),
      ProductRow,
      PrefetchHooks Function({bool tanksRefs})
    >;
typedef $$TanksTableCreateCompanionBuilder = TanksCompanion Function({
  required String id,
  required String name,
  Value<String> type,
  Value<String> shape,
  Value<String?> productId,
  Value<double?> maxVolumeLiters,
  Value<bool> isDemo,
  Value<int> sortOrder,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$TanksTableUpdateCompanionBuilder = TanksCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<String> shape,
  Value<String?> productId,
  Value<double?> maxVolumeLiters,
  Value<bool> isDemo,
  Value<int> sortOrder,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$TanksTableReferences
    extends BaseReferences<_$AppDatabase, $TanksTable, TankRow> {
  $$TanksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('tanks__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CalibrationRowsTable, List<CalibrationRowData>>
  _calibrationRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.calibrationRows,
    aliasName: 'tanks__id__calibration_rows__tank_id',
  );

  $$CalibrationRowsTableProcessedTableManager get calibrationRowsRefs {
    final manager = $$CalibrationRowsTableTableManager(
      $_db,
      $_db.calibrationRows,
    ).filter((f) => f.tankId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _calibrationRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TanksTableFilterComposer extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shape => $composableBuilder(
    column: $table.shape,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxVolumeLiters => $composableBuilder(
    column: $table.maxVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> calibrationRowsRefs(
    Expression<bool> Function($$CalibrationRowsTableFilterComposer f) f,
  ) {
    final $$CalibrationRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrationRows,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationRowsTableFilterComposer(
            $db: $db,
            $table: $db.calibrationRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TanksTableOrderingComposer
    extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shape => $composableBuilder(
    column: $table.shape,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxVolumeLiters => $composableBuilder(
    column: $table.maxVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TanksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get shape =>
      $composableBuilder(column: $table.shape, builder: (column) => column);

  GeneratedColumn<double> get maxVolumeLiters => $composableBuilder(
    column: $table.maxVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> calibrationRowsRefs<T extends Object>(
    Expression<T> Function($$CalibrationRowsTableAnnotationComposer a) f,
  ) {
    final $$CalibrationRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrationRows,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.calibrationRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TanksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TanksTable,
          TankRow,
          $$TanksTableFilterComposer,
          $$TanksTableOrderingComposer,
          $$TanksTableAnnotationComposer,
          $$TanksTableCreateCompanionBuilder,
          $$TanksTableUpdateCompanionBuilder,
          (TankRow, $$TanksTableReferences),
          TankRow,
          PrefetchHooks Function({bool productId, bool calibrationRowsRefs})
        > {
  $$TanksTableTableManager(_$AppDatabase db, $TanksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TanksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TanksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TanksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> shape = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<double?> maxVolumeLiters = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TanksCompanion(
                id: id,
                name: name,
                type: type,
                shape: shape,
                productId: productId,
                maxVolumeLiters: maxVolumeLiters,
                isDemo: isDemo,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> type = const Value.absent(),
                Value<String> shape = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<double?> maxVolumeLiters = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TanksCompanion.insert(
                id: id,
                name: name,
                type: type,
                shape: shape,
                productId: productId,
                maxVolumeLiters: maxVolumeLiters,
                isDemo: isDemo,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TanksTable, TankRow>(table),
                  $$TanksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({productId = false, calibrationRowsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (calibrationRowsRefs) db.calibrationRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$TanksTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$TanksTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (calibrationRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          TankRow,
                          $TanksTable,
                          CalibrationRowData,
                          $CalibrationRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TanksTableReferences
                              ._calibrationRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TanksTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tank_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TanksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TanksTable,
      TankRow,
      $$TanksTableFilterComposer,
      $$TanksTableOrderingComposer,
      $$TanksTableAnnotationComposer,
      $$TanksTableCreateCompanionBuilder,
      $$TanksTableUpdateCompanionBuilder,
      (TankRow, $$TanksTableReferences),
      TankRow,
      PrefetchHooks Function({bool productId, bool calibrationRowsRefs})
    >;
typedef $$CalibrationRowsTableCreateCompanionBuilder =
    CalibrationRowsCompanion Function({
      Value<int> id,
      required String tankId,
      required double dipMm,
      required double volumeLiters,
    });
typedef $$CalibrationRowsTableUpdateCompanionBuilder =
    CalibrationRowsCompanion Function({
      Value<int> id,
      Value<String> tankId,
      Value<double> dipMm,
      Value<double> volumeLiters,
    });

final class $$CalibrationRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CalibrationRowsTable,
          CalibrationRowData
        > {
  $$CalibrationRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TanksTable _tankIdTable(_$AppDatabase db) =>
      db.tanks.createAlias('calibration_rows__tank_id__tanks__id');

  $$TanksTableProcessedTableManager get tankId {
    final $_column = $_itemColumn<String>('tank_id')!;

    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tankIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalibrationRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CalibrationRowsTable> {
  $$CalibrationRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dipMm => $composableBuilder(
    column: $table.dipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  $$TanksTableFilterComposer get tankId {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalibrationRowsTable> {
  $$CalibrationRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dipMm => $composableBuilder(
    column: $table.dipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  $$TanksTableOrderingComposer get tankId {
    final $$TanksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableOrderingComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalibrationRowsTable> {
  $$CalibrationRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get dipMm =>
      $composableBuilder(column: $table.dipMm, builder: (column) => column);

  GeneratedColumn<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => column,
  );

  $$TanksTableAnnotationComposer get tankId {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalibrationRowsTable,
          CalibrationRowData,
          $$CalibrationRowsTableFilterComposer,
          $$CalibrationRowsTableOrderingComposer,
          $$CalibrationRowsTableAnnotationComposer,
          $$CalibrationRowsTableCreateCompanionBuilder,
          $$CalibrationRowsTableUpdateCompanionBuilder,
          (CalibrationRowData, $$CalibrationRowsTableReferences),
          CalibrationRowData,
          PrefetchHooks Function({bool tankId})
        > {
  $$CalibrationRowsTableTableManager(
    _$AppDatabase db,
    $CalibrationRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalibrationRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalibrationRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalibrationRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<double> dipMm = const Value.absent(),
                Value<double> volumeLiters = const Value.absent(),
              }) => CalibrationRowsCompanion(
                id: id,
                tankId: tankId,
                dipMm: dipMm,
                volumeLiters: volumeLiters,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tankId,
                required double dipMm,
                required double volumeLiters,
              }) => CalibrationRowsCompanion.insert(
                id: id,
                tankId: tankId,
                dipMm: dipMm,
                volumeLiters: volumeLiters,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalibrationRowsTable, CalibrationRowData>(table),
                  $$CalibrationRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tankId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (tankId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tankId,
                        referencedTable: $$CalibrationRowsTableReferences
                            ._tankIdTable(db),
                        referencedColumn: $$CalibrationRowsTableReferences
                            ._tankIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CalibrationRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalibrationRowsTable,
      CalibrationRowData,
      $$CalibrationRowsTableFilterComposer,
      $$CalibrationRowsTableOrderingComposer,
      $$CalibrationRowsTableAnnotationComposer,
      $$CalibrationRowsTableCreateCompanionBuilder,
      $$CalibrationRowsTableUpdateCompanionBuilder,
      (CalibrationRowData, $$CalibrationRowsTableReferences),
      CalibrationRowData,
      PrefetchHooks Function({bool tankId})
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;
typedef $$BulkDipSheetsTableCreateCompanionBuilder =
    BulkDipSheetsCompanion Function({
      required String id,
      required String dateStr,
      Value<String> title,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$BulkDipSheetsTableUpdateCompanionBuilder =
    BulkDipSheetsCompanion Function({
      Value<String> id,
      Value<String> dateStr,
      Value<String> title,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$BulkDipSheetsTableReferences
    extends
        BaseReferences<_$AppDatabase, $BulkDipSheetsTable, BulkDipSheetRow> {
  $$BulkDipSheetsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$BulkDipEntriesTable, List<BulkDipEntryRow>>
  _bulkDipEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.bulkDipEntries,
    aliasName: 'bulk_dip_sheets__id__bulk_dip_entries__sheet_id',
  );

  $$BulkDipEntriesTableProcessedTableManager get bulkDipEntriesRefs {
    final manager = $$BulkDipEntriesTableTableManager(
      $_db,
      $_db.bulkDipEntries,
    ).filter((f) => f.sheetId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_bulkDipEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BulkDipSheetsTableFilterComposer
    extends Composer<_$AppDatabase, $BulkDipSheetsTable> {
  $$BulkDipSheetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> bulkDipEntriesRefs(
    Expression<bool> Function($$BulkDipEntriesTableFilterComposer f) f,
  ) {
    final $$BulkDipEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bulkDipEntries,
      getReferencedColumn: (t) => t.sheetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BulkDipEntriesTableFilterComposer(
            $db: $db,
            $table: $db.bulkDipEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BulkDipSheetsTableOrderingComposer
    extends Composer<_$AppDatabase, $BulkDipSheetsTable> {
  $$BulkDipSheetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BulkDipSheetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BulkDipSheetsTable> {
  $$BulkDipSheetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateStr =>
      $composableBuilder(column: $table.dateStr, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> bulkDipEntriesRefs<T extends Object>(
    Expression<T> Function($$BulkDipEntriesTableAnnotationComposer a) f,
  ) {
    final $$BulkDipEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bulkDipEntries,
      getReferencedColumn: (t) => t.sheetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BulkDipEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.bulkDipEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BulkDipSheetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BulkDipSheetsTable,
          BulkDipSheetRow,
          $$BulkDipSheetsTableFilterComposer,
          $$BulkDipSheetsTableOrderingComposer,
          $$BulkDipSheetsTableAnnotationComposer,
          $$BulkDipSheetsTableCreateCompanionBuilder,
          $$BulkDipSheetsTableUpdateCompanionBuilder,
          (BulkDipSheetRow, $$BulkDipSheetsTableReferences),
          BulkDipSheetRow,
          PrefetchHooks Function({bool bulkDipEntriesRefs})
        > {
  $$BulkDipSheetsTableTableManager(_$AppDatabase db, $BulkDipSheetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BulkDipSheetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BulkDipSheetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BulkDipSheetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateStr = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BulkDipSheetsCompanion(
                id: id,
                dateStr: dateStr,
                title: title,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateStr,
                Value<String> title = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BulkDipSheetsCompanion.insert(
                id: id,
                dateStr: dateStr,
                title: title,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BulkDipSheetsTable, BulkDipSheetRow>(table),
                  $$BulkDipSheetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bulkDipEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (bulkDipEntriesRefs) db.bulkDipEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (bulkDipEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      BulkDipSheetRow,
                      $BulkDipSheetsTable,
                      BulkDipEntryRow,
                      $BulkDipEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$BulkDipSheetsTableReferences
                          ._bulkDipEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BulkDipSheetsTableReferences(
                            db,
                            table,
                            p0,
                          ).bulkDipEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sheet_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BulkDipSheetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BulkDipSheetsTable,
      BulkDipSheetRow,
      $$BulkDipSheetsTableFilterComposer,
      $$BulkDipSheetsTableOrderingComposer,
      $$BulkDipSheetsTableAnnotationComposer,
      $$BulkDipSheetsTableCreateCompanionBuilder,
      $$BulkDipSheetsTableUpdateCompanionBuilder,
      (BulkDipSheetRow, $$BulkDipSheetsTableReferences),
      BulkDipSheetRow,
      PrefetchHooks Function({bool bulkDipEntriesRefs})
    >;
typedef $$BulkDipEntriesTableCreateCompanionBuilder =
    BulkDipEntriesCompanion Function({
      Value<int> id,
      required String sheetId,
      required String tankId,
      required String tankName,
      Value<String?> productName,
      Value<double?> dipMm,
      Value<double?> waterDipMm,
      Value<double?> volumeLiters,
      Value<double?> waterVolumeLiters,
      Value<double?> netVolumeLiters,
      Value<String> status,
      Value<int> sortOrder,
    });
typedef $$BulkDipEntriesTableUpdateCompanionBuilder =
    BulkDipEntriesCompanion Function({
      Value<int> id,
      Value<String> sheetId,
      Value<String> tankId,
      Value<String> tankName,
      Value<String?> productName,
      Value<double?> dipMm,
      Value<double?> waterDipMm,
      Value<double?> volumeLiters,
      Value<double?> waterVolumeLiters,
      Value<double?> netVolumeLiters,
      Value<String> status,
      Value<int> sortOrder,
    });

final class $$BulkDipEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $BulkDipEntriesTable, BulkDipEntryRow> {
  $$BulkDipEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BulkDipSheetsTable _sheetIdTable(_$AppDatabase db) => db.bulkDipSheets
      .createAlias('bulk_dip_entries__sheet_id__bulk_dip_sheets__id');

  $$BulkDipSheetsTableProcessedTableManager get sheetId {
    final $_column = $_itemColumn<String>('sheet_id')!;

    final manager = $$BulkDipSheetsTableTableManager(
      $_db,
      $_db.bulkDipSheets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sheetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BulkDipEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $BulkDipEntriesTable> {
  $$BulkDipEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dipMm => $composableBuilder(
    column: $table.dipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterDipMm => $composableBuilder(
    column: $table.waterDipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterVolumeLiters => $composableBuilder(
    column: $table.waterVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netVolumeLiters => $composableBuilder(
    column: $table.netVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$BulkDipSheetsTableFilterComposer get sheetId {
    final $$BulkDipSheetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sheetId,
      referencedTable: $db.bulkDipSheets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BulkDipSheetsTableFilterComposer(
            $db: $db,
            $table: $db.bulkDipSheets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BulkDipEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $BulkDipEntriesTable> {
  $$BulkDipEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dipMm => $composableBuilder(
    column: $table.dipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterDipMm => $composableBuilder(
    column: $table.waterDipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterVolumeLiters => $composableBuilder(
    column: $table.waterVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netVolumeLiters => $composableBuilder(
    column: $table.netVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$BulkDipSheetsTableOrderingComposer get sheetId {
    final $$BulkDipSheetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sheetId,
      referencedTable: $db.bulkDipSheets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BulkDipSheetsTableOrderingComposer(
            $db: $db,
            $table: $db.bulkDipSheets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BulkDipEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BulkDipEntriesTable> {
  $$BulkDipEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tankId =>
      $composableBuilder(column: $table.tankId, builder: (column) => column);

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dipMm =>
      $composableBuilder(column: $table.dipMm, builder: (column) => column);

  GeneratedColumn<double> get waterDipMm => $composableBuilder(
    column: $table.waterDipMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waterVolumeLiters => $composableBuilder(
    column: $table.waterVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get netVolumeLiters => $composableBuilder(
    column: $table.netVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$BulkDipSheetsTableAnnotationComposer get sheetId {
    final $$BulkDipSheetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sheetId,
      referencedTable: $db.bulkDipSheets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BulkDipSheetsTableAnnotationComposer(
            $db: $db,
            $table: $db.bulkDipSheets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BulkDipEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BulkDipEntriesTable,
          BulkDipEntryRow,
          $$BulkDipEntriesTableFilterComposer,
          $$BulkDipEntriesTableOrderingComposer,
          $$BulkDipEntriesTableAnnotationComposer,
          $$BulkDipEntriesTableCreateCompanionBuilder,
          $$BulkDipEntriesTableUpdateCompanionBuilder,
          (BulkDipEntryRow, $$BulkDipEntriesTableReferences),
          BulkDipEntryRow,
          PrefetchHooks Function({bool sheetId})
        > {
  $$BulkDipEntriesTableTableManager(
    _$AppDatabase db,
    $BulkDipEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BulkDipEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BulkDipEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BulkDipEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sheetId = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<String?> productName = const Value.absent(),
                Value<double?> dipMm = const Value.absent(),
                Value<double?> waterDipMm = const Value.absent(),
                Value<double?> volumeLiters = const Value.absent(),
                Value<double?> waterVolumeLiters = const Value.absent(),
                Value<double?> netVolumeLiters = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => BulkDipEntriesCompanion(
                id: id,
                sheetId: sheetId,
                tankId: tankId,
                tankName: tankName,
                productName: productName,
                dipMm: dipMm,
                waterDipMm: waterDipMm,
                volumeLiters: volumeLiters,
                waterVolumeLiters: waterVolumeLiters,
                netVolumeLiters: netVolumeLiters,
                status: status,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sheetId,
                required String tankId,
                required String tankName,
                Value<String?> productName = const Value.absent(),
                Value<double?> dipMm = const Value.absent(),
                Value<double?> waterDipMm = const Value.absent(),
                Value<double?> volumeLiters = const Value.absent(),
                Value<double?> waterVolumeLiters = const Value.absent(),
                Value<double?> netVolumeLiters = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => BulkDipEntriesCompanion.insert(
                id: id,
                sheetId: sheetId,
                tankId: tankId,
                tankName: tankName,
                productName: productName,
                dipMm: dipMm,
                waterDipMm: waterDipMm,
                volumeLiters: volumeLiters,
                waterVolumeLiters: waterVolumeLiters,
                netVolumeLiters: netVolumeLiters,
                status: status,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BulkDipEntriesTable, BulkDipEntryRow>(table),
                  $$BulkDipEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sheetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sheetId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sheetId,
                        referencedTable: $$BulkDipEntriesTableReferences
                            ._sheetIdTable(db),
                        referencedColumn: $$BulkDipEntriesTableReferences
                            ._sheetIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BulkDipEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BulkDipEntriesTable,
      BulkDipEntryRow,
      $$BulkDipEntriesTableFilterComposer,
      $$BulkDipEntriesTableOrderingComposer,
      $$BulkDipEntriesTableAnnotationComposer,
      $$BulkDipEntriesTableCreateCompanionBuilder,
      $$BulkDipEntriesTableUpdateCompanionBuilder,
      (BulkDipEntryRow, $$BulkDipEntriesTableReferences),
      BulkDipEntryRow,
      PrefetchHooks Function({bool sheetId})
    >;
typedef $$TransferLogsTableCreateCompanionBuilder =
    TransferLogsCompanion Function({
      required String id,
      required DateTime occurredAt,
      required String sourceTankId,
      required String sourceTankName,
      required String destTankId,
      required String destTankName,
      Value<String?> productName,
      Value<String> mode,
      Value<double?> sourceBeforeDipMm,
      Value<double?> sourceAfterDipMm,
      Value<double?> sourceBeforeVolumeLiters,
      Value<double?> sourceAfterVolumeLiters,
      Value<double?> destBeforeDipMm,
      Value<double?> destAfterDipMm,
      Value<double?> destBeforeVolumeLiters,
      Value<double?> destAfterVolumeLiters,
      Value<double> quantityOutLiters,
      Value<double> quantityInLiters,
      Value<double> differenceLiters,
      Value<String> remarks,
      Value<int> rowid,
    });
typedef $$TransferLogsTableUpdateCompanionBuilder =
    TransferLogsCompanion Function({
      Value<String> id,
      Value<DateTime> occurredAt,
      Value<String> sourceTankId,
      Value<String> sourceTankName,
      Value<String> destTankId,
      Value<String> destTankName,
      Value<String?> productName,
      Value<String> mode,
      Value<double?> sourceBeforeDipMm,
      Value<double?> sourceAfterDipMm,
      Value<double?> sourceBeforeVolumeLiters,
      Value<double?> sourceAfterVolumeLiters,
      Value<double?> destBeforeDipMm,
      Value<double?> destAfterDipMm,
      Value<double?> destBeforeVolumeLiters,
      Value<double?> destAfterVolumeLiters,
      Value<double> quantityOutLiters,
      Value<double> quantityInLiters,
      Value<double> differenceLiters,
      Value<String> remarks,
      Value<int> rowid,
    });

class $$TransferLogsTableFilterComposer
    extends Composer<_$AppDatabase, $TransferLogsTable> {
  $$TransferLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTankId => $composableBuilder(
    column: $table.sourceTankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destTankId => $composableBuilder(
    column: $table.destTankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destTankName => $composableBuilder(
    column: $table.destTankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sourceBeforeDipMm => $composableBuilder(
    column: $table.sourceBeforeDipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sourceAfterDipMm => $composableBuilder(
    column: $table.sourceAfterDipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sourceBeforeVolumeLiters => $composableBuilder(
    column: $table.sourceBeforeVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sourceAfterVolumeLiters => $composableBuilder(
    column: $table.sourceAfterVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get destBeforeDipMm => $composableBuilder(
    column: $table.destBeforeDipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get destAfterDipMm => $composableBuilder(
    column: $table.destAfterDipMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get destBeforeVolumeLiters => $composableBuilder(
    column: $table.destBeforeVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get destAfterVolumeLiters => $composableBuilder(
    column: $table.destAfterVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityOutLiters => $composableBuilder(
    column: $table.quantityOutLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityInLiters => $composableBuilder(
    column: $table.quantityInLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get differenceLiters => $composableBuilder(
    column: $table.differenceLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransferLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransferLogsTable> {
  $$TransferLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTankId => $composableBuilder(
    column: $table.sourceTankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destTankId => $composableBuilder(
    column: $table.destTankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destTankName => $composableBuilder(
    column: $table.destTankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sourceBeforeDipMm => $composableBuilder(
    column: $table.sourceBeforeDipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sourceAfterDipMm => $composableBuilder(
    column: $table.sourceAfterDipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sourceBeforeVolumeLiters => $composableBuilder(
    column: $table.sourceBeforeVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sourceAfterVolumeLiters => $composableBuilder(
    column: $table.sourceAfterVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get destBeforeDipMm => $composableBuilder(
    column: $table.destBeforeDipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get destAfterDipMm => $composableBuilder(
    column: $table.destAfterDipMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get destBeforeVolumeLiters => $composableBuilder(
    column: $table.destBeforeVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get destAfterVolumeLiters => $composableBuilder(
    column: $table.destAfterVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityOutLiters => $composableBuilder(
    column: $table.quantityOutLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityInLiters => $composableBuilder(
    column: $table.quantityInLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get differenceLiters => $composableBuilder(
    column: $table.differenceLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransferLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransferLogsTable> {
  $$TransferLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTankId => $composableBuilder(
    column: $table.sourceTankId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destTankId => $composableBuilder(
    column: $table.destTankId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destTankName => $composableBuilder(
    column: $table.destTankName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<double> get sourceBeforeDipMm => $composableBuilder(
    column: $table.sourceBeforeDipMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sourceAfterDipMm => $composableBuilder(
    column: $table.sourceAfterDipMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sourceBeforeVolumeLiters => $composableBuilder(
    column: $table.sourceBeforeVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sourceAfterVolumeLiters => $composableBuilder(
    column: $table.sourceAfterVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get destBeforeDipMm => $composableBuilder(
    column: $table.destBeforeDipMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get destAfterDipMm => $composableBuilder(
    column: $table.destAfterDipMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get destBeforeVolumeLiters => $composableBuilder(
    column: $table.destBeforeVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get destAfterVolumeLiters => $composableBuilder(
    column: $table.destAfterVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityOutLiters => $composableBuilder(
    column: $table.quantityOutLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityInLiters => $composableBuilder(
    column: $table.quantityInLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get differenceLiters => $composableBuilder(
    column: $table.differenceLiters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);
}

class $$TransferLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransferLogsTable,
          TransferLogRow,
          $$TransferLogsTableFilterComposer,
          $$TransferLogsTableOrderingComposer,
          $$TransferLogsTableAnnotationComposer,
          $$TransferLogsTableCreateCompanionBuilder,
          $$TransferLogsTableUpdateCompanionBuilder,
          (
            TransferLogRow,
            BaseReferences<_$AppDatabase, $TransferLogsTable, TransferLogRow>,
          ),
          TransferLogRow,
          PrefetchHooks Function()
        > {
  $$TransferLogsTableTableManager(_$AppDatabase db, $TransferLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransferLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransferLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransferLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String> sourceTankId = const Value.absent(),
                Value<String> sourceTankName = const Value.absent(),
                Value<String> destTankId = const Value.absent(),
                Value<String> destTankName = const Value.absent(),
                Value<String?> productName = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<double?> sourceBeforeDipMm = const Value.absent(),
                Value<double?> sourceAfterDipMm = const Value.absent(),
                Value<double?> sourceBeforeVolumeLiters = const Value.absent(),
                Value<double?> sourceAfterVolumeLiters = const Value.absent(),
                Value<double?> destBeforeDipMm = const Value.absent(),
                Value<double?> destAfterDipMm = const Value.absent(),
                Value<double?> destBeforeVolumeLiters = const Value.absent(),
                Value<double?> destAfterVolumeLiters = const Value.absent(),
                Value<double> quantityOutLiters = const Value.absent(),
                Value<double> quantityInLiters = const Value.absent(),
                Value<double> differenceLiters = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransferLogsCompanion(
                id: id,
                occurredAt: occurredAt,
                sourceTankId: sourceTankId,
                sourceTankName: sourceTankName,
                destTankId: destTankId,
                destTankName: destTankName,
                productName: productName,
                mode: mode,
                sourceBeforeDipMm: sourceBeforeDipMm,
                sourceAfterDipMm: sourceAfterDipMm,
                sourceBeforeVolumeLiters: sourceBeforeVolumeLiters,
                sourceAfterVolumeLiters: sourceAfterVolumeLiters,
                destBeforeDipMm: destBeforeDipMm,
                destAfterDipMm: destAfterDipMm,
                destBeforeVolumeLiters: destBeforeVolumeLiters,
                destAfterVolumeLiters: destAfterVolumeLiters,
                quantityOutLiters: quantityOutLiters,
                quantityInLiters: quantityInLiters,
                differenceLiters: differenceLiters,
                remarks: remarks,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime occurredAt,
                required String sourceTankId,
                required String sourceTankName,
                required String destTankId,
                required String destTankName,
                Value<String?> productName = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<double?> sourceBeforeDipMm = const Value.absent(),
                Value<double?> sourceAfterDipMm = const Value.absent(),
                Value<double?> sourceBeforeVolumeLiters = const Value.absent(),
                Value<double?> sourceAfterVolumeLiters = const Value.absent(),
                Value<double?> destBeforeDipMm = const Value.absent(),
                Value<double?> destAfterDipMm = const Value.absent(),
                Value<double?> destBeforeVolumeLiters = const Value.absent(),
                Value<double?> destAfterVolumeLiters = const Value.absent(),
                Value<double> quantityOutLiters = const Value.absent(),
                Value<double> quantityInLiters = const Value.absent(),
                Value<double> differenceLiters = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransferLogsCompanion.insert(
                id: id,
                occurredAt: occurredAt,
                sourceTankId: sourceTankId,
                sourceTankName: sourceTankName,
                destTankId: destTankId,
                destTankName: destTankName,
                productName: productName,
                mode: mode,
                sourceBeforeDipMm: sourceBeforeDipMm,
                sourceAfterDipMm: sourceAfterDipMm,
                sourceBeforeVolumeLiters: sourceBeforeVolumeLiters,
                sourceAfterVolumeLiters: sourceAfterVolumeLiters,
                destBeforeDipMm: destBeforeDipMm,
                destAfterDipMm: destAfterDipMm,
                destBeforeVolumeLiters: destBeforeVolumeLiters,
                destAfterVolumeLiters: destAfterVolumeLiters,
                quantityOutLiters: quantityOutLiters,
                quantityInLiters: quantityInLiters,
                differenceLiters: differenceLiters,
                remarks: remarks,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransferLogsTable, TransferLogRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TransferLogsTable,
                    TransferLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransferLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransferLogsTable,
      TransferLogRow,
      $$TransferLogsTableFilterComposer,
      $$TransferLogsTableOrderingComposer,
      $$TransferLogsTableAnnotationComposer,
      $$TransferLogsTableCreateCompanionBuilder,
      $$TransferLogsTableUpdateCompanionBuilder,
      (
        TransferLogRow,
        BaseReferences<_$AppDatabase, $TransferLogsTable, TransferLogRow>,
      ),
      TransferLogRow,
      PrefetchHooks Function()
    >;
typedef $$BlendProgramsTableCreateCompanionBuilder =
    BlendProgramsCompanion Function({
      required String id,
      required String name,
      Value<String?> tankId,
      Value<String> tankName,
      Value<double?> targetVolumeLiters,
      Value<double?> targetDensity15KgM3,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$BlendProgramsTableUpdateCompanionBuilder =
    BlendProgramsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> tankId,
      Value<String> tankName,
      Value<double?> targetVolumeLiters,
      Value<double?> targetDensity15KgM3,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$BlendProgramsTableReferences
    extends
        BaseReferences<_$AppDatabase, $BlendProgramsTable, BlendProgramRow> {
  $$BlendProgramsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$BlendComponentsTable, List<BlendComponentRow>>
  _blendComponentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.blendComponents,
    aliasName: 'blend_programs__id__blend_components__program_id',
  );

  $$BlendComponentsTableProcessedTableManager get blendComponentsRefs {
    final manager = $$BlendComponentsTableTableManager(
      $_db,
      $_db.blendComponents,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _blendComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BlendProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $BlendProgramsTable> {
  $$BlendProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetVolumeLiters => $composableBuilder(
    column: $table.targetVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetDensity15KgM3 => $composableBuilder(
    column: $table.targetDensity15KgM3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> blendComponentsRefs(
    Expression<bool> Function($$BlendComponentsTableFilterComposer f) f,
  ) {
    final $$BlendComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.blendComponents,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlendComponentsTableFilterComposer(
            $db: $db,
            $table: $db.blendComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BlendProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $BlendProgramsTable> {
  $$BlendProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetVolumeLiters => $composableBuilder(
    column: $table.targetVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetDensity15KgM3 => $composableBuilder(
    column: $table.targetDensity15KgM3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BlendProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlendProgramsTable> {
  $$BlendProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get tankId =>
      $composableBuilder(column: $table.tankId, builder: (column) => column);

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<double> get targetVolumeLiters => $composableBuilder(
    column: $table.targetVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetDensity15KgM3 => $composableBuilder(
    column: $table.targetDensity15KgM3,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> blendComponentsRefs<T extends Object>(
    Expression<T> Function($$BlendComponentsTableAnnotationComposer a) f,
  ) {
    final $$BlendComponentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.blendComponents,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlendComponentsTableAnnotationComposer(
            $db: $db,
            $table: $db.blendComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BlendProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlendProgramsTable,
          BlendProgramRow,
          $$BlendProgramsTableFilterComposer,
          $$BlendProgramsTableOrderingComposer,
          $$BlendProgramsTableAnnotationComposer,
          $$BlendProgramsTableCreateCompanionBuilder,
          $$BlendProgramsTableUpdateCompanionBuilder,
          (BlendProgramRow, $$BlendProgramsTableReferences),
          BlendProgramRow,
          PrefetchHooks Function({bool blendComponentsRefs})
        > {
  $$BlendProgramsTableTableManager(_$AppDatabase db, $BlendProgramsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlendProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlendProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlendProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> tankId = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<double?> targetVolumeLiters = const Value.absent(),
                Value<double?> targetDensity15KgM3 = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BlendProgramsCompanion(
                id: id,
                name: name,
                tankId: tankId,
                tankName: tankName,
                targetVolumeLiters: targetVolumeLiters,
                targetDensity15KgM3: targetDensity15KgM3,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> tankId = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<double?> targetVolumeLiters = const Value.absent(),
                Value<double?> targetDensity15KgM3 = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BlendProgramsCompanion.insert(
                id: id,
                name: name,
                tankId: tankId,
                tankName: tankName,
                targetVolumeLiters: targetVolumeLiters,
                targetDensity15KgM3: targetDensity15KgM3,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BlendProgramsTable, BlendProgramRow>(table),
                  $$BlendProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({blendComponentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (blendComponentsRefs) db.blendComponents,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (blendComponentsRefs)
                    await $_getPrefetchedDataByColumns<
                      BlendProgramRow,
                      $BlendProgramsTable,
                      BlendComponentRow,
                      $BlendComponentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$BlendProgramsTableReferences
                          ._blendComponentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BlendProgramsTableReferences(
                            db,
                            table,
                            p0,
                          ).blendComponentsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'program_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BlendProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlendProgramsTable,
      BlendProgramRow,
      $$BlendProgramsTableFilterComposer,
      $$BlendProgramsTableOrderingComposer,
      $$BlendProgramsTableAnnotationComposer,
      $$BlendProgramsTableCreateCompanionBuilder,
      $$BlendProgramsTableUpdateCompanionBuilder,
      (BlendProgramRow, $$BlendProgramsTableReferences),
      BlendProgramRow,
      PrefetchHooks Function({bool blendComponentsRefs})
    >;
typedef $$BlendComponentsTableCreateCompanionBuilder =
    BlendComponentsCompanion Function({
      Value<int> id,
      required String programId,
      required String componentKey,
      required String name,
      Value<String?> sourceTankName,
      Value<String?> productId,
      Value<double> ratioPercent,
      Value<double?> density15KgM3,
      Value<double?> quantityLiters,
      Value<int> sortOrder,
    });
typedef $$BlendComponentsTableUpdateCompanionBuilder =
    BlendComponentsCompanion Function({
      Value<int> id,
      Value<String> programId,
      Value<String> componentKey,
      Value<String> name,
      Value<String?> sourceTankName,
      Value<String?> productId,
      Value<double> ratioPercent,
      Value<double?> density15KgM3,
      Value<double?> quantityLiters,
      Value<int> sortOrder,
    });

final class $$BlendComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BlendComponentsTable,
          BlendComponentRow
        > {
  $$BlendComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BlendProgramsTable _programIdTable(_$AppDatabase db) => db
      .blendPrograms
      .createAlias('blend_components__program_id__blend_programs__id');

  $$BlendProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<String>('program_id')!;

    final manager = $$BlendProgramsTableTableManager(
      $_db,
      $_db.blendPrograms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BlendComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $BlendComponentsTable> {
  $$BlendComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get componentKey => $composableBuilder(
    column: $table.componentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratioPercent => $composableBuilder(
    column: $table.ratioPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityLiters => $composableBuilder(
    column: $table.quantityLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$BlendProgramsTableFilterComposer get programId {
    final $$BlendProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.blendPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlendProgramsTableFilterComposer(
            $db: $db,
            $table: $db.blendPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlendComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $BlendComponentsTable> {
  $$BlendComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get componentKey => $composableBuilder(
    column: $table.componentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratioPercent => $composableBuilder(
    column: $table.ratioPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityLiters => $composableBuilder(
    column: $table.quantityLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$BlendProgramsTableOrderingComposer get programId {
    final $$BlendProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.blendPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlendProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.blendPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlendComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlendComponentsTable> {
  $$BlendComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get componentKey => $composableBuilder(
    column: $table.componentKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sourceTankName => $composableBuilder(
    column: $table.sourceTankName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<double> get ratioPercent => $composableBuilder(
    column: $table.ratioPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get density15KgM3 => $composableBuilder(
    column: $table.density15KgM3,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityLiters => $composableBuilder(
    column: $table.quantityLiters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$BlendProgramsTableAnnotationComposer get programId {
    final $$BlendProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.blendPrograms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlendProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.blendPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlendComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlendComponentsTable,
          BlendComponentRow,
          $$BlendComponentsTableFilterComposer,
          $$BlendComponentsTableOrderingComposer,
          $$BlendComponentsTableAnnotationComposer,
          $$BlendComponentsTableCreateCompanionBuilder,
          $$BlendComponentsTableUpdateCompanionBuilder,
          (BlendComponentRow, $$BlendComponentsTableReferences),
          BlendComponentRow,
          PrefetchHooks Function({bool programId})
        > {
  $$BlendComponentsTableTableManager(
    _$AppDatabase db,
    $BlendComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlendComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlendComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlendComponentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> programId = const Value.absent(),
                Value<String> componentKey = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> sourceTankName = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<double> ratioPercent = const Value.absent(),
                Value<double?> density15KgM3 = const Value.absent(),
                Value<double?> quantityLiters = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => BlendComponentsCompanion(
                id: id,
                programId: programId,
                componentKey: componentKey,
                name: name,
                sourceTankName: sourceTankName,
                productId: productId,
                ratioPercent: ratioPercent,
                density15KgM3: density15KgM3,
                quantityLiters: quantityLiters,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String programId,
                required String componentKey,
                required String name,
                Value<String?> sourceTankName = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<double> ratioPercent = const Value.absent(),
                Value<double?> density15KgM3 = const Value.absent(),
                Value<double?> quantityLiters = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => BlendComponentsCompanion.insert(
                id: id,
                programId: programId,
                componentKey: componentKey,
                name: name,
                sourceTankName: sourceTankName,
                productId: productId,
                ratioPercent: ratioPercent,
                density15KgM3: density15KgM3,
                quantityLiters: quantityLiters,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BlendComponentsTable, BlendComponentRow>(table),
                  $$BlendComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (programId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.programId,
                        referencedTable: $$BlendComponentsTableReferences
                            ._programIdTable(db),
                        referencedColumn: $$BlendComponentsTableReferences
                            ._programIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BlendComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlendComponentsTable,
      BlendComponentRow,
      $$BlendComponentsTableFilterComposer,
      $$BlendComponentsTableOrderingComposer,
      $$BlendComponentsTableAnnotationComposer,
      $$BlendComponentsTableCreateCompanionBuilder,
      $$BlendComponentsTableUpdateCompanionBuilder,
      (BlendComponentRow, $$BlendComponentsTableReferences),
      BlendComponentRow,
      PrefetchHooks Function({bool programId})
    >;
typedef $$SavedDraftsTableCreateCompanionBuilder =
    SavedDraftsCompanion Function({
      required String id,
      required String moduleKey,
      required String moduleTitle,
      Value<String> contextKey,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SavedDraftsTableUpdateCompanionBuilder =
    SavedDraftsCompanion Function({
      Value<String> id,
      Value<String> moduleKey,
      Value<String> moduleTitle,
      Value<String> contextKey,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SavedDraftsTableFilterComposer
    extends Composer<_$AppDatabase, $SavedDraftsTable> {
  $$SavedDraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleTitle => $composableBuilder(
    column: $table.moduleTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contextKey => $composableBuilder(
    column: $table.contextKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedDraftsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedDraftsTable> {
  $$SavedDraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleTitle => $composableBuilder(
    column: $table.moduleTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contextKey => $composableBuilder(
    column: $table.contextKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedDraftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedDraftsTable> {
  $$SavedDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moduleKey =>
      $composableBuilder(column: $table.moduleKey, builder: (column) => column);

  GeneratedColumn<String> get moduleTitle => $composableBuilder(
    column: $table.moduleTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contextKey => $composableBuilder(
    column: $table.contextKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SavedDraftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedDraftsTable,
          SavedDraftRow,
          $$SavedDraftsTableFilterComposer,
          $$SavedDraftsTableOrderingComposer,
          $$SavedDraftsTableAnnotationComposer,
          $$SavedDraftsTableCreateCompanionBuilder,
          $$SavedDraftsTableUpdateCompanionBuilder,
          (
            SavedDraftRow,
            BaseReferences<_$AppDatabase, $SavedDraftsTable, SavedDraftRow>,
          ),
          SavedDraftRow,
          PrefetchHooks Function()
        > {
  $$SavedDraftsTableTableManager(_$AppDatabase db, $SavedDraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> moduleKey = const Value.absent(),
                Value<String> moduleTitle = const Value.absent(),
                Value<String> contextKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedDraftsCompanion(
                id: id,
                moduleKey: moduleKey,
                moduleTitle: moduleTitle,
                contextKey: contextKey,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String moduleKey,
                required String moduleTitle,
                Value<String> contextKey = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedDraftsCompanion.insert(
                id: id,
                moduleKey: moduleKey,
                moduleTitle: moduleTitle,
                contextKey: contextKey,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedDraftsTable, SavedDraftRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SavedDraftsTable,
                    SavedDraftRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedDraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedDraftsTable,
      SavedDraftRow,
      $$SavedDraftsTableFilterComposer,
      $$SavedDraftsTableOrderingComposer,
      $$SavedDraftsTableAnnotationComposer,
      $$SavedDraftsTableCreateCompanionBuilder,
      $$SavedDraftsTableUpdateCompanionBuilder,
      (
        SavedDraftRow,
        BaseReferences<_$AppDatabase, $SavedDraftsTable, SavedDraftRow>,
      ),
      SavedDraftRow,
      PrefetchHooks Function()
    >;
typedef $$ProductionDaysTableCreateCompanionBuilder =
    ProductionDaysCompanion Function({
      required String id,
      required String dateStr,
      Value<String> basis,
      Value<double?> totalFeedLiters,
      Value<double?> totalProductLiters,
      Value<double?> lossPercent,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ProductionDaysTableUpdateCompanionBuilder =
    ProductionDaysCompanion Function({
      Value<String> id,
      Value<String> dateStr,
      Value<String> basis,
      Value<double?> totalFeedLiters,
      Value<double?> totalProductLiters,
      Value<double?> lossPercent,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ProductionDaysTableFilterComposer
    extends Composer<_$AppDatabase, $ProductionDaysTable> {
  $$ProductionDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductionDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductionDaysTable> {
  $$ProductionDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductionDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductionDaysTable> {
  $$ProductionDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateStr =>
      $composableBuilder(column: $table.dateStr, builder: (column) => column);

  GeneratedColumn<String> get basis =>
      $composableBuilder(column: $table.basis, builder: (column) => column);

  GeneratedColumn<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProductionDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductionDaysTable,
          ProductionDayRow,
          $$ProductionDaysTableFilterComposer,
          $$ProductionDaysTableOrderingComposer,
          $$ProductionDaysTableAnnotationComposer,
          $$ProductionDaysTableCreateCompanionBuilder,
          $$ProductionDaysTableUpdateCompanionBuilder,
          (
            ProductionDayRow,
            BaseReferences<
              _$AppDatabase,
              $ProductionDaysTable,
              ProductionDayRow
            >,
          ),
          ProductionDayRow,
          PrefetchHooks Function()
        > {
  $$ProductionDaysTableTableManager(
    _$AppDatabase db,
    $ProductionDaysTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductionDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductionDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductionDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateStr = const Value.absent(),
                Value<String> basis = const Value.absent(),
                Value<double?> totalFeedLiters = const Value.absent(),
                Value<double?> totalProductLiters = const Value.absent(),
                Value<double?> lossPercent = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductionDaysCompanion(
                id: id,
                dateStr: dateStr,
                basis: basis,
                totalFeedLiters: totalFeedLiters,
                totalProductLiters: totalProductLiters,
                lossPercent: lossPercent,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateStr,
                Value<String> basis = const Value.absent(),
                Value<double?> totalFeedLiters = const Value.absent(),
                Value<double?> totalProductLiters = const Value.absent(),
                Value<double?> lossPercent = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductionDaysCompanion.insert(
                id: id,
                dateStr: dateStr,
                basis: basis,
                totalFeedLiters: totalFeedLiters,
                totalProductLiters: totalProductLiters,
                lossPercent: lossPercent,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductionDaysTable, ProductionDayRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductionDaysTable,
                    ProductionDayRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductionDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductionDaysTable,
      ProductionDayRow,
      $$ProductionDaysTableFilterComposer,
      $$ProductionDaysTableOrderingComposer,
      $$ProductionDaysTableAnnotationComposer,
      $$ProductionDaysTableCreateCompanionBuilder,
      $$ProductionDaysTableUpdateCompanionBuilder,
      (
        ProductionDayRow,
        BaseReferences<_$AppDatabase, $ProductionDaysTable, ProductionDayRow>,
      ),
      ProductionDayRow,
      PrefetchHooks Function()
    >;
typedef $$LossReportsTableCreateCompanionBuilder =
    LossReportsCompanion Function({
      required String id,
      required String startTime,
      required String endTime,
      Value<String> mode,
      Value<double?> totalFeedLiters,
      Value<double?> totalProductLiters,
      Value<double?> lossPercent,
      Value<String> flag,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LossReportsTableUpdateCompanionBuilder =
    LossReportsCompanion Function({
      Value<String> id,
      Value<String> startTime,
      Value<String> endTime,
      Value<String> mode,
      Value<double?> totalFeedLiters,
      Value<double?> totalProductLiters,
      Value<double?> lossPercent,
      Value<String> flag,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LossReportsTableFilterComposer
    extends Composer<_$AppDatabase, $LossReportsTable> {
  $$LossReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flag => $composableBuilder(
    column: $table.flag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LossReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $LossReportsTable> {
  $$LossReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flag => $composableBuilder(
    column: $table.flag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LossReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LossReportsTable> {
  $$LossReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<String> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<double> get totalFeedLiters => $composableBuilder(
    column: $table.totalFeedLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalProductLiters => $composableBuilder(
    column: $table.totalProductLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lossPercent => $composableBuilder(
    column: $table.lossPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flag =>
      $composableBuilder(column: $table.flag, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LossReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LossReportsTable,
          LossReportRow,
          $$LossReportsTableFilterComposer,
          $$LossReportsTableOrderingComposer,
          $$LossReportsTableAnnotationComposer,
          $$LossReportsTableCreateCompanionBuilder,
          $$LossReportsTableUpdateCompanionBuilder,
          (
            LossReportRow,
            BaseReferences<_$AppDatabase, $LossReportsTable, LossReportRow>,
          ),
          LossReportRow,
          PrefetchHooks Function()
        > {
  $$LossReportsTableTableManager(_$AppDatabase db, $LossReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LossReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LossReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LossReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> startTime = const Value.absent(),
                Value<String> endTime = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<double?> totalFeedLiters = const Value.absent(),
                Value<double?> totalProductLiters = const Value.absent(),
                Value<double?> lossPercent = const Value.absent(),
                Value<String> flag = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LossReportsCompanion(
                id: id,
                startTime: startTime,
                endTime: endTime,
                mode: mode,
                totalFeedLiters: totalFeedLiters,
                totalProductLiters: totalProductLiters,
                lossPercent: lossPercent,
                flag: flag,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String startTime,
                required String endTime,
                Value<String> mode = const Value.absent(),
                Value<double?> totalFeedLiters = const Value.absent(),
                Value<double?> totalProductLiters = const Value.absent(),
                Value<double?> lossPercent = const Value.absent(),
                Value<String> flag = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LossReportsCompanion.insert(
                id: id,
                startTime: startTime,
                endTime: endTime,
                mode: mode,
                totalFeedLiters: totalFeedLiters,
                totalProductLiters: totalProductLiters,
                lossPercent: lossPercent,
                flag: flag,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LossReportsTable, LossReportRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LossReportsTable,
                    LossReportRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LossReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LossReportsTable,
      LossReportRow,
      $$LossReportsTableFilterComposer,
      $$LossReportsTableOrderingComposer,
      $$LossReportsTableAnnotationComposer,
      $$LossReportsTableCreateCompanionBuilder,
      $$LossReportsTableUpdateCompanionBuilder,
      (
        LossReportRow,
        BaseReferences<_$AppDatabase, $LossReportsTable, LossReportRow>,
      ),
      LossReportRow,
      PrefetchHooks Function()
    >;
typedef $$ChemicalsTableCreateCompanionBuilder = ChemicalsCompanion Function({
  required String id,
  required String name,
  required double densityKgL,
  required double activeFractionPercent,
  Value<double> elementFactor,
  Value<String> basisStreamName,
  Value<double> targetWtPpm,
  Value<double> minPpm,
  Value<double> maxPpm,
  Value<String> payloadJson,
  Value<int> rowid,
});
typedef $$ChemicalsTableUpdateCompanionBuilder = ChemicalsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<double> densityKgL,
  Value<double> activeFractionPercent,
  Value<double> elementFactor,
  Value<String> basisStreamName,
  Value<double> targetWtPpm,
  Value<double> minPpm,
  Value<double> maxPpm,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$ChemicalsTableFilterComposer
    extends Composer<_$AppDatabase, $ChemicalsTable> {
  $$ChemicalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get densityKgL => $composableBuilder(
    column: $table.densityKgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get activeFractionPercent => $composableBuilder(
    column: $table.activeFractionPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get elementFactor => $composableBuilder(
    column: $table.elementFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basisStreamName => $composableBuilder(
    column: $table.basisStreamName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetWtPpm => $composableBuilder(
    column: $table.targetWtPpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minPpm => $composableBuilder(
    column: $table.minPpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPpm => $composableBuilder(
    column: $table.maxPpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChemicalsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChemicalsTable> {
  $$ChemicalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get densityKgL => $composableBuilder(
    column: $table.densityKgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get activeFractionPercent => $composableBuilder(
    column: $table.activeFractionPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get elementFactor => $composableBuilder(
    column: $table.elementFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basisStreamName => $composableBuilder(
    column: $table.basisStreamName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetWtPpm => $composableBuilder(
    column: $table.targetWtPpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minPpm => $composableBuilder(
    column: $table.minPpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPpm => $composableBuilder(
    column: $table.maxPpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChemicalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChemicalsTable> {
  $$ChemicalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get densityKgL => $composableBuilder(
    column: $table.densityKgL,
    builder: (column) => column,
  );

  GeneratedColumn<double> get activeFractionPercent => $composableBuilder(
    column: $table.activeFractionPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get elementFactor => $composableBuilder(
    column: $table.elementFactor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get basisStreamName => $composableBuilder(
    column: $table.basisStreamName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetWtPpm => $composableBuilder(
    column: $table.targetWtPpm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minPpm =>
      $composableBuilder(column: $table.minPpm, builder: (column) => column);

  GeneratedColumn<double> get maxPpm =>
      $composableBuilder(column: $table.maxPpm, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$ChemicalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChemicalsTable,
          ChemicalRow,
          $$ChemicalsTableFilterComposer,
          $$ChemicalsTableOrderingComposer,
          $$ChemicalsTableAnnotationComposer,
          $$ChemicalsTableCreateCompanionBuilder,
          $$ChemicalsTableUpdateCompanionBuilder,
          (
            ChemicalRow,
            BaseReferences<_$AppDatabase, $ChemicalsTable, ChemicalRow>,
          ),
          ChemicalRow,
          PrefetchHooks Function()
        > {
  $$ChemicalsTableTableManager(_$AppDatabase db, $ChemicalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChemicalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChemicalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChemicalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> densityKgL = const Value.absent(),
                Value<double> activeFractionPercent = const Value.absent(),
                Value<double> elementFactor = const Value.absent(),
                Value<String> basisStreamName = const Value.absent(),
                Value<double> targetWtPpm = const Value.absent(),
                Value<double> minPpm = const Value.absent(),
                Value<double> maxPpm = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChemicalsCompanion(
                id: id,
                name: name,
                densityKgL: densityKgL,
                activeFractionPercent: activeFractionPercent,
                elementFactor: elementFactor,
                basisStreamName: basisStreamName,
                targetWtPpm: targetWtPpm,
                minPpm: minPpm,
                maxPpm: maxPpm,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required double densityKgL,
                required double activeFractionPercent,
                Value<double> elementFactor = const Value.absent(),
                Value<String> basisStreamName = const Value.absent(),
                Value<double> targetWtPpm = const Value.absent(),
                Value<double> minPpm = const Value.absent(),
                Value<double> maxPpm = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChemicalsCompanion.insert(
                id: id,
                name: name,
                densityKgL: densityKgL,
                activeFractionPercent: activeFractionPercent,
                elementFactor: elementFactor,
                basisStreamName: basisStreamName,
                targetWtPpm: targetWtPpm,
                minPpm: minPpm,
                maxPpm: maxPpm,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChemicalsTable, ChemicalRow>(table),
                  BaseReferences<_$AppDatabase, $ChemicalsTable, ChemicalRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChemicalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChemicalsTable,
      ChemicalRow,
      $$ChemicalsTableFilterComposer,
      $$ChemicalsTableOrderingComposer,
      $$ChemicalsTableAnnotationComposer,
      $$ChemicalsTableCreateCompanionBuilder,
      $$ChemicalsTableUpdateCompanionBuilder,
      (
        ChemicalRow,
        BaseReferences<_$AppDatabase, $ChemicalsTable, ChemicalRow>,
      ),
      ChemicalRow,
      PrefetchHooks Function()
    >;
typedef $$DosingTanksTableCreateCompanionBuilder =
    DosingTanksCompanion Function({
      required String id,
      required String name,
      required double diameterMm,
      required double heightMm,
      Value<double?> overrideLitresPerMm,
      Value<String> linkedChemicalName,
      Value<String> payloadJson,
      Value<int> rowid,
    });
typedef $$DosingTanksTableUpdateCompanionBuilder =
    DosingTanksCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<double> diameterMm,
      Value<double> heightMm,
      Value<double?> overrideLitresPerMm,
      Value<String> linkedChemicalName,
      Value<String> payloadJson,
      Value<int> rowid,
    });

class $$DosingTanksTableFilterComposer
    extends Composer<_$AppDatabase, $DosingTanksTable> {
  $$DosingTanksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get diameterMm => $composableBuilder(
    column: $table.diameterMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overrideLitresPerMm => $composableBuilder(
    column: $table.overrideLitresPerMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedChemicalName => $composableBuilder(
    column: $table.linkedChemicalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DosingTanksTableOrderingComposer
    extends Composer<_$AppDatabase, $DosingTanksTable> {
  $$DosingTanksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get diameterMm => $composableBuilder(
    column: $table.diameterMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overrideLitresPerMm => $composableBuilder(
    column: $table.overrideLitresPerMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedChemicalName => $composableBuilder(
    column: $table.linkedChemicalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DosingTanksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DosingTanksTable> {
  $$DosingTanksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get diameterMm => $composableBuilder(
    column: $table.diameterMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get heightMm =>
      $composableBuilder(column: $table.heightMm, builder: (column) => column);

  GeneratedColumn<double> get overrideLitresPerMm => $composableBuilder(
    column: $table.overrideLitresPerMm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedChemicalName => $composableBuilder(
    column: $table.linkedChemicalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$DosingTanksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DosingTanksTable,
          DosingTankRow,
          $$DosingTanksTableFilterComposer,
          $$DosingTanksTableOrderingComposer,
          $$DosingTanksTableAnnotationComposer,
          $$DosingTanksTableCreateCompanionBuilder,
          $$DosingTanksTableUpdateCompanionBuilder,
          (
            DosingTankRow,
            BaseReferences<_$AppDatabase, $DosingTanksTable, DosingTankRow>,
          ),
          DosingTankRow,
          PrefetchHooks Function()
        > {
  $$DosingTanksTableTableManager(_$AppDatabase db, $DosingTanksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DosingTanksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DosingTanksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DosingTanksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> diameterMm = const Value.absent(),
                Value<double> heightMm = const Value.absent(),
                Value<double?> overrideLitresPerMm = const Value.absent(),
                Value<String> linkedChemicalName = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DosingTanksCompanion(
                id: id,
                name: name,
                diameterMm: diameterMm,
                heightMm: heightMm,
                overrideLitresPerMm: overrideLitresPerMm,
                linkedChemicalName: linkedChemicalName,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required double diameterMm,
                required double heightMm,
                Value<double?> overrideLitresPerMm = const Value.absent(),
                Value<String> linkedChemicalName = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DosingTanksCompanion.insert(
                id: id,
                name: name,
                diameterMm: diameterMm,
                heightMm: heightMm,
                overrideLitresPerMm: overrideLitresPerMm,
                linkedChemicalName: linkedChemicalName,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DosingTanksTable, DosingTankRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DosingTanksTable,
                    DosingTankRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DosingTanksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DosingTanksTable,
      DosingTankRow,
      $$DosingTanksTableFilterComposer,
      $$DosingTanksTableOrderingComposer,
      $$DosingTanksTableAnnotationComposer,
      $$DosingTanksTableCreateCompanionBuilder,
      $$DosingTanksTableUpdateCompanionBuilder,
      (
        DosingTankRow,
        BaseReferences<_$AppDatabase, $DosingTanksTable, DosingTankRow>,
      ),
      DosingTankRow,
      PrefetchHooks Function()
    >;
typedef $$InjectionRecordsTableCreateCompanionBuilder =
    InjectionRecordsCompanion Function({
      required String id,
      required String dateStr,
      required String chemicalName,
      required String tankName,
      Value<double?> dosingLitersPerHour,
      Value<double?> dosingMmPerDay,
      Value<double?> basisStreamKgHr,
      Value<double?> wtPpm,
      Value<String> status,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$InjectionRecordsTableUpdateCompanionBuilder =
    InjectionRecordsCompanion Function({
      Value<String> id,
      Value<String> dateStr,
      Value<String> chemicalName,
      Value<String> tankName,
      Value<double?> dosingLitersPerHour,
      Value<double?> dosingMmPerDay,
      Value<double?> basisStreamKgHr,
      Value<double?> wtPpm,
      Value<String> status,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$InjectionRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $InjectionRecordsTable> {
  $$InjectionRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chemicalName => $composableBuilder(
    column: $table.chemicalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dosingLitersPerHour => $composableBuilder(
    column: $table.dosingLitersPerHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dosingMmPerDay => $composableBuilder(
    column: $table.dosingMmPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get basisStreamKgHr => $composableBuilder(
    column: $table.basisStreamKgHr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wtPpm => $composableBuilder(
    column: $table.wtPpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InjectionRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $InjectionRecordsTable> {
  $$InjectionRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chemicalName => $composableBuilder(
    column: $table.chemicalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dosingLitersPerHour => $composableBuilder(
    column: $table.dosingLitersPerHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dosingMmPerDay => $composableBuilder(
    column: $table.dosingMmPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get basisStreamKgHr => $composableBuilder(
    column: $table.basisStreamKgHr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wtPpm => $composableBuilder(
    column: $table.wtPpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InjectionRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InjectionRecordsTable> {
  $$InjectionRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateStr =>
      $composableBuilder(column: $table.dateStr, builder: (column) => column);

  GeneratedColumn<String> get chemicalName => $composableBuilder(
    column: $table.chemicalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<double> get dosingLitersPerHour => $composableBuilder(
    column: $table.dosingLitersPerHour,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dosingMmPerDay => $composableBuilder(
    column: $table.dosingMmPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get basisStreamKgHr => $composableBuilder(
    column: $table.basisStreamKgHr,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wtPpm =>
      $composableBuilder(column: $table.wtPpm, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InjectionRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InjectionRecordsTable,
          InjectionRecordRow,
          $$InjectionRecordsTableFilterComposer,
          $$InjectionRecordsTableOrderingComposer,
          $$InjectionRecordsTableAnnotationComposer,
          $$InjectionRecordsTableCreateCompanionBuilder,
          $$InjectionRecordsTableUpdateCompanionBuilder,
          (
            InjectionRecordRow,
            BaseReferences<
              _$AppDatabase,
              $InjectionRecordsTable,
              InjectionRecordRow
            >,
          ),
          InjectionRecordRow,
          PrefetchHooks Function()
        > {
  $$InjectionRecordsTableTableManager(
    _$AppDatabase db,
    $InjectionRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InjectionRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InjectionRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InjectionRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateStr = const Value.absent(),
                Value<String> chemicalName = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<double?> dosingLitersPerHour = const Value.absent(),
                Value<double?> dosingMmPerDay = const Value.absent(),
                Value<double?> basisStreamKgHr = const Value.absent(),
                Value<double?> wtPpm = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjectionRecordsCompanion(
                id: id,
                dateStr: dateStr,
                chemicalName: chemicalName,
                tankName: tankName,
                dosingLitersPerHour: dosingLitersPerHour,
                dosingMmPerDay: dosingMmPerDay,
                basisStreamKgHr: basisStreamKgHr,
                wtPpm: wtPpm,
                status: status,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateStr,
                required String chemicalName,
                required String tankName,
                Value<double?> dosingLitersPerHour = const Value.absent(),
                Value<double?> dosingMmPerDay = const Value.absent(),
                Value<double?> basisStreamKgHr = const Value.absent(),
                Value<double?> wtPpm = const Value.absent(),
                Value<String> status = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjectionRecordsCompanion.insert(
                id: id,
                dateStr: dateStr,
                chemicalName: chemicalName,
                tankName: tankName,
                dosingLitersPerHour: dosingLitersPerHour,
                dosingMmPerDay: dosingMmPerDay,
                basisStreamKgHr: basisStreamKgHr,
                wtPpm: wtPpm,
                status: status,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InjectionRecordsTable, InjectionRecordRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $InjectionRecordsTable,
                    InjectionRecordRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InjectionRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InjectionRecordsTable,
      InjectionRecordRow,
      $$InjectionRecordsTableFilterComposer,
      $$InjectionRecordsTableOrderingComposer,
      $$InjectionRecordsTableAnnotationComposer,
      $$InjectionRecordsTableCreateCompanionBuilder,
      $$InjectionRecordsTableUpdateCompanionBuilder,
      (
        InjectionRecordRow,
        BaseReferences<
          _$AppDatabase,
          $InjectionRecordsTable,
          InjectionRecordRow
        >,
      ),
      InjectionRecordRow,
      PrefetchHooks Function()
    >;
typedef $$SolutionPresetsTableCreateCompanionBuilder =
    SolutionPresetsCompanion Function({
      required String id,
      required String name,
      required String neatChemicalName,
      required double neatDensityKgL,
      required String solventName,
      required double strengthPercent,
      Value<String> basis,
      Value<String> defaultTankName,
      Value<double> drumSizeKg,
      Value<String> payloadJson,
      Value<int> rowid,
    });
typedef $$SolutionPresetsTableUpdateCompanionBuilder =
    SolutionPresetsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> neatChemicalName,
      Value<double> neatDensityKgL,
      Value<String> solventName,
      Value<double> strengthPercent,
      Value<String> basis,
      Value<String> defaultTankName,
      Value<double> drumSizeKg,
      Value<String> payloadJson,
      Value<int> rowid,
    });

class $$SolutionPresetsTableFilterComposer
    extends Composer<_$AppDatabase, $SolutionPresetsTable> {
  $$SolutionPresetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get neatChemicalName => $composableBuilder(
    column: $table.neatChemicalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get neatDensityKgL => $composableBuilder(
    column: $table.neatDensityKgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get solventName => $composableBuilder(
    column: $table.solventName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strengthPercent => $composableBuilder(
    column: $table.strengthPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultTankName => $composableBuilder(
    column: $table.defaultTankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get drumSizeKg => $composableBuilder(
    column: $table.drumSizeKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SolutionPresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $SolutionPresetsTable> {
  $$SolutionPresetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get neatChemicalName => $composableBuilder(
    column: $table.neatChemicalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get neatDensityKgL => $composableBuilder(
    column: $table.neatDensityKgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get solventName => $composableBuilder(
    column: $table.solventName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strengthPercent => $composableBuilder(
    column: $table.strengthPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultTankName => $composableBuilder(
    column: $table.defaultTankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get drumSizeKg => $composableBuilder(
    column: $table.drumSizeKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SolutionPresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolutionPresetsTable> {
  $$SolutionPresetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get neatChemicalName => $composableBuilder(
    column: $table.neatChemicalName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get neatDensityKgL => $composableBuilder(
    column: $table.neatDensityKgL,
    builder: (column) => column,
  );

  GeneratedColumn<String> get solventName => $composableBuilder(
    column: $table.solventName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get strengthPercent => $composableBuilder(
    column: $table.strengthPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get basis =>
      $composableBuilder(column: $table.basis, builder: (column) => column);

  GeneratedColumn<String> get defaultTankName => $composableBuilder(
    column: $table.defaultTankName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get drumSizeKg => $composableBuilder(
    column: $table.drumSizeKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$SolutionPresetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolutionPresetsTable,
          SolutionPresetRow,
          $$SolutionPresetsTableFilterComposer,
          $$SolutionPresetsTableOrderingComposer,
          $$SolutionPresetsTableAnnotationComposer,
          $$SolutionPresetsTableCreateCompanionBuilder,
          $$SolutionPresetsTableUpdateCompanionBuilder,
          (
            SolutionPresetRow,
            BaseReferences<
              _$AppDatabase,
              $SolutionPresetsTable,
              SolutionPresetRow
            >,
          ),
          SolutionPresetRow,
          PrefetchHooks Function()
        > {
  $$SolutionPresetsTableTableManager(
    _$AppDatabase db,
    $SolutionPresetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolutionPresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SolutionPresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SolutionPresetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> neatChemicalName = const Value.absent(),
                Value<double> neatDensityKgL = const Value.absent(),
                Value<String> solventName = const Value.absent(),
                Value<double> strengthPercent = const Value.absent(),
                Value<String> basis = const Value.absent(),
                Value<String> defaultTankName = const Value.absent(),
                Value<double> drumSizeKg = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SolutionPresetsCompanion(
                id: id,
                name: name,
                neatChemicalName: neatChemicalName,
                neatDensityKgL: neatDensityKgL,
                solventName: solventName,
                strengthPercent: strengthPercent,
                basis: basis,
                defaultTankName: defaultTankName,
                drumSizeKg: drumSizeKg,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String neatChemicalName,
                required double neatDensityKgL,
                required String solventName,
                required double strengthPercent,
                Value<String> basis = const Value.absent(),
                Value<String> defaultTankName = const Value.absent(),
                Value<double> drumSizeKg = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SolutionPresetsCompanion.insert(
                id: id,
                name: name,
                neatChemicalName: neatChemicalName,
                neatDensityKgL: neatDensityKgL,
                solventName: solventName,
                strengthPercent: strengthPercent,
                basis: basis,
                defaultTankName: defaultTankName,
                drumSizeKg: drumSizeKg,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SolutionPresetsTable, SolutionPresetRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SolutionPresetsTable,
                    SolutionPresetRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SolutionPresetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolutionPresetsTable,
      SolutionPresetRow,
      $$SolutionPresetsTableFilterComposer,
      $$SolutionPresetsTableOrderingComposer,
      $$SolutionPresetsTableAnnotationComposer,
      $$SolutionPresetsTableCreateCompanionBuilder,
      $$SolutionPresetsTableUpdateCompanionBuilder,
      (
        SolutionPresetRow,
        BaseReferences<_$AppDatabase, $SolutionPresetsTable, SolutionPresetRow>,
      ),
      SolutionPresetRow,
      PrefetchHooks Function()
    >;
typedef $$SolutionBatchesTableCreateCompanionBuilder =
    SolutionBatchesCompanion Function({
      required String id,
      required String dateTimeStr,
      required String presetName,
      Value<double?> plannedStrengthPercent,
      Value<double?> actualStrengthPercent,
      Value<double?> neatVolumeLiters,
      Value<double?> solventVolumeLiters,
      Value<double?> totalVolumeLiters,
      Value<String> tankName,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SolutionBatchesTableUpdateCompanionBuilder =
    SolutionBatchesCompanion Function({
      Value<String> id,
      Value<String> dateTimeStr,
      Value<String> presetName,
      Value<double?> plannedStrengthPercent,
      Value<double?> actualStrengthPercent,
      Value<double?> neatVolumeLiters,
      Value<double?> solventVolumeLiters,
      Value<double?> totalVolumeLiters,
      Value<String> tankName,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SolutionBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $SolutionBatchesTable> {
  $$SolutionBatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get presetName => $composableBuilder(
    column: $table.presetName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get plannedStrengthPercent => $composableBuilder(
    column: $table.plannedStrengthPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualStrengthPercent => $composableBuilder(
    column: $table.actualStrengthPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get neatVolumeLiters => $composableBuilder(
    column: $table.neatVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get solventVolumeLiters => $composableBuilder(
    column: $table.solventVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalVolumeLiters => $composableBuilder(
    column: $table.totalVolumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SolutionBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $SolutionBatchesTable> {
  $$SolutionBatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get presetName => $composableBuilder(
    column: $table.presetName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get plannedStrengthPercent => $composableBuilder(
    column: $table.plannedStrengthPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualStrengthPercent => $composableBuilder(
    column: $table.actualStrengthPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get neatVolumeLiters => $composableBuilder(
    column: $table.neatVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get solventVolumeLiters => $composableBuilder(
    column: $table.solventVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalVolumeLiters => $composableBuilder(
    column: $table.totalVolumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SolutionBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolutionBatchesTable> {
  $$SolutionBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get presetName => $composableBuilder(
    column: $table.presetName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get plannedStrengthPercent => $composableBuilder(
    column: $table.plannedStrengthPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get actualStrengthPercent => $composableBuilder(
    column: $table.actualStrengthPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get neatVolumeLiters => $composableBuilder(
    column: $table.neatVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get solventVolumeLiters => $composableBuilder(
    column: $table.solventVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalVolumeLiters => $composableBuilder(
    column: $table.totalVolumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SolutionBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolutionBatchesTable,
          SolutionBatchRow,
          $$SolutionBatchesTableFilterComposer,
          $$SolutionBatchesTableOrderingComposer,
          $$SolutionBatchesTableAnnotationComposer,
          $$SolutionBatchesTableCreateCompanionBuilder,
          $$SolutionBatchesTableUpdateCompanionBuilder,
          (
            SolutionBatchRow,
            BaseReferences<
              _$AppDatabase,
              $SolutionBatchesTable,
              SolutionBatchRow
            >,
          ),
          SolutionBatchRow,
          PrefetchHooks Function()
        > {
  $$SolutionBatchesTableTableManager(
    _$AppDatabase db,
    $SolutionBatchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolutionBatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SolutionBatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SolutionBatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateTimeStr = const Value.absent(),
                Value<String> presetName = const Value.absent(),
                Value<double?> plannedStrengthPercent = const Value.absent(),
                Value<double?> actualStrengthPercent = const Value.absent(),
                Value<double?> neatVolumeLiters = const Value.absent(),
                Value<double?> solventVolumeLiters = const Value.absent(),
                Value<double?> totalVolumeLiters = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SolutionBatchesCompanion(
                id: id,
                dateTimeStr: dateTimeStr,
                presetName: presetName,
                plannedStrengthPercent: plannedStrengthPercent,
                actualStrengthPercent: actualStrengthPercent,
                neatVolumeLiters: neatVolumeLiters,
                solventVolumeLiters: solventVolumeLiters,
                totalVolumeLiters: totalVolumeLiters,
                tankName: tankName,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateTimeStr,
                required String presetName,
                Value<double?> plannedStrengthPercent = const Value.absent(),
                Value<double?> actualStrengthPercent = const Value.absent(),
                Value<double?> neatVolumeLiters = const Value.absent(),
                Value<double?> solventVolumeLiters = const Value.absent(),
                Value<double?> totalVolumeLiters = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SolutionBatchesCompanion.insert(
                id: id,
                dateTimeStr: dateTimeStr,
                presetName: presetName,
                plannedStrengthPercent: plannedStrengthPercent,
                actualStrengthPercent: actualStrengthPercent,
                neatVolumeLiters: neatVolumeLiters,
                solventVolumeLiters: solventVolumeLiters,
                totalVolumeLiters: totalVolumeLiters,
                tankName: tankName,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SolutionBatchesTable, SolutionBatchRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SolutionBatchesTable,
                    SolutionBatchRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SolutionBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolutionBatchesTable,
      SolutionBatchRow,
      $$SolutionBatchesTableFilterComposer,
      $$SolutionBatchesTableOrderingComposer,
      $$SolutionBatchesTableAnnotationComposer,
      $$SolutionBatchesTableCreateCompanionBuilder,
      $$SolutionBatchesTableUpdateCompanionBuilder,
      (
        SolutionBatchRow,
        BaseReferences<_$AppDatabase, $SolutionBatchesTable, SolutionBatchRow>,
      ),
      SolutionBatchRow,
      PrefetchHooks Function()
    >;
typedef $$CruBedsTableCreateCompanionBuilder = CruBedsCompanion Function({
  required String id,
  required String name,
  required double catalystWeightTonnes,
  Value<double> inletTempC,
  Value<double> outletTempC,
  Value<int> sortOrder,
  Value<String> payloadJson,
  Value<int> rowid,
});
typedef $$CruBedsTableUpdateCompanionBuilder = CruBedsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<double> catalystWeightTonnes,
  Value<double> inletTempC,
  Value<double> outletTempC,
  Value<int> sortOrder,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$CruBedsTableFilterComposer
    extends Composer<_$AppDatabase, $CruBedsTable> {
  $$CruBedsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get catalystWeightTonnes => $composableBuilder(
    column: $table.catalystWeightTonnes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get inletTempC => $composableBuilder(
    column: $table.inletTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get outletTempC => $composableBuilder(
    column: $table.outletTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CruBedsTableOrderingComposer
    extends Composer<_$AppDatabase, $CruBedsTable> {
  $$CruBedsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get catalystWeightTonnes => $composableBuilder(
    column: $table.catalystWeightTonnes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get inletTempC => $composableBuilder(
    column: $table.inletTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get outletTempC => $composableBuilder(
    column: $table.outletTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CruBedsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CruBedsTable> {
  $$CruBedsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get catalystWeightTonnes => $composableBuilder(
    column: $table.catalystWeightTonnes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get inletTempC => $composableBuilder(
    column: $table.inletTempC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get outletTempC => $composableBuilder(
    column: $table.outletTempC,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$CruBedsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CruBedsTable,
          CruBedRow,
          $$CruBedsTableFilterComposer,
          $$CruBedsTableOrderingComposer,
          $$CruBedsTableAnnotationComposer,
          $$CruBedsTableCreateCompanionBuilder,
          $$CruBedsTableUpdateCompanionBuilder,
          (CruBedRow, BaseReferences<_$AppDatabase, $CruBedsTable, CruBedRow>),
          CruBedRow,
          PrefetchHooks Function()
        > {
  $$CruBedsTableTableManager(_$AppDatabase db, $CruBedsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CruBedsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CruBedsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CruBedsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> catalystWeightTonnes = const Value.absent(),
                Value<double> inletTempC = const Value.absent(),
                Value<double> outletTempC = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CruBedsCompanion(
                id: id,
                name: name,
                catalystWeightTonnes: catalystWeightTonnes,
                inletTempC: inletTempC,
                outletTempC: outletTempC,
                sortOrder: sortOrder,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required double catalystWeightTonnes,
                Value<double> inletTempC = const Value.absent(),
                Value<double> outletTempC = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CruBedsCompanion.insert(
                id: id,
                name: name,
                catalystWeightTonnes: catalystWeightTonnes,
                inletTempC: inletTempC,
                outletTempC: outletTempC,
                sortOrder: sortOrder,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CruBedsTable, CruBedRow>(table),
                  BaseReferences<_$AppDatabase, $CruBedsTable, CruBedRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CruBedsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CruBedsTable,
      CruBedRow,
      $$CruBedsTableFilterComposer,
      $$CruBedsTableOrderingComposer,
      $$CruBedsTableAnnotationComposer,
      $$CruBedsTableCreateCompanionBuilder,
      $$CruBedsTableUpdateCompanionBuilder,
      (CruBedRow, BaseReferences<_$AppDatabase, $CruBedsTable, CruBedRow>),
      CruBedRow,
      PrefetchHooks Function()
    >;
typedef $$CruRecordsTableCreateCompanionBuilder = CruRecordsCompanion Function({
  required String id,
  required String dateTimeStr,
  Value<double?> ronClear,
  Value<double?> actualWait,
  Value<double?> correctedSorWait,
  Value<double?> activityLoss,
  required String payloadJson,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CruRecordsTableUpdateCompanionBuilder = CruRecordsCompanion Function({
  Value<String> id,
  Value<String> dateTimeStr,
  Value<double?> ronClear,
  Value<double?> actualWait,
  Value<double?> correctedSorWait,
  Value<double?> activityLoss,
  Value<String> payloadJson,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CruRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CruRecordsTable> {
  $$CruRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ronClear => $composableBuilder(
    column: $table.ronClear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualWait => $composableBuilder(
    column: $table.actualWait,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get correctedSorWait => $composableBuilder(
    column: $table.correctedSorWait,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get activityLoss => $composableBuilder(
    column: $table.activityLoss,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CruRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CruRecordsTable> {
  $$CruRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ronClear => $composableBuilder(
    column: $table.ronClear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualWait => $composableBuilder(
    column: $table.actualWait,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get correctedSorWait => $composableBuilder(
    column: $table.correctedSorWait,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get activityLoss => $composableBuilder(
    column: $table.activityLoss,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CruRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CruRecordsTable> {
  $$CruRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ronClear =>
      $composableBuilder(column: $table.ronClear, builder: (column) => column);

  GeneratedColumn<double> get actualWait => $composableBuilder(
    column: $table.actualWait,
    builder: (column) => column,
  );

  GeneratedColumn<double> get correctedSorWait => $composableBuilder(
    column: $table.correctedSorWait,
    builder: (column) => column,
  );

  GeneratedColumn<double> get activityLoss => $composableBuilder(
    column: $table.activityLoss,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CruRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CruRecordsTable,
          CruRecordRow,
          $$CruRecordsTableFilterComposer,
          $$CruRecordsTableOrderingComposer,
          $$CruRecordsTableAnnotationComposer,
          $$CruRecordsTableCreateCompanionBuilder,
          $$CruRecordsTableUpdateCompanionBuilder,
          (
            CruRecordRow,
            BaseReferences<_$AppDatabase, $CruRecordsTable, CruRecordRow>,
          ),
          CruRecordRow,
          PrefetchHooks Function()
        > {
  $$CruRecordsTableTableManager(_$AppDatabase db, $CruRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CruRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CruRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CruRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateTimeStr = const Value.absent(),
                Value<double?> ronClear = const Value.absent(),
                Value<double?> actualWait = const Value.absent(),
                Value<double?> correctedSorWait = const Value.absent(),
                Value<double?> activityLoss = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CruRecordsCompanion(
                id: id,
                dateTimeStr: dateTimeStr,
                ronClear: ronClear,
                actualWait: actualWait,
                correctedSorWait: correctedSorWait,
                activityLoss: activityLoss,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateTimeStr,
                Value<double?> ronClear = const Value.absent(),
                Value<double?> actualWait = const Value.absent(),
                Value<double?> correctedSorWait = const Value.absent(),
                Value<double?> activityLoss = const Value.absent(),
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CruRecordsCompanion.insert(
                id: id,
                dateTimeStr: dateTimeStr,
                ronClear: ronClear,
                actualWait: actualWait,
                correctedSorWait: correctedSorWait,
                activityLoss: activityLoss,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CruRecordsTable, CruRecordRow>(table),
                  BaseReferences<_$AppDatabase, $CruRecordsTable, CruRecordRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CruRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CruRecordsTable,
      CruRecordRow,
      $$CruRecordsTableFilterComposer,
      $$CruRecordsTableOrderingComposer,
      $$CruRecordsTableAnnotationComposer,
      $$CruRecordsTableCreateCompanionBuilder,
      $$CruRecordsTableUpdateCompanionBuilder,
      (
        CruRecordRow,
        BaseReferences<_$AppDatabase, $CruRecordsTable, CruRecordRow>,
      ),
      CruRecordRow,
      PrefetchHooks Function()
    >;
typedef $$N2ReadingsTableCreateCompanionBuilder = N2ReadingsCompanion Function({
  required String id,
  required String tankName,
  required double heightMm,
  required double volume,
  Value<String> dateTimeStr,
  Value<String> payloadJson,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$N2ReadingsTableUpdateCompanionBuilder = N2ReadingsCompanion Function({
  Value<String> id,
  Value<String> tankName,
  Value<double> heightMm,
  Value<double> volume,
  Value<String> dateTimeStr,
  Value<String> payloadJson,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$N2ReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $N2ReadingsTable> {
  $$N2ReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$N2ReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $N2ReadingsTable> {
  $$N2ReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$N2ReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $N2ReadingsTable> {
  $$N2ReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<double> get heightMm =>
      $composableBuilder(column: $table.heightMm, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$N2ReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $N2ReadingsTable,
          N2ReadingRow,
          $$N2ReadingsTableFilterComposer,
          $$N2ReadingsTableOrderingComposer,
          $$N2ReadingsTableAnnotationComposer,
          $$N2ReadingsTableCreateCompanionBuilder,
          $$N2ReadingsTableUpdateCompanionBuilder,
          (
            N2ReadingRow,
            BaseReferences<_$AppDatabase, $N2ReadingsTable, N2ReadingRow>,
          ),
          N2ReadingRow,
          PrefetchHooks Function()
        > {
  $$N2ReadingsTableTableManager(_$AppDatabase db, $N2ReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$N2ReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$N2ReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$N2ReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<double> heightMm = const Value.absent(),
                Value<double> volume = const Value.absent(),
                Value<String> dateTimeStr = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => N2ReadingsCompanion(
                id: id,
                tankName: tankName,
                heightMm: heightMm,
                volume: volume,
                dateTimeStr: dateTimeStr,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankName,
                required double heightMm,
                required double volume,
                Value<String> dateTimeStr = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => N2ReadingsCompanion.insert(
                id: id,
                tankName: tankName,
                heightMm: heightMm,
                volume: volume,
                dateTimeStr: dateTimeStr,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$N2ReadingsTable, N2ReadingRow>(table),
                  BaseReferences<_$AppDatabase, $N2ReadingsTable, N2ReadingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$N2ReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $N2ReadingsTable,
      N2ReadingRow,
      $$N2ReadingsTableFilterComposer,
      $$N2ReadingsTableOrderingComposer,
      $$N2ReadingsTableAnnotationComposer,
      $$N2ReadingsTableCreateCompanionBuilder,
      $$N2ReadingsTableUpdateCompanionBuilder,
      (
        N2ReadingRow,
        BaseReferences<_$AppDatabase, $N2ReadingsTable, N2ReadingRow>,
      ),
      N2ReadingRow,
      PrefetchHooks Function()
    >;
typedef $$N2CalibrationRowsTableCreateCompanionBuilder =
    N2CalibrationRowsCompanion Function({
      Value<int> id,
      required String tankName,
      required double heightMm,
      required double volume,
    });
typedef $$N2CalibrationRowsTableUpdateCompanionBuilder =
    N2CalibrationRowsCompanion Function({
      Value<int> id,
      Value<String> tankName,
      Value<double> heightMm,
      Value<double> volume,
    });

class $$N2CalibrationRowsTableFilterComposer
    extends Composer<_$AppDatabase, $N2CalibrationRowsTable> {
  $$N2CalibrationRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );
}

class $$N2CalibrationRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $N2CalibrationRowsTable> {
  $$N2CalibrationRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$N2CalibrationRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $N2CalibrationRowsTable> {
  $$N2CalibrationRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<double> get heightMm =>
      $composableBuilder(column: $table.heightMm, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);
}

class $$N2CalibrationRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $N2CalibrationRowsTable,
          N2CalibrationRowData,
          $$N2CalibrationRowsTableFilterComposer,
          $$N2CalibrationRowsTableOrderingComposer,
          $$N2CalibrationRowsTableAnnotationComposer,
          $$N2CalibrationRowsTableCreateCompanionBuilder,
          $$N2CalibrationRowsTableUpdateCompanionBuilder,
          (
            N2CalibrationRowData,
            BaseReferences<
              _$AppDatabase,
              $N2CalibrationRowsTable,
              N2CalibrationRowData
            >,
          ),
          N2CalibrationRowData,
          PrefetchHooks Function()
        > {
  $$N2CalibrationRowsTableTableManager(
    _$AppDatabase db,
    $N2CalibrationRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$N2CalibrationRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$N2CalibrationRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$N2CalibrationRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<double> heightMm = const Value.absent(),
                Value<double> volume = const Value.absent(),
              }) => N2CalibrationRowsCompanion(
                id: id,
                tankName: tankName,
                heightMm: heightMm,
                volume: volume,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tankName,
                required double heightMm,
                required double volume,
              }) => N2CalibrationRowsCompanion.insert(
                id: id,
                tankName: tankName,
                heightMm: heightMm,
                volume: volume,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$N2CalibrationRowsTable, N2CalibrationRowData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $N2CalibrationRowsTable,
                    N2CalibrationRowData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$N2CalibrationRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $N2CalibrationRowsTable,
      N2CalibrationRowData,
      $$N2CalibrationRowsTableFilterComposer,
      $$N2CalibrationRowsTableOrderingComposer,
      $$N2CalibrationRowsTableAnnotationComposer,
      $$N2CalibrationRowsTableCreateCompanionBuilder,
      $$N2CalibrationRowsTableUpdateCompanionBuilder,
      (
        N2CalibrationRowData,
        BaseReferences<
          _$AppDatabase,
          $N2CalibrationRowsTable,
          N2CalibrationRowData
        >,
      ),
      N2CalibrationRowData,
      PrefetchHooks Function()
    >;
typedef $$ReadingLogsTableCreateCompanionBuilder =
    ReadingLogsCompanion Function({
      required String id,
      required String tankName,
      required String dateTimeStr,
      required String payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ReadingLogsTableUpdateCompanionBuilder =
    ReadingLogsCompanion Function({
      Value<String> id,
      Value<String> tankName,
      Value<String> dateTimeStr,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ReadingLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingLogsTable> {
  $$ReadingLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadingLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingLogsTable> {
  $$ReadingLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankName => $composableBuilder(
    column: $table.tankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingLogsTable> {
  $$ReadingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tankName =>
      $composableBuilder(column: $table.tankName, builder: (column) => column);

  GeneratedColumn<String> get dateTimeStr => $composableBuilder(
    column: $table.dateTimeStr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReadingLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingLogsTable,
          ReadingLogRow,
          $$ReadingLogsTableFilterComposer,
          $$ReadingLogsTableOrderingComposer,
          $$ReadingLogsTableAnnotationComposer,
          $$ReadingLogsTableCreateCompanionBuilder,
          $$ReadingLogsTableUpdateCompanionBuilder,
          (
            ReadingLogRow,
            BaseReferences<_$AppDatabase, $ReadingLogsTable, ReadingLogRow>,
          ),
          ReadingLogRow,
          PrefetchHooks Function()
        > {
  $$ReadingLogsTableTableManager(_$AppDatabase db, $ReadingLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadingLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankName = const Value.absent(),
                Value<String> dateTimeStr = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingLogsCompanion(
                id: id,
                tankName: tankName,
                dateTimeStr: dateTimeStr,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankName,
                required String dateTimeStr,
                required String payloadJson,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingLogsCompanion.insert(
                id: id,
                tankName: tankName,
                dateTimeStr: dateTimeStr,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadingLogsTable, ReadingLogRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReadingLogsTable,
                    ReadingLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReadingLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingLogsTable,
      ReadingLogRow,
      $$ReadingLogsTableFilterComposer,
      $$ReadingLogsTableOrderingComposer,
      $$ReadingLogsTableAnnotationComposer,
      $$ReadingLogsTableCreateCompanionBuilder,
      $$ReadingLogsTableUpdateCompanionBuilder,
      (
        ReadingLogRow,
        BaseReferences<_$AppDatabase, $ReadingLogsTable, ReadingLogRow>,
      ),
      ReadingLogRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$TanksTableTableManager get tanks =>
      $$TanksTableTableManager(_db, _db.tanks);
  $$CalibrationRowsTableTableManager get calibrationRows =>
      $$CalibrationRowsTableTableManager(_db, _db.calibrationRows);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$BulkDipSheetsTableTableManager get bulkDipSheets =>
      $$BulkDipSheetsTableTableManager(_db, _db.bulkDipSheets);
  $$BulkDipEntriesTableTableManager get bulkDipEntries =>
      $$BulkDipEntriesTableTableManager(_db, _db.bulkDipEntries);
  $$TransferLogsTableTableManager get transferLogs =>
      $$TransferLogsTableTableManager(_db, _db.transferLogs);
  $$BlendProgramsTableTableManager get blendPrograms =>
      $$BlendProgramsTableTableManager(_db, _db.blendPrograms);
  $$BlendComponentsTableTableManager get blendComponents =>
      $$BlendComponentsTableTableManager(_db, _db.blendComponents);
  $$SavedDraftsTableTableManager get savedDrafts =>
      $$SavedDraftsTableTableManager(_db, _db.savedDrafts);
  $$ProductionDaysTableTableManager get productionDays =>
      $$ProductionDaysTableTableManager(_db, _db.productionDays);
  $$LossReportsTableTableManager get lossReports =>
      $$LossReportsTableTableManager(_db, _db.lossReports);
  $$ChemicalsTableTableManager get chemicals =>
      $$ChemicalsTableTableManager(_db, _db.chemicals);
  $$DosingTanksTableTableManager get dosingTanks =>
      $$DosingTanksTableTableManager(_db, _db.dosingTanks);
  $$InjectionRecordsTableTableManager get injectionRecords =>
      $$InjectionRecordsTableTableManager(_db, _db.injectionRecords);
  $$SolutionPresetsTableTableManager get solutionPresets =>
      $$SolutionPresetsTableTableManager(_db, _db.solutionPresets);
  $$SolutionBatchesTableTableManager get solutionBatches =>
      $$SolutionBatchesTableTableManager(_db, _db.solutionBatches);
  $$CruBedsTableTableManager get cruBeds =>
      $$CruBedsTableTableManager(_db, _db.cruBeds);
  $$CruRecordsTableTableManager get cruRecords =>
      $$CruRecordsTableTableManager(_db, _db.cruRecords);
  $$N2ReadingsTableTableManager get n2Readings =>
      $$N2ReadingsTableTableManager(_db, _db.n2Readings);
  $$N2CalibrationRowsTableTableManager get n2CalibrationRows =>
      $$N2CalibrationRowsTableTableManager(_db, _db.n2CalibrationRows);
  $$ReadingLogsTableTableManager get readingLogs =>
      $$ReadingLogsTableTableManager(_db, _db.readingLogs);
}
