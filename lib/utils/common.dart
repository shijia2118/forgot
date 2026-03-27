import 'dart:convert';
import 'dart:io';

import 'package:check_off/constants/api_error_code.dart';
import 'package:check_off/constants/app_exception.dart';
import 'package:check_off/models/common/response_json.dart';
import 'package:check_off/utils/dialogs.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';
import 'package:intl/intl.dart';
import 'package:oktoast/oktoast.dart';
import 'package:permission_handler/permission_handler.dart';

class CommonHelper {
  CommonHelper._();

  static const int kbSize = 1024;
  static const int mbSize = 1048576;

  static String intToTimeLeft(int value, {bool omitHour = false}) {
    int h, m, s;

    h = value ~/ 3600;

    m = ((value - h * 3600)) ~/ 60;

    s = value - (h * 3600) - (m * 60);

    final hourLeft = h.toString().length < 2 ? '0$h' : h.toString();

    final minuteLeft = m.toString().length < 2 ? '0$m' : m.toString();

    final secondsLeft = s.toString().length < 2 ? '0$s' : s.toString();

    var result = '$hourLeft:$minuteLeft:$secondsLeft';

    if (omitHour) {
      result = '$minuteLeft:$secondsLeft';
    }

    return result;
  }

  static String toTimeString(int seconds, int length) {
    var h = 0;
    if (seconds > 3600) {
      h = seconds ~/ 3600;
      seconds = seconds % 3600;
    }
    var m = seconds ~/ 60;
    var s = seconds % 60;
    if (length == 1) {
      return s.toString().padLeft(2, '0');
    } else if (length == 2) {
      return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    } else {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
  }

  static String getFileSizeString(int? size) {
    if (size == null) return '0 KB';
    if (size > mbSize) {
      final f = size.toDouble() / mbSize;
      return '${f.toStringAsFixed(2)} MB';
    } else {
      final f = size.toDouble() / kbSize;
      return '${f.toStringAsFixed(0)} KB';
    }
  }

  static String? capitalize(String? value) {
    if (value == null || value.isEmpty) return value;

    final start = value.substring(0, 1).toUpperCase();
    final rest = value.substring(1, value.length).toLowerCase();
    final result = '$start$rest';
    return result;
  }

  static void handleFailedRequestIfAny(
    ResponseJson<dynamic> response, {
    String? message,
  }) {
    var errorMsg = CommonHelper.capitalize(message ?? response.message);

    if (errorMsg?.toLowerCase() == 'invalid parameters') {
      final paramValidations = response.data;

      throw paramValidations.join(', ');
    }

    if (response.code != 200) {
      if (response.code == ApiErrorCode.permissionDenied) {
        throw PermissionDenied();
      }

      if (response.code == ApiErrorCode.recordNotExist) {
        // UserProfileController.instance.logoutUser();
        throw AccountHasBeenDeleted();
      }

      if (response.code == HttpStatus.forbidden) {
        return;
      }

      throw errorMsg ?? 'Something went wrong';
    }
  }

  static String enumToString(Object targetEnum) {
    return targetEnum.toString().split('.').last;
  }

  static T? enumFromString<T>(Iterable<T> values, String value) {
    try {
      return values.firstWhere((v) => enumToString(v!) == value);
    } catch (e) {
      return null;
    }
  }

  static Future<void> setPortraitModeOnly() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  static Future<void> setLandspaceModeOnly() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  static Future<void> setAllowAllOrientations() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  static bool isPortrait() {
    return Get.width < Get.height;
  }

  static bool isLandscape() {
    final orientation = ScreenUtil().orientation;
    return orientation == Orientation.landscape;
  }

  static DateTime getStartOfDay(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day);
  }

  static int milliSecondsToSeconds(int milliSeconds) {
    return (milliSeconds * 0.001).toInt();
  }

  static String toLocalUrl(String? path) {
    return path == null ? '' : 'file:/$path';
  }

  static Future<bool> checkCameraAccess() async {
    try {
      final permission = await Permission.camera.request();

      if (!permission.isGranted) {
        requestGalleryPermission();
      }
      return permission.isGranted;
    } catch (exception) {
      showToast(exception.toString());

      return false;
    }
  }

  static Future<bool> requestBluetoothAccess() async {
    try {
      final statuses = Platform.isAndroid
          ? await [
              Permission.bluetoothScan,
              Permission.bluetoothConnect,
            ].request()
          : await [Permission.bluetooth].request();

      final denied = statuses.entries
          .where((e) => e.value.isDenied || e.value.isPermanentlyDenied)
          .map((e) => e.key)
          .toList();

      return denied.isEmpty;
    } catch (exception) {
      showToast(exception.toString());
      return false;
    }
  }

  static Future<bool> checkBluetoothAccess() async {
    bool result = false;

    if (Platform.isAndroid) {
      final scan = await Permission.bluetoothScan.status;
      final connect = await Permission.bluetoothConnect.status;
      result = scan.isGranted && connect.isGranted;
    } else {
      result = (await Permission.bluetooth.status).isGranted;
    }

    return result;
  }

  static Future<bool> requestWifiAccess() async {
    try {
      final permission = await Permission.locationWhenInUse.request();

      if (!permission.isGranted) {
        requestWifiPermission();
      }
      return permission.isGranted;
    } catch (exception) {
      showToast(exception.toString());
      return false;
    }
  }

  static Future<bool> checkWifiAccess() async {
    final result = await Permission.locationWhenInUse.status;
    return result.isGranted;
  }

  static String displayDateRange(int number) {
    var now = DateTime.now();
    var daysLater = now.add(Duration(days: number));

    return '${DateFormat('dd MMM').format(now)} - ${DateFormat('dd MMM').format(daysLater)}';
  }

  static String displayDate(int number, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(
      format,
    ).format(DateTime.fromMillisecondsSinceEpoch(number));
  }

  static Future<bool> checkMicrophoneAccess() async {
    try {
      final permission = await Permission.microphone.request();

      if (!permission.isGranted) {
        requestMicrophonePermission();
      }
      return permission.isGranted;
    } catch (exception) {
      showToast(exception.toString());

      return false;
    }
  }

  static String displayTime(int number) {
    return DateFormat(
      'HH:mm',
    ).format(DateTime.fromMillisecondsSinceEpoch(number));
  }

  static String displayDateTime(int number, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(
      format,
    ).format(DateTime.fromMillisecondsSinceEpoch(number));
  }

  static Color convertRGBAToColor(String color) {
    final colorValues = color.split(',');
    final red = int.parse(colorValues[0].trim());
    final green = int.parse(colorValues[1].trim());
    final blue = int.parse(colorValues[2].trim());
    final opacity = double.parse(colorValues[3].trim());
    return Color.fromRGBO(red, green, blue, opacity);
  }

  static bool isLocalPath(String filePath) {
    return File(filePath).existsSync();
  }

  static bool allValuesAreEmpty(Map<String, dynamic> map) {
    return map.values.every((value) => (value == null || '$value'.isEmpty));
  }

  static bool isFileSizeExceeded(int fileSize, int maxSizeInBytes) {
    return fileSize > maxSizeInBytes;
  }

  static bool isNotNullAndEmpty(String? value) {
    return value != null && value.isNotEmpty;
  }

  static String formatNumber(num number, {int fractionDigits = 1}) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(fractionDigits)}w';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(fractionDigits)}k';
    } else {
      return number.toStringAsFixed(0);
    }
  }

  static String formatDateTime(DateTime dateTime) {
    var format = 'd MMM';
    if (dateTime.year != DateTime.now().year) {
      format = 'd/MMM yyyy';
    }
    final formattedDate = DateFormat(format).format(dateTime);
    return formattedDate.replaceAll(' ', '\n').replaceAll('/', ' ');
  }

  /// format time to DateTime
  /// param:'2023-11-01'
  /// return:DateTime.
  static DateTime string2DateTime(String time) {
    final parts = time.split('-');

    if (parts.length != 3) {
      throw 'The time string format is incorrect';
    }

    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final day = int.parse(parts[2]);

    return DateTime(year, month, day);
  }

  /// format time to the zero hour of the day
  static DateTime toStartOfDay(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day, 0, 0, 0);
  }

  /// format the time to 24 o 'clock of the day
  static DateTime toEndOfDay(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day, 23, 59, 59);
  }

  static bool isSameDay(DateTime dateTime1, DateTime dateTime2) {
    return dateTime1.year == dateTime2.year &&
        dateTime1.month == dateTime2.month &&
        dateTime1.day == dateTime2.day;
  }

  static int differenceDays(DateTime dateTime1, DateTime dateTime2) {
    final dt1 = toStartOfDay(dateTime1);
    final dt2 = toStartOfDay(dateTime2);
    return dt1.difference(dt2).inDays.abs();
  }

  static bool mapEqualsCommonKeys(
    Map<String, dynamic> map1,
    Map<String, dynamic> map2,
  ) {
    final filteredMap2 = Map.from(map2)
      ..removeWhere((key, value) => !map1.keys.contains(key));
    return mapEquals(map1, filteredMap2);
  }

  static Future<bool> isValidURL(String url) async {
    final urlRegExp = RegExp(
      r'^(?:https?:\/\/)?(?:www\.)?[\w.-]+\.[a-zA-Z]{2,}$',
      caseSensitive: false,
      unicode: true,
    );

    if (urlRegExp.hasMatch(url)) {
      return true;
    }

    return false;
  }

  static bool isNullOrEmptyEqual(String? value1, String? value2) {
    value1 ??= '';
    value2 ??= '';
    return value1 == value2;
  }

  static String pluralize(String word, int count) {
    final pluralizedWord = word.endsWith('y')
        ? word.replaceAll('y', 'ies')
        : '$word${word.endsWith('s') ? '' : 's'}';

    return count == 1 ? '$count $word' : '$count $pluralizedWord';
  }

  static int getTimestampOfToday() {
    final now = DateTime.now();

    return now.millisecondsSinceEpoch;
  }

  static String displayDoubleByDecimal(double data) {
    if (data % 1 == 0) {
      return data.toInt().toString();
    } else {
      return data.toString();
    }
  }

  static String decodeSurrogatePairs(String input) {
    final regex = RegExp(r'\\u([0-9A-Fa-f]{4})');
    final matches = regex.allMatches(input).toList();

    final buffer = StringBuffer();
    var lastIndex = 0;

    for (var i = 0; i < matches.length; i++) {
      final match = matches[i];
      buffer.write(input.substring(lastIndex, match.start));

      var codeUnit = int.parse(match.group(1)!, radix: 16);

      if (0xD800 <= codeUnit && codeUnit <= 0xDBFF && i + 1 < matches.length) {
        var low = int.parse(matches[i + 1].group(1)!, radix: 16);
        if (0xDC00 <= low && low <= 0xDFFF) {
          var codePoint =
              0x10000 + ((codeUnit - 0xD800) << 10) + (low - 0xDC00);
          buffer.write(String.fromCharCode(codePoint));
          lastIndex = matches[i + 1].end;
          i++;
          continue;
        }
      }

      buffer.write(String.fromCharCode(codeUnit));
      lastIndex = match.end;
    }

    buffer.write(input.substring(lastIndex));
    return buffer.toString();
  }

  static Future<List<String>> discoverOnvifHosts() async {
    final List<String> devices = [];

    final socket = await RawDatagramSocket.bind(
      InternetAddress.anyIPv4,
      0,
      reuseAddress: true,
      reusePort: true,
    );

    socket.broadcastEnabled = true;

    final message = buildProbeMessage();
    final data = utf8.encode(message);

    socket.send(data, InternetAddress('239.255.255.250'), 3702);

    socket.listen((event) {
      if (event == RawSocketEvent.read) {
        final dg = socket.receive();
        if (dg == null) return;

        final senderIp = dg.address.address;

        if (!devices.contains(senderIp)) {
          devices.add(senderIp);
          debugPrint('🎥 Found ONVIF device: $senderIp');
        }
      }
    });

    await Future.delayed(const Duration(milliseconds: 500));
    socket.close();

    return devices;
  }

  static String buildProbeMessage() {
    return '''
<?xml version="1.0" encoding="UTF-8"?>
<e:Envelope
  xmlns:e="http://www.w3.org/2003/05/soap-envelope"
  xmlns:w="http://schemas.xmlsoap.org/ws/2004/08/addressing"
  xmlns:d="http://schemas.xmlsoap.org/ws/2005/04/discovery"
  xmlns:dn="http://www.onvif.org/ver10/network/wsdl">
  <e:Header>
    <w:MessageID>uuid:${DateTime.now().millisecondsSinceEpoch}</w:MessageID>
    <w:To>urn:schemas-xmlsoap-org:ws:2005:04:discovery</w:To>
    <w:Action>http://schemas.xmlsoap.org/ws/2005/04/discovery/Probe</w:Action>
  </e:Header>
  <e:Body>
    <d:Probe>
      <d:Types>dn:NetworkVideoTransmitter</d:Types>
    </d:Probe>
  </e:Body>
</e:Envelope>
''';
  }

  static bool isTimestamp(String str) {
    if (!RegExp(r'^\d+$').hasMatch(str)) {
      return false;
    }

    int length = str.length;

    return length == 10 || length == 13 || length == 16 || length == 19;
  }
}
