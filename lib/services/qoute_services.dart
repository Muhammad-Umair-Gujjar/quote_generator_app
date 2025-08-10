import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static const String _apiUrl = 'https://zenquotes.io/api/random';

  Future<Quote> fetchRandomQuote() async {
    try {
      final response = await http.get(Uri.parse(_apiUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Quote(
          text: data[0]['q'],
          author: data[0]['a'],
        );
      } else {
        throw Exception('Failed to load quote');
      }
    } catch (e) {
      throw Exception('Failed to load quote: $e');
    }
  }
}

class Quote {
  final String text;
  final String author;

  Quote({
    required this.text,
    required this.author,
  });
}