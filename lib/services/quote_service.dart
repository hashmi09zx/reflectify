import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static const String _endpoint = 'https://zenquotes.io/api/today';

  static Future<Map<String, String>> fetchTodayQuote() async {
    try {
      final response = await http.get(Uri.parse(_endpoint));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return {'quote': data[0]['q'], 'author': data[0]['a']};
      } else {
        throw Exception('Failed to load quote');
      }
    } catch (e) {
      return {'quote': 'Keep going, no matter what!', 'author': 'Unknown'};
    }
  }
}
