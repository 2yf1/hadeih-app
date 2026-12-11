import 'dart:convert';
import 'package:flutter/services.dart';

class QuranRepository {
  static Future<List<dynamic>> loadQuran() async {
    final String response = await rootBundle.loadString('assets/quran.json');
    final List<dynamic> data = json.decode(response);
    return data;
  }
}