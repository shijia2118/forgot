import 'dart:core';
import 'dart:io';

import 'package:check_off/constants/app_config.dart';
import 'package:check_off/constants/app_exception.dart';
import 'package:check_off/models/common/response_data.dart';
import 'package:check_off/models/common/response_json.dart';
import 'package:check_off/utils/storage_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get_connect/http/src/status/http_status.dart';

class HttpProvider {
  static HttpProvider get instance => _getInstance();
  static HttpProvider? _httpProvider;

  static HttpProvider _getInstance() {
    _httpProvider ??= HttpProvider();
    return _httpProvider!;
  }

  Map<String, dynamic> headers = {
    Headers.contentTypeHeader: 'application/json',
  };

  late Dio dio;
  final Map<String, dynamic> _multipartHeader = {};

  String? _token;

  HttpProvider() {
    updateBaseUrl();
  }

  set authorizationToken(String? token) => _token = token;

  String? get authToken => _token;

  void clearAuthToken() {
    _token = null;
  }

  void updateBaseUrl() {
    final baseURL = 'http://${AppConfig.baseUrl}';
    final options = BaseOptions(
      connectTimeout: AppConfig.requestNetworkConnectTimeout,
      receiveTimeout: AppConfig.requestNetworkReceiveTimeout,
      baseUrl: baseURL,
    );

    dio = Dio(options);

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (option, handler) {
          option.headers['User-Agent'] = AppConfig.appName;
          option.headers['Referer'] = AppConfig.appName;

          if (_token != null && _token!.isNotEmpty) {
            option.headers['Authorization'] = 'Bearer $_token';
          }

          return handler.next(option);
        },
      ),
    );
  }

  Future<ResponseJson<T>> get<T>({
    required String url,
    Map<String, dynamic>? params,
    Map<String, dynamic>? customHeaders,
  }) async {
    final options = Options(
      method: 'get',
      headers: {...headers, ...customHeaders ?? {}},
    );

    if (params != null) {
      params.removeWhere((key, value) => value == null);
    }
    return request(options, url: url, params: params);
  }

  Future<ResponseData> getData<T>({
    required String url,
    Map<String, dynamic>? params,
  }) async {
    if (params != null) {
      params.removeWhere((key, value) => value == null);
    }
    return _download(url, params: params);
  }

  Future<ResponseJson<T>> post<T>({
    required String url,
    required dynamic body,
    Map<String, dynamic>? params,
    Map<String, dynamic>? customHeaders,
  }) async {
    final options = Options(
      method: 'post',
      headers: {...headers, ...customHeaders ?? {}},
    );
    return request(options, url: url, body: body, params: params);
  }

  Future<ResponseData> postDownloadData<T>({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    if (body != null) {
      body.removeWhere((key, value) => value == null);
    }
    return _postDownload(url, body: body);
  }

  Future<ResponseJson<T>> put<T>({
    required String url,
    dynamic body,
    Map<String, dynamic>? params,
    Map<String, dynamic>? customHeaders,
  }) async {
    final options = Options(
      method: 'put',
      headers: {...headers, ...customHeaders ?? {}},
    );
    return request(options, url: url, body: body, params: params);
  }

  Future<ResponseJson<T>> delete<T>({
    required String url,
    dynamic body,
    Map<String, dynamic>? params,
  }) async {
    final options = Options(method: 'delete', headers: headers);
    return request(options, url: url, body: body, params: params);
  }

  Future<ResponseJson<T>> request<T>(
    Options options, {
    required String url,
    dynamic body,
    Map<String, dynamic>? params,
  }) async {
    ResponseJson<T> res;
    try {
      Response<dynamic> response;

      // invoke request
      if (body != null) {
        response = await dio.request(
          url,
          queryParameters: params,
          data: body,
          options: options,
        );
      } else {
        response = await dio.request(
          url,
          queryParameters: params,
          options: options,
        );
      }

      final newToken = response.headers['token'];

      if (newToken != null && newToken.first.isNotEmpty) {
        _token = newToken.first;
        StorageHelper.instance.saveToken(newToken.first);
      }

      if (response.data != null && response.data['code'] != 200) {
        final data = response.data;
        return ResponseJson(
          code: data['code'],
          message: data['message'],
          data: data['data'],
          key: data['key'],
        );
      }

      if (response.data['code'] == 200) {
        final tempData = response.data['data'];

        if (tempData is Map &&
            tempData.isEmpty &&
            options.method?.toLowerCase() == 'get') {
          return ResponseJson<T>.fromJson({});
        }
      }

      // convert dio request response
      if (response.data != null) {
        res = ResponseJson<T>.fromJson(response.data);
      } else {
        res = ResponseJson(
          code: response.statusCode,
          message: response.statusMessage,
        );
      }
    } on NoNetworkConnection {
      rethrow;
    } on TypeError catch (e) {
      handleTypeCastException(e);
      rethrow;
    } on SocketException catch (e) {
      res = handleSocketException(e);
    } on DioException catch (e) {
      res = handleDioException(e);
    } catch (e) {
      res = handleException(e);
    }
    return res;
  }

  void handleTypeCastException<T>(TypeError e) {
    final stackTrace = e.stackTrace.toString();
    debugPrint(stackTrace);
  }

  ResponseJson<T> handleSocketException<T>(SocketException e) {
    return ResponseJson(
      code: HttpStatus.internalServerError,
      message: 'Server Error.\nPlease try again later!',
    );
  }

  ResponseJson<T> handleForbiddenException<T>(DioException e) {
    return ResponseJson<T>(
      message: 'Invalid token',
      code: HttpStatus.forbidden,
    );
  }

  ResponseJson<T> handleDioException<T>(DioException e) {
    if (e.type == DioExceptionType.badResponse && e.response != null) {
      final statusCode = e.response!.statusCode;
      if (statusCode == HttpStatus.forbidden) {
        return handleForbiddenException(e);
      }

      if (statusCode == HttpStatus.badGateway ||
          statusCode == HttpStatus.serviceUnavailable) {
        return ResponseJson(code: statusCode, message: 'Server error');
      }

      return ResponseJson<T>.fromJson(e.response!.data);
    }

    var statusCode = e.response?.statusCode ?? HttpStatus.internalServerError;
    var msg = e.error.toString();

    if (e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionTimeout) {
      statusCode = HttpStatus.requestTimeout;
      msg = 'Request Timeout!';
    }

    if (e.type == DioExceptionType.unknown) {
      statusCode = HttpStatus.internalServerError;
      msg = 'Server Error.\nPlease try again later!';

      if (e.error is SocketException) {
        msg = (e.error as SocketException).message;
      }
    }

    return ResponseJson(code: statusCode, message: msg);
  }

  ResponseJson<T> handleException<T>(Object e) {
    try {
      return ResponseJson(code: HttpStatus.badRequest, message: e.toString());
    } catch (e2) {
      return ResponseJson(code: HttpStatus.badRequest, message: e.toString());
    }
  }

  Future<Object> requestData<T>(
    Options options, {
    required String url,
    dynamic body,
    Map<String, dynamic>? params,
  }) async {
    ResponseJson<T> res;
    try {
      Response<dynamic> response;

      if (body != null) {
        response = await dio.request(
          url,
          queryParameters: params,
          data: body,
          options: options,
        );
      } else {
        response = await dio.request(
          url,
          queryParameters: params,
          options: options,
        );
      }

      if (response.data != null) {
        res = ResponseJson<T>.fromJson(response.data);
      } else {
        res = ResponseJson(
          code: response.statusCode,
          message: response.statusMessage,
        );
      }
    } catch (e) {
      res = handleException(e);
    }
    return res;
  }

  Future<ResponseData> _download<T>(
    String path, {
    Map<String, dynamic>? params,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    ResponseData res;
    try {
      //Options options = Options(headers: headers);
      var response = await dio.get(
        path,
        options: Options(responseType: ResponseType.bytes),
        queryParameters: params,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      res = ResponseData.fromResponse(response);
    } catch (e) {
      res = ResponseData(
        code: HttpStatus.badRequest,
        msg: e.toString(),
        success: false,
      );
      debugPrint('download exception: ${e.toString()}');
    }
    return res;
  }

  Future<ResponseData> _postDownload<T>(
    String path, {
    Map<String, dynamic>? body,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    ResponseData res;
    try {
      //Options options = Options(headers: headers);
      var response = await dio.post(
        path,
        options: Options(responseType: ResponseType.bytes),
        data: body,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      res = ResponseData.fromResponse(response);
    } catch (e) {
      res = ResponseData(
        code: HttpStatus.badRequest,
        msg: e.toString(),
        success: false,
      );
      debugPrint('download exception: ${e.toString()}');
    }
    return res;
  }

  Future<ResponseData> upload<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? params,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    ResponseData res;
    try {
      final options = Options(headers: _multipartHeader);

      var response = await dio.put(
        path,
        data: data,
        queryParameters: params,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      res = ResponseData.fromJson(response.data);
    } catch (e) {
      res = ResponseData(
        code: HttpStatus.badRequest,
        msg: e.toString(),
        success: false,
      );
      debugPrint('upload exception: ${e.toString()}');
    }
    return res;
  }
}
