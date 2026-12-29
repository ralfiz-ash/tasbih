// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DhikrCountersTable extends DhikrCounters
    with TableInfo<$DhikrCountersTable, DhikrCounterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DhikrCountersTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicTextMeta = const VerificationMeta(
    'arabicText',
  );
  @override
  late final GeneratedColumn<String> arabicText = GeneratedColumn<String>(
    'arabic_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transliterationMeta = const VerificationMeta(
    'transliteration',
  );
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
    'transliteration',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalCountMeta = const VerificationMeta(
    'totalCount',
  );
  @override
  late final GeneratedColumn<int> totalCount = GeneratedColumn<int>(
    'total_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dailyLimitEnabledMeta = const VerificationMeta(
    'dailyLimitEnabled',
  );
  @override
  late final GeneratedColumn<bool> dailyLimitEnabled = GeneratedColumn<bool>(
    'daily_limit_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("daily_limit_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dailyLimitMeta = const VerificationMeta(
    'dailyLimit',
  );
  @override
  late final GeneratedColumn<int> dailyLimit = GeneratedColumn<int>(
    'daily_limit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetLimitEnabledMeta =
      const VerificationMeta('targetLimitEnabled');
  @override
  late final GeneratedColumn<bool> targetLimitEnabled = GeneratedColumn<bool>(
    'target_limit_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("target_limit_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _targetLimitMeta = const VerificationMeta(
    'targetLimit',
  );
  @override
  late final GeneratedColumn<int> targetLimit = GeneratedColumn<int>(
    'target_limit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    totalCount,
    dailyLimitEnabled,
    dailyLimit,
    targetLimitEnabled,
    targetLimit,
    isArchived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dhikr_counters';
  @override
  VerificationContext validateIntegrity(
    Insertable<DhikrCounterRow> instance, {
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
    if (data.containsKey('arabic_text')) {
      context.handle(
        _arabicTextMeta,
        arabicText.isAcceptableOrUnknown(data['arabic_text']!, _arabicTextMeta),
      );
    }
    if (data.containsKey('transliteration')) {
      context.handle(
        _transliterationMeta,
        transliteration.isAcceptableOrUnknown(
          data['transliteration']!,
          _transliterationMeta,
        ),
      );
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    }
    if (data.containsKey('total_count')) {
      context.handle(
        _totalCountMeta,
        totalCount.isAcceptableOrUnknown(data['total_count']!, _totalCountMeta),
      );
    }
    if (data.containsKey('daily_limit_enabled')) {
      context.handle(
        _dailyLimitEnabledMeta,
        dailyLimitEnabled.isAcceptableOrUnknown(
          data['daily_limit_enabled']!,
          _dailyLimitEnabledMeta,
        ),
      );
    }
    if (data.containsKey('daily_limit')) {
      context.handle(
        _dailyLimitMeta,
        dailyLimit.isAcceptableOrUnknown(data['daily_limit']!, _dailyLimitMeta),
      );
    }
    if (data.containsKey('target_limit_enabled')) {
      context.handle(
        _targetLimitEnabledMeta,
        targetLimitEnabled.isAcceptableOrUnknown(
          data['target_limit_enabled']!,
          _targetLimitEnabledMeta,
        ),
      );
    }
    if (data.containsKey('target_limit')) {
      context.handle(
        _targetLimitMeta,
        targetLimit.isAcceptableOrUnknown(
          data['target_limit']!,
          _targetLimitMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DhikrCounterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DhikrCounterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      arabicText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_text'],
      ),
      transliteration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration'],
      ),
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      ),
      totalCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_count'],
      )!,
      dailyLimitEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}daily_limit_enabled'],
      )!,
      dailyLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_limit'],
      ),
      targetLimitEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}target_limit_enabled'],
      )!,
      targetLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_limit'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DhikrCountersTable createAlias(String alias) {
    return $DhikrCountersTable(attachedDatabase, alias);
  }
}

class DhikrCounterRow extends DataClass implements Insertable<DhikrCounterRow> {
  final int id;

  /// Empty while the counter is unnamed.
  final String name;
  final String? arabicText;
  final String? transliteration;
  final String? meaning;
  final int totalCount;
  final bool dailyLimitEnabled;
  final int? dailyLimit;
  final bool targetLimitEnabled;
  final int? targetLimit;

  /// No longer used: counters are deleted instead. Kept to avoid a migration.
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DhikrCounterRow({
    required this.id,
    required this.name,
    this.arabicText,
    this.transliteration,
    this.meaning,
    required this.totalCount,
    required this.dailyLimitEnabled,
    this.dailyLimit,
    required this.targetLimitEnabled,
    this.targetLimit,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || arabicText != null) {
      map['arabic_text'] = Variable<String>(arabicText);
    }
    if (!nullToAbsent || transliteration != null) {
      map['transliteration'] = Variable<String>(transliteration);
    }
    if (!nullToAbsent || meaning != null) {
      map['meaning'] = Variable<String>(meaning);
    }
    map['total_count'] = Variable<int>(totalCount);
    map['daily_limit_enabled'] = Variable<bool>(dailyLimitEnabled);
    if (!nullToAbsent || dailyLimit != null) {
      map['daily_limit'] = Variable<int>(dailyLimit);
    }
    map['target_limit_enabled'] = Variable<bool>(targetLimitEnabled);
    if (!nullToAbsent || targetLimit != null) {
      map['target_limit'] = Variable<int>(targetLimit);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DhikrCountersCompanion toCompanion(bool nullToAbsent) {
    return DhikrCountersCompanion(
      id: Value(id),
      name: Value(name),
      arabicText: arabicText == null && nullToAbsent
          ? const Value.absent()
          : Value(arabicText),
      transliteration: transliteration == null && nullToAbsent
          ? const Value.absent()
          : Value(transliteration),
      meaning: meaning == null && nullToAbsent
          ? const Value.absent()
          : Value(meaning),
      totalCount: Value(totalCount),
      dailyLimitEnabled: Value(dailyLimitEnabled),
      dailyLimit: dailyLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyLimit),
      targetLimitEnabled: Value(targetLimitEnabled),
      targetLimit: targetLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(targetLimit),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DhikrCounterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DhikrCounterRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      arabicText: serializer.fromJson<String?>(json['arabicText']),
      transliteration: serializer.fromJson<String?>(json['transliteration']),
      meaning: serializer.fromJson<String?>(json['meaning']),
      totalCount: serializer.fromJson<int>(json['totalCount']),
      dailyLimitEnabled: serializer.fromJson<bool>(json['dailyLimitEnabled']),
      dailyLimit: serializer.fromJson<int?>(json['dailyLimit']),
      targetLimitEnabled: serializer.fromJson<bool>(json['targetLimitEnabled']),
      targetLimit: serializer.fromJson<int?>(json['targetLimit']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'arabicText': serializer.toJson<String?>(arabicText),
      'transliteration': serializer.toJson<String?>(transliteration),
      'meaning': serializer.toJson<String?>(meaning),
      'totalCount': serializer.toJson<int>(totalCount),
      'dailyLimitEnabled': serializer.toJson<bool>(dailyLimitEnabled),
      'dailyLimit': serializer.toJson<int?>(dailyLimit),
      'targetLimitEnabled': serializer.toJson<bool>(targetLimitEnabled),
      'targetLimit': serializer.toJson<int?>(targetLimit),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DhikrCounterRow copyWith({
    int? id,
    String? name,
    Value<String?> arabicText = const Value.absent(),
    Value<String?> transliteration = const Value.absent(),
    Value<String?> meaning = const Value.absent(),
    int? totalCount,
    bool? dailyLimitEnabled,
    Value<int?> dailyLimit = const Value.absent(),
    bool? targetLimitEnabled,
    Value<int?> targetLimit = const Value.absent(),
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DhikrCounterRow(
    id: id ?? this.id,
    name: name ?? this.name,
    arabicText: arabicText.present ? arabicText.value : this.arabicText,
    transliteration: transliteration.present
        ? transliteration.value
        : this.transliteration,
    meaning: meaning.present ? meaning.value : this.meaning,
    totalCount: totalCount ?? this.totalCount,
    dailyLimitEnabled: dailyLimitEnabled ?? this.dailyLimitEnabled,
    dailyLimit: dailyLimit.present ? dailyLimit.value : this.dailyLimit,
    targetLimitEnabled: targetLimitEnabled ?? this.targetLimitEnabled,
    targetLimit: targetLimit.present ? targetLimit.value : this.targetLimit,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DhikrCounterRow copyWithCompanion(DhikrCountersCompanion data) {
    return DhikrCounterRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      arabicText: data.arabicText.present
          ? data.arabicText.value
          : this.arabicText,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      meaning: data.meaning.present ? data.meaning.value : this.meaning,
      totalCount: data.totalCount.present
          ? data.totalCount.value
          : this.totalCount,
      dailyLimitEnabled: data.dailyLimitEnabled.present
          ? data.dailyLimitEnabled.value
          : this.dailyLimitEnabled,
      dailyLimit: data.dailyLimit.present
          ? data.dailyLimit.value
          : this.dailyLimit,
      targetLimitEnabled: data.targetLimitEnabled.present
          ? data.targetLimitEnabled.value
          : this.targetLimitEnabled,
      targetLimit: data.targetLimit.present
          ? data.targetLimit.value
          : this.targetLimit,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DhikrCounterRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('arabicText: $arabicText, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaning: $meaning, ')
          ..write('totalCount: $totalCount, ')
          ..write('dailyLimitEnabled: $dailyLimitEnabled, ')
          ..write('dailyLimit: $dailyLimit, ')
          ..write('targetLimitEnabled: $targetLimitEnabled, ')
          ..write('targetLimit: $targetLimit, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    totalCount,
    dailyLimitEnabled,
    dailyLimit,
    targetLimitEnabled,
    targetLimit,
    isArchived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DhikrCounterRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.arabicText == this.arabicText &&
          other.transliteration == this.transliteration &&
          other.meaning == this.meaning &&
          other.totalCount == this.totalCount &&
          other.dailyLimitEnabled == this.dailyLimitEnabled &&
          other.dailyLimit == this.dailyLimit &&
          other.targetLimitEnabled == this.targetLimitEnabled &&
          other.targetLimit == this.targetLimit &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DhikrCountersCompanion extends UpdateCompanion<DhikrCounterRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> arabicText;
  final Value<String?> transliteration;
  final Value<String?> meaning;
  final Value<int> totalCount;
  final Value<bool> dailyLimitEnabled;
  final Value<int?> dailyLimit;
  final Value<bool> targetLimitEnabled;
  final Value<int?> targetLimit;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DhikrCountersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.arabicText = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.meaning = const Value.absent(),
    this.totalCount = const Value.absent(),
    this.dailyLimitEnabled = const Value.absent(),
    this.dailyLimit = const Value.absent(),
    this.targetLimitEnabled = const Value.absent(),
    this.targetLimit = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DhikrCountersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.arabicText = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.meaning = const Value.absent(),
    this.totalCount = const Value.absent(),
    this.dailyLimitEnabled = const Value.absent(),
    this.dailyLimit = const Value.absent(),
    this.targetLimitEnabled = const Value.absent(),
    this.targetLimit = const Value.absent(),
    this.isArchived = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DhikrCounterRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? arabicText,
    Expression<String>? transliteration,
    Expression<String>? meaning,
    Expression<int>? totalCount,
    Expression<bool>? dailyLimitEnabled,
    Expression<int>? dailyLimit,
    Expression<bool>? targetLimitEnabled,
    Expression<int>? targetLimit,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (arabicText != null) 'arabic_text': arabicText,
      if (transliteration != null) 'transliteration': transliteration,
      if (meaning != null) 'meaning': meaning,
      if (totalCount != null) 'total_count': totalCount,
      if (dailyLimitEnabled != null) 'daily_limit_enabled': dailyLimitEnabled,
      if (dailyLimit != null) 'daily_limit': dailyLimit,
      if (targetLimitEnabled != null)
        'target_limit_enabled': targetLimitEnabled,
      if (targetLimit != null) 'target_limit': targetLimit,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DhikrCountersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? arabicText,
    Value<String?>? transliteration,
    Value<String?>? meaning,
    Value<int>? totalCount,
    Value<bool>? dailyLimitEnabled,
    Value<int?>? dailyLimit,
    Value<bool>? targetLimitEnabled,
    Value<int?>? targetLimit,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DhikrCountersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      meaning: meaning ?? this.meaning,
      totalCount: totalCount ?? this.totalCount,
      dailyLimitEnabled: dailyLimitEnabled ?? this.dailyLimitEnabled,
      dailyLimit: dailyLimit ?? this.dailyLimit,
      targetLimitEnabled: targetLimitEnabled ?? this.targetLimitEnabled,
      targetLimit: targetLimit ?? this.targetLimit,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (arabicText.present) {
      map['arabic_text'] = Variable<String>(arabicText.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (totalCount.present) {
      map['total_count'] = Variable<int>(totalCount.value);
    }
    if (dailyLimitEnabled.present) {
      map['daily_limit_enabled'] = Variable<bool>(dailyLimitEnabled.value);
    }
    if (dailyLimit.present) {
      map['daily_limit'] = Variable<int>(dailyLimit.value);
    }
    if (targetLimitEnabled.present) {
      map['target_limit_enabled'] = Variable<bool>(targetLimitEnabled.value);
    }
    if (targetLimit.present) {
      map['target_limit'] = Variable<int>(targetLimit.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DhikrCountersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('arabicText: $arabicText, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaning: $meaning, ')
          ..write('totalCount: $totalCount, ')
          ..write('dailyLimitEnabled: $dailyLimitEnabled, ')
          ..write('dailyLimit: $dailyLimit, ')
          ..write('targetLimitEnabled: $targetLimitEnabled, ')
          ..write('targetLimit: $targetLimit, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DhikrDailyRecordsTable extends DhikrDailyRecords
    with TableInfo<$DhikrDailyRecordsTable, DhikrDailyRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DhikrDailyRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _counterIdMeta = const VerificationMeta(
    'counterId',
  );
  @override
  late final GeneratedColumn<int> counterId = GeneratedColumn<int>(
    'counter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES dhikr_counters (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> localDate =
      GeneratedColumn<String>(
        'local_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($DhikrDailyRecordsTable.$converterlocalDate);
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    counterId,
    localDate,
    count,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dhikr_daily_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<DhikrDailyRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('counter_id')) {
      context.handle(
        _counterIdMeta,
        counterId.isAcceptableOrUnknown(data['counter_id']!, _counterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_counterIdMeta);
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    } else if (isInserting) {
      context.missing(_countMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {counterId, localDate},
  ];
  @override
  DhikrDailyRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DhikrDailyRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      counterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counter_id'],
      )!,
      localDate: $DhikrDailyRecordsTable.$converterlocalDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}local_date'],
        )!,
      ),
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DhikrDailyRecordsTable createAlias(String alias) {
    return $DhikrDailyRecordsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterlocalDate =
      const LocalDateConverter();
}

class DhikrDailyRecordRow extends DataClass
    implements Insertable<DhikrDailyRecordRow> {
  final int id;
  final int counterId;
  final LocalDate localDate;
  final int count;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DhikrDailyRecordRow({
    required this.id,
    required this.counterId,
    required this.localDate,
    required this.count,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['counter_id'] = Variable<int>(counterId);
    {
      map['local_date'] = Variable<String>(
        $DhikrDailyRecordsTable.$converterlocalDate.toSql(localDate),
      );
    }
    map['count'] = Variable<int>(count);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DhikrDailyRecordsCompanion toCompanion(bool nullToAbsent) {
    return DhikrDailyRecordsCompanion(
      id: Value(id),
      counterId: Value(counterId),
      localDate: Value(localDate),
      count: Value(count),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DhikrDailyRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DhikrDailyRecordRow(
      id: serializer.fromJson<int>(json['id']),
      counterId: serializer.fromJson<int>(json['counterId']),
      localDate: serializer.fromJson<LocalDate>(json['localDate']),
      count: serializer.fromJson<int>(json['count']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'counterId': serializer.toJson<int>(counterId),
      'localDate': serializer.toJson<LocalDate>(localDate),
      'count': serializer.toJson<int>(count),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DhikrDailyRecordRow copyWith({
    int? id,
    int? counterId,
    LocalDate? localDate,
    int? count,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DhikrDailyRecordRow(
    id: id ?? this.id,
    counterId: counterId ?? this.counterId,
    localDate: localDate ?? this.localDate,
    count: count ?? this.count,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DhikrDailyRecordRow copyWithCompanion(DhikrDailyRecordsCompanion data) {
    return DhikrDailyRecordRow(
      id: data.id.present ? data.id.value : this.id,
      counterId: data.counterId.present ? data.counterId.value : this.counterId,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      count: data.count.present ? data.count.value : this.count,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DhikrDailyRecordRow(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('localDate: $localDate, ')
          ..write('count: $count, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, counterId, localDate, count, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DhikrDailyRecordRow &&
          other.id == this.id &&
          other.counterId == this.counterId &&
          other.localDate == this.localDate &&
          other.count == this.count &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DhikrDailyRecordsCompanion extends UpdateCompanion<DhikrDailyRecordRow> {
  final Value<int> id;
  final Value<int> counterId;
  final Value<LocalDate> localDate;
  final Value<int> count;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DhikrDailyRecordsCompanion({
    this.id = const Value.absent(),
    this.counterId = const Value.absent(),
    this.localDate = const Value.absent(),
    this.count = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DhikrDailyRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int counterId,
    required LocalDate localDate,
    required int count,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : counterId = Value(counterId),
       localDate = Value(localDate),
       count = Value(count),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DhikrDailyRecordRow> custom({
    Expression<int>? id,
    Expression<int>? counterId,
    Expression<String>? localDate,
    Expression<int>? count,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterId != null) 'counter_id': counterId,
      if (localDate != null) 'local_date': localDate,
      if (count != null) 'count': count,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DhikrDailyRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? counterId,
    Value<LocalDate>? localDate,
    Value<int>? count,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DhikrDailyRecordsCompanion(
      id: id ?? this.id,
      counterId: counterId ?? this.counterId,
      localDate: localDate ?? this.localDate,
      count: count ?? this.count,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (counterId.present) {
      map['counter_id'] = Variable<int>(counterId.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(
        $DhikrDailyRecordsTable.$converterlocalDate.toSql(localDate.value),
      );
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DhikrDailyRecordsCompanion(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('localDate: $localDate, ')
          ..write('count: $count, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DhikrSessionsTable extends DhikrSessions
    with TableInfo<$DhikrSessionsTable, DhikrSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DhikrSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _counterIdMeta = const VerificationMeta(
    'counterId',
  );
  @override
  late final GeneratedColumn<int> counterId = GeneratedColumn<int>(
    'counter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES dhikr_counters (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    counterId,
    startedAt,
    endedAt,
    count,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dhikr_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DhikrSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('counter_id')) {
      context.handle(
        _counterIdMeta,
        counterId.isAcceptableOrUnknown(data['counter_id']!, _counterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_counterIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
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
  DhikrSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DhikrSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      counterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counter_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DhikrSessionsTable createAlias(String alias) {
    return $DhikrSessionsTable(attachedDatabase, alias);
  }
}

class DhikrSessionRow extends DataClass implements Insertable<DhikrSessionRow> {
  final int id;
  final int counterId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int count;
  final DateTime createdAt;
  const DhikrSessionRow({
    required this.id,
    required this.counterId,
    required this.startedAt,
    this.endedAt,
    required this.count,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['counter_id'] = Variable<int>(counterId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['count'] = Variable<int>(count);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DhikrSessionsCompanion toCompanion(bool nullToAbsent) {
    return DhikrSessionsCompanion(
      id: Value(id),
      counterId: Value(counterId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      count: Value(count),
      createdAt: Value(createdAt),
    );
  }

  factory DhikrSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DhikrSessionRow(
      id: serializer.fromJson<int>(json['id']),
      counterId: serializer.fromJson<int>(json['counterId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      count: serializer.fromJson<int>(json['count']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'counterId': serializer.toJson<int>(counterId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'count': serializer.toJson<int>(count),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DhikrSessionRow copyWith({
    int? id,
    int? counterId,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    int? count,
    DateTime? createdAt,
  }) => DhikrSessionRow(
    id: id ?? this.id,
    counterId: counterId ?? this.counterId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    count: count ?? this.count,
    createdAt: createdAt ?? this.createdAt,
  );
  DhikrSessionRow copyWithCompanion(DhikrSessionsCompanion data) {
    return DhikrSessionRow(
      id: data.id.present ? data.id.value : this.id,
      counterId: data.counterId.present ? data.counterId.value : this.counterId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      count: data.count.present ? data.count.value : this.count,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DhikrSessionRow(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('count: $count, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, counterId, startedAt, endedAt, count, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DhikrSessionRow &&
          other.id == this.id &&
          other.counterId == this.counterId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.count == this.count &&
          other.createdAt == this.createdAt);
}

class DhikrSessionsCompanion extends UpdateCompanion<DhikrSessionRow> {
  final Value<int> id;
  final Value<int> counterId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int> count;
  final Value<DateTime> createdAt;
  const DhikrSessionsCompanion({
    this.id = const Value.absent(),
    this.counterId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.count = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DhikrSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int counterId,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.count = const Value.absent(),
    required DateTime createdAt,
  }) : counterId = Value(counterId),
       startedAt = Value(startedAt),
       createdAt = Value(createdAt);
  static Insertable<DhikrSessionRow> custom({
    Expression<int>? id,
    Expression<int>? counterId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? count,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterId != null) 'counter_id': counterId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (count != null) 'count': count,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DhikrSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? counterId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<int>? count,
    Value<DateTime>? createdAt,
  }) {
    return DhikrSessionsCompanion(
      id: id ?? this.id,
      counterId: counterId ?? this.counterId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      count: count ?? this.count,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (counterId.present) {
      map['counter_id'] = Variable<int>(counterId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DhikrSessionsCompanion(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('count: $count, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DhikrPresetsTable extends DhikrPresets
    with TableInfo<$DhikrPresetsTable, DhikrPresetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DhikrPresetsTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _arabicTextMeta = const VerificationMeta(
    'arabicText',
  );
  @override
  late final GeneratedColumn<String> arabicText = GeneratedColumn<String>(
    'arabic_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transliterationMeta = const VerificationMeta(
    'transliteration',
  );
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
    'transliteration',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    false,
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    category,
    sortOrder,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dhikr_presets';
  @override
  VerificationContext validateIntegrity(
    Insertable<DhikrPresetRow> instance, {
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
    if (data.containsKey('arabic_text')) {
      context.handle(
        _arabicTextMeta,
        arabicText.isAcceptableOrUnknown(data['arabic_text']!, _arabicTextMeta),
      );
    } else if (isInserting) {
      context.missing(_arabicTextMeta);
    }
    if (data.containsKey('transliteration')) {
      context.handle(
        _transliterationMeta,
        transliteration.isAcceptableOrUnknown(
          data['transliteration']!,
          _transliterationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transliterationMeta);
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    } else if (isInserting) {
      context.missing(_meaningMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DhikrPresetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DhikrPresetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      arabicText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_text'],
      )!,
      transliteration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration'],
      )!,
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $DhikrPresetsTable createAlias(String alias) {
    return $DhikrPresetsTable(attachedDatabase, alias);
  }
}

class DhikrPresetRow extends DataClass implements Insertable<DhikrPresetRow> {
  final int id;

  /// Unique so that seeding can recognize presets it already added.
  final String name;
  final String arabicText;
  final String transliteration;
  final String meaning;
  final String category;
  final int sortOrder;
  final bool isActive;
  const DhikrPresetRow({
    required this.id,
    required this.name,
    required this.arabicText,
    required this.transliteration,
    required this.meaning,
    required this.category,
    required this.sortOrder,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['arabic_text'] = Variable<String>(arabicText);
    map['transliteration'] = Variable<String>(transliteration);
    map['meaning'] = Variable<String>(meaning);
    map['category'] = Variable<String>(category);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  DhikrPresetsCompanion toCompanion(bool nullToAbsent) {
    return DhikrPresetsCompanion(
      id: Value(id),
      name: Value(name),
      arabicText: Value(arabicText),
      transliteration: Value(transliteration),
      meaning: Value(meaning),
      category: Value(category),
      sortOrder: Value(sortOrder),
      isActive: Value(isActive),
    );
  }

  factory DhikrPresetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DhikrPresetRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      arabicText: serializer.fromJson<String>(json['arabicText']),
      transliteration: serializer.fromJson<String>(json['transliteration']),
      meaning: serializer.fromJson<String>(json['meaning']),
      category: serializer.fromJson<String>(json['category']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'arabicText': serializer.toJson<String>(arabicText),
      'transliteration': serializer.toJson<String>(transliteration),
      'meaning': serializer.toJson<String>(meaning),
      'category': serializer.toJson<String>(category),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  DhikrPresetRow copyWith({
    int? id,
    String? name,
    String? arabicText,
    String? transliteration,
    String? meaning,
    String? category,
    int? sortOrder,
    bool? isActive,
  }) => DhikrPresetRow(
    id: id ?? this.id,
    name: name ?? this.name,
    arabicText: arabicText ?? this.arabicText,
    transliteration: transliteration ?? this.transliteration,
    meaning: meaning ?? this.meaning,
    category: category ?? this.category,
    sortOrder: sortOrder ?? this.sortOrder,
    isActive: isActive ?? this.isActive,
  );
  DhikrPresetRow copyWithCompanion(DhikrPresetsCompanion data) {
    return DhikrPresetRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      arabicText: data.arabicText.present
          ? data.arabicText.value
          : this.arabicText,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      meaning: data.meaning.present ? data.meaning.value : this.meaning,
      category: data.category.present ? data.category.value : this.category,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DhikrPresetRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('arabicText: $arabicText, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaning: $meaning, ')
          ..write('category: $category, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    category,
    sortOrder,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DhikrPresetRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.arabicText == this.arabicText &&
          other.transliteration == this.transliteration &&
          other.meaning == this.meaning &&
          other.category == this.category &&
          other.sortOrder == this.sortOrder &&
          other.isActive == this.isActive);
}

class DhikrPresetsCompanion extends UpdateCompanion<DhikrPresetRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> arabicText;
  final Value<String> transliteration;
  final Value<String> meaning;
  final Value<String> category;
  final Value<int> sortOrder;
  final Value<bool> isActive;
  const DhikrPresetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.arabicText = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.meaning = const Value.absent(),
    this.category = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  DhikrPresetsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String arabicText,
    required String transliteration,
    required String meaning,
    required String category,
    required int sortOrder,
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       arabicText = Value(arabicText),
       transliteration = Value(transliteration),
       meaning = Value(meaning),
       category = Value(category),
       sortOrder = Value(sortOrder);
  static Insertable<DhikrPresetRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? arabicText,
    Expression<String>? transliteration,
    Expression<String>? meaning,
    Expression<String>? category,
    Expression<int>? sortOrder,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (arabicText != null) 'arabic_text': arabicText,
      if (transliteration != null) 'transliteration': transliteration,
      if (meaning != null) 'meaning': meaning,
      if (category != null) 'category': category,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isActive != null) 'is_active': isActive,
    });
  }

  DhikrPresetsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? arabicText,
    Value<String>? transliteration,
    Value<String>? meaning,
    Value<String>? category,
    Value<int>? sortOrder,
    Value<bool>? isActive,
  }) {
    return DhikrPresetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      meaning: meaning ?? this.meaning,
      category: category ?? this.category,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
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
    if (arabicText.present) {
      map['arabic_text'] = Variable<String>(arabicText.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DhikrPresetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('arabicText: $arabicText, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaning: $meaning, ')
          ..write('category: $category, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $KhatmJourneysTable extends KhatmJourneys
    with TableInfo<$KhatmJourneysTable, KhatmJourneyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmJourneysTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($KhatmJourneysTable.$converterstartDate);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> targetDate =
      GeneratedColumn<String>(
        'target_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($KhatmJourneysTable.$convertertargetDate);
  static const VerificationMeta _currentSurahMeta = const VerificationMeta(
    'currentSurah',
  );
  @override
  late final GeneratedColumn<int> currentSurah = GeneratedColumn<int>(
    'current_surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _completedJuzMeta = const VerificationMeta(
    'completedJuz',
  );
  @override
  late final GeneratedColumn<int> completedJuz = GeneratedColumn<int>(
    'completed_juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedPagesMeta = const VerificationMeta(
    'completedPages',
  );
  @override
  late final GeneratedColumn<int> completedPages = GeneratedColumn<int>(
    'completed_pages',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedAyahMeta = const VerificationMeta(
    'completedAyah',
  );
  @override
  late final GeneratedColumn<int> completedAyah = GeneratedColumn<int>(
    'completed_ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    startDate,
    targetDate,
    currentSurah,
    completedJuz,
    completedPages,
    completedAyah,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatm_journeys';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmJourneyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('current_surah')) {
      context.handle(
        _currentSurahMeta,
        currentSurah.isAcceptableOrUnknown(
          data['current_surah']!,
          _currentSurahMeta,
        ),
      );
    }
    if (data.containsKey('completed_juz')) {
      context.handle(
        _completedJuzMeta,
        completedJuz.isAcceptableOrUnknown(
          data['completed_juz']!,
          _completedJuzMeta,
        ),
      );
    }
    if (data.containsKey('completed_pages')) {
      context.handle(
        _completedPagesMeta,
        completedPages.isAcceptableOrUnknown(
          data['completed_pages']!,
          _completedPagesMeta,
        ),
      );
    }
    if (data.containsKey('completed_ayah')) {
      context.handle(
        _completedAyahMeta,
        completedAyah.isAcceptableOrUnknown(
          data['completed_ayah']!,
          _completedAyahMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KhatmJourneyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmJourneyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startDate: $KhatmJourneysTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      targetDate: $KhatmJourneysTable.$convertertargetDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}target_date'],
        )!,
      ),
      currentSurah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_surah'],
      )!,
      completedJuz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_juz'],
      )!,
      completedPages: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_pages'],
      )!,
      completedAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_ayah'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $KhatmJourneysTable createAlias(String alias) {
    return $KhatmJourneysTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterstartDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate, String> $convertertargetDate =
      const LocalDateConverter();
}

class KhatmJourneyRow extends DataClass implements Insertable<KhatmJourneyRow> {
  final int id;
  final String title;
  final LocalDate startDate;
  final LocalDate targetDate;
  final int currentSurah;
  final int completedJuz;
  final int completedPages;
  final int completedAyah;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const KhatmJourneyRow({
    required this.id,
    required this.title,
    required this.startDate,
    required this.targetDate,
    required this.currentSurah,
    required this.completedJuz,
    required this.completedPages,
    required this.completedAyah,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    {
      map['start_date'] = Variable<String>(
        $KhatmJourneysTable.$converterstartDate.toSql(startDate),
      );
    }
    {
      map['target_date'] = Variable<String>(
        $KhatmJourneysTable.$convertertargetDate.toSql(targetDate),
      );
    }
    map['current_surah'] = Variable<int>(currentSurah);
    map['completed_juz'] = Variable<int>(completedJuz);
    map['completed_pages'] = Variable<int>(completedPages);
    map['completed_ayah'] = Variable<int>(completedAyah);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  KhatmJourneysCompanion toCompanion(bool nullToAbsent) {
    return KhatmJourneysCompanion(
      id: Value(id),
      title: Value(title),
      startDate: Value(startDate),
      targetDate: Value(targetDate),
      currentSurah: Value(currentSurah),
      completedJuz: Value(completedJuz),
      completedPages: Value(completedPages),
      completedAyah: Value(completedAyah),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory KhatmJourneyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmJourneyRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      startDate: serializer.fromJson<LocalDate>(json['startDate']),
      targetDate: serializer.fromJson<LocalDate>(json['targetDate']),
      currentSurah: serializer.fromJson<int>(json['currentSurah']),
      completedJuz: serializer.fromJson<int>(json['completedJuz']),
      completedPages: serializer.fromJson<int>(json['completedPages']),
      completedAyah: serializer.fromJson<int>(json['completedAyah']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'startDate': serializer.toJson<LocalDate>(startDate),
      'targetDate': serializer.toJson<LocalDate>(targetDate),
      'currentSurah': serializer.toJson<int>(currentSurah),
      'completedJuz': serializer.toJson<int>(completedJuz),
      'completedPages': serializer.toJson<int>(completedPages),
      'completedAyah': serializer.toJson<int>(completedAyah),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  KhatmJourneyRow copyWith({
    int? id,
    String? title,
    LocalDate? startDate,
    LocalDate? targetDate,
    int? currentSurah,
    int? completedJuz,
    int? completedPages,
    int? completedAyah,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => KhatmJourneyRow(
    id: id ?? this.id,
    title: title ?? this.title,
    startDate: startDate ?? this.startDate,
    targetDate: targetDate ?? this.targetDate,
    currentSurah: currentSurah ?? this.currentSurah,
    completedJuz: completedJuz ?? this.completedJuz,
    completedPages: completedPages ?? this.completedPages,
    completedAyah: completedAyah ?? this.completedAyah,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  KhatmJourneyRow copyWithCompanion(KhatmJourneysCompanion data) {
    return KhatmJourneyRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
      currentSurah: data.currentSurah.present
          ? data.currentSurah.value
          : this.currentSurah,
      completedJuz: data.completedJuz.present
          ? data.completedJuz.value
          : this.completedJuz,
      completedPages: data.completedPages.present
          ? data.completedPages.value
          : this.completedPages,
      completedAyah: data.completedAyah.present
          ? data.completedAyah.value
          : this.completedAyah,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmJourneyRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('targetDate: $targetDate, ')
          ..write('currentSurah: $currentSurah, ')
          ..write('completedJuz: $completedJuz, ')
          ..write('completedPages: $completedPages, ')
          ..write('completedAyah: $completedAyah, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    startDate,
    targetDate,
    currentSurah,
    completedJuz,
    completedPages,
    completedAyah,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmJourneyRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.startDate == this.startDate &&
          other.targetDate == this.targetDate &&
          other.currentSurah == this.currentSurah &&
          other.completedJuz == this.completedJuz &&
          other.completedPages == this.completedPages &&
          other.completedAyah == this.completedAyah &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class KhatmJourneysCompanion extends UpdateCompanion<KhatmJourneyRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<LocalDate> startDate;
  final Value<LocalDate> targetDate;
  final Value<int> currentSurah;
  final Value<int> completedJuz;
  final Value<int> completedPages;
  final Value<int> completedAyah;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const KhatmJourneysCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.startDate = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.currentSurah = const Value.absent(),
    this.completedJuz = const Value.absent(),
    this.completedPages = const Value.absent(),
    this.completedAyah = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  KhatmJourneysCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
    this.currentSurah = const Value.absent(),
    this.completedJuz = const Value.absent(),
    this.completedPages = const Value.absent(),
    this.completedAyah = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       startDate = Value(startDate),
       targetDate = Value(targetDate),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<KhatmJourneyRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? startDate,
    Expression<String>? targetDate,
    Expression<int>? currentSurah,
    Expression<int>? completedJuz,
    Expression<int>? completedPages,
    Expression<int>? completedAyah,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (startDate != null) 'start_date': startDate,
      if (targetDate != null) 'target_date': targetDate,
      if (currentSurah != null) 'current_surah': currentSurah,
      if (completedJuz != null) 'completed_juz': completedJuz,
      if (completedPages != null) 'completed_pages': completedPages,
      if (completedAyah != null) 'completed_ayah': completedAyah,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  KhatmJourneysCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<LocalDate>? startDate,
    Value<LocalDate>? targetDate,
    Value<int>? currentSurah,
    Value<int>? completedJuz,
    Value<int>? completedPages,
    Value<int>? completedAyah,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return KhatmJourneysCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      currentSurah: currentSurah ?? this.currentSurah,
      completedJuz: completedJuz ?? this.completedJuz,
      completedPages: completedPages ?? this.completedPages,
      completedAyah: completedAyah ?? this.completedAyah,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $KhatmJourneysTable.$converterstartDate.toSql(startDate.value),
      );
    }
    if (targetDate.present) {
      map['target_date'] = Variable<String>(
        $KhatmJourneysTable.$convertertargetDate.toSql(targetDate.value),
      );
    }
    if (currentSurah.present) {
      map['current_surah'] = Variable<int>(currentSurah.value);
    }
    if (completedJuz.present) {
      map['completed_juz'] = Variable<int>(completedJuz.value);
    }
    if (completedPages.present) {
      map['completed_pages'] = Variable<int>(completedPages.value);
    }
    if (completedAyah.present) {
      map['completed_ayah'] = Variable<int>(completedAyah.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmJourneysCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('targetDate: $targetDate, ')
          ..write('currentSurah: $currentSurah, ')
          ..write('completedJuz: $completedJuz, ')
          ..write('completedPages: $completedPages, ')
          ..write('completedAyah: $completedAyah, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $KhatmReadingRecordsTable extends KhatmReadingRecords
    with TableInfo<$KhatmReadingRecordsTable, KhatmReadingRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmReadingRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  @override
  late final GeneratedColumn<int> journeyId = GeneratedColumn<int>(
    'journey_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES khatm_journeys (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _currentSurahMeta = const VerificationMeta(
    'currentSurah',
  );
  @override
  late final GeneratedColumn<int> currentSurah = GeneratedColumn<int>(
    'current_surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAyahMeta = const VerificationMeta(
    'completedAyah',
  );
  @override
  late final GeneratedColumn<int> completedAyah = GeneratedColumn<int>(
    'completed_ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedJuzMeta = const VerificationMeta(
    'completedJuz',
  );
  @override
  late final GeneratedColumn<int> completedJuz = GeneratedColumn<int>(
    'completed_juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedPagesMeta = const VerificationMeta(
    'completedPages',
  );
  @override
  late final GeneratedColumn<int> completedPages = GeneratedColumn<int>(
    'completed_pages',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> readingDate =
      GeneratedColumn<String>(
        'reading_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>(
        $KhatmReadingRecordsTable.$converterreadingDate,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    currentSurah,
    completedAyah,
    completedJuz,
    completedPages,
    readingDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatm_reading_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmReadingRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journeyIdMeta);
    }
    if (data.containsKey('current_surah')) {
      context.handle(
        _currentSurahMeta,
        currentSurah.isAcceptableOrUnknown(
          data['current_surah']!,
          _currentSurahMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentSurahMeta);
    }
    if (data.containsKey('completed_ayah')) {
      context.handle(
        _completedAyahMeta,
        completedAyah.isAcceptableOrUnknown(
          data['completed_ayah']!,
          _completedAyahMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAyahMeta);
    }
    if (data.containsKey('completed_juz')) {
      context.handle(
        _completedJuzMeta,
        completedJuz.isAcceptableOrUnknown(
          data['completed_juz']!,
          _completedJuzMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedJuzMeta);
    }
    if (data.containsKey('completed_pages')) {
      context.handle(
        _completedPagesMeta,
        completedPages.isAcceptableOrUnknown(
          data['completed_pages']!,
          _completedPagesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedPagesMeta);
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
  KhatmReadingRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmReadingRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}journey_id'],
      )!,
      currentSurah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_surah'],
      )!,
      completedAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_ayah'],
      )!,
      completedJuz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_juz'],
      )!,
      completedPages: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_pages'],
      )!,
      readingDate: $KhatmReadingRecordsTable.$converterreadingDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}reading_date'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $KhatmReadingRecordsTable createAlias(String alias) {
    return $KhatmReadingRecordsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterreadingDate =
      const LocalDateConverter();
}

class KhatmReadingRecordRow extends DataClass
    implements Insertable<KhatmReadingRecordRow> {
  final int id;
  final int journeyId;
  final int currentSurah;
  final int completedAyah;
  final int completedJuz;
  final int completedPages;
  final LocalDate readingDate;
  final DateTime createdAt;
  const KhatmReadingRecordRow({
    required this.id,
    required this.journeyId,
    required this.currentSurah,
    required this.completedAyah,
    required this.completedJuz,
    required this.completedPages,
    required this.readingDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['journey_id'] = Variable<int>(journeyId);
    map['current_surah'] = Variable<int>(currentSurah);
    map['completed_ayah'] = Variable<int>(completedAyah);
    map['completed_juz'] = Variable<int>(completedJuz);
    map['completed_pages'] = Variable<int>(completedPages);
    {
      map['reading_date'] = Variable<String>(
        $KhatmReadingRecordsTable.$converterreadingDate.toSql(readingDate),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  KhatmReadingRecordsCompanion toCompanion(bool nullToAbsent) {
    return KhatmReadingRecordsCompanion(
      id: Value(id),
      journeyId: Value(journeyId),
      currentSurah: Value(currentSurah),
      completedAyah: Value(completedAyah),
      completedJuz: Value(completedJuz),
      completedPages: Value(completedPages),
      readingDate: Value(readingDate),
      createdAt: Value(createdAt),
    );
  }

  factory KhatmReadingRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmReadingRecordRow(
      id: serializer.fromJson<int>(json['id']),
      journeyId: serializer.fromJson<int>(json['journeyId']),
      currentSurah: serializer.fromJson<int>(json['currentSurah']),
      completedAyah: serializer.fromJson<int>(json['completedAyah']),
      completedJuz: serializer.fromJson<int>(json['completedJuz']),
      completedPages: serializer.fromJson<int>(json['completedPages']),
      readingDate: serializer.fromJson<LocalDate>(json['readingDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'journeyId': serializer.toJson<int>(journeyId),
      'currentSurah': serializer.toJson<int>(currentSurah),
      'completedAyah': serializer.toJson<int>(completedAyah),
      'completedJuz': serializer.toJson<int>(completedJuz),
      'completedPages': serializer.toJson<int>(completedPages),
      'readingDate': serializer.toJson<LocalDate>(readingDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  KhatmReadingRecordRow copyWith({
    int? id,
    int? journeyId,
    int? currentSurah,
    int? completedAyah,
    int? completedJuz,
    int? completedPages,
    LocalDate? readingDate,
    DateTime? createdAt,
  }) => KhatmReadingRecordRow(
    id: id ?? this.id,
    journeyId: journeyId ?? this.journeyId,
    currentSurah: currentSurah ?? this.currentSurah,
    completedAyah: completedAyah ?? this.completedAyah,
    completedJuz: completedJuz ?? this.completedJuz,
    completedPages: completedPages ?? this.completedPages,
    readingDate: readingDate ?? this.readingDate,
    createdAt: createdAt ?? this.createdAt,
  );
  KhatmReadingRecordRow copyWithCompanion(KhatmReadingRecordsCompanion data) {
    return KhatmReadingRecordRow(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      currentSurah: data.currentSurah.present
          ? data.currentSurah.value
          : this.currentSurah,
      completedAyah: data.completedAyah.present
          ? data.completedAyah.value
          : this.completedAyah,
      completedJuz: data.completedJuz.present
          ? data.completedJuz.value
          : this.completedJuz,
      completedPages: data.completedPages.present
          ? data.completedPages.value
          : this.completedPages,
      readingDate: data.readingDate.present
          ? data.readingDate.value
          : this.readingDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmReadingRecordRow(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('currentSurah: $currentSurah, ')
          ..write('completedAyah: $completedAyah, ')
          ..write('completedJuz: $completedJuz, ')
          ..write('completedPages: $completedPages, ')
          ..write('readingDate: $readingDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journeyId,
    currentSurah,
    completedAyah,
    completedJuz,
    completedPages,
    readingDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmReadingRecordRow &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.currentSurah == this.currentSurah &&
          other.completedAyah == this.completedAyah &&
          other.completedJuz == this.completedJuz &&
          other.completedPages == this.completedPages &&
          other.readingDate == this.readingDate &&
          other.createdAt == this.createdAt);
}

class KhatmReadingRecordsCompanion
    extends UpdateCompanion<KhatmReadingRecordRow> {
  final Value<int> id;
  final Value<int> journeyId;
  final Value<int> currentSurah;
  final Value<int> completedAyah;
  final Value<int> completedJuz;
  final Value<int> completedPages;
  final Value<LocalDate> readingDate;
  final Value<DateTime> createdAt;
  const KhatmReadingRecordsCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.currentSurah = const Value.absent(),
    this.completedAyah = const Value.absent(),
    this.completedJuz = const Value.absent(),
    this.completedPages = const Value.absent(),
    this.readingDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  KhatmReadingRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int journeyId,
    required int currentSurah,
    required int completedAyah,
    required int completedJuz,
    required int completedPages,
    required LocalDate readingDate,
    required DateTime createdAt,
  }) : journeyId = Value(journeyId),
       currentSurah = Value(currentSurah),
       completedAyah = Value(completedAyah),
       completedJuz = Value(completedJuz),
       completedPages = Value(completedPages),
       readingDate = Value(readingDate),
       createdAt = Value(createdAt);
  static Insertable<KhatmReadingRecordRow> custom({
    Expression<int>? id,
    Expression<int>? journeyId,
    Expression<int>? currentSurah,
    Expression<int>? completedAyah,
    Expression<int>? completedJuz,
    Expression<int>? completedPages,
    Expression<String>? readingDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (currentSurah != null) 'current_surah': currentSurah,
      if (completedAyah != null) 'completed_ayah': completedAyah,
      if (completedJuz != null) 'completed_juz': completedJuz,
      if (completedPages != null) 'completed_pages': completedPages,
      if (readingDate != null) 'reading_date': readingDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  KhatmReadingRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? journeyId,
    Value<int>? currentSurah,
    Value<int>? completedAyah,
    Value<int>? completedJuz,
    Value<int>? completedPages,
    Value<LocalDate>? readingDate,
    Value<DateTime>? createdAt,
  }) {
    return KhatmReadingRecordsCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      currentSurah: currentSurah ?? this.currentSurah,
      completedAyah: completedAyah ?? this.completedAyah,
      completedJuz: completedJuz ?? this.completedJuz,
      completedPages: completedPages ?? this.completedPages,
      readingDate: readingDate ?? this.readingDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<int>(journeyId.value);
    }
    if (currentSurah.present) {
      map['current_surah'] = Variable<int>(currentSurah.value);
    }
    if (completedAyah.present) {
      map['completed_ayah'] = Variable<int>(completedAyah.value);
    }
    if (completedJuz.present) {
      map['completed_juz'] = Variable<int>(completedJuz.value);
    }
    if (completedPages.present) {
      map['completed_pages'] = Variable<int>(completedPages.value);
    }
    if (readingDate.present) {
      map['reading_date'] = Variable<String>(
        $KhatmReadingRecordsTable.$converterreadingDate.toSql(
          readingDate.value,
        ),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmReadingRecordsCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('currentSurah: $currentSurah, ')
          ..write('completedAyah: $completedAyah, ')
          ..write('completedJuz: $completedJuz, ')
          ..write('completedPages: $completedPages, ')
          ..write('readingDate: $readingDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReminderSettingsTable extends ReminderSettings
    with TableInfo<$ReminderSettingsTable, ReminderSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reminderTypeMeta = const VerificationMeta(
    'reminderType',
  );
  @override
  late final GeneratedColumn<String> reminderType = GeneratedColumn<String>(
    'reminder_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<int> reminderTime = GeneratedColumn<int>(
    'reminder_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatDaysMeta = const VerificationMeta(
    'repeatDays',
  );
  @override
  late final GeneratedColumn<int> repeatDays = GeneratedColumn<int>(
    'repeat_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relatedEntityIdMeta = const VerificationMeta(
    'relatedEntityId',
  );
  @override
  late final GeneratedColumn<int> relatedEntityId = GeneratedColumn<int>(
    'related_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reminderType,
    isEnabled,
    reminderTime,
    repeatDays,
    relatedEntityId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reminder_type')) {
      context.handle(
        _reminderTypeMeta,
        reminderType.isAcceptableOrUnknown(
          data['reminder_type']!,
          _reminderTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTypeMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTimeMeta);
    }
    if (data.containsKey('repeat_days')) {
      context.handle(
        _repeatDaysMeta,
        repeatDays.isAcceptableOrUnknown(data['repeat_days']!, _repeatDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_repeatDaysMeta);
    }
    if (data.containsKey('related_entity_id')) {
      context.handle(
        _relatedEntityIdMeta,
        relatedEntityId.isAcceptableOrUnknown(
          data['related_entity_id']!,
          _relatedEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderSettingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reminderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_type'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_time'],
      )!,
      repeatDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_days'],
      )!,
      relatedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}related_entity_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReminderSettingsTable createAlias(String alias) {
    return $ReminderSettingsTable(attachedDatabase, alias);
  }
}

class ReminderSettingRow extends DataClass
    implements Insertable<ReminderSettingRow> {
  final int id;
  final String reminderType;
  final bool isEnabled;

  /// Minutes after local midnight.
  final int reminderTime;

  /// Bit 0 is Monday and bit 6 is Sunday; 0 means the reminder is one-time.
  final int repeatDays;

  /// Refers to a different table for each reminder type, so it cannot be a
  /// foreign key. Repositories delete reminders together with their entity.
  final int? relatedEntityId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReminderSettingRow({
    required this.id,
    required this.reminderType,
    required this.isEnabled,
    required this.reminderTime,
    required this.repeatDays,
    this.relatedEntityId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reminder_type'] = Variable<String>(reminderType);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['reminder_time'] = Variable<int>(reminderTime);
    map['repeat_days'] = Variable<int>(repeatDays);
    if (!nullToAbsent || relatedEntityId != null) {
      map['related_entity_id'] = Variable<int>(relatedEntityId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReminderSettingsCompanion toCompanion(bool nullToAbsent) {
    return ReminderSettingsCompanion(
      id: Value(id),
      reminderType: Value(reminderType),
      isEnabled: Value(isEnabled),
      reminderTime: Value(reminderTime),
      repeatDays: Value(repeatDays),
      relatedEntityId: relatedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedEntityId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReminderSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderSettingRow(
      id: serializer.fromJson<int>(json['id']),
      reminderType: serializer.fromJson<String>(json['reminderType']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      reminderTime: serializer.fromJson<int>(json['reminderTime']),
      repeatDays: serializer.fromJson<int>(json['repeatDays']),
      relatedEntityId: serializer.fromJson<int?>(json['relatedEntityId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reminderType': serializer.toJson<String>(reminderType),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'reminderTime': serializer.toJson<int>(reminderTime),
      'repeatDays': serializer.toJson<int>(repeatDays),
      'relatedEntityId': serializer.toJson<int?>(relatedEntityId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReminderSettingRow copyWith({
    int? id,
    String? reminderType,
    bool? isEnabled,
    int? reminderTime,
    int? repeatDays,
    Value<int?> relatedEntityId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReminderSettingRow(
    id: id ?? this.id,
    reminderType: reminderType ?? this.reminderType,
    isEnabled: isEnabled ?? this.isEnabled,
    reminderTime: reminderTime ?? this.reminderTime,
    repeatDays: repeatDays ?? this.repeatDays,
    relatedEntityId: relatedEntityId.present
        ? relatedEntityId.value
        : this.relatedEntityId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReminderSettingRow copyWithCompanion(ReminderSettingsCompanion data) {
    return ReminderSettingRow(
      id: data.id.present ? data.id.value : this.id,
      reminderType: data.reminderType.present
          ? data.reminderType.value
          : this.reminderType,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
      relatedEntityId: data.relatedEntityId.present
          ? data.relatedEntityId.value
          : this.relatedEntityId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSettingRow(')
          ..write('id: $id, ')
          ..write('reminderType: $reminderType, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reminderType,
    isEnabled,
    reminderTime,
    repeatDays,
    relatedEntityId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderSettingRow &&
          other.id == this.id &&
          other.reminderType == this.reminderType &&
          other.isEnabled == this.isEnabled &&
          other.reminderTime == this.reminderTime &&
          other.repeatDays == this.repeatDays &&
          other.relatedEntityId == this.relatedEntityId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReminderSettingsCompanion extends UpdateCompanion<ReminderSettingRow> {
  final Value<int> id;
  final Value<String> reminderType;
  final Value<bool> isEnabled;
  final Value<int> reminderTime;
  final Value<int> repeatDays;
  final Value<int?> relatedEntityId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ReminderSettingsCompanion({
    this.id = const Value.absent(),
    this.reminderType = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.repeatDays = const Value.absent(),
    this.relatedEntityId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReminderSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String reminderType,
    this.isEnabled = const Value.absent(),
    required int reminderTime,
    required int repeatDays,
    this.relatedEntityId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : reminderType = Value(reminderType),
       reminderTime = Value(reminderTime),
       repeatDays = Value(repeatDays),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReminderSettingRow> custom({
    Expression<int>? id,
    Expression<String>? reminderType,
    Expression<bool>? isEnabled,
    Expression<int>? reminderTime,
    Expression<int>? repeatDays,
    Expression<int>? relatedEntityId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reminderType != null) 'reminder_type': reminderType,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (repeatDays != null) 'repeat_days': repeatDays,
      if (relatedEntityId != null) 'related_entity_id': relatedEntityId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReminderSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? reminderType,
    Value<bool>? isEnabled,
    Value<int>? reminderTime,
    Value<int>? repeatDays,
    Value<int?>? relatedEntityId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ReminderSettingsCompanion(
      id: id ?? this.id,
      reminderType: reminderType ?? this.reminderType,
      isEnabled: isEnabled ?? this.isEnabled,
      reminderTime: reminderTime ?? this.reminderTime,
      repeatDays: repeatDays ?? this.repeatDays,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reminderType.present) {
      map['reminder_type'] = Variable<String>(reminderType.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<int>(reminderTime.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<int>(repeatDays.value);
    }
    if (relatedEntityId.present) {
      map['related_entity_id'] = Variable<int>(relatedEntityId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSettingsCompanion(')
          ..write('id: $id, ')
          ..write('reminderType: $reminderType, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreferenceRow> instance, {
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppPreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreferenceRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreferenceRow extends DataClass
    implements Insertable<AppPreferenceRow> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppPreferenceRow({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppPreferenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreferenceRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppPreferenceRow copyWith({
    String? key,
    String? value,
    DateTime? updatedAt,
  }) => AppPreferenceRow(
    key: key ?? this.key,
    value: value ?? this.value,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppPreferenceRow copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreferenceRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferenceRow(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreferenceRow &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreferenceRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppPreferencesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppPreferenceRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppPreferencesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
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
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DhikrCountersTable dhikrCounters = $DhikrCountersTable(this);
  late final $DhikrDailyRecordsTable dhikrDailyRecords =
      $DhikrDailyRecordsTable(this);
  late final $DhikrSessionsTable dhikrSessions = $DhikrSessionsTable(this);
  late final $DhikrPresetsTable dhikrPresets = $DhikrPresetsTable(this);
  late final $KhatmJourneysTable khatmJourneys = $KhatmJourneysTable(this);
  late final $KhatmReadingRecordsTable khatmReadingRecords =
      $KhatmReadingRecordsTable(this);
  late final $ReminderSettingsTable reminderSettings = $ReminderSettingsTable(
    this,
  );
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  late final Index idxDhikrDailyRecordsLocalDate = Index(
    'idx_dhikr_daily_records_local_date',
    'CREATE INDEX idx_dhikr_daily_records_local_date ON dhikr_daily_records (local_date)',
  );
  late final Index idxDhikrSessionsCounterStarted = Index(
    'idx_dhikr_sessions_counter_started',
    'CREATE INDEX idx_dhikr_sessions_counter_started ON dhikr_sessions (counter_id, started_at)',
  );
  late final Index idxKhatmReadingRecordsJourneyDate = Index(
    'idx_khatm_reading_records_journey_date',
    'CREATE INDEX idx_khatm_reading_records_journey_date ON khatm_reading_records (journey_id, reading_date)',
  );
  late final Index idxReminderSettingsTypeEntity = Index(
    'idx_reminder_settings_type_entity',
    'CREATE INDEX idx_reminder_settings_type_entity ON reminder_settings (reminder_type, related_entity_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    dhikrCounters,
    dhikrDailyRecords,
    dhikrSessions,
    dhikrPresets,
    khatmJourneys,
    khatmReadingRecords,
    reminderSettings,
    appPreferences,
    idxDhikrDailyRecordsLocalDate,
    idxDhikrSessionsCounterStarted,
    idxKhatmReadingRecordsJourneyDate,
    idxReminderSettingsTypeEntity,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$DhikrCountersTableCreateCompanionBuilder =
    DhikrCountersCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> arabicText,
      Value<String?> transliteration,
      Value<String?> meaning,
      Value<int> totalCount,
      Value<bool> dailyLimitEnabled,
      Value<int?> dailyLimit,
      Value<bool> targetLimitEnabled,
      Value<int?> targetLimit,
      Value<bool> isArchived,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DhikrCountersTableUpdateCompanionBuilder =
    DhikrCountersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> arabicText,
      Value<String?> transliteration,
      Value<String?> meaning,
      Value<int> totalCount,
      Value<bool> dailyLimitEnabled,
      Value<int?> dailyLimit,
      Value<bool> targetLimitEnabled,
      Value<int?> targetLimit,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DhikrCountersTableReferences
    extends
        BaseReferences<_$AppDatabase, $DhikrCountersTable, DhikrCounterRow> {
  $$DhikrCountersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DhikrDailyRecordsTable, List<DhikrDailyRecordRow>>
  _dhikrDailyRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.dhikrDailyRecords,
        aliasName: 'dhikr_counters__id__dhikr_daily_records__counter_id',
      );

  $$DhikrDailyRecordsTableProcessedTableManager get dhikrDailyRecordsRefs {
    final manager = $$DhikrDailyRecordsTableTableManager(
      $_db,
      $_db.dhikrDailyRecords,
    ).filter((f) => f.counterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dhikrDailyRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DhikrSessionsTable, List<DhikrSessionRow>>
  _dhikrSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dhikrSessions,
    aliasName: 'dhikr_counters__id__dhikr_sessions__counter_id',
  );

  $$DhikrSessionsTableProcessedTableManager get dhikrSessionsRefs {
    final manager = $$DhikrSessionsTableTableManager(
      $_db,
      $_db.dhikrSessions,
    ).filter((f) => f.counterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dhikrSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DhikrCountersTableFilterComposer
    extends Composer<_$AppDatabase, $DhikrCountersTable> {
  $$DhikrCountersTableFilterComposer({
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

  ColumnFilters<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCount => $composableBuilder(
    column: $table.totalCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dailyLimitEnabled => $composableBuilder(
    column: $table.dailyLimitEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyLimit => $composableBuilder(
    column: $table.dailyLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get targetLimitEnabled => $composableBuilder(
    column: $table.targetLimitEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetLimit => $composableBuilder(
    column: $table.targetLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dhikrDailyRecordsRefs(
    Expression<bool> Function($$DhikrDailyRecordsTableFilterComposer f) f,
  ) {
    final $$DhikrDailyRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dhikrDailyRecords,
      getReferencedColumn: (t) => t.counterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrDailyRecordsTableFilterComposer(
            $db: $db,
            $table: $db.dhikrDailyRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dhikrSessionsRefs(
    Expression<bool> Function($$DhikrSessionsTableFilterComposer f) f,
  ) {
    final $$DhikrSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dhikrSessions,
      getReferencedColumn: (t) => t.counterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrSessionsTableFilterComposer(
            $db: $db,
            $table: $db.dhikrSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DhikrCountersTableOrderingComposer
    extends Composer<_$AppDatabase, $DhikrCountersTable> {
  $$DhikrCountersTableOrderingComposer({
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

  ColumnOrderings<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCount => $composableBuilder(
    column: $table.totalCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dailyLimitEnabled => $composableBuilder(
    column: $table.dailyLimitEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyLimit => $composableBuilder(
    column: $table.dailyLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get targetLimitEnabled => $composableBuilder(
    column: $table.targetLimitEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetLimit => $composableBuilder(
    column: $table.targetLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DhikrCountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $DhikrCountersTable> {
  $$DhikrCountersTableAnnotationComposer({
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

  GeneratedColumn<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<int> get totalCount => $composableBuilder(
    column: $table.totalCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dailyLimitEnabled => $composableBuilder(
    column: $table.dailyLimitEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyLimit => $composableBuilder(
    column: $table.dailyLimit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get targetLimitEnabled => $composableBuilder(
    column: $table.targetLimitEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetLimit => $composableBuilder(
    column: $table.targetLimit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> dhikrDailyRecordsRefs<T extends Object>(
    Expression<T> Function($$DhikrDailyRecordsTableAnnotationComposer a) f,
  ) {
    final $$DhikrDailyRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.dhikrDailyRecords,
          getReferencedColumn: (t) => t.counterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DhikrDailyRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.dhikrDailyRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> dhikrSessionsRefs<T extends Object>(
    Expression<T> Function($$DhikrSessionsTableAnnotationComposer a) f,
  ) {
    final $$DhikrSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dhikrSessions,
      getReferencedColumn: (t) => t.counterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.dhikrSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DhikrCountersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DhikrCountersTable,
          DhikrCounterRow,
          $$DhikrCountersTableFilterComposer,
          $$DhikrCountersTableOrderingComposer,
          $$DhikrCountersTableAnnotationComposer,
          $$DhikrCountersTableCreateCompanionBuilder,
          $$DhikrCountersTableUpdateCompanionBuilder,
          (DhikrCounterRow, $$DhikrCountersTableReferences),
          DhikrCounterRow,
          PrefetchHooks Function({
            bool dhikrDailyRecordsRefs,
            bool dhikrSessionsRefs,
          })
        > {
  $$DhikrCountersTableTableManager(_$AppDatabase db, $DhikrCountersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DhikrCountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DhikrCountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DhikrCountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> arabicText = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> meaning = const Value.absent(),
                Value<int> totalCount = const Value.absent(),
                Value<bool> dailyLimitEnabled = const Value.absent(),
                Value<int?> dailyLimit = const Value.absent(),
                Value<bool> targetLimitEnabled = const Value.absent(),
                Value<int?> targetLimit = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DhikrCountersCompanion(
                id: id,
                name: name,
                arabicText: arabicText,
                transliteration: transliteration,
                meaning: meaning,
                totalCount: totalCount,
                dailyLimitEnabled: dailyLimitEnabled,
                dailyLimit: dailyLimit,
                targetLimitEnabled: targetLimitEnabled,
                targetLimit: targetLimit,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> arabicText = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> meaning = const Value.absent(),
                Value<int> totalCount = const Value.absent(),
                Value<bool> dailyLimitEnabled = const Value.absent(),
                Value<int?> dailyLimit = const Value.absent(),
                Value<bool> targetLimitEnabled = const Value.absent(),
                Value<int?> targetLimit = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DhikrCountersCompanion.insert(
                id: id,
                name: name,
                arabicText: arabicText,
                transliteration: transliteration,
                meaning: meaning,
                totalCount: totalCount,
                dailyLimitEnabled: dailyLimitEnabled,
                dailyLimit: dailyLimit,
                targetLimitEnabled: targetLimitEnabled,
                targetLimit: targetLimit,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DhikrCountersTable, DhikrCounterRow>(table),
                  $$DhikrCountersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({dhikrDailyRecordsRefs = false, dhikrSessionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (dhikrDailyRecordsRefs) db.dhikrDailyRecords,
                    if (dhikrSessionsRefs) db.dhikrSessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (dhikrDailyRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          DhikrCounterRow,
                          $DhikrCountersTable,
                          DhikrDailyRecordRow,
                          $DhikrDailyRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DhikrCountersTableReferences
                              ._dhikrDailyRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DhikrCountersTableReferences(
                                db,
                                table,
                                p0,
                              ).dhikrDailyRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'counter_id',
                          typedResults: items,
                        ),
                      if (dhikrSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          DhikrCounterRow,
                          $DhikrCountersTable,
                          DhikrSessionRow,
                          $DhikrSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DhikrCountersTableReferences
                              ._dhikrSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DhikrCountersTableReferences(
                                db,
                                table,
                                p0,
                              ).dhikrSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'counter_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DhikrCountersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DhikrCountersTable,
      DhikrCounterRow,
      $$DhikrCountersTableFilterComposer,
      $$DhikrCountersTableOrderingComposer,
      $$DhikrCountersTableAnnotationComposer,
      $$DhikrCountersTableCreateCompanionBuilder,
      $$DhikrCountersTableUpdateCompanionBuilder,
      (DhikrCounterRow, $$DhikrCountersTableReferences),
      DhikrCounterRow,
      PrefetchHooks Function({
        bool dhikrDailyRecordsRefs,
        bool dhikrSessionsRefs,
      })
    >;
typedef $$DhikrDailyRecordsTableCreateCompanionBuilder =
    DhikrDailyRecordsCompanion Function({
      Value<int> id,
      required int counterId,
      required LocalDate localDate,
      required int count,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DhikrDailyRecordsTableUpdateCompanionBuilder =
    DhikrDailyRecordsCompanion Function({
      Value<int> id,
      Value<int> counterId,
      Value<LocalDate> localDate,
      Value<int> count,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DhikrDailyRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DhikrDailyRecordsTable,
          DhikrDailyRecordRow
        > {
  $$DhikrDailyRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DhikrCountersTable _counterIdTable(_$AppDatabase db) => db
      .dhikrCounters
      .createAlias('dhikr_daily_records__counter_id__dhikr_counters__id');

  $$DhikrCountersTableProcessedTableManager get counterId {
    final $_column = $_itemColumn<int>('counter_id')!;

    final manager = $$DhikrCountersTableTableManager(
      $_db,
      $_db.dhikrCounters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DhikrDailyRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DhikrDailyRecordsTable> {
  $$DhikrDailyRecordsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get localDate =>
      $composableBuilder(
        column: $table.localDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DhikrCountersTableFilterComposer get counterId {
    final $$DhikrCountersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableFilterComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrDailyRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DhikrDailyRecordsTable> {
  $$DhikrDailyRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DhikrCountersTableOrderingComposer get counterId {
    final $$DhikrCountersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableOrderingComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrDailyRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DhikrDailyRecordsTable> {
  $$DhikrDailyRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$DhikrCountersTableAnnotationComposer get counterId {
    final $$DhikrCountersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableAnnotationComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrDailyRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DhikrDailyRecordsTable,
          DhikrDailyRecordRow,
          $$DhikrDailyRecordsTableFilterComposer,
          $$DhikrDailyRecordsTableOrderingComposer,
          $$DhikrDailyRecordsTableAnnotationComposer,
          $$DhikrDailyRecordsTableCreateCompanionBuilder,
          $$DhikrDailyRecordsTableUpdateCompanionBuilder,
          (DhikrDailyRecordRow, $$DhikrDailyRecordsTableReferences),
          DhikrDailyRecordRow,
          PrefetchHooks Function({bool counterId})
        > {
  $$DhikrDailyRecordsTableTableManager(
    _$AppDatabase db,
    $DhikrDailyRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DhikrDailyRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DhikrDailyRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DhikrDailyRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> counterId = const Value.absent(),
                Value<LocalDate> localDate = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DhikrDailyRecordsCompanion(
                id: id,
                counterId: counterId,
                localDate: localDate,
                count: count,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int counterId,
                required LocalDate localDate,
                required int count,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DhikrDailyRecordsCompanion.insert(
                id: id,
                counterId: counterId,
                localDate: localDate,
                count: count,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DhikrDailyRecordsTable, DhikrDailyRecordRow>(
                    table,
                  ),
                  $$DhikrDailyRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({counterId = false}) {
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
                    if (counterId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.counterId,
                        referencedTable: $$DhikrDailyRecordsTableReferences
                            ._counterIdTable(db),
                        referencedColumn: $$DhikrDailyRecordsTableReferences
                            ._counterIdTable(db)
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

typedef $$DhikrDailyRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DhikrDailyRecordsTable,
      DhikrDailyRecordRow,
      $$DhikrDailyRecordsTableFilterComposer,
      $$DhikrDailyRecordsTableOrderingComposer,
      $$DhikrDailyRecordsTableAnnotationComposer,
      $$DhikrDailyRecordsTableCreateCompanionBuilder,
      $$DhikrDailyRecordsTableUpdateCompanionBuilder,
      (DhikrDailyRecordRow, $$DhikrDailyRecordsTableReferences),
      DhikrDailyRecordRow,
      PrefetchHooks Function({bool counterId})
    >;
typedef $$DhikrSessionsTableCreateCompanionBuilder =
    DhikrSessionsCompanion Function({
      Value<int> id,
      required int counterId,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<int> count,
      required DateTime createdAt,
    });
typedef $$DhikrSessionsTableUpdateCompanionBuilder =
    DhikrSessionsCompanion Function({
      Value<int> id,
      Value<int> counterId,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<int> count,
      Value<DateTime> createdAt,
    });

final class $$DhikrSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $DhikrSessionsTable, DhikrSessionRow> {
  $$DhikrSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DhikrCountersTable _counterIdTable(_$AppDatabase db) => db
      .dhikrCounters
      .createAlias('dhikr_sessions__counter_id__dhikr_counters__id');

  $$DhikrCountersTableProcessedTableManager get counterId {
    final $_column = $_itemColumn<int>('counter_id')!;

    final manager = $$DhikrCountersTableTableManager(
      $_db,
      $_db.dhikrCounters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DhikrSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $DhikrSessionsTable> {
  $$DhikrSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DhikrCountersTableFilterComposer get counterId {
    final $$DhikrCountersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableFilterComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DhikrSessionsTable> {
  $$DhikrSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DhikrCountersTableOrderingComposer get counterId {
    final $$DhikrCountersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableOrderingComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DhikrSessionsTable> {
  $$DhikrSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DhikrCountersTableAnnotationComposer get counterId {
    final $$DhikrCountersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterId,
      referencedTable: $db.dhikrCounters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DhikrCountersTableAnnotationComposer(
            $db: $db,
            $table: $db.dhikrCounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DhikrSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DhikrSessionsTable,
          DhikrSessionRow,
          $$DhikrSessionsTableFilterComposer,
          $$DhikrSessionsTableOrderingComposer,
          $$DhikrSessionsTableAnnotationComposer,
          $$DhikrSessionsTableCreateCompanionBuilder,
          $$DhikrSessionsTableUpdateCompanionBuilder,
          (DhikrSessionRow, $$DhikrSessionsTableReferences),
          DhikrSessionRow,
          PrefetchHooks Function({bool counterId})
        > {
  $$DhikrSessionsTableTableManager(_$AppDatabase db, $DhikrSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DhikrSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DhikrSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DhikrSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> counterId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DhikrSessionsCompanion(
                id: id,
                counterId: counterId,
                startedAt: startedAt,
                endedAt: endedAt,
                count: count,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int counterId,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int> count = const Value.absent(),
                required DateTime createdAt,
              }) => DhikrSessionsCompanion.insert(
                id: id,
                counterId: counterId,
                startedAt: startedAt,
                endedAt: endedAt,
                count: count,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DhikrSessionsTable, DhikrSessionRow>(table),
                  $$DhikrSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({counterId = false}) {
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
                    if (counterId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.counterId,
                        referencedTable: $$DhikrSessionsTableReferences
                            ._counterIdTable(db),
                        referencedColumn: $$DhikrSessionsTableReferences
                            ._counterIdTable(db)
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

typedef $$DhikrSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DhikrSessionsTable,
      DhikrSessionRow,
      $$DhikrSessionsTableFilterComposer,
      $$DhikrSessionsTableOrderingComposer,
      $$DhikrSessionsTableAnnotationComposer,
      $$DhikrSessionsTableCreateCompanionBuilder,
      $$DhikrSessionsTableUpdateCompanionBuilder,
      (DhikrSessionRow, $$DhikrSessionsTableReferences),
      DhikrSessionRow,
      PrefetchHooks Function({bool counterId})
    >;
typedef $$DhikrPresetsTableCreateCompanionBuilder =
    DhikrPresetsCompanion Function({
      Value<int> id,
      required String name,
      required String arabicText,
      required String transliteration,
      required String meaning,
      required String category,
      required int sortOrder,
      Value<bool> isActive,
    });
typedef $$DhikrPresetsTableUpdateCompanionBuilder =
    DhikrPresetsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> arabicText,
      Value<String> transliteration,
      Value<String> meaning,
      Value<String> category,
      Value<int> sortOrder,
      Value<bool> isActive,
    });

class $$DhikrPresetsTableFilterComposer
    extends Composer<_$AppDatabase, $DhikrPresetsTable> {
  $$DhikrPresetsTableFilterComposer({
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

  ColumnFilters<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DhikrPresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $DhikrPresetsTable> {
  $$DhikrPresetsTableOrderingComposer({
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

  ColumnOrderings<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DhikrPresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DhikrPresetsTable> {
  $$DhikrPresetsTableAnnotationComposer({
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

  GeneratedColumn<String> get arabicText => $composableBuilder(
    column: $table.arabicText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$DhikrPresetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DhikrPresetsTable,
          DhikrPresetRow,
          $$DhikrPresetsTableFilterComposer,
          $$DhikrPresetsTableOrderingComposer,
          $$DhikrPresetsTableAnnotationComposer,
          $$DhikrPresetsTableCreateCompanionBuilder,
          $$DhikrPresetsTableUpdateCompanionBuilder,
          (
            DhikrPresetRow,
            BaseReferences<_$AppDatabase, $DhikrPresetsTable, DhikrPresetRow>,
          ),
          DhikrPresetRow,
          PrefetchHooks Function()
        > {
  $$DhikrPresetsTableTableManager(_$AppDatabase db, $DhikrPresetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DhikrPresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DhikrPresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DhikrPresetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> arabicText = const Value.absent(),
                Value<String> transliteration = const Value.absent(),
                Value<String> meaning = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => DhikrPresetsCompanion(
                id: id,
                name: name,
                arabicText: arabicText,
                transliteration: transliteration,
                meaning: meaning,
                category: category,
                sortOrder: sortOrder,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String arabicText,
                required String transliteration,
                required String meaning,
                required String category,
                required int sortOrder,
                Value<bool> isActive = const Value.absent(),
              }) => DhikrPresetsCompanion.insert(
                id: id,
                name: name,
                arabicText: arabicText,
                transliteration: transliteration,
                meaning: meaning,
                category: category,
                sortOrder: sortOrder,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DhikrPresetsTable, DhikrPresetRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DhikrPresetsTable,
                    DhikrPresetRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DhikrPresetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DhikrPresetsTable,
      DhikrPresetRow,
      $$DhikrPresetsTableFilterComposer,
      $$DhikrPresetsTableOrderingComposer,
      $$DhikrPresetsTableAnnotationComposer,
      $$DhikrPresetsTableCreateCompanionBuilder,
      $$DhikrPresetsTableUpdateCompanionBuilder,
      (
        DhikrPresetRow,
        BaseReferences<_$AppDatabase, $DhikrPresetsTable, DhikrPresetRow>,
      ),
      DhikrPresetRow,
      PrefetchHooks Function()
    >;
typedef $$KhatmJourneysTableCreateCompanionBuilder =
    KhatmJourneysCompanion Function({
      Value<int> id,
      required String title,
      required LocalDate startDate,
      required LocalDate targetDate,
      Value<int> currentSurah,
      Value<int> completedJuz,
      Value<int> completedPages,
      Value<int> completedAyah,
      required String status,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$KhatmJourneysTableUpdateCompanionBuilder =
    KhatmJourneysCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<LocalDate> startDate,
      Value<LocalDate> targetDate,
      Value<int> currentSurah,
      Value<int> completedJuz,
      Value<int> completedPages,
      Value<int> completedAyah,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$KhatmJourneysTableReferences
    extends
        BaseReferences<_$AppDatabase, $KhatmJourneysTable, KhatmJourneyRow> {
  $$KhatmJourneysTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $KhatmReadingRecordsTable,
    List<KhatmReadingRecordRow>
  >
  _khatmReadingRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.khatmReadingRecords,
        aliasName: 'khatm_journeys__id__khatm_reading_records__journey_id',
      );

  $$KhatmReadingRecordsTableProcessedTableManager get khatmReadingRecordsRefs {
    final manager = $$KhatmReadingRecordsTableTableManager(
      $_db,
      $_db.khatmReadingRecords,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _khatmReadingRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KhatmJourneysTableFilterComposer
    extends Composer<_$AppDatabase, $KhatmJourneysTable> {
  $$KhatmJourneysTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get targetDate =>
      $composableBuilder(
        column: $table.targetDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> khatmReadingRecordsRefs(
    Expression<bool> Function($$KhatmReadingRecordsTableFilterComposer f) f,
  ) {
    final $$KhatmReadingRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.khatmReadingRecords,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmReadingRecordsTableFilterComposer(
            $db: $db,
            $table: $db.khatmReadingRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KhatmJourneysTableOrderingComposer
    extends Composer<_$AppDatabase, $KhatmJourneysTable> {
  $$KhatmJourneysTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KhatmJourneysTableAnnotationComposer
    extends Composer<_$AppDatabase, $KhatmJourneysTable> {
  $$KhatmJourneysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get targetDate =>
      $composableBuilder(
        column: $table.targetDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> khatmReadingRecordsRefs<T extends Object>(
    Expression<T> Function($$KhatmReadingRecordsTableAnnotationComposer a) f,
  ) {
    final $$KhatmReadingRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.khatmReadingRecords,
          getReferencedColumn: (t) => t.journeyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KhatmReadingRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.khatmReadingRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$KhatmJourneysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KhatmJourneysTable,
          KhatmJourneyRow,
          $$KhatmJourneysTableFilterComposer,
          $$KhatmJourneysTableOrderingComposer,
          $$KhatmJourneysTableAnnotationComposer,
          $$KhatmJourneysTableCreateCompanionBuilder,
          $$KhatmJourneysTableUpdateCompanionBuilder,
          (KhatmJourneyRow, $$KhatmJourneysTableReferences),
          KhatmJourneyRow,
          PrefetchHooks Function({bool khatmReadingRecordsRefs})
        > {
  $$KhatmJourneysTableTableManager(_$AppDatabase db, $KhatmJourneysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmJourneysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmJourneysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhatmJourneysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<LocalDate> startDate = const Value.absent(),
                Value<LocalDate> targetDate = const Value.absent(),
                Value<int> currentSurah = const Value.absent(),
                Value<int> completedJuz = const Value.absent(),
                Value<int> completedPages = const Value.absent(),
                Value<int> completedAyah = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => KhatmJourneysCompanion(
                id: id,
                title: title,
                startDate: startDate,
                targetDate: targetDate,
                currentSurah: currentSurah,
                completedJuz: completedJuz,
                completedPages: completedPages,
                completedAyah: completedAyah,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required LocalDate startDate,
                required LocalDate targetDate,
                Value<int> currentSurah = const Value.absent(),
                Value<int> completedJuz = const Value.absent(),
                Value<int> completedPages = const Value.absent(),
                Value<int> completedAyah = const Value.absent(),
                required String status,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => KhatmJourneysCompanion.insert(
                id: id,
                title: title,
                startDate: startDate,
                targetDate: targetDate,
                currentSurah: currentSurah,
                completedJuz: completedJuz,
                completedPages: completedPages,
                completedAyah: completedAyah,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmJourneysTable, KhatmJourneyRow>(table),
                  $$KhatmJourneysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({khatmReadingRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (khatmReadingRecordsRefs) db.khatmReadingRecords,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (khatmReadingRecordsRefs)
                    await $_getPrefetchedDataByColumns<
                      KhatmJourneyRow,
                      $KhatmJourneysTable,
                      KhatmReadingRecordRow,
                      $KhatmReadingRecordsTable
                    >(
                      currentTable: table,
                      referencedTable: $$KhatmJourneysTableReferences
                          ._khatmReadingRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$KhatmJourneysTableReferences(
                            db,
                            table,
                            p0,
                          ).khatmReadingRecordsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'journey_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$KhatmJourneysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KhatmJourneysTable,
      KhatmJourneyRow,
      $$KhatmJourneysTableFilterComposer,
      $$KhatmJourneysTableOrderingComposer,
      $$KhatmJourneysTableAnnotationComposer,
      $$KhatmJourneysTableCreateCompanionBuilder,
      $$KhatmJourneysTableUpdateCompanionBuilder,
      (KhatmJourneyRow, $$KhatmJourneysTableReferences),
      KhatmJourneyRow,
      PrefetchHooks Function({bool khatmReadingRecordsRefs})
    >;
typedef $$KhatmReadingRecordsTableCreateCompanionBuilder =
    KhatmReadingRecordsCompanion Function({
      Value<int> id,
      required int journeyId,
      required int currentSurah,
      required int completedAyah,
      required int completedJuz,
      required int completedPages,
      required LocalDate readingDate,
      required DateTime createdAt,
    });
typedef $$KhatmReadingRecordsTableUpdateCompanionBuilder =
    KhatmReadingRecordsCompanion Function({
      Value<int> id,
      Value<int> journeyId,
      Value<int> currentSurah,
      Value<int> completedAyah,
      Value<int> completedJuz,
      Value<int> completedPages,
      Value<LocalDate> readingDate,
      Value<DateTime> createdAt,
    });

final class $$KhatmReadingRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $KhatmReadingRecordsTable,
          KhatmReadingRecordRow
        > {
  $$KhatmReadingRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KhatmJourneysTable _journeyIdTable(_$AppDatabase db) => db
      .khatmJourneys
      .createAlias('khatm_reading_records__journey_id__khatm_journeys__id');

  $$KhatmJourneysTableProcessedTableManager get journeyId {
    final $_column = $_itemColumn<int>('journey_id')!;

    final manager = $$KhatmJourneysTableTableManager(
      $_db,
      $_db.khatmJourneys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$KhatmReadingRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $KhatmReadingRecordsTable> {
  $$KhatmReadingRecordsTableFilterComposer({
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

  ColumnFilters<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get readingDate => $composableBuilder(
    column: $table.readingDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$KhatmJourneysTableFilterComposer get journeyId {
    final $$KhatmJourneysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.khatmJourneys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmJourneysTableFilterComposer(
            $db: $db,
            $table: $db.khatmJourneys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmReadingRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $KhatmReadingRecordsTable> {
  $$KhatmReadingRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readingDate => $composableBuilder(
    column: $table.readingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$KhatmJourneysTableOrderingComposer get journeyId {
    final $$KhatmJourneysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.khatmJourneys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmJourneysTableOrderingComposer(
            $db: $db,
            $table: $db.khatmJourneys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmReadingRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KhatmReadingRecordsTable> {
  $$KhatmReadingRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentSurah => $composableBuilder(
    column: $table.currentSurah,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedAyah => $composableBuilder(
    column: $table.completedAyah,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedJuz => $composableBuilder(
    column: $table.completedJuz,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedPages => $composableBuilder(
    column: $table.completedPages,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LocalDate, String> get readingDate =>
      $composableBuilder(
        column: $table.readingDate,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$KhatmJourneysTableAnnotationComposer get journeyId {
    final $$KhatmJourneysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.khatmJourneys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmJourneysTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmJourneys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmReadingRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KhatmReadingRecordsTable,
          KhatmReadingRecordRow,
          $$KhatmReadingRecordsTableFilterComposer,
          $$KhatmReadingRecordsTableOrderingComposer,
          $$KhatmReadingRecordsTableAnnotationComposer,
          $$KhatmReadingRecordsTableCreateCompanionBuilder,
          $$KhatmReadingRecordsTableUpdateCompanionBuilder,
          (KhatmReadingRecordRow, $$KhatmReadingRecordsTableReferences),
          KhatmReadingRecordRow,
          PrefetchHooks Function({bool journeyId})
        > {
  $$KhatmReadingRecordsTableTableManager(
    _$AppDatabase db,
    $KhatmReadingRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmReadingRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmReadingRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$KhatmReadingRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> journeyId = const Value.absent(),
                Value<int> currentSurah = const Value.absent(),
                Value<int> completedAyah = const Value.absent(),
                Value<int> completedJuz = const Value.absent(),
                Value<int> completedPages = const Value.absent(),
                Value<LocalDate> readingDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => KhatmReadingRecordsCompanion(
                id: id,
                journeyId: journeyId,
                currentSurah: currentSurah,
                completedAyah: completedAyah,
                completedJuz: completedJuz,
                completedPages: completedPages,
                readingDate: readingDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int journeyId,
                required int currentSurah,
                required int completedAyah,
                required int completedJuz,
                required int completedPages,
                required LocalDate readingDate,
                required DateTime createdAt,
              }) => KhatmReadingRecordsCompanion.insert(
                id: id,
                journeyId: journeyId,
                currentSurah: currentSurah,
                completedAyah: completedAyah,
                completedJuz: completedJuz,
                completedPages: completedPages,
                readingDate: readingDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmReadingRecordsTable, KhatmReadingRecordRow>(
                    table,
                  ),
                  $$KhatmReadingRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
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
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $$KhatmReadingRecordsTableReferences
                            ._journeyIdTable(db),
                        referencedColumn: $$KhatmReadingRecordsTableReferences
                            ._journeyIdTable(db)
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

typedef $$KhatmReadingRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KhatmReadingRecordsTable,
      KhatmReadingRecordRow,
      $$KhatmReadingRecordsTableFilterComposer,
      $$KhatmReadingRecordsTableOrderingComposer,
      $$KhatmReadingRecordsTableAnnotationComposer,
      $$KhatmReadingRecordsTableCreateCompanionBuilder,
      $$KhatmReadingRecordsTableUpdateCompanionBuilder,
      (KhatmReadingRecordRow, $$KhatmReadingRecordsTableReferences),
      KhatmReadingRecordRow,
      PrefetchHooks Function({bool journeyId})
    >;
typedef $$ReminderSettingsTableCreateCompanionBuilder =
    ReminderSettingsCompanion Function({
      Value<int> id,
      required String reminderType,
      Value<bool> isEnabled,
      required int reminderTime,
      required int repeatDays,
      Value<int?> relatedEntityId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ReminderSettingsTableUpdateCompanionBuilder =
    ReminderSettingsCompanion Function({
      Value<int> id,
      Value<String> reminderType,
      Value<bool> isEnabled,
      Value<int> reminderTime,
      Value<int> repeatDays,
      Value<int?> relatedEntityId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$ReminderSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderSettingsTable> {
  $$ReminderSettingsTableFilterComposer({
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

  ColumnFilters<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderSettingsTable> {
  $$ReminderSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderSettingsTable> {
  $$ReminderSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReminderSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderSettingsTable,
          ReminderSettingRow,
          $$ReminderSettingsTableFilterComposer,
          $$ReminderSettingsTableOrderingComposer,
          $$ReminderSettingsTableAnnotationComposer,
          $$ReminderSettingsTableCreateCompanionBuilder,
          $$ReminderSettingsTableUpdateCompanionBuilder,
          (
            ReminderSettingRow,
            BaseReferences<
              _$AppDatabase,
              $ReminderSettingsTable,
              ReminderSettingRow
            >,
          ),
          ReminderSettingRow,
          PrefetchHooks Function()
        > {
  $$ReminderSettingsTableTableManager(
    _$AppDatabase db,
    $ReminderSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> reminderType = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> reminderTime = const Value.absent(),
                Value<int> repeatDays = const Value.absent(),
                Value<int?> relatedEntityId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ReminderSettingsCompanion(
                id: id,
                reminderType: reminderType,
                isEnabled: isEnabled,
                reminderTime: reminderTime,
                repeatDays: repeatDays,
                relatedEntityId: relatedEntityId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String reminderType,
                Value<bool> isEnabled = const Value.absent(),
                required int reminderTime,
                required int repeatDays,
                Value<int?> relatedEntityId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ReminderSettingsCompanion.insert(
                id: id,
                reminderType: reminderType,
                isEnabled: isEnabled,
                reminderTime: reminderTime,
                repeatDays: repeatDays,
                relatedEntityId: relatedEntityId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderSettingsTable, ReminderSettingRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderSettingsTable,
                    ReminderSettingRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderSettingsTable,
      ReminderSettingRow,
      $$ReminderSettingsTableFilterComposer,
      $$ReminderSettingsTableOrderingComposer,
      $$ReminderSettingsTableAnnotationComposer,
      $$ReminderSettingsTableCreateCompanionBuilder,
      $$ReminderSettingsTableUpdateCompanionBuilder,
      (
        ReminderSettingRow,
        BaseReferences<
          _$AppDatabase,
          $ReminderSettingsTable,
          ReminderSettingRow
        >,
      ),
      ReminderSettingRow,
      PrefetchHooks Function()
    >;
typedef $$AppPreferencesTableCreateCompanionBuilder =
    AppPreferencesCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppPreferencesTableUpdateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppPreferencesTable,
          AppPreferenceRow,
          $$AppPreferencesTableFilterComposer,
          $$AppPreferencesTableOrderingComposer,
          $$AppPreferencesTableAnnotationComposer,
          $$AppPreferencesTableCreateCompanionBuilder,
          $$AppPreferencesTableUpdateCompanionBuilder,
          (
            AppPreferenceRow,
            BaseReferences<
              _$AppDatabase,
              $AppPreferencesTable,
              AppPreferenceRow
            >,
          ),
          AppPreferenceRow,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableManager(
    _$AppDatabase db,
    $AppPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppPreferencesTable, AppPreferenceRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppPreferencesTable,
                    AppPreferenceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppPreferencesTable,
      AppPreferenceRow,
      $$AppPreferencesTableFilterComposer,
      $$AppPreferencesTableOrderingComposer,
      $$AppPreferencesTableAnnotationComposer,
      $$AppPreferencesTableCreateCompanionBuilder,
      $$AppPreferencesTableUpdateCompanionBuilder,
      (
        AppPreferenceRow,
        BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreferenceRow>,
      ),
      AppPreferenceRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DhikrCountersTableTableManager get dhikrCounters =>
      $$DhikrCountersTableTableManager(_db, _db.dhikrCounters);
  $$DhikrDailyRecordsTableTableManager get dhikrDailyRecords =>
      $$DhikrDailyRecordsTableTableManager(_db, _db.dhikrDailyRecords);
  $$DhikrSessionsTableTableManager get dhikrSessions =>
      $$DhikrSessionsTableTableManager(_db, _db.dhikrSessions);
  $$DhikrPresetsTableTableManager get dhikrPresets =>
      $$DhikrPresetsTableTableManager(_db, _db.dhikrPresets);
  $$KhatmJourneysTableTableManager get khatmJourneys =>
      $$KhatmJourneysTableTableManager(_db, _db.khatmJourneys);
  $$KhatmReadingRecordsTableTableManager get khatmReadingRecords =>
      $$KhatmReadingRecordsTableTableManager(_db, _db.khatmReadingRecords);
  $$ReminderSettingsTableTableManager get reminderSettings =>
      $$ReminderSettingsTableTableManager(_db, _db.reminderSettings);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's only database instance. Only repositories may read this provider.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// The app's only database instance. Only repositories may read this provider.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// The app's only database instance. Only repositories may read this provider.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'44154e51c3f3079ee293d8ad0ebd1e17cca871ed';
