// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CheckRecordsTable extends CheckRecords
    with TableInfo<$CheckRecordsTable, CheckRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _createTimeMeta = const VerificationMeta(
    'createTime',
  );
  @override
  late final GeneratedColumn<int> createTime = GeneratedColumn<int>(
    'create_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, createTime];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CheckRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('create_time')) {
      context.handle(
        _createTimeMeta,
        createTime.isAcceptableOrUnknown(data['create_time']!, _createTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_createTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CheckRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}create_time'],
      )!,
    );
  }

  @override
  $CheckRecordsTable createAlias(String alias) {
    return $CheckRecordsTable(attachedDatabase, alias);
  }
}

class CheckRecord extends DataClass implements Insertable<CheckRecord> {
  final int id;

  /// 检查时间（毫秒时间戳）
  final int createTime;
  const CheckRecord({required this.id, required this.createTime});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['create_time'] = Variable<int>(createTime);
    return map;
  }

  CheckRecordsCompanion toCompanion(bool nullToAbsent) {
    return CheckRecordsCompanion(id: Value(id), createTime: Value(createTime));
  }

  factory CheckRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckRecord(
      id: serializer.fromJson<int>(json['id']),
      createTime: serializer.fromJson<int>(json['createTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createTime': serializer.toJson<int>(createTime),
    };
  }

  CheckRecord copyWith({int? id, int? createTime}) =>
      CheckRecord(id: id ?? this.id, createTime: createTime ?? this.createTime);
  CheckRecord copyWithCompanion(CheckRecordsCompanion data) {
    return CheckRecord(
      id: data.id.present ? data.id.value : this.id,
      createTime: data.createTime.present
          ? data.createTime.value
          : this.createTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckRecord(')
          ..write('id: $id, ')
          ..write('createTime: $createTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckRecord &&
          other.id == this.id &&
          other.createTime == this.createTime);
}

class CheckRecordsCompanion extends UpdateCompanion<CheckRecord> {
  final Value<int> id;
  final Value<int> createTime;
  const CheckRecordsCompanion({
    this.id = const Value.absent(),
    this.createTime = const Value.absent(),
  });
  CheckRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int createTime,
  }) : createTime = Value(createTime);
  static Insertable<CheckRecord> custom({
    Expression<int>? id,
    Expression<int>? createTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createTime != null) 'create_time': createTime,
    });
  }

  CheckRecordsCompanion copyWith({Value<int>? id, Value<int>? createTime}) {
    return CheckRecordsCompanion(
      id: id ?? this.id,
      createTime: createTime ?? this.createTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createTime.present) {
      map['create_time'] = Variable<int>(createTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckRecordsCompanion(')
          ..write('id: $id, ')
          ..write('createTime: $createTime')
          ..write(')'))
        .toString();
  }
}

class $CheckRecordDetailsTable extends CheckRecordDetails
    with TableInfo<$CheckRecordDetailsTable, CheckRecordDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckRecordDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<int> recordId = GeneratedColumn<int>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkedMeta = const VerificationMeta(
    'checked',
  );
  @override
  late final GeneratedColumn<bool> checked = GeneratedColumn<bool>(
    'checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("checked" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, recordId, itemId, checked];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_record_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CheckRecordDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('checked')) {
      context.handle(
        _checkedMeta,
        checked.isAcceptableOrUnknown(data['checked']!, _checkedMeta),
      );
    } else if (isInserting) {
      context.missing(_checkedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CheckRecordDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckRecordDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      checked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}checked'],
      )!,
    );
  }

  @override
  $CheckRecordDetailsTable createAlias(String alias) {
    return $CheckRecordDetailsTable(attachedDatabase, alias);
  }
}

class CheckRecordDetail extends DataClass
    implements Insertable<CheckRecordDetail> {
  final int id;

  /// 所属检查记录
  final int recordId;

  /// 检查项ID
  final int itemId;

  /// 是否确认
  final bool checked;
  const CheckRecordDetail({
    required this.id,
    required this.recordId,
    required this.itemId,
    required this.checked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['record_id'] = Variable<int>(recordId);
    map['item_id'] = Variable<int>(itemId);
    map['checked'] = Variable<bool>(checked);
    return map;
  }

  CheckRecordDetailsCompanion toCompanion(bool nullToAbsent) {
    return CheckRecordDetailsCompanion(
      id: Value(id),
      recordId: Value(recordId),
      itemId: Value(itemId),
      checked: Value(checked),
    );
  }

  factory CheckRecordDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckRecordDetail(
      id: serializer.fromJson<int>(json['id']),
      recordId: serializer.fromJson<int>(json['recordId']),
      itemId: serializer.fromJson<int>(json['itemId']),
      checked: serializer.fromJson<bool>(json['checked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recordId': serializer.toJson<int>(recordId),
      'itemId': serializer.toJson<int>(itemId),
      'checked': serializer.toJson<bool>(checked),
    };
  }

  CheckRecordDetail copyWith({
    int? id,
    int? recordId,
    int? itemId,
    bool? checked,
  }) => CheckRecordDetail(
    id: id ?? this.id,
    recordId: recordId ?? this.recordId,
    itemId: itemId ?? this.itemId,
    checked: checked ?? this.checked,
  );
  CheckRecordDetail copyWithCompanion(CheckRecordDetailsCompanion data) {
    return CheckRecordDetail(
      id: data.id.present ? data.id.value : this.id,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      checked: data.checked.present ? data.checked.value : this.checked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckRecordDetail(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('itemId: $itemId, ')
          ..write('checked: $checked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recordId, itemId, checked);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckRecordDetail &&
          other.id == this.id &&
          other.recordId == this.recordId &&
          other.itemId == this.itemId &&
          other.checked == this.checked);
}

class CheckRecordDetailsCompanion extends UpdateCompanion<CheckRecordDetail> {
  final Value<int> id;
  final Value<int> recordId;
  final Value<int> itemId;
  final Value<bool> checked;
  const CheckRecordDetailsCompanion({
    this.id = const Value.absent(),
    this.recordId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.checked = const Value.absent(),
  });
  CheckRecordDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int recordId,
    required int itemId,
    required bool checked,
  }) : recordId = Value(recordId),
       itemId = Value(itemId),
       checked = Value(checked);
  static Insertable<CheckRecordDetail> custom({
    Expression<int>? id,
    Expression<int>? recordId,
    Expression<int>? itemId,
    Expression<bool>? checked,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordId != null) 'record_id': recordId,
      if (itemId != null) 'item_id': itemId,
      if (checked != null) 'checked': checked,
    });
  }

  CheckRecordDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? recordId,
    Value<int>? itemId,
    Value<bool>? checked,
  }) {
    return CheckRecordDetailsCompanion(
      id: id ?? this.id,
      recordId: recordId ?? this.recordId,
      itemId: itemId ?? this.itemId,
      checked: checked ?? this.checked,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<int>(recordId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (checked.present) {
      map['checked'] = Variable<bool>(checked.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckRecordDetailsCompanion(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('itemId: $itemId, ')
          ..write('checked: $checked')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CheckRecordsTable checkRecords = $CheckRecordsTable(this);
  late final $CheckRecordDetailsTable checkRecordDetails =
      $CheckRecordDetailsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    checkRecords,
    checkRecordDetails,
  ];
}

typedef $$CheckRecordsTableCreateCompanionBuilder =
    CheckRecordsCompanion Function({Value<int> id, required int createTime});
typedef $$CheckRecordsTableUpdateCompanionBuilder =
    CheckRecordsCompanion Function({Value<int> id, Value<int> createTime});

class $$CheckRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckRecordsTable> {
  $$CheckRecordsTableFilterComposer({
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

  ColumnFilters<int> get createTime => $composableBuilder(
    column: $table.createTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CheckRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckRecordsTable> {
  $$CheckRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get createTime => $composableBuilder(
    column: $table.createTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CheckRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckRecordsTable> {
  $$CheckRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createTime => $composableBuilder(
    column: $table.createTime,
    builder: (column) => column,
  );
}

class $$CheckRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CheckRecordsTable,
          CheckRecord,
          $$CheckRecordsTableFilterComposer,
          $$CheckRecordsTableOrderingComposer,
          $$CheckRecordsTableAnnotationComposer,
          $$CheckRecordsTableCreateCompanionBuilder,
          $$CheckRecordsTableUpdateCompanionBuilder,
          (
            CheckRecord,
            BaseReferences<_$AppDatabase, $CheckRecordsTable, CheckRecord>,
          ),
          CheckRecord,
          PrefetchHooks Function()
        > {
  $$CheckRecordsTableTableManager(_$AppDatabase db, $CheckRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> createTime = const Value.absent(),
              }) => CheckRecordsCompanion(id: id, createTime: createTime),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int createTime,
              }) =>
                  CheckRecordsCompanion.insert(id: id, createTime: createTime),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CheckRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CheckRecordsTable,
      CheckRecord,
      $$CheckRecordsTableFilterComposer,
      $$CheckRecordsTableOrderingComposer,
      $$CheckRecordsTableAnnotationComposer,
      $$CheckRecordsTableCreateCompanionBuilder,
      $$CheckRecordsTableUpdateCompanionBuilder,
      (
        CheckRecord,
        BaseReferences<_$AppDatabase, $CheckRecordsTable, CheckRecord>,
      ),
      CheckRecord,
      PrefetchHooks Function()
    >;
typedef $$CheckRecordDetailsTableCreateCompanionBuilder =
    CheckRecordDetailsCompanion Function({
      Value<int> id,
      required int recordId,
      required int itemId,
      required bool checked,
    });
typedef $$CheckRecordDetailsTableUpdateCompanionBuilder =
    CheckRecordDetailsCompanion Function({
      Value<int> id,
      Value<int> recordId,
      Value<int> itemId,
      Value<bool> checked,
    });

class $$CheckRecordDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckRecordDetailsTable> {
  $$CheckRecordDetailsTableFilterComposer({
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

  ColumnFilters<int> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CheckRecordDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckRecordDetailsTable> {
  $$CheckRecordDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get checked => $composableBuilder(
    column: $table.checked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CheckRecordDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckRecordDetailsTable> {
  $$CheckRecordDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<bool> get checked =>
      $composableBuilder(column: $table.checked, builder: (column) => column);
}

class $$CheckRecordDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CheckRecordDetailsTable,
          CheckRecordDetail,
          $$CheckRecordDetailsTableFilterComposer,
          $$CheckRecordDetailsTableOrderingComposer,
          $$CheckRecordDetailsTableAnnotationComposer,
          $$CheckRecordDetailsTableCreateCompanionBuilder,
          $$CheckRecordDetailsTableUpdateCompanionBuilder,
          (
            CheckRecordDetail,
            BaseReferences<
              _$AppDatabase,
              $CheckRecordDetailsTable,
              CheckRecordDetail
            >,
          ),
          CheckRecordDetail,
          PrefetchHooks Function()
        > {
  $$CheckRecordDetailsTableTableManager(
    _$AppDatabase db,
    $CheckRecordDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckRecordDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckRecordDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckRecordDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> recordId = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<bool> checked = const Value.absent(),
              }) => CheckRecordDetailsCompanion(
                id: id,
                recordId: recordId,
                itemId: itemId,
                checked: checked,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int recordId,
                required int itemId,
                required bool checked,
              }) => CheckRecordDetailsCompanion.insert(
                id: id,
                recordId: recordId,
                itemId: itemId,
                checked: checked,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CheckRecordDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CheckRecordDetailsTable,
      CheckRecordDetail,
      $$CheckRecordDetailsTableFilterComposer,
      $$CheckRecordDetailsTableOrderingComposer,
      $$CheckRecordDetailsTableAnnotationComposer,
      $$CheckRecordDetailsTableCreateCompanionBuilder,
      $$CheckRecordDetailsTableUpdateCompanionBuilder,
      (
        CheckRecordDetail,
        BaseReferences<
          _$AppDatabase,
          $CheckRecordDetailsTable,
          CheckRecordDetail
        >,
      ),
      CheckRecordDetail,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CheckRecordsTableTableManager get checkRecords =>
      $$CheckRecordsTableTableManager(_db, _db.checkRecords);
  $$CheckRecordDetailsTableTableManager get checkRecordDetails =>
      $$CheckRecordDetailsTableTableManager(_db, _db.checkRecordDetails);
}
