import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Localisation extends Translations {
  Localisation._internal();

  var _english = <String, String>{};

  var _chinese = <String, String>{};

  static Localisation? _localisation;

  static Localisation get instance {
    _localisation ??= Localisation._internal();
    return _localisation!;
  }

  Future<void> init() async {
    // en
    final enJson = await rootBundle.loadString('assets/i18n/en.json');

    _english = Map.castFrom(await json.decode(enJson));

    // zh
    final zhJson = await rootBundle.loadString('assets/i18n/zh.json');

    _chinese = Map.castFrom(await json.decode(zhJson));
  }

  @override
  Map<String, Map<String, String>> get keys => {'en': _english, 'zh': _chinese};
}
