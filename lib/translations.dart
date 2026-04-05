import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:i18n_extension/i18n_extension.dart';

extension Localization on String {
  static Translations _t = Translations.byLocale("en-US");

  static Future<void> loadArabicFromJson() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/translations/ar.json',
      );

      final Map<String, dynamic> map = json.decode(jsonString);

      _t =
          _t +
          {"ar-SA": map.map((key, value) => MapEntry(key, value.toString()))};
    } catch (e) {}
  }

  String get i18n => localize(this, _t);

  String plural(value) => localizePlural(value, this, _t);

  String fill(List<Object> params) => localizeFill(this, params);
}
