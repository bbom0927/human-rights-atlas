
import 'dart:convert';
import 'package:http/http.dart' as http;

class TreatyApiService {
  Future<dynamic> getJson(Uri uri) async {
    final response = await http
        .get(
      uri,
      headers: {
        'Accept': 'application/json',
      },
    )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return jsonDecode(
        utf8.decode(response.bodyBytes),
      );
    } else {
      throw Exception(
        'API 요청 실패: ${response.statusCode}',
      );
    }
  }
}
