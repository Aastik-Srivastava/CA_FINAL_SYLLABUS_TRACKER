import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesHelper {
  static Future<void> saveSyllabus(List<Map<String, dynamic>> syllabus) async {
    final prefs = await SharedPreferences.getInstance();
    String syllabusJson = jsonEncode(syllabus);
    prefs.setString('syllabus', syllabusJson);
  }

  static Future<List<Map<String, dynamic>>?> loadSyllabus() async {
    final prefs = await SharedPreferences.getInstance();
    String? syllabusJson = prefs.getString('syllabus');
    if (syllabusJson != null) {
      List<dynamic> syllabusList = jsonDecode(syllabusJson);
      return syllabusList.map((item) => Map<String, dynamic>.from(item)).toList();
    }
    return null;
  }

  static Future<void> saveProgress(double progress) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble('progress', progress);
  }

  static Future<double?> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('progress');
  }
}
