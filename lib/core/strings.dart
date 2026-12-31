import 'dart:convert';
import 'package:flutter/services.dart';

Future<Map<String, String>> loadStrings(String code) async =>
    Map<String, String>.from(jsonDecode(await rootBundle.loadString('assets/i18n/$code.json')) as Map);
