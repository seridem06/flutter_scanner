import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'result_scan.dart';

class StorageService {
  static const String _key = 'scan_history';

  static Future<void> saveResult(ScanResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList(_key) ?? [];    
    
    history.insert(0, jsonEncode(result.toMap()));
    
   
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }
    
    await prefs.setStringList(_key, history);
  }

  static Future<List<ScanResult>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList(_key) ?? [];
    
    return history.map((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return ScanResult.fromMap(map);
    }).toList();
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  static Future<void> deleteResult(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList(_key) ?? [];
    
    if (index >= 0 && index < history.length) {
      history.removeAt(index);
      await prefs.setStringList(_key, history);
    }
  }
}
