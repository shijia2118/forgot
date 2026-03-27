import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:intl/number_symbols_data.dart';

class DecimalUtil {
  final _regExp = RegExp('^\$|^(0|([1-9][0-9]{0,}))(\\.[0-9]{0,})?\$');

  String getDecimalSeparator() {
    return numberFormatSymbols[getSupportedLocale()]?.DECIMAL_SEP ?? '';
  }

  String getFormatSeparator() {
    if (getDecimalSeparator() == ',') {
      return '.';
    } else {
      return ',';
    }
  }

  String getSupportedLocale() {
    final locale = Get.locale;
    return locale?.languageCode ?? 'en_SG';
  }

  String convertTextStringToDoubleString(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final textEditingCurrent = getTextEditingValueCurrently(oldValue, newValue);
    final valueFormDouble = textEditingCurrent.text
        .replaceAll(getFormatSeparator(), '')
        .replaceAll(getDecimalSeparator(), '.');

    try {
      if (valueFormDouble.contains('.') && !valueFormDouble.endsWith('.')) {
        return double.parse(valueFormDouble).toStringAsFixed(2);
      }

      return valueFormDouble;
    } catch (e) {
      return valueFormDouble;
    }
  }

  String formatDecimalString(String value) {
    if (value.endsWith('.')) {
      return value.substring(0, value.length - 2);
    }

    return value;
  }

  int getSumOfDecimalSeparator(String value) {
    var sum = 0;
    for (var i = 0; i < value.length; i++) {
      if (value[i] == getDecimalSeparator()) {
        sum++;
      }
    }
    return sum;
  }

  bool isAddDecimalSeparatorAtEndOfDouble(String value) {
    return getSumOfDecimalSeparator(value) == 2;
  }

  TextEditingValue getTextEditingValueCurrently(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final oldValueValid = _isValid(oldValue.text);
    final newValueValid = _isValid(newValue.text);
    if (isAddDecimalSeparatorAtEndOfDouble(newValue.text)) {
      return oldValue;
    }
    if (oldValueValid && !newValueValid) {
      return oldValue;
    }
    return newValue;
  }

  bool _isValid(String value) {
    try {
      final matches = _regExp.allMatches(value);
      for (Match match in matches) {
        if (match.start == 0 && match.end == value.length) {
          return true;
        }
      }
      return false;
    } catch (e) {
      assert(false, e.toString());
      return false;
    }
  }

  double formatStringDecimalToDouble(String value) {
    final doubleValue = value
        .replaceAll(getDecimalSeparator(), '.')
        .replaceAll(getFormatSeparator(), '');
    return double.parse(doubleValue);
  }

  String getDecimalFormat(String value) {
    return NumberFormat.decimalPattern(getSupportedLocale())
        .format(double.parse(value));
  }

  double getMaxDecimalDigit(double input, {int precision = 2}) {
    String? decimalsCount = input.toString().split('.')[1];
    if (decimalsCount.length < precision) {
      return input;
    } else {
      return double.parse(
          '$input'.substring(0, '$input'.indexOf('.') + precision + 1));
    }
  }
}
