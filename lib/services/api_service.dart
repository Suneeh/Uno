import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = 'https://deckofcardsapi.com/api';

  Uri _url(String path, [Map<String, dynamic> params = const {}]) {
    String queryString = '';
    if (params.isNotEmpty) {
      queryString =
          '?${params.entries.map((e) => '${e.key}=${e.value}').join('&')}';
    }
    return Uri.parse('$baseUrl$path?$queryString');
  }

  Future<Map<String, dynamic>> httpGet(
    String path, [
    Map<String, dynamic> params = const {},
  ]) async {
    final response = await http.get(_url(path, params));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }
}
