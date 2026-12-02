import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
class LocalStore {
  static const _key='dz_academic_data_v1';
  static Future<Map<String,dynamic>> load() async { final p=await SharedPreferences.getInstance(); final raw=p.getString(_key); if(raw==null||raw.isEmpty)return {}; try{return Map<String,dynamic>.from(jsonDecode(raw) as Map);}catch(_){return {};} }
  static Future<void> save(Map<String,dynamic> data) async {final p=await SharedPreferences.getInstance();await p.setString(_key,jsonEncode(data));}
  static Future<void> clear() async {final p=await SharedPreferences.getInstance();await p.remove(_key);}
}
