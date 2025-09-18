import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/internacionalization.dart';

class TranslationService extends Translations {
  static final TranslationService _instance = TranslationService._internal();
  factory TranslationService() => _instance;
  TranslationService._internal();

  static final Map<String, Map<String, String>> _keys = {};

  @override
  Map<String, Map<String, String>> get keys => _keys;

  Future<void> loadTranslations() async {
    try {
      final enJson = await rootBundle.loadString('assets/translations/en.json');
      final arJson = await rootBundle.loadString('assets/translations/ar.json');

      _keys.addAll({
        'en_US': json.decode(enJson).cast<String, String>(),
        'ar_SA': json.decode(arJson).cast<String, String>(),
      });
    } catch (e) {
      debugPrint("Translation Load Error: $e");
    }
  }
}
