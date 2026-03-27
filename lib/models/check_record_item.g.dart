// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_record_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckRecord _$CheckRecordFromJson(Map<String, dynamic> json) => CheckRecord(
  record: (json['record'] as List<dynamic>)
      .map((e) => ChecklistItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  createTime: (json['createTime'] as num).toInt(),
);

Map<String, dynamic> _$CheckRecordToJson(CheckRecord instance) =>
    <String, dynamic>{
      'createTime': instance.createTime,
      'record': instance.record,
    };
