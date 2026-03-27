// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_json.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseJson<T> _$ResponseJsonFromJson<T>(Map<String, dynamic> json) =>
    ResponseJson<T>(
      data: GenericJsonConverter<T?>().fromJson(json['data']),
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      key: json['key'] as String?,
    );

Map<String, dynamic> _$ResponseJsonToJson<T>(ResponseJson<T> instance) =>
    <String, dynamic>{
      'data': GenericJsonConverter<T?>().toJson(instance.data),
      'code': instance.code,
      'message': instance.message,
      'key': instance.key,
    };
