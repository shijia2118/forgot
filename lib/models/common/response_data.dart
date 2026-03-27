import 'package:dio/dio.dart';

class ResponseData {
  dynamic data;
  int? code;
  String? msg;
  bool success = false;

  ResponseData({this.data, this.code, this.msg, bool? success}) {
    if (success == null) {
      this.success = ResponseData.isSuccess(code);
    } else {
      this.success = success;
    }
  }

  static ResponseData fromResponse(Response<dynamic> response) {
    return ResponseData(
      data: response.data,
      code: response.statusCode,
      msg: response.statusMessage,
    );
  }

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
      code: json['code'] as int?,
      msg: json['msg'] as String?,
      success: json['success'] as bool? ?? false,
      data: json['data'],
    );
  }

  static bool isSuccess(int? code) {
    if (code == null) return false;
    return code > 199 && code < 300;
  }
}
