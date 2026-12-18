// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CountriesTable extends Countries
    with TableInfo<$CountriesTable, Country> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CountriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [code, nameEn, nameKo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'countries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Country> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  Country map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Country(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      ),
    );
  }

  @override
  $CountriesTable createAlias(String alias) {
    return $CountriesTable(attachedDatabase, alias);
  }
}

class Country extends DataClass implements Insertable<Country> {
  final String code;
  final String nameEn;
  final String? nameKo;
  const Country({required this.code, required this.nameEn, this.nameKo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || nameKo != null) {
      map['name_ko'] = Variable<String>(nameKo);
    }
    return map;
  }

  CountriesCompanion toCompanion(bool nullToAbsent) {
    return CountriesCompanion(
      code: Value(code),
      nameEn: Value(nameEn),
      nameKo: nameKo == null && nullToAbsent
          ? const Value.absent()
          : Value(nameKo),
    );
  }

  factory Country.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Country(
      code: serializer.fromJson<String>(json['code']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameKo: serializer.fromJson<String?>(json['nameKo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameKo': serializer.toJson<String?>(nameKo),
    };
  }

  Country copyWith({
    String? code,
    String? nameEn,
    Value<String?> nameKo = const Value.absent(),
  }) => Country(
    code: code ?? this.code,
    nameEn: nameEn ?? this.nameEn,
    nameKo: nameKo.present ? nameKo.value : this.nameKo,
  );
  Country copyWithCompanion(CountriesCompanion data) {
    return Country(
      code: data.code.present ? data.code.value : this.code,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Country(')
          ..write('code: $code, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameKo: $nameKo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(code, nameEn, nameKo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Country &&
          other.code == this.code &&
          other.nameEn == this.nameEn &&
          other.nameKo == this.nameKo);
}

class CountriesCompanion extends UpdateCompanion<Country> {
  final Value<String> code;
  final Value<String> nameEn;
  final Value<String?> nameKo;
  final Value<int> rowid;
  const CountriesCompanion({
    this.code = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CountriesCompanion.insert({
    required String code,
    required String nameEn,
    this.nameKo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code),
       nameEn = Value(nameEn);
  static Insertable<Country> custom({
    Expression<String>? code,
    Expression<String>? nameEn,
    Expression<String>? nameKo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (nameEn != null) 'name_en': nameEn,
      if (nameKo != null) 'name_ko': nameKo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CountriesCompanion copyWith({
    Value<String>? code,
    Value<String>? nameEn,
    Value<String?>? nameKo,
    Value<int>? rowid,
  }) {
    return CountriesCompanion(
      code: code ?? this.code,
      nameEn: nameEn ?? this.nameEn,
      nameKo: nameKo ?? this.nameKo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CountriesCompanion(')
          ..write('code: $code, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameKo: $nameKo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatiesTable extends Treaties
    with TableInfo<$TreatiesTable, TreatyRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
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
  static const VerificationMeta _nameKoMeta = const VerificationMeta('nameKo');
  @override
  late final GeneratedColumn<String> nameKo = GeneratedColumn<String>(
    'name_ko',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abbreviationMeta = const VerificationMeta(
    'abbreviation',
  );
  @override
  late final GeneratedColumn<String> abbreviation = GeneratedColumn<String>(
    'abbreviation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adoptedDateMeta = const VerificationMeta(
    'adoptedDate',
  );
  @override
  late final GeneratedColumn<String> adoptedDate = GeneratedColumn<String>(
    'adopted_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryIntoForceDateMeta =
      const VerificationMeta('entryIntoForceDate');
  @override
  late final GeneratedColumn<String> entryIntoForceDate =
      GeneratedColumn<String>(
        'entry_into_force_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _officialUrlMeta = const VerificationMeta(
    'officialUrl',
  );
  @override
  late final GeneratedColumn<String> officialUrl = GeneratedColumn<String>(
    'official_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    code,
    name,
    nameKo,
    abbreviation,
    category,
    description,
    adoptedDate,
    entryIntoForceDate,
    officialUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treaties';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatyRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('name_ko')) {
      context.handle(
        _nameKoMeta,
        nameKo.isAcceptableOrUnknown(data['name_ko']!, _nameKoMeta),
      );
    }
    if (data.containsKey('abbreviation')) {
      context.handle(
        _abbreviationMeta,
        abbreviation.isAcceptableOrUnknown(
          data['abbreviation']!,
          _abbreviationMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('adopted_date')) {
      context.handle(
        _adoptedDateMeta,
        adoptedDate.isAcceptableOrUnknown(
          data['adopted_date']!,
          _adoptedDateMeta,
        ),
      );
    }
    if (data.containsKey('entry_into_force_date')) {
      context.handle(
        _entryIntoForceDateMeta,
        entryIntoForceDate.isAcceptableOrUnknown(
          data['entry_into_force_date']!,
          _entryIntoForceDateMeta,
        ),
      );
    }
    if (data.containsKey('official_url')) {
      context.handle(
        _officialUrlMeta,
        officialUrl.isAcceptableOrUnknown(
          data['official_url']!,
          _officialUrlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  TreatyRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatyRecord(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameKo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ko'],
      ),
      abbreviation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abbreviation'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      adoptedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adopted_date'],
      ),
      entryIntoForceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_into_force_date'],
      ),
      officialUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}official_url'],
      ),
    );
  }

  @override
  $TreatiesTable createAlias(String alias) {
    return $TreatiesTable(attachedDatabase, alias);
  }
}

class TreatyRecord extends DataClass implements Insertable<TreatyRecord> {
  final String code;
  final String name;
  final String? nameKo;
  final String? abbreviation;
  final String? category;
  final String? description;
  final String? adoptedDate;
  final String? entryIntoForceDate;
  final String? officialUrl;
  const TreatyRecord({
    required this.code,
    required this.name,
    this.nameKo,
    this.abbreviation,
    this.category,
    this.description,
    this.adoptedDate,
    this.entryIntoForceDate,
    this.officialUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || nameKo != null) {
      map['name_ko'] = Variable<String>(nameKo);
    }
    if (!nullToAbsent || abbreviation != null) {
      map['abbreviation'] = Variable<String>(abbreviation);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || adoptedDate != null) {
      map['adopted_date'] = Variable<String>(adoptedDate);
    }
    if (!nullToAbsent || entryIntoForceDate != null) {
      map['entry_into_force_date'] = Variable<String>(entryIntoForceDate);
    }
    if (!nullToAbsent || officialUrl != null) {
      map['official_url'] = Variable<String>(officialUrl);
    }
    return map;
  }

  TreatiesCompanion toCompanion(bool nullToAbsent) {
    return TreatiesCompanion(
      code: Value(code),
      name: Value(name),
      nameKo: nameKo == null && nullToAbsent
          ? const Value.absent()
          : Value(nameKo),
      abbreviation: abbreviation == null && nullToAbsent
          ? const Value.absent()
          : Value(abbreviation),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      adoptedDate: adoptedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(adoptedDate),
      entryIntoForceDate: entryIntoForceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(entryIntoForceDate),
      officialUrl: officialUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(officialUrl),
    );
  }

  factory TreatyRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatyRecord(
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      nameKo: serializer.fromJson<String?>(json['nameKo']),
      abbreviation: serializer.fromJson<String?>(json['abbreviation']),
      category: serializer.fromJson<String?>(json['category']),
      description: serializer.fromJson<String?>(json['description']),
      adoptedDate: serializer.fromJson<String?>(json['adoptedDate']),
      entryIntoForceDate: serializer.fromJson<String?>(
        json['entryIntoForceDate'],
      ),
      officialUrl: serializer.fromJson<String?>(json['officialUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'nameKo': serializer.toJson<String?>(nameKo),
      'abbreviation': serializer.toJson<String?>(abbreviation),
      'category': serializer.toJson<String?>(category),
      'description': serializer.toJson<String?>(description),
      'adoptedDate': serializer.toJson<String?>(adoptedDate),
      'entryIntoForceDate': serializer.toJson<String?>(entryIntoForceDate),
      'officialUrl': serializer.toJson<String?>(officialUrl),
    };
  }

  TreatyRecord copyWith({
    String? code,
    String? name,
    Value<String?> nameKo = const Value.absent(),
    Value<String?> abbreviation = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> adoptedDate = const Value.absent(),
    Value<String?> entryIntoForceDate = const Value.absent(),
    Value<String?> officialUrl = const Value.absent(),
  }) => TreatyRecord(
    code: code ?? this.code,
    name: name ?? this.name,
    nameKo: nameKo.present ? nameKo.value : this.nameKo,
    abbreviation: abbreviation.present ? abbreviation.value : this.abbreviation,
    category: category.present ? category.value : this.category,
    description: description.present ? description.value : this.description,
    adoptedDate: adoptedDate.present ? adoptedDate.value : this.adoptedDate,
    entryIntoForceDate: entryIntoForceDate.present
        ? entryIntoForceDate.value
        : this.entryIntoForceDate,
    officialUrl: officialUrl.present ? officialUrl.value : this.officialUrl,
  );
  TreatyRecord copyWithCompanion(TreatiesCompanion data) {
    return TreatyRecord(
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      nameKo: data.nameKo.present ? data.nameKo.value : this.nameKo,
      abbreviation: data.abbreviation.present
          ? data.abbreviation.value
          : this.abbreviation,
      category: data.category.present ? data.category.value : this.category,
      description: data.description.present
          ? data.description.value
          : this.description,
      adoptedDate: data.adoptedDate.present
          ? data.adoptedDate.value
          : this.adoptedDate,
      entryIntoForceDate: data.entryIntoForceDate.present
          ? data.entryIntoForceDate.value
          : this.entryIntoForceDate,
      officialUrl: data.officialUrl.present
          ? data.officialUrl.value
          : this.officialUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatyRecord(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('nameKo: $nameKo, ')
          ..write('abbreviation: $abbreviation, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('adoptedDate: $adoptedDate, ')
          ..write('entryIntoForceDate: $entryIntoForceDate, ')
          ..write('officialUrl: $officialUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    code,
    name,
    nameKo,
    abbreviation,
    category,
    description,
    adoptedDate,
    entryIntoForceDate,
    officialUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatyRecord &&
          other.code == this.code &&
          other.name == this.name &&
          other.nameKo == this.nameKo &&
          other.abbreviation == this.abbreviation &&
          other.category == this.category &&
          other.description == this.description &&
          other.adoptedDate == this.adoptedDate &&
          other.entryIntoForceDate == this.entryIntoForceDate &&
          other.officialUrl == this.officialUrl);
}

class TreatiesCompanion extends UpdateCompanion<TreatyRecord> {
  final Value<String> code;
  final Value<String> name;
  final Value<String?> nameKo;
  final Value<String?> abbreviation;
  final Value<String?> category;
  final Value<String?> description;
  final Value<String?> adoptedDate;
  final Value<String?> entryIntoForceDate;
  final Value<String?> officialUrl;
  final Value<int> rowid;
  const TreatiesCompanion({
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.nameKo = const Value.absent(),
    this.abbreviation = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.adoptedDate = const Value.absent(),
    this.entryIntoForceDate = const Value.absent(),
    this.officialUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreatiesCompanion.insert({
    required String code,
    required String name,
    this.nameKo = const Value.absent(),
    this.abbreviation = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.adoptedDate = const Value.absent(),
    this.entryIntoForceDate = const Value.absent(),
    this.officialUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<TreatyRecord> custom({
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? nameKo,
    Expression<String>? abbreviation,
    Expression<String>? category,
    Expression<String>? description,
    Expression<String>? adoptedDate,
    Expression<String>? entryIntoForceDate,
    Expression<String>? officialUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (nameKo != null) 'name_ko': nameKo,
      if (abbreviation != null) 'abbreviation': abbreviation,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (adoptedDate != null) 'adopted_date': adoptedDate,
      if (entryIntoForceDate != null)
        'entry_into_force_date': entryIntoForceDate,
      if (officialUrl != null) 'official_url': officialUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreatiesCompanion copyWith({
    Value<String>? code,
    Value<String>? name,
    Value<String?>? nameKo,
    Value<String?>? abbreviation,
    Value<String?>? category,
    Value<String?>? description,
    Value<String?>? adoptedDate,
    Value<String?>? entryIntoForceDate,
    Value<String?>? officialUrl,
    Value<int>? rowid,
  }) {
    return TreatiesCompanion(
      code: code ?? this.code,
      name: name ?? this.name,
      nameKo: nameKo ?? this.nameKo,
      abbreviation: abbreviation ?? this.abbreviation,
      category: category ?? this.category,
      description: description ?? this.description,
      adoptedDate: adoptedDate ?? this.adoptedDate,
      entryIntoForceDate: entryIntoForceDate ?? this.entryIntoForceDate,
      officialUrl: officialUrl ?? this.officialUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameKo.present) {
      map['name_ko'] = Variable<String>(nameKo.value);
    }
    if (abbreviation.present) {
      map['abbreviation'] = Variable<String>(abbreviation.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (adoptedDate.present) {
      map['adopted_date'] = Variable<String>(adoptedDate.value);
    }
    if (entryIntoForceDate.present) {
      map['entry_into_force_date'] = Variable<String>(entryIntoForceDate.value);
    }
    if (officialUrl.present) {
      map['official_url'] = Variable<String>(officialUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatiesCompanion(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('nameKo: $nameKo, ')
          ..write('abbreviation: $abbreviation, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('adoptedDate: $adoptedDate, ')
          ..write('entryIntoForceDate: $entryIntoForceDate, ')
          ..write('officialUrl: $officialUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatyArticlesTable extends TreatyArticles
    with TableInfo<$TreatyArticlesTable, TreatyArticle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatyArticlesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _treatyCodeMeta = const VerificationMeta(
    'treatyCode',
  );
  @override
  late final GeneratedColumn<String> treatyCode = GeneratedColumn<String>(
    'treaty_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _articleNumberMeta = const VerificationMeta(
    'articleNumber',
  );
  @override
  late final GeneratedColumn<String> articleNumber = GeneratedColumn<String>(
    'article_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    treatyCode,
    articleNumber,
    title,
    content,
    sourceUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treaty_articles';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatyArticle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('treaty_code')) {
      context.handle(
        _treatyCodeMeta,
        treatyCode.isAcceptableOrUnknown(data['treaty_code']!, _treatyCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_treatyCodeMeta);
    }
    if (data.containsKey('article_number')) {
      context.handle(
        _articleNumberMeta,
        articleNumber.isAcceptableOrUnknown(
          data['article_number']!,
          _articleNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_articleNumberMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreatyArticle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatyArticle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      treatyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treaty_code'],
      )!,
      articleNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}article_number'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
    );
  }

  @override
  $TreatyArticlesTable createAlias(String alias) {
    return $TreatyArticlesTable(attachedDatabase, alias);
  }
}

class TreatyArticle extends DataClass implements Insertable<TreatyArticle> {
  final int id;
  final String treatyCode;
  final String articleNumber;
  final String? title;
  final String content;
  final String? sourceUrl;
  const TreatyArticle({
    required this.id,
    required this.treatyCode,
    required this.articleNumber,
    this.title,
    required this.content,
    this.sourceUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['treaty_code'] = Variable<String>(treatyCode);
    map['article_number'] = Variable<String>(articleNumber);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    return map;
  }

  TreatyArticlesCompanion toCompanion(bool nullToAbsent) {
    return TreatyArticlesCompanion(
      id: Value(id),
      treatyCode: Value(treatyCode),
      articleNumber: Value(articleNumber),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      content: Value(content),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
    );
  }

  factory TreatyArticle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatyArticle(
      id: serializer.fromJson<int>(json['id']),
      treatyCode: serializer.fromJson<String>(json['treatyCode']),
      articleNumber: serializer.fromJson<String>(json['articleNumber']),
      title: serializer.fromJson<String?>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'treatyCode': serializer.toJson<String>(treatyCode),
      'articleNumber': serializer.toJson<String>(articleNumber),
      'title': serializer.toJson<String?>(title),
      'content': serializer.toJson<String>(content),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
    };
  }

  TreatyArticle copyWith({
    int? id,
    String? treatyCode,
    String? articleNumber,
    Value<String?> title = const Value.absent(),
    String? content,
    Value<String?> sourceUrl = const Value.absent(),
  }) => TreatyArticle(
    id: id ?? this.id,
    treatyCode: treatyCode ?? this.treatyCode,
    articleNumber: articleNumber ?? this.articleNumber,
    title: title.present ? title.value : this.title,
    content: content ?? this.content,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
  );
  TreatyArticle copyWithCompanion(TreatyArticlesCompanion data) {
    return TreatyArticle(
      id: data.id.present ? data.id.value : this.id,
      treatyCode: data.treatyCode.present
          ? data.treatyCode.value
          : this.treatyCode,
      articleNumber: data.articleNumber.present
          ? data.articleNumber.value
          : this.articleNumber,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatyArticle(')
          ..write('id: $id, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('articleNumber: $articleNumber, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, treatyCode, articleNumber, title, content, sourceUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatyArticle &&
          other.id == this.id &&
          other.treatyCode == this.treatyCode &&
          other.articleNumber == this.articleNumber &&
          other.title == this.title &&
          other.content == this.content &&
          other.sourceUrl == this.sourceUrl);
}

class TreatyArticlesCompanion extends UpdateCompanion<TreatyArticle> {
  final Value<int> id;
  final Value<String> treatyCode;
  final Value<String> articleNumber;
  final Value<String?> title;
  final Value<String> content;
  final Value<String?> sourceUrl;
  const TreatyArticlesCompanion({
    this.id = const Value.absent(),
    this.treatyCode = const Value.absent(),
    this.articleNumber = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.sourceUrl = const Value.absent(),
  });
  TreatyArticlesCompanion.insert({
    this.id = const Value.absent(),
    required String treatyCode,
    required String articleNumber,
    this.title = const Value.absent(),
    required String content,
    this.sourceUrl = const Value.absent(),
  }) : treatyCode = Value(treatyCode),
       articleNumber = Value(articleNumber),
       content = Value(content);
  static Insertable<TreatyArticle> custom({
    Expression<int>? id,
    Expression<String>? treatyCode,
    Expression<String>? articleNumber,
    Expression<String>? title,
    Expression<String>? content,
    Expression<String>? sourceUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (treatyCode != null) 'treaty_code': treatyCode,
      if (articleNumber != null) 'article_number': articleNumber,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (sourceUrl != null) 'source_url': sourceUrl,
    });
  }

  TreatyArticlesCompanion copyWith({
    Value<int>? id,
    Value<String>? treatyCode,
    Value<String>? articleNumber,
    Value<String?>? title,
    Value<String>? content,
    Value<String?>? sourceUrl,
  }) {
    return TreatyArticlesCompanion(
      id: id ?? this.id,
      treatyCode: treatyCode ?? this.treatyCode,
      articleNumber: articleNumber ?? this.articleNumber,
      title: title ?? this.title,
      content: content ?? this.content,
      sourceUrl: sourceUrl ?? this.sourceUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (treatyCode.present) {
      map['treaty_code'] = Variable<String>(treatyCode.value);
    }
    if (articleNumber.present) {
      map['article_number'] = Variable<String>(articleNumber.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatyArticlesCompanion(')
          ..write('id: $id, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('articleNumber: $articleNumber, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }
}

class $RatificationsTable extends Ratifications
    with TableInfo<$RatificationsTable, Ratification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RatificationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatyCodeMeta = const VerificationMeta(
    'treatyCode',
  );
  @override
  late final GeneratedColumn<String> treatyCode = GeneratedColumn<String>(
    'treaty_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signatureDateMeta = const VerificationMeta(
    'signatureDate',
  );
  @override
  late final GeneratedColumn<String> signatureDate = GeneratedColumn<String>(
    'signature_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratificationDateMeta = const VerificationMeta(
    'ratificationDate',
  );
  @override
  late final GeneratedColumn<String> ratificationDate = GeneratedColumn<String>(
    'ratification_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryIntoForceDateMeta =
      const VerificationMeta('entryIntoForceDate');
  @override
  late final GeneratedColumn<String> entryIntoForceDate =
      GeneratedColumn<String>(
        'entry_into_force_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    countryCode,
    treatyCode,
    status,
    signatureDate,
    ratificationDate,
    entryIntoForceDate,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ratifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ratification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('treaty_code')) {
      context.handle(
        _treatyCodeMeta,
        treatyCode.isAcceptableOrUnknown(data['treaty_code']!, _treatyCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_treatyCodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('signature_date')) {
      context.handle(
        _signatureDateMeta,
        signatureDate.isAcceptableOrUnknown(
          data['signature_date']!,
          _signatureDateMeta,
        ),
      );
    }
    if (data.containsKey('ratification_date')) {
      context.handle(
        _ratificationDateMeta,
        ratificationDate.isAcceptableOrUnknown(
          data['ratification_date']!,
          _ratificationDateMeta,
        ),
      );
    }
    if (data.containsKey('entry_into_force_date')) {
      context.handle(
        _entryIntoForceDateMeta,
        entryIntoForceDate.isAcceptableOrUnknown(
          data['entry_into_force_date']!,
          _entryIntoForceDateMeta,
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
  Ratification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ratification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      treatyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treaty_code'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      signatureDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_date'],
      ),
      ratificationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ratification_date'],
      ),
      entryIntoForceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_into_force_date'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $RatificationsTable createAlias(String alias) {
    return $RatificationsTable(attachedDatabase, alias);
  }
}

class Ratification extends DataClass implements Insertable<Ratification> {
  final int id;
  final String countryCode;
  final String treatyCode;
  final String status;
  final String? signatureDate;
  final String? ratificationDate;
  final String? entryIntoForceDate;
  final String? updatedAt;
  const Ratification({
    required this.id,
    required this.countryCode,
    required this.treatyCode,
    required this.status,
    this.signatureDate,
    this.ratificationDate,
    this.entryIntoForceDate,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    map['treaty_code'] = Variable<String>(treatyCode);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || signatureDate != null) {
      map['signature_date'] = Variable<String>(signatureDate);
    }
    if (!nullToAbsent || ratificationDate != null) {
      map['ratification_date'] = Variable<String>(ratificationDate);
    }
    if (!nullToAbsent || entryIntoForceDate != null) {
      map['entry_into_force_date'] = Variable<String>(entryIntoForceDate);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  RatificationsCompanion toCompanion(bool nullToAbsent) {
    return RatificationsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      treatyCode: Value(treatyCode),
      status: Value(status),
      signatureDate: signatureDate == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureDate),
      ratificationDate: ratificationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(ratificationDate),
      entryIntoForceDate: entryIntoForceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(entryIntoForceDate),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Ratification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ratification(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      treatyCode: serializer.fromJson<String>(json['treatyCode']),
      status: serializer.fromJson<String>(json['status']),
      signatureDate: serializer.fromJson<String?>(json['signatureDate']),
      ratificationDate: serializer.fromJson<String?>(json['ratificationDate']),
      entryIntoForceDate: serializer.fromJson<String?>(
        json['entryIntoForceDate'],
      ),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'treatyCode': serializer.toJson<String>(treatyCode),
      'status': serializer.toJson<String>(status),
      'signatureDate': serializer.toJson<String?>(signatureDate),
      'ratificationDate': serializer.toJson<String?>(ratificationDate),
      'entryIntoForceDate': serializer.toJson<String?>(entryIntoForceDate),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Ratification copyWith({
    int? id,
    String? countryCode,
    String? treatyCode,
    String? status,
    Value<String?> signatureDate = const Value.absent(),
    Value<String?> ratificationDate = const Value.absent(),
    Value<String?> entryIntoForceDate = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => Ratification(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    treatyCode: treatyCode ?? this.treatyCode,
    status: status ?? this.status,
    signatureDate: signatureDate.present
        ? signatureDate.value
        : this.signatureDate,
    ratificationDate: ratificationDate.present
        ? ratificationDate.value
        : this.ratificationDate,
    entryIntoForceDate: entryIntoForceDate.present
        ? entryIntoForceDate.value
        : this.entryIntoForceDate,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Ratification copyWithCompanion(RatificationsCompanion data) {
    return Ratification(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      treatyCode: data.treatyCode.present
          ? data.treatyCode.value
          : this.treatyCode,
      status: data.status.present ? data.status.value : this.status,
      signatureDate: data.signatureDate.present
          ? data.signatureDate.value
          : this.signatureDate,
      ratificationDate: data.ratificationDate.present
          ? data.ratificationDate.value
          : this.ratificationDate,
      entryIntoForceDate: data.entryIntoForceDate.present
          ? data.entryIntoForceDate.value
          : this.entryIntoForceDate,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ratification(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('status: $status, ')
          ..write('signatureDate: $signatureDate, ')
          ..write('ratificationDate: $ratificationDate, ')
          ..write('entryIntoForceDate: $entryIntoForceDate, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    countryCode,
    treatyCode,
    status,
    signatureDate,
    ratificationDate,
    entryIntoForceDate,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ratification &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.treatyCode == this.treatyCode &&
          other.status == this.status &&
          other.signatureDate == this.signatureDate &&
          other.ratificationDate == this.ratificationDate &&
          other.entryIntoForceDate == this.entryIntoForceDate &&
          other.updatedAt == this.updatedAt);
}

class RatificationsCompanion extends UpdateCompanion<Ratification> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String> treatyCode;
  final Value<String> status;
  final Value<String?> signatureDate;
  final Value<String?> ratificationDate;
  final Value<String?> entryIntoForceDate;
  final Value<String?> updatedAt;
  const RatificationsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.treatyCode = const Value.absent(),
    this.status = const Value.absent(),
    this.signatureDate = const Value.absent(),
    this.ratificationDate = const Value.absent(),
    this.entryIntoForceDate = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RatificationsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    required String treatyCode,
    required String status,
    this.signatureDate = const Value.absent(),
    this.ratificationDate = const Value.absent(),
    this.entryIntoForceDate = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : countryCode = Value(countryCode),
       treatyCode = Value(treatyCode),
       status = Value(status);
  static Insertable<Ratification> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? treatyCode,
    Expression<String>? status,
    Expression<String>? signatureDate,
    Expression<String>? ratificationDate,
    Expression<String>? entryIntoForceDate,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (treatyCode != null) 'treaty_code': treatyCode,
      if (status != null) 'status': status,
      if (signatureDate != null) 'signature_date': signatureDate,
      if (ratificationDate != null) 'ratification_date': ratificationDate,
      if (entryIntoForceDate != null)
        'entry_into_force_date': entryIntoForceDate,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RatificationsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String>? treatyCode,
    Value<String>? status,
    Value<String?>? signatureDate,
    Value<String?>? ratificationDate,
    Value<String?>? entryIntoForceDate,
    Value<String?>? updatedAt,
  }) {
    return RatificationsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      treatyCode: treatyCode ?? this.treatyCode,
      status: status ?? this.status,
      signatureDate: signatureDate ?? this.signatureDate,
      ratificationDate: ratificationDate ?? this.ratificationDate,
      entryIntoForceDate: entryIntoForceDate ?? this.entryIntoForceDate,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (treatyCode.present) {
      map['treaty_code'] = Variable<String>(treatyCode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (signatureDate.present) {
      map['signature_date'] = Variable<String>(signatureDate.value);
    }
    if (ratificationDate.present) {
      map['ratification_date'] = Variable<String>(ratificationDate.value);
    }
    if (entryIntoForceDate.present) {
      map['entry_into_force_date'] = Variable<String>(entryIntoForceDate.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RatificationsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('status: $status, ')
          ..write('signatureDate: $signatureDate, ')
          ..write('ratificationDate: $ratificationDate, ')
          ..write('entryIntoForceDate: $entryIntoForceDate, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ReservationsTable extends Reservations
    with TableInfo<$ReservationsTable, Reservation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReservationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatyCodeMeta = const VerificationMeta(
    'treatyCode',
  );
  @override
  late final GeneratedColumn<String> treatyCode = GeneratedColumn<String>(
    'treaty_code',
    aliasedName,
    false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    countryCode,
    treatyCode,
    type,
    content,
    date,
    sourceUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reservations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reservation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('treaty_code')) {
      context.handle(
        _treatyCodeMeta,
        treatyCode.isAcceptableOrUnknown(data['treaty_code']!, _treatyCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_treatyCodeMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reservation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reservation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      treatyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treaty_code'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
    );
  }

  @override
  $ReservationsTable createAlias(String alias) {
    return $ReservationsTable(attachedDatabase, alias);
  }
}

class Reservation extends DataClass implements Insertable<Reservation> {
  final int id;
  final String countryCode;
  final String treatyCode;
  final String type;
  final String content;
  final String? date;
  final String? sourceUrl;
  const Reservation({
    required this.id,
    required this.countryCode,
    required this.treatyCode,
    required this.type,
    required this.content,
    this.date,
    this.sourceUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    map['treaty_code'] = Variable<String>(treatyCode);
    map['type'] = Variable<String>(type);
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<String>(date);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    return map;
  }

  ReservationsCompanion toCompanion(bool nullToAbsent) {
    return ReservationsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      treatyCode: Value(treatyCode),
      type: Value(type),
      content: Value(content),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
    );
  }

  factory Reservation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reservation(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      treatyCode: serializer.fromJson<String>(json['treatyCode']),
      type: serializer.fromJson<String>(json['type']),
      content: serializer.fromJson<String>(json['content']),
      date: serializer.fromJson<String?>(json['date']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'treatyCode': serializer.toJson<String>(treatyCode),
      'type': serializer.toJson<String>(type),
      'content': serializer.toJson<String>(content),
      'date': serializer.toJson<String?>(date),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
    };
  }

  Reservation copyWith({
    int? id,
    String? countryCode,
    String? treatyCode,
    String? type,
    String? content,
    Value<String?> date = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
  }) => Reservation(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    treatyCode: treatyCode ?? this.treatyCode,
    type: type ?? this.type,
    content: content ?? this.content,
    date: date.present ? date.value : this.date,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
  );
  Reservation copyWithCompanion(ReservationsCompanion data) {
    return Reservation(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      treatyCode: data.treatyCode.present
          ? data.treatyCode.value
          : this.treatyCode,
      type: data.type.present ? data.type.value : this.type,
      content: data.content.present ? data.content.value : this.content,
      date: data.date.present ? data.date.value : this.date,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reservation(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('type: $type, ')
          ..write('content: $content, ')
          ..write('date: $date, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, countryCode, treatyCode, type, content, date, sourceUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reservation &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.treatyCode == this.treatyCode &&
          other.type == this.type &&
          other.content == this.content &&
          other.date == this.date &&
          other.sourceUrl == this.sourceUrl);
}

class ReservationsCompanion extends UpdateCompanion<Reservation> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String> treatyCode;
  final Value<String> type;
  final Value<String> content;
  final Value<String?> date;
  final Value<String?> sourceUrl;
  const ReservationsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.treatyCode = const Value.absent(),
    this.type = const Value.absent(),
    this.content = const Value.absent(),
    this.date = const Value.absent(),
    this.sourceUrl = const Value.absent(),
  });
  ReservationsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    required String treatyCode,
    required String type,
    required String content,
    this.date = const Value.absent(),
    this.sourceUrl = const Value.absent(),
  }) : countryCode = Value(countryCode),
       treatyCode = Value(treatyCode),
       type = Value(type),
       content = Value(content);
  static Insertable<Reservation> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? treatyCode,
    Expression<String>? type,
    Expression<String>? content,
    Expression<String>? date,
    Expression<String>? sourceUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (treatyCode != null) 'treaty_code': treatyCode,
      if (type != null) 'type': type,
      if (content != null) 'content': content,
      if (date != null) 'date': date,
      if (sourceUrl != null) 'source_url': sourceUrl,
    });
  }

  ReservationsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String>? treatyCode,
    Value<String>? type,
    Value<String>? content,
    Value<String?>? date,
    Value<String?>? sourceUrl,
  }) {
    return ReservationsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      treatyCode: treatyCode ?? this.treatyCode,
      type: type ?? this.type,
      content: content ?? this.content,
      date: date ?? this.date,
      sourceUrl: sourceUrl ?? this.sourceUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (treatyCode.present) {
      map['treaty_code'] = Variable<String>(treatyCode.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReservationsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('type: $type, ')
          ..write('content: $content, ')
          ..write('date: $date, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }
}

class $RecommendationsTable extends Recommendations
    with TableInfo<$RecommendationsTable, Recommendation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatyCodeMeta = const VerificationMeta(
    'treatyCode',
  );
  @override
  late final GeneratedColumn<String> treatyCode = GeneratedColumn<String>(
    'treaty_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseStatusMeta = const VerificationMeta(
    'responseStatus',
  );
  @override
  late final GeneratedColumn<String> responseStatus = GeneratedColumn<String>(
    'response_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    countryCode,
    treatyCode,
    body,
    content,
    responseStatus,
    sourceUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recommendation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('treaty_code')) {
      context.handle(
        _treatyCodeMeta,
        treatyCode.isAcceptableOrUnknown(data['treaty_code']!, _treatyCodeMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('response_status')) {
      context.handle(
        _responseStatusMeta,
        responseStatus.isAcceptableOrUnknown(
          data['response_status']!,
          _responseStatusMeta,
        ),
      );
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recommendation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recommendation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      treatyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treaty_code'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      responseStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_status'],
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
    );
  }

  @override
  $RecommendationsTable createAlias(String alias) {
    return $RecommendationsTable(attachedDatabase, alias);
  }
}

class Recommendation extends DataClass implements Insertable<Recommendation> {
  final int id;
  final String countryCode;
  final String? treatyCode;
  final String? body;
  final String content;
  final String? responseStatus;
  final String? sourceUrl;
  const Recommendation({
    required this.id,
    required this.countryCode,
    this.treatyCode,
    this.body,
    required this.content,
    this.responseStatus,
    this.sourceUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    if (!nullToAbsent || treatyCode != null) {
      map['treaty_code'] = Variable<String>(treatyCode);
    }
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || responseStatus != null) {
      map['response_status'] = Variable<String>(responseStatus);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    return map;
  }

  RecommendationsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      treatyCode: treatyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(treatyCode),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      content: Value(content),
      responseStatus: responseStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(responseStatus),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
    );
  }

  factory Recommendation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recommendation(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      treatyCode: serializer.fromJson<String?>(json['treatyCode']),
      body: serializer.fromJson<String?>(json['body']),
      content: serializer.fromJson<String>(json['content']),
      responseStatus: serializer.fromJson<String?>(json['responseStatus']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'treatyCode': serializer.toJson<String?>(treatyCode),
      'body': serializer.toJson<String?>(body),
      'content': serializer.toJson<String>(content),
      'responseStatus': serializer.toJson<String?>(responseStatus),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
    };
  }

  Recommendation copyWith({
    int? id,
    String? countryCode,
    Value<String?> treatyCode = const Value.absent(),
    Value<String?> body = const Value.absent(),
    String? content,
    Value<String?> responseStatus = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
  }) => Recommendation(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    treatyCode: treatyCode.present ? treatyCode.value : this.treatyCode,
    body: body.present ? body.value : this.body,
    content: content ?? this.content,
    responseStatus: responseStatus.present
        ? responseStatus.value
        : this.responseStatus,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
  );
  Recommendation copyWithCompanion(RecommendationsCompanion data) {
    return Recommendation(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      treatyCode: data.treatyCode.present
          ? data.treatyCode.value
          : this.treatyCode,
      body: data.body.present ? data.body.value : this.body,
      content: data.content.present ? data.content.value : this.content,
      responseStatus: data.responseStatus.present
          ? data.responseStatus.value
          : this.responseStatus,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recommendation(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('body: $body, ')
          ..write('content: $content, ')
          ..write('responseStatus: $responseStatus, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    countryCode,
    treatyCode,
    body,
    content,
    responseStatus,
    sourceUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recommendation &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.treatyCode == this.treatyCode &&
          other.body == this.body &&
          other.content == this.content &&
          other.responseStatus == this.responseStatus &&
          other.sourceUrl == this.sourceUrl);
}

class RecommendationsCompanion extends UpdateCompanion<Recommendation> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String?> treatyCode;
  final Value<String?> body;
  final Value<String> content;
  final Value<String?> responseStatus;
  final Value<String?> sourceUrl;
  const RecommendationsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.treatyCode = const Value.absent(),
    this.body = const Value.absent(),
    this.content = const Value.absent(),
    this.responseStatus = const Value.absent(),
    this.sourceUrl = const Value.absent(),
  });
  RecommendationsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    this.treatyCode = const Value.absent(),
    this.body = const Value.absent(),
    required String content,
    this.responseStatus = const Value.absent(),
    this.sourceUrl = const Value.absent(),
  }) : countryCode = Value(countryCode),
       content = Value(content);
  static Insertable<Recommendation> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? treatyCode,
    Expression<String>? body,
    Expression<String>? content,
    Expression<String>? responseStatus,
    Expression<String>? sourceUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (treatyCode != null) 'treaty_code': treatyCode,
      if (body != null) 'body': body,
      if (content != null) 'content': content,
      if (responseStatus != null) 'response_status': responseStatus,
      if (sourceUrl != null) 'source_url': sourceUrl,
    });
  }

  RecommendationsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String?>? treatyCode,
    Value<String?>? body,
    Value<String>? content,
    Value<String?>? responseStatus,
    Value<String?>? sourceUrl,
  }) {
    return RecommendationsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      treatyCode: treatyCode ?? this.treatyCode,
      body: body ?? this.body,
      content: content ?? this.content,
      responseStatus: responseStatus ?? this.responseStatus,
      sourceUrl: sourceUrl ?? this.sourceUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (treatyCode.present) {
      map['treaty_code'] = Variable<String>(treatyCode.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (responseStatus.present) {
      map['response_status'] = Variable<String>(responseStatus.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('body: $body, ')
          ..write('content: $content, ')
          ..write('responseStatus: $responseStatus, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }
}

class $ReviewsTable extends Reviews with TableInfo<$ReviewsTable, Review> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatyCodeMeta = const VerificationMeta(
    'treatyCode',
  );
  @override
  late final GeneratedColumn<String> treatyCode = GeneratedColumn<String>(
    'treaty_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewDateMeta = const VerificationMeta(
    'reviewDate',
  );
  @override
  late final GeneratedColumn<String> reviewDate = GeneratedColumn<String>(
    'review_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _documentUrlMeta = const VerificationMeta(
    'documentUrl',
  );
  @override
  late final GeneratedColumn<String> documentUrl = GeneratedColumn<String>(
    'document_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    countryCode,
    treatyCode,
    reviewDate,
    documentUrl,
    summary,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<Review> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('treaty_code')) {
      context.handle(
        _treatyCodeMeta,
        treatyCode.isAcceptableOrUnknown(data['treaty_code']!, _treatyCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_treatyCodeMeta);
    }
    if (data.containsKey('review_date')) {
      context.handle(
        _reviewDateMeta,
        reviewDate.isAcceptableOrUnknown(data['review_date']!, _reviewDateMeta),
      );
    }
    if (data.containsKey('document_url')) {
      context.handle(
        _documentUrlMeta,
        documentUrl.isAcceptableOrUnknown(
          data['document_url']!,
          _documentUrlMeta,
        ),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Review map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Review(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      treatyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treaty_code'],
      )!,
      reviewDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_date'],
      ),
      documentUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_url'],
      ),
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      ),
    );
  }

  @override
  $ReviewsTable createAlias(String alias) {
    return $ReviewsTable(attachedDatabase, alias);
  }
}

class Review extends DataClass implements Insertable<Review> {
  final int id;
  final String countryCode;
  final String treatyCode;
  final String? reviewDate;
  final String? documentUrl;
  final String? summary;
  const Review({
    required this.id,
    required this.countryCode,
    required this.treatyCode,
    this.reviewDate,
    this.documentUrl,
    this.summary,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    map['treaty_code'] = Variable<String>(treatyCode);
    if (!nullToAbsent || reviewDate != null) {
      map['review_date'] = Variable<String>(reviewDate);
    }
    if (!nullToAbsent || documentUrl != null) {
      map['document_url'] = Variable<String>(documentUrl);
    }
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    return map;
  }

  ReviewsCompanion toCompanion(bool nullToAbsent) {
    return ReviewsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      treatyCode: Value(treatyCode),
      reviewDate: reviewDate == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewDate),
      documentUrl: documentUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(documentUrl),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
    );
  }

  factory Review.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Review(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      treatyCode: serializer.fromJson<String>(json['treatyCode']),
      reviewDate: serializer.fromJson<String?>(json['reviewDate']),
      documentUrl: serializer.fromJson<String?>(json['documentUrl']),
      summary: serializer.fromJson<String?>(json['summary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'treatyCode': serializer.toJson<String>(treatyCode),
      'reviewDate': serializer.toJson<String?>(reviewDate),
      'documentUrl': serializer.toJson<String?>(documentUrl),
      'summary': serializer.toJson<String?>(summary),
    };
  }

  Review copyWith({
    int? id,
    String? countryCode,
    String? treatyCode,
    Value<String?> reviewDate = const Value.absent(),
    Value<String?> documentUrl = const Value.absent(),
    Value<String?> summary = const Value.absent(),
  }) => Review(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    treatyCode: treatyCode ?? this.treatyCode,
    reviewDate: reviewDate.present ? reviewDate.value : this.reviewDate,
    documentUrl: documentUrl.present ? documentUrl.value : this.documentUrl,
    summary: summary.present ? summary.value : this.summary,
  );
  Review copyWithCompanion(ReviewsCompanion data) {
    return Review(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      treatyCode: data.treatyCode.present
          ? data.treatyCode.value
          : this.treatyCode,
      reviewDate: data.reviewDate.present
          ? data.reviewDate.value
          : this.reviewDate,
      documentUrl: data.documentUrl.present
          ? data.documentUrl.value
          : this.documentUrl,
      summary: data.summary.present ? data.summary.value : this.summary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Review(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('reviewDate: $reviewDate, ')
          ..write('documentUrl: $documentUrl, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    countryCode,
    treatyCode,
    reviewDate,
    documentUrl,
    summary,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Review &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.treatyCode == this.treatyCode &&
          other.reviewDate == this.reviewDate &&
          other.documentUrl == this.documentUrl &&
          other.summary == this.summary);
}

class ReviewsCompanion extends UpdateCompanion<Review> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String> treatyCode;
  final Value<String?> reviewDate;
  final Value<String?> documentUrl;
  final Value<String?> summary;
  const ReviewsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.treatyCode = const Value.absent(),
    this.reviewDate = const Value.absent(),
    this.documentUrl = const Value.absent(),
    this.summary = const Value.absent(),
  });
  ReviewsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    required String treatyCode,
    this.reviewDate = const Value.absent(),
    this.documentUrl = const Value.absent(),
    this.summary = const Value.absent(),
  }) : countryCode = Value(countryCode),
       treatyCode = Value(treatyCode);
  static Insertable<Review> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? treatyCode,
    Expression<String>? reviewDate,
    Expression<String>? documentUrl,
    Expression<String>? summary,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (treatyCode != null) 'treaty_code': treatyCode,
      if (reviewDate != null) 'review_date': reviewDate,
      if (documentUrl != null) 'document_url': documentUrl,
      if (summary != null) 'summary': summary,
    });
  }

  ReviewsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String>? treatyCode,
    Value<String?>? reviewDate,
    Value<String?>? documentUrl,
    Value<String?>? summary,
  }) {
    return ReviewsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      treatyCode: treatyCode ?? this.treatyCode,
      reviewDate: reviewDate ?? this.reviewDate,
      documentUrl: documentUrl ?? this.documentUrl,
      summary: summary ?? this.summary,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (treatyCode.present) {
      map['treaty_code'] = Variable<String>(treatyCode.value);
    }
    if (reviewDate.present) {
      map['review_date'] = Variable<String>(reviewDate.value);
    }
    if (documentUrl.present) {
      map['document_url'] = Variable<String>(documentUrl.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('treatyCode: $treatyCode, ')
          ..write('reviewDate: $reviewDate, ')
          ..write('documentUrl: $documentUrl, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }
}

class $SourcesTable extends Sources with TableInfo<$SourcesTable, Source> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataTypeMeta = const VerificationMeta(
    'dataType',
  );
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
    'data_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCheckedMeta = const VerificationMeta(
    'lastChecked',
  );
  @override
  late final GeneratedColumn<String> lastChecked = GeneratedColumn<String>(
    'last_checked',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, url, dataType, lastChecked];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<Source> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('data_type')) {
      context.handle(
        _dataTypeMeta,
        dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_dataTypeMeta);
    }
    if (data.containsKey('last_checked')) {
      context.handle(
        _lastCheckedMeta,
        lastChecked.isAcceptableOrUnknown(
          data['last_checked']!,
          _lastCheckedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Source map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Source(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      dataType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_type'],
      )!,
      lastChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_checked'],
      ),
    );
  }

  @override
  $SourcesTable createAlias(String alias) {
    return $SourcesTable(attachedDatabase, alias);
  }
}

class Source extends DataClass implements Insertable<Source> {
  final int id;
  final String name;
  final String url;
  final String dataType;
  final String? lastChecked;
  const Source({
    required this.id,
    required this.name,
    required this.url,
    required this.dataType,
    this.lastChecked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['url'] = Variable<String>(url);
    map['data_type'] = Variable<String>(dataType);
    if (!nullToAbsent || lastChecked != null) {
      map['last_checked'] = Variable<String>(lastChecked);
    }
    return map;
  }

  SourcesCompanion toCompanion(bool nullToAbsent) {
    return SourcesCompanion(
      id: Value(id),
      name: Value(name),
      url: Value(url),
      dataType: Value(dataType),
      lastChecked: lastChecked == null && nullToAbsent
          ? const Value.absent()
          : Value(lastChecked),
    );
  }

  factory Source.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Source(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      url: serializer.fromJson<String>(json['url']),
      dataType: serializer.fromJson<String>(json['dataType']),
      lastChecked: serializer.fromJson<String?>(json['lastChecked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'url': serializer.toJson<String>(url),
      'dataType': serializer.toJson<String>(dataType),
      'lastChecked': serializer.toJson<String?>(lastChecked),
    };
  }

  Source copyWith({
    int? id,
    String? name,
    String? url,
    String? dataType,
    Value<String?> lastChecked = const Value.absent(),
  }) => Source(
    id: id ?? this.id,
    name: name ?? this.name,
    url: url ?? this.url,
    dataType: dataType ?? this.dataType,
    lastChecked: lastChecked.present ? lastChecked.value : this.lastChecked,
  );
  Source copyWithCompanion(SourcesCompanion data) {
    return Source(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      url: data.url.present ? data.url.value : this.url,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      lastChecked: data.lastChecked.present
          ? data.lastChecked.value
          : this.lastChecked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Source(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('dataType: $dataType, ')
          ..write('lastChecked: $lastChecked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, url, dataType, lastChecked);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Source &&
          other.id == this.id &&
          other.name == this.name &&
          other.url == this.url &&
          other.dataType == this.dataType &&
          other.lastChecked == this.lastChecked);
}

class SourcesCompanion extends UpdateCompanion<Source> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> url;
  final Value<String> dataType;
  final Value<String?> lastChecked;
  const SourcesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.dataType = const Value.absent(),
    this.lastChecked = const Value.absent(),
  });
  SourcesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String url,
    required String dataType,
    this.lastChecked = const Value.absent(),
  }) : name = Value(name),
       url = Value(url),
       dataType = Value(dataType);
  static Insertable<Source> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? url,
    Expression<String>? dataType,
    Expression<String>? lastChecked,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (url != null) 'url': url,
      if (dataType != null) 'data_type': dataType,
      if (lastChecked != null) 'last_checked': lastChecked,
    });
  }

  SourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? url,
    Value<String>? dataType,
    Value<String?>? lastChecked,
  }) {
    return SourcesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      dataType: dataType ?? this.dataType,
      lastChecked: lastChecked ?? this.lastChecked,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (lastChecked.present) {
      map['last_checked'] = Variable<String>(lastChecked.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourcesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('dataType: $dataType, ')
          ..write('lastChecked: $lastChecked')
          ..write(')'))
        .toString();
  }
}

class $SyncLogsTable extends SyncLogs with TableInfo<$SyncLogsTable, SyncLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<String> syncedAt = GeneratedColumn<String>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceName,
    syncedAt,
    result,
    message,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_syncedAtMeta);
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}synced_at'],
      )!,
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      ),
    );
  }

  @override
  $SyncLogsTable createAlias(String alias) {
    return $SyncLogsTable(attachedDatabase, alias);
  }
}

class SyncLog extends DataClass implements Insertable<SyncLog> {
  final int id;
  final String sourceName;
  final String syncedAt;
  final String result;
  final String? message;
  const SyncLog({
    required this.id,
    required this.sourceName,
    required this.syncedAt,
    required this.result,
    this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_name'] = Variable<String>(sourceName);
    map['synced_at'] = Variable<String>(syncedAt);
    map['result'] = Variable<String>(result);
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    return map;
  }

  SyncLogsCompanion toCompanion(bool nullToAbsent) {
    return SyncLogsCompanion(
      id: Value(id),
      sourceName: Value(sourceName),
      syncedAt: Value(syncedAt),
      result: Value(result),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
    );
  }

  factory SyncLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncLog(
      id: serializer.fromJson<int>(json['id']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      syncedAt: serializer.fromJson<String>(json['syncedAt']),
      result: serializer.fromJson<String>(json['result']),
      message: serializer.fromJson<String?>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceName': serializer.toJson<String>(sourceName),
      'syncedAt': serializer.toJson<String>(syncedAt),
      'result': serializer.toJson<String>(result),
      'message': serializer.toJson<String?>(message),
    };
  }

  SyncLog copyWith({
    int? id,
    String? sourceName,
    String? syncedAt,
    String? result,
    Value<String?> message = const Value.absent(),
  }) => SyncLog(
    id: id ?? this.id,
    sourceName: sourceName ?? this.sourceName,
    syncedAt: syncedAt ?? this.syncedAt,
    result: result ?? this.result,
    message: message.present ? message.value : this.message,
  );
  SyncLog copyWithCompanion(SyncLogsCompanion data) {
    return SyncLog(
      id: data.id.present ? data.id.value : this.id,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      result: data.result.present ? data.result.value : this.result,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncLog(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('result: $result, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sourceName, syncedAt, result, message);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncLog &&
          other.id == this.id &&
          other.sourceName == this.sourceName &&
          other.syncedAt == this.syncedAt &&
          other.result == this.result &&
          other.message == this.message);
}

class SyncLogsCompanion extends UpdateCompanion<SyncLog> {
  final Value<int> id;
  final Value<String> sourceName;
  final Value<String> syncedAt;
  final Value<String> result;
  final Value<String?> message;
  const SyncLogsCompanion({
    this.id = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.result = const Value.absent(),
    this.message = const Value.absent(),
  });
  SyncLogsCompanion.insert({
    this.id = const Value.absent(),
    required String sourceName,
    required String syncedAt,
    required String result,
    this.message = const Value.absent(),
  }) : sourceName = Value(sourceName),
       syncedAt = Value(syncedAt),
       result = Value(result);
  static Insertable<SyncLog> custom({
    Expression<int>? id,
    Expression<String>? sourceName,
    Expression<String>? syncedAt,
    Expression<String>? result,
    Expression<String>? message,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceName != null) 'source_name': sourceName,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (result != null) 'result': result,
      if (message != null) 'message': message,
    });
  }

  SyncLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? sourceName,
    Value<String>? syncedAt,
    Value<String>? result,
    Value<String?>? message,
  }) {
    return SyncLogsCompanion(
      id: id ?? this.id,
      sourceName: sourceName ?? this.sourceName,
      syncedAt: syncedAt ?? this.syncedAt,
      result: result ?? this.result,
      message: message ?? this.message,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<String>(syncedAt.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncLogsCompanion(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('result: $result, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemTypeMeta = const VerificationMeta(
    'itemType',
  );
  @override
  late final GeneratedColumn<String> itemType = GeneratedColumn<String>(
    'item_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCodeMeta = const VerificationMeta(
    'itemCode',
  );
  @override
  late final GeneratedColumn<String> itemCode = GeneratedColumn<String>(
    'item_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, itemType, itemCode, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_type')) {
      context.handle(
        _itemTypeMeta,
        itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemTypeMeta);
    }
    if (data.containsKey('item_code')) {
      context.handle(
        _itemCodeMeta,
        itemCode.isAcceptableOrUnknown(data['item_code']!, _itemCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemCodeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_type'],
      )!,
      itemCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_code'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final int id;
  final String itemType;
  final String itemCode;
  final String createdAt;
  const Favorite({
    required this.id,
    required this.itemType,
    required this.itemCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_type'] = Variable<String>(itemType);
    map['item_code'] = Variable<String>(itemCode);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      id: Value(id),
      itemType: Value(itemType),
      itemCode: Value(itemCode),
      createdAt: Value(createdAt),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      id: serializer.fromJson<int>(json['id']),
      itemType: serializer.fromJson<String>(json['itemType']),
      itemCode: serializer.fromJson<String>(json['itemCode']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemType': serializer.toJson<String>(itemType),
      'itemCode': serializer.toJson<String>(itemCode),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  Favorite copyWith({
    int? id,
    String? itemType,
    String? itemCode,
    String? createdAt,
  }) => Favorite(
    id: id ?? this.id,
    itemType: itemType ?? this.itemType,
    itemCode: itemCode ?? this.itemCode,
    createdAt: createdAt ?? this.createdAt,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      id: data.id.present ? data.id.value : this.id,
      itemType: data.itemType.present ? data.itemType.value : this.itemType,
      itemCode: data.itemCode.present ? data.itemCode.value : this.itemCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('id: $id, ')
          ..write('itemType: $itemType, ')
          ..write('itemCode: $itemCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemType, itemCode, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.id == this.id &&
          other.itemType == this.itemType &&
          other.itemCode == this.itemCode &&
          other.createdAt == this.createdAt);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<int> id;
  final Value<String> itemType;
  final Value<String> itemCode;
  final Value<String> createdAt;
  const FavoritesCompanion({
    this.id = const Value.absent(),
    this.itemType = const Value.absent(),
    this.itemCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.id = const Value.absent(),
    required String itemType,
    required String itemCode,
    required String createdAt,
  }) : itemType = Value(itemType),
       itemCode = Value(itemCode),
       createdAt = Value(createdAt);
  static Insertable<Favorite> custom({
    Expression<int>? id,
    Expression<String>? itemType,
    Expression<String>? itemCode,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemType != null) 'item_type': itemType,
      if (itemCode != null) 'item_code': itemCode,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoritesCompanion copyWith({
    Value<int>? id,
    Value<String>? itemType,
    Value<String>? itemCode,
    Value<String>? createdAt,
  }) {
    return FavoritesCompanion(
      id: id ?? this.id,
      itemType: itemType ?? this.itemType,
      itemCode: itemCode ?? this.itemCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<String>(itemType.value);
    }
    if (itemCode.present) {
      map['item_code'] = Variable<String>(itemCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('id: $id, ')
          ..write('itemType: $itemType, ')
          ..write('itemCode: $itemCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CountriesTable countries = $CountriesTable(this);
  late final $TreatiesTable treaties = $TreatiesTable(this);
  late final $TreatyArticlesTable treatyArticles = $TreatyArticlesTable(this);
  late final $RatificationsTable ratifications = $RatificationsTable(this);
  late final $ReservationsTable reservations = $ReservationsTable(this);
  late final $RecommendationsTable recommendations = $RecommendationsTable(
    this,
  );
  late final $ReviewsTable reviews = $ReviewsTable(this);
  late final $SourcesTable sources = $SourcesTable(this);
  late final $SyncLogsTable syncLogs = $SyncLogsTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    countries,
    treaties,
    treatyArticles,
    ratifications,
    reservations,
    recommendations,
    reviews,
    sources,
    syncLogs,
    favorites,
  ];
}

typedef $$CountriesTableCreateCompanionBuilder =
    CountriesCompanion Function({
      required String code,
      required String nameEn,
      Value<String?> nameKo,
      Value<int> rowid,
    });
typedef $$CountriesTableUpdateCompanionBuilder =
    CountriesCompanion Function({
      Value<String> code,
      Value<String> nameEn,
      Value<String?> nameKo,
      Value<int> rowid,
    });

class $$CountriesTableFilterComposer
    extends Composer<_$AppDatabase, $CountriesTable> {
  $$CountriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CountriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CountriesTable> {
  $$CountriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CountriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CountriesTable> {
  $$CountriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);
}

class $$CountriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CountriesTable,
          Country,
          $$CountriesTableFilterComposer,
          $$CountriesTableOrderingComposer,
          $$CountriesTableAnnotationComposer,
          $$CountriesTableCreateCompanionBuilder,
          $$CountriesTableUpdateCompanionBuilder,
          (Country, BaseReferences<_$AppDatabase, $CountriesTable, Country>),
          Country,
          PrefetchHooks Function()
        > {
  $$CountriesTableTableManager(_$AppDatabase db, $CountriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CountriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CountriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CountriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String?> nameKo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CountriesCompanion(
                code: code,
                nameEn: nameEn,
                nameKo: nameKo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                required String nameEn,
                Value<String?> nameKo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CountriesCompanion.insert(
                code: code,
                nameEn: nameEn,
                nameKo: nameKo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CountriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CountriesTable,
      Country,
      $$CountriesTableFilterComposer,
      $$CountriesTableOrderingComposer,
      $$CountriesTableAnnotationComposer,
      $$CountriesTableCreateCompanionBuilder,
      $$CountriesTableUpdateCompanionBuilder,
      (Country, BaseReferences<_$AppDatabase, $CountriesTable, Country>),
      Country,
      PrefetchHooks Function()
    >;
typedef $$TreatiesTableCreateCompanionBuilder =
    TreatiesCompanion Function({
      required String code,
      required String name,
      Value<String?> nameKo,
      Value<String?> abbreviation,
      Value<String?> category,
      Value<String?> description,
      Value<String?> adoptedDate,
      Value<String?> entryIntoForceDate,
      Value<String?> officialUrl,
      Value<int> rowid,
    });
typedef $$TreatiesTableUpdateCompanionBuilder =
    TreatiesCompanion Function({
      Value<String> code,
      Value<String> name,
      Value<String?> nameKo,
      Value<String?> abbreviation,
      Value<String?> category,
      Value<String?> description,
      Value<String?> adoptedDate,
      Value<String?> entryIntoForceDate,
      Value<String?> officialUrl,
      Value<int> rowid,
    });

class $$TreatiesTableFilterComposer
    extends Composer<_$AppDatabase, $TreatiesTable> {
  $$TreatiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adoptedDate => $composableBuilder(
    column: $table.adoptedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreatiesTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatiesTable> {
  $$TreatiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameKo => $composableBuilder(
    column: $table.nameKo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adoptedDate => $composableBuilder(
    column: $table.adoptedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreatiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatiesTable> {
  $$TreatiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameKo =>
      $composableBuilder(column: $table.nameKo, builder: (column) => column);

  GeneratedColumn<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get adoptedDate => $composableBuilder(
    column: $table.adoptedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => column,
  );
}

class $$TreatiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatiesTable,
          TreatyRecord,
          $$TreatiesTableFilterComposer,
          $$TreatiesTableOrderingComposer,
          $$TreatiesTableAnnotationComposer,
          $$TreatiesTableCreateCompanionBuilder,
          $$TreatiesTableUpdateCompanionBuilder,
          (
            TreatyRecord,
            BaseReferences<_$AppDatabase, $TreatiesTable, TreatyRecord>,
          ),
          TreatyRecord,
          PrefetchHooks Function()
        > {
  $$TreatiesTableTableManager(_$AppDatabase db, $TreatiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreatiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreatiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> nameKo = const Value.absent(),
                Value<String?> abbreviation = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> adoptedDate = const Value.absent(),
                Value<String?> entryIntoForceDate = const Value.absent(),
                Value<String?> officialUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatiesCompanion(
                code: code,
                name: name,
                nameKo: nameKo,
                abbreviation: abbreviation,
                category: category,
                description: description,
                adoptedDate: adoptedDate,
                entryIntoForceDate: entryIntoForceDate,
                officialUrl: officialUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                required String name,
                Value<String?> nameKo = const Value.absent(),
                Value<String?> abbreviation = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> adoptedDate = const Value.absent(),
                Value<String?> entryIntoForceDate = const Value.absent(),
                Value<String?> officialUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatiesCompanion.insert(
                code: code,
                name: name,
                nameKo: nameKo,
                abbreviation: abbreviation,
                category: category,
                description: description,
                adoptedDate: adoptedDate,
                entryIntoForceDate: entryIntoForceDate,
                officialUrl: officialUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreatiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatiesTable,
      TreatyRecord,
      $$TreatiesTableFilterComposer,
      $$TreatiesTableOrderingComposer,
      $$TreatiesTableAnnotationComposer,
      $$TreatiesTableCreateCompanionBuilder,
      $$TreatiesTableUpdateCompanionBuilder,
      (
        TreatyRecord,
        BaseReferences<_$AppDatabase, $TreatiesTable, TreatyRecord>,
      ),
      TreatyRecord,
      PrefetchHooks Function()
    >;
typedef $$TreatyArticlesTableCreateCompanionBuilder =
    TreatyArticlesCompanion Function({
      Value<int> id,
      required String treatyCode,
      required String articleNumber,
      Value<String?> title,
      required String content,
      Value<String?> sourceUrl,
    });
typedef $$TreatyArticlesTableUpdateCompanionBuilder =
    TreatyArticlesCompanion Function({
      Value<int> id,
      Value<String> treatyCode,
      Value<String> articleNumber,
      Value<String?> title,
      Value<String> content,
      Value<String?> sourceUrl,
    });

class $$TreatyArticlesTableFilterComposer
    extends Composer<_$AppDatabase, $TreatyArticlesTable> {
  $$TreatyArticlesTableFilterComposer({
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

  ColumnFilters<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get articleNumber => $composableBuilder(
    column: $table.articleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreatyArticlesTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatyArticlesTable> {
  $$TreatyArticlesTableOrderingComposer({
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

  ColumnOrderings<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get articleNumber => $composableBuilder(
    column: $table.articleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreatyArticlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatyArticlesTable> {
  $$TreatyArticlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get articleNumber => $composableBuilder(
    column: $table.articleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);
}

class $$TreatyArticlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatyArticlesTable,
          TreatyArticle,
          $$TreatyArticlesTableFilterComposer,
          $$TreatyArticlesTableOrderingComposer,
          $$TreatyArticlesTableAnnotationComposer,
          $$TreatyArticlesTableCreateCompanionBuilder,
          $$TreatyArticlesTableUpdateCompanionBuilder,
          (
            TreatyArticle,
            BaseReferences<_$AppDatabase, $TreatyArticlesTable, TreatyArticle>,
          ),
          TreatyArticle,
          PrefetchHooks Function()
        > {
  $$TreatyArticlesTableTableManager(
    _$AppDatabase db,
    $TreatyArticlesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatyArticlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreatyArticlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreatyArticlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> treatyCode = const Value.absent(),
                Value<String> articleNumber = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
              }) => TreatyArticlesCompanion(
                id: id,
                treatyCode: treatyCode,
                articleNumber: articleNumber,
                title: title,
                content: content,
                sourceUrl: sourceUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String treatyCode,
                required String articleNumber,
                Value<String?> title = const Value.absent(),
                required String content,
                Value<String?> sourceUrl = const Value.absent(),
              }) => TreatyArticlesCompanion.insert(
                id: id,
                treatyCode: treatyCode,
                articleNumber: articleNumber,
                title: title,
                content: content,
                sourceUrl: sourceUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreatyArticlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatyArticlesTable,
      TreatyArticle,
      $$TreatyArticlesTableFilterComposer,
      $$TreatyArticlesTableOrderingComposer,
      $$TreatyArticlesTableAnnotationComposer,
      $$TreatyArticlesTableCreateCompanionBuilder,
      $$TreatyArticlesTableUpdateCompanionBuilder,
      (
        TreatyArticle,
        BaseReferences<_$AppDatabase, $TreatyArticlesTable, TreatyArticle>,
      ),
      TreatyArticle,
      PrefetchHooks Function()
    >;
typedef $$RatificationsTableCreateCompanionBuilder =
    RatificationsCompanion Function({
      Value<int> id,
      required String countryCode,
      required String treatyCode,
      required String status,
      Value<String?> signatureDate,
      Value<String?> ratificationDate,
      Value<String?> entryIntoForceDate,
      Value<String?> updatedAt,
    });
typedef $$RatificationsTableUpdateCompanionBuilder =
    RatificationsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String> treatyCode,
      Value<String> status,
      Value<String?> signatureDate,
      Value<String?> ratificationDate,
      Value<String?> entryIntoForceDate,
      Value<String?> updatedAt,
    });

class $$RatificationsTableFilterComposer
    extends Composer<_$AppDatabase, $RatificationsTable> {
  $$RatificationsTableFilterComposer({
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

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureDate => $composableBuilder(
    column: $table.signatureDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ratificationDate => $composableBuilder(
    column: $table.ratificationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RatificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RatificationsTable> {
  $$RatificationsTableOrderingComposer({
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

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureDate => $composableBuilder(
    column: $table.signatureDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ratificationDate => $composableBuilder(
    column: $table.ratificationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RatificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RatificationsTable> {
  $$RatificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get signatureDate => $composableBuilder(
    column: $table.signatureDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ratificationDate => $composableBuilder(
    column: $table.ratificationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryIntoForceDate => $composableBuilder(
    column: $table.entryIntoForceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RatificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RatificationsTable,
          Ratification,
          $$RatificationsTableFilterComposer,
          $$RatificationsTableOrderingComposer,
          $$RatificationsTableAnnotationComposer,
          $$RatificationsTableCreateCompanionBuilder,
          $$RatificationsTableUpdateCompanionBuilder,
          (
            Ratification,
            BaseReferences<_$AppDatabase, $RatificationsTable, Ratification>,
          ),
          Ratification,
          PrefetchHooks Function()
        > {
  $$RatificationsTableTableManager(_$AppDatabase db, $RatificationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RatificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RatificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RatificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> treatyCode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> signatureDate = const Value.absent(),
                Value<String?> ratificationDate = const Value.absent(),
                Value<String?> entryIntoForceDate = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => RatificationsCompanion(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                status: status,
                signatureDate: signatureDate,
                ratificationDate: ratificationDate,
                entryIntoForceDate: entryIntoForceDate,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                required String treatyCode,
                required String status,
                Value<String?> signatureDate = const Value.absent(),
                Value<String?> ratificationDate = const Value.absent(),
                Value<String?> entryIntoForceDate = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => RatificationsCompanion.insert(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                status: status,
                signatureDate: signatureDate,
                ratificationDate: ratificationDate,
                entryIntoForceDate: entryIntoForceDate,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RatificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RatificationsTable,
      Ratification,
      $$RatificationsTableFilterComposer,
      $$RatificationsTableOrderingComposer,
      $$RatificationsTableAnnotationComposer,
      $$RatificationsTableCreateCompanionBuilder,
      $$RatificationsTableUpdateCompanionBuilder,
      (
        Ratification,
        BaseReferences<_$AppDatabase, $RatificationsTable, Ratification>,
      ),
      Ratification,
      PrefetchHooks Function()
    >;
typedef $$ReservationsTableCreateCompanionBuilder =
    ReservationsCompanion Function({
      Value<int> id,
      required String countryCode,
      required String treatyCode,
      required String type,
      required String content,
      Value<String?> date,
      Value<String?> sourceUrl,
    });
typedef $$ReservationsTableUpdateCompanionBuilder =
    ReservationsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String> treatyCode,
      Value<String> type,
      Value<String> content,
      Value<String?> date,
      Value<String?> sourceUrl,
    });

class $$ReservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableFilterComposer({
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

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableOrderingComposer({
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

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);
}

class $$ReservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReservationsTable,
          Reservation,
          $$ReservationsTableFilterComposer,
          $$ReservationsTableOrderingComposer,
          $$ReservationsTableAnnotationComposer,
          $$ReservationsTableCreateCompanionBuilder,
          $$ReservationsTableUpdateCompanionBuilder,
          (
            Reservation,
            BaseReferences<_$AppDatabase, $ReservationsTable, Reservation>,
          ),
          Reservation,
          PrefetchHooks Function()
        > {
  $$ReservationsTableTableManager(_$AppDatabase db, $ReservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> treatyCode = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
              }) => ReservationsCompanion(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                type: type,
                content: content,
                date: date,
                sourceUrl: sourceUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                required String treatyCode,
                required String type,
                required String content,
                Value<String?> date = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
              }) => ReservationsCompanion.insert(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                type: type,
                content: content,
                date: date,
                sourceUrl: sourceUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReservationsTable,
      Reservation,
      $$ReservationsTableFilterComposer,
      $$ReservationsTableOrderingComposer,
      $$ReservationsTableAnnotationComposer,
      $$ReservationsTableCreateCompanionBuilder,
      $$ReservationsTableUpdateCompanionBuilder,
      (
        Reservation,
        BaseReferences<_$AppDatabase, $ReservationsTable, Reservation>,
      ),
      Reservation,
      PrefetchHooks Function()
    >;
typedef $$RecommendationsTableCreateCompanionBuilder =
    RecommendationsCompanion Function({
      Value<int> id,
      required String countryCode,
      Value<String?> treatyCode,
      Value<String?> body,
      required String content,
      Value<String?> responseStatus,
      Value<String?> sourceUrl,
    });
typedef $$RecommendationsTableUpdateCompanionBuilder =
    RecommendationsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String?> treatyCode,
      Value<String?> body,
      Value<String> content,
      Value<String?> responseStatus,
      Value<String?> sourceUrl,
    });

class $$RecommendationsTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableFilterComposer({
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

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseStatus => $composableBuilder(
    column: $table.responseStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecommendationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableOrderingComposer({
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

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseStatus => $composableBuilder(
    column: $table.responseStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecommendationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get responseStatus => $composableBuilder(
    column: $table.responseStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);
}

class $$RecommendationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecommendationsTable,
          Recommendation,
          $$RecommendationsTableFilterComposer,
          $$RecommendationsTableOrderingComposer,
          $$RecommendationsTableAnnotationComposer,
          $$RecommendationsTableCreateCompanionBuilder,
          $$RecommendationsTableUpdateCompanionBuilder,
          (
            Recommendation,
            BaseReferences<
              _$AppDatabase,
              $RecommendationsTable,
              Recommendation
            >,
          ),
          Recommendation,
          PrefetchHooks Function()
        > {
  $$RecommendationsTableTableManager(
    _$AppDatabase db,
    $RecommendationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String?> treatyCode = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> responseStatus = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
              }) => RecommendationsCompanion(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                body: body,
                content: content,
                responseStatus: responseStatus,
                sourceUrl: sourceUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                Value<String?> treatyCode = const Value.absent(),
                Value<String?> body = const Value.absent(),
                required String content,
                Value<String?> responseStatus = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
              }) => RecommendationsCompanion.insert(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                body: body,
                content: content,
                responseStatus: responseStatus,
                sourceUrl: sourceUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecommendationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecommendationsTable,
      Recommendation,
      $$RecommendationsTableFilterComposer,
      $$RecommendationsTableOrderingComposer,
      $$RecommendationsTableAnnotationComposer,
      $$RecommendationsTableCreateCompanionBuilder,
      $$RecommendationsTableUpdateCompanionBuilder,
      (
        Recommendation,
        BaseReferences<_$AppDatabase, $RecommendationsTable, Recommendation>,
      ),
      Recommendation,
      PrefetchHooks Function()
    >;
typedef $$ReviewsTableCreateCompanionBuilder =
    ReviewsCompanion Function({
      Value<int> id,
      required String countryCode,
      required String treatyCode,
      Value<String?> reviewDate,
      Value<String?> documentUrl,
      Value<String?> summary,
    });
typedef $$ReviewsTableUpdateCompanionBuilder =
    ReviewsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String> treatyCode,
      Value<String?> reviewDate,
      Value<String?> documentUrl,
      Value<String?> summary,
    });

class $$ReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableFilterComposer({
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

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentUrl => $composableBuilder(
    column: $table.documentUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableOrderingComposer({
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

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentUrl => $composableBuilder(
    column: $table.documentUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get treatyCode => $composableBuilder(
    column: $table.treatyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get documentUrl => $composableBuilder(
    column: $table.documentUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);
}

class $$ReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewsTable,
          Review,
          $$ReviewsTableFilterComposer,
          $$ReviewsTableOrderingComposer,
          $$ReviewsTableAnnotationComposer,
          $$ReviewsTableCreateCompanionBuilder,
          $$ReviewsTableUpdateCompanionBuilder,
          (Review, BaseReferences<_$AppDatabase, $ReviewsTable, Review>),
          Review,
          PrefetchHooks Function()
        > {
  $$ReviewsTableTableManager(_$AppDatabase db, $ReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> treatyCode = const Value.absent(),
                Value<String?> reviewDate = const Value.absent(),
                Value<String?> documentUrl = const Value.absent(),
                Value<String?> summary = const Value.absent(),
              }) => ReviewsCompanion(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                reviewDate: reviewDate,
                documentUrl: documentUrl,
                summary: summary,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                required String treatyCode,
                Value<String?> reviewDate = const Value.absent(),
                Value<String?> documentUrl = const Value.absent(),
                Value<String?> summary = const Value.absent(),
              }) => ReviewsCompanion.insert(
                id: id,
                countryCode: countryCode,
                treatyCode: treatyCode,
                reviewDate: reviewDate,
                documentUrl: documentUrl,
                summary: summary,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewsTable,
      Review,
      $$ReviewsTableFilterComposer,
      $$ReviewsTableOrderingComposer,
      $$ReviewsTableAnnotationComposer,
      $$ReviewsTableCreateCompanionBuilder,
      $$ReviewsTableUpdateCompanionBuilder,
      (Review, BaseReferences<_$AppDatabase, $ReviewsTable, Review>),
      Review,
      PrefetchHooks Function()
    >;
typedef $$SourcesTableCreateCompanionBuilder =
    SourcesCompanion Function({
      Value<int> id,
      required String name,
      required String url,
      required String dataType,
      Value<String?> lastChecked,
    });
typedef $$SourcesTableUpdateCompanionBuilder =
    SourcesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> url,
      Value<String> dataType,
      Value<String?> lastChecked,
    });

class $$SourcesTableFilterComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataType => $composableBuilder(
    column: $table.dataType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataType => $composableBuilder(
    column: $table.dataType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => column,
  );
}

class $$SourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourcesTable,
          Source,
          $$SourcesTableFilterComposer,
          $$SourcesTableOrderingComposer,
          $$SourcesTableAnnotationComposer,
          $$SourcesTableCreateCompanionBuilder,
          $$SourcesTableUpdateCompanionBuilder,
          (Source, BaseReferences<_$AppDatabase, $SourcesTable, Source>),
          Source,
          PrefetchHooks Function()
        > {
  $$SourcesTableTableManager(_$AppDatabase db, $SourcesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> dataType = const Value.absent(),
                Value<String?> lastChecked = const Value.absent(),
              }) => SourcesCompanion(
                id: id,
                name: name,
                url: url,
                dataType: dataType,
                lastChecked: lastChecked,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String url,
                required String dataType,
                Value<String?> lastChecked = const Value.absent(),
              }) => SourcesCompanion.insert(
                id: id,
                name: name,
                url: url,
                dataType: dataType,
                lastChecked: lastChecked,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourcesTable,
      Source,
      $$SourcesTableFilterComposer,
      $$SourcesTableOrderingComposer,
      $$SourcesTableAnnotationComposer,
      $$SourcesTableCreateCompanionBuilder,
      $$SourcesTableUpdateCompanionBuilder,
      (Source, BaseReferences<_$AppDatabase, $SourcesTable, Source>),
      Source,
      PrefetchHooks Function()
    >;
typedef $$SyncLogsTableCreateCompanionBuilder =
    SyncLogsCompanion Function({
      Value<int> id,
      required String sourceName,
      required String syncedAt,
      required String result,
      Value<String?> message,
    });
typedef $$SyncLogsTableUpdateCompanionBuilder =
    SyncLogsCompanion Function({
      Value<int> id,
      Value<String> sourceName,
      Value<String> syncedAt,
      Value<String> result,
      Value<String?> message,
    });

class $$SyncLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableFilterComposer({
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

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableOrderingComposer({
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

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);
}

class $$SyncLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncLogsTable,
          SyncLog,
          $$SyncLogsTableFilterComposer,
          $$SyncLogsTableOrderingComposer,
          $$SyncLogsTableAnnotationComposer,
          $$SyncLogsTableCreateCompanionBuilder,
          $$SyncLogsTableUpdateCompanionBuilder,
          (SyncLog, BaseReferences<_$AppDatabase, $SyncLogsTable, SyncLog>),
          SyncLog,
          PrefetchHooks Function()
        > {
  $$SyncLogsTableTableManager(_$AppDatabase db, $SyncLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<String> syncedAt = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<String?> message = const Value.absent(),
              }) => SyncLogsCompanion(
                id: id,
                sourceName: sourceName,
                syncedAt: syncedAt,
                result: result,
                message: message,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sourceName,
                required String syncedAt,
                required String result,
                Value<String?> message = const Value.absent(),
              }) => SyncLogsCompanion.insert(
                id: id,
                sourceName: sourceName,
                syncedAt: syncedAt,
                result: result,
                message: message,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncLogsTable,
      SyncLog,
      $$SyncLogsTableFilterComposer,
      $$SyncLogsTableOrderingComposer,
      $$SyncLogsTableAnnotationComposer,
      $$SyncLogsTableCreateCompanionBuilder,
      $$SyncLogsTableUpdateCompanionBuilder,
      (SyncLog, BaseReferences<_$AppDatabase, $SyncLogsTable, SyncLog>),
      SyncLog,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> id,
      required String itemType,
      required String itemCode,
      required String createdAt,
    });
typedef $$FavoritesTableUpdateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> id,
      Value<String> itemType,
      Value<String> itemCode,
      Value<String> createdAt,
    });

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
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

  ColumnFilters<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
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

  ColumnOrderings<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemType =>
      $composableBuilder(column: $table.itemType, builder: (column) => column);

  GeneratedColumn<String> get itemCode =>
      $composableBuilder(column: $table.itemCode, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> itemType = const Value.absent(),
                Value<String> itemCode = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => FavoritesCompanion(
                id: id,
                itemType: itemType,
                itemCode: itemCode,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String itemType,
                required String itemCode,
                required String createdAt,
              }) => FavoritesCompanion.insert(
                id: id,
                itemType: itemType,
                itemCode: itemCode,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CountriesTableTableManager get countries =>
      $$CountriesTableTableManager(_db, _db.countries);
  $$TreatiesTableTableManager get treaties =>
      $$TreatiesTableTableManager(_db, _db.treaties);
  $$TreatyArticlesTableTableManager get treatyArticles =>
      $$TreatyArticlesTableTableManager(_db, _db.treatyArticles);
  $$RatificationsTableTableManager get ratifications =>
      $$RatificationsTableTableManager(_db, _db.ratifications);
  $$ReservationsTableTableManager get reservations =>
      $$ReservationsTableTableManager(_db, _db.reservations);
  $$RecommendationsTableTableManager get recommendations =>
      $$RecommendationsTableTableManager(_db, _db.recommendations);
  $$ReviewsTableTableManager get reviews =>
      $$ReviewsTableTableManager(_db, _db.reviews);
  $$SourcesTableTableManager get sources =>
      $$SourcesTableTableManager(_db, _db.sources);
  $$SyncLogsTableTableManager get syncLogs =>
      $$SyncLogsTableTableManager(_db, _db.syncLogs);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
}
