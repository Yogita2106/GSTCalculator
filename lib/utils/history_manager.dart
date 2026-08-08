import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/gst_model.dart';

class HistoryManager {
  static const String _key = 'gst_history';
  static const int _maxHistory = 20;

  static Future<void> saveResult(GstResult result) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList(_key) ?? [];
      existing.insert(0, jsonEncode(result.toJson()));
      if (existing.length > _maxHistory) {
        existing.removeRange(_maxHistory, existing.length);
      }
      await prefs.setStringList(_key, existing);
    } catch (e) {
      print('❌ Save error: $e');
    }
  }

  static Future<List<GstResult>> getHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = prefs.getStringList(_key) ?? [];
      return jsonList
          .map((e) => GstResult.fromJson(jsonDecode(e)))
          .toList();
    } catch (e) {
      print('❌ Fetch error: $e');
      return [];
    }
  }

  static Future<void> deleteAt(int index) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList(_key) ?? [];
      if (index >= 0 && index < existing.length) {
        existing.removeAt(index);
        await prefs.setStringList(_key, existing);
      }
    } catch (e) {
      print('❌ Delete error: $e');
    }
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
