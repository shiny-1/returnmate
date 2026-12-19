import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Api {
  // WEB SUPPORT: browsers use localhost, not the Android emulator host alias.
  // Override API_URL for Codespaces, physical devices or production HTTPS.
  // Browser requests to another origin require CORS on the backend.
  static const base = String.fromEnvironment('API_URL',
      defaultValue: kIsWeb ? 'http://localhost:8080/api/v1' : 'http://10.0.2.2:8080/api/v1');
  static const demo = bool.fromEnvironment('DEMO', defaultValue: true);
  final storage = const FlutterSecureStorage();
  String? token;
  final List<Map<String,dynamic>> _orders = [];
  int _id = 0;
  Future<dynamic> request(String method, String path, [Map<String,dynamic>? body]) async {
    final req = http.Request(method, Uri.parse('$base$path'));
    req.headers.addAll({'Content-Type':'application/json', 'Accept':'application/json', if(token != null) 'Authorization':'Bearer $token'});
    if(body != null) req.body = jsonEncode(body);
    final res = await http.Response.fromStream(await req.send()).timeout(const Duration(seconds: 20));
    if(res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('Request failed (${res.statusCode})');
    }
    return res.body.isEmpty ? null : jsonDecode(res.body);
  }
  Future<void> restore() async { if(!demo) token = await storage.read(key:'token'); }
  Future<void> login(String email, String password, {String? name}) async {
    if(demo) { token = 'demo'; return; }
    final result = await request('POST', name == null ? '/auth/login' : '/auth/register', {'email':email,'password':password,if(name != null) 'name':name});
    token = result['accessToken'] as String;
    await storage.write(key:'token',value:token);
  }
  Future<void> logout() async { token = null; _orders.clear(); if(!demo) await storage.delete(key:'token'); }
  Future<List<Map<String,dynamic>>> orders() async => demo ? List.of(_orders) : List<Map<String,dynamic>>.from(await request('GET','/orders'));
  Future<void> save(Map<String,dynamic> data, [int? id]) async {
    if(demo) { if(id == null) { _orders.add({...data,'id':++_id}); } else { final i = _orders.indexWhere((o)=>o['id']==id); _orders[i]={...data,'id':id}; } return; }
    await request(id == null ? 'POST':'PUT', id == null ? '/orders':'/orders/$id',data);
  }
  Future<void> delete(int id) async { if(demo) { _orders.removeWhere((o)=>o['id']==id); return; } await request('DELETE','/orders/$id'); }
  Future<List<Map<String,dynamic>>> notifications() async => demo ? _orders.where((o)=>o['status']=='DELIVERED' && days(o)>=0 && days(o)<=3).map((o)=><String,dynamic>{'message':'Return deadline approaching: ${o['productName']}'}).toList() : List<Map<String,dynamic>>.from(await request('GET','/notifications'));
}
int days(Map<String,dynamic> o) {
  final now=DateTime.now(); final d=DateTime.parse(o['returnDeadline'] as String);
  return DateTime.utc(d.year,d.month,d.day).difference(DateTime.utc(now.year,now.month,now.day)).inDays;
}
