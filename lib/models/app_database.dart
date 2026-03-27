import 'package:check_off/models/check_item_ids.dart';
import 'package:check_off/models/check_record_table_row.dart';
import 'package:check_off/models/checklist_item.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// ==============================
/// 表：检查记录（一次检查）
/// ==============================
class CheckRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 检查时间（毫秒时间戳）
  IntColumn get createTime => integer()();
}

/// ==============================
/// 表：检查明细（每个检查项）
/// ==============================
class CheckRecordDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 所属检查记录
  IntColumn get recordId => integer()();

  /// 检查项ID
  IntColumn get itemId => integer()();

  /// 是否确认
  BoolColumn get checked => boolean()();
}

/// ==============================
/// 数据库
/// ==============================
@DriftDatabase(tables: [CheckRecords, CheckRecordDetails])
class AppDatabase extends _$AppDatabase {
  /// 私有构造
  AppDatabase._internal() : super(_openConnection());

  /// 全局唯一实例
  static final AppDatabase instance = AppDatabase._internal();

  @override
  int get schemaVersion => 1;

  /// ==============================
  /// 插入一次检查记录
  /// ==============================
  Future<int> insertCheckRecord({
    required int createTime,
    required List<ChecklistItem> items,
  }) async {
    return transaction(() async {
      final recordId = await into(
        checkRecords,
      ).insert(CheckRecordsCompanion.insert(createTime: createTime));

      await batch((batch) {
        batch.insertAll(
          checkRecordDetails,
          items.map((e) {
            return CheckRecordDetailsCompanion.insert(
              recordId: recordId,
              itemId: e.id,
              checked: e.checked,
            );
          }).toList(),
        );
      });

      return recordId;
    });
  }

  /// ==============================
  /// 删除记录
  /// ==============================
  Future<void> deleteCheckRecord(int recordId) async {
    await transaction(() async {
      await (delete(
        checkRecordDetails,
      )..where((tbl) => tbl.recordId.equals(recordId))).go();

      await (delete(
        checkRecords,
      )..where((tbl) => tbl.id.equals(recordId))).go();
    });
  }

  /// ==============================
  /// 按月份查询（分页）
  /// ==============================
  Future<List<CheckRecordTableRow>> getRecordsByMonth({
    required DateTime month,
    required int page,
    required int pageSize,
  }) async {
    final start = DateTime(month.year, month.month, 1).millisecondsSinceEpoch;

    final end = month.month == 12
        ? DateTime(month.year + 1, 1, 1).millisecondsSinceEpoch
        : DateTime(month.year, month.month + 1, 1).millisecondsSinceEpoch;

    final offset = (page - 1) * pageSize;

    final recordRows =
        await (select(checkRecords)
              ..where((tbl) => tbl.createTime.isBiggerOrEqualValue(start))
              ..where((tbl) => tbl.createTime.isSmallerThanValue(end))
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.createTime)])
              ..limit(pageSize, offset: offset))
            .get();

    final result = <CheckRecordTableRow>[];

    for (final row in recordRows) {
      final detailRows = await (select(
        checkRecordDetails,
      )..where((tbl) => tbl.recordId.equals(row.id))).get();

      final map = <int, bool>{};

      for (final d in detailRows) {
        map[d.itemId] = d.checked;
      }

      result.add(
        CheckRecordTableRow(
          recordId: row.id,
          createTime: row.createTime,
          wallet: map[CheckItemIds.wallet] ?? false,
          tapWater: map[CheckItemIds.tapWater] ?? false,
          power: map[CheckItemIds.power] ?? false,
          gas: map[CheckItemIds.gas] ?? false,
          idCard: map[CheckItemIds.idCard] ?? false,
          keys: map[CheckItemIds.keys] ?? false,
        ),
      );
    }

    return result;
  }

  /// ==============================
  /// 获取累计记录次数
  /// ==============================
  Future<int> getTotalRecordCount() async {
    final countExp = checkRecords.id.count();

    final query = selectOnly(checkRecords)..addColumns([countExp]);
    final row = await query.getSingle();

    return row.read(countExp) ?? 0;
  }

  /// ==============================
  /// 获取当前月累计次数
  /// ==============================
  Future<int> getCurrentMonthRecordCount() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1).millisecondsSinceEpoch;
    final end = now.month == 12
        ? DateTime(now.year + 1, 1, 1).millisecondsSinceEpoch
        : DateTime(now.year, now.month + 1, 1).millisecondsSinceEpoch;

    final countExp = checkRecords.id.count();

    final query = selectOnly(checkRecords)
      ..addColumns([countExp])
      ..where(checkRecords.createTime.isBiggerOrEqualValue(start))
      ..where(checkRecords.createTime.isSmallerThanValue(end));

    final row = await query.getSingle();

    return row.read(countExp) ?? 0;
  }

  /// ==============================
  /// 获取连续记录天数
  /// 规则：
  /// 1. 同一天多次记录，只算 1 天
  /// 2. 从今天开始往前连续；如果今天没有记录，则从昨天开始判断
  /// ==============================
  Future<int> getContinuousRecordDays() async {
    final rows = await (select(
      checkRecords,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.createTime)])).get();

    if (rows.isEmpty) return 0;

    // 去重后的记录日期集合：yyyy-mm-dd -> midnight milliseconds
    final recordedDays = <int>{};
    for (final row in rows) {
      final date = DateTime.fromMillisecondsSinceEpoch(row.createTime);
      final dayStart = DateTime(
        date.year,
        date.month,
        date.day,
      ).millisecondsSinceEpoch;
      recordedDays.add(dayStart);
    }

    final today = DateTime.now();
    int cursorDay = DateTime(
      today.year,
      today.month,
      today.day,
    ).millisecondsSinceEpoch;

    // 如果今天没有记录，则从昨天开始计算连续天数
    if (!recordedDays.contains(cursorDay)) {
      cursorDay = DateTime(
        today.year,
        today.month,
        today.day - 1,
      ).millisecondsSinceEpoch;
    }

    int streak = 0;
    while (recordedDays.contains(cursorDay)) {
      streak++;
      cursorDay -= const Duration(days: 1).inMilliseconds;
    }

    return streak;
  }
}

/// ==============================
/// Drift连接
/// ==============================
QueryExecutor _openConnection() {
  return driftDatabase(name: 'check_off.sqlite');
}
