import 'dart:convert';

import 'package:http/http.dart' as http;

const baseUrl = 'http://localhost:8080';

Future<List<String>> fetchTexts() async {
  final res = await http.get(Uri.parse('$baseUrl/texts'));
  if (res.statusCode != 200) {
    throw Exception('取得に失敗しました。:${res.statusCode}');
  }
  final data = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
  return (data['texts'] as List).map((e) => e['body'] as String).toList();
}

Future<void> addText(String body) async {
  final res = await http.post(
    Uri.parse('$baseUrl/texts'),
    headers: {'Content-Type': 'application/json; charset=utf-8'},
    body: jsonEncode({'body': body}),
  );
  if (res.statusCode != 201) {
    throw Exception('保存に失敗しました。: ${res.statusCode}');
  }
}
