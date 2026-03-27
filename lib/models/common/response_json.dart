import 'package:check_off/utils/generic_json_converter.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'response_json.g.dart';

@JsonSerializable()
class ResponseJson<T> {
  @GenericJsonConverter()
  T? data;
  int? code;
  String? message;
  String? key;

  String get msg {
    if (message == null) return '';
    if (code! == HttpStatus.badRequest) return 'Unknown error';
    return message!;
  }

  ResponseJson({this.data, this.code, this.message, this.key});

  factory ResponseJson.fromJson(Map<String, dynamic> json) =>
      _$ResponseJsonFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseJsonToJson(this);
}
