import 'package:check_off/models/checklist_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_record_item.g.dart';

@JsonSerializable()
class CheckRecord {
  int createTime;

  List<ChecklistItem> record;

  CheckRecord({required this.record, required this.createTime});

  factory CheckRecord.fromJson(Map<String, dynamic> json) =>
      _$CheckRecordFromJson(json);

  Map<String, dynamic> toJson() => _$CheckRecordToJson(this);
}
