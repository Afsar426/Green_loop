import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey;
  GeminiService(this.apiKey);

  Future<String> getGeminiResponse(String prompt) async {
    final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta2/models/gemini-pro:generateContent?key=$apiKey');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': [{'text': prompt}]}
        ]
      }),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? 'No response.';
    } else {
      return 'AI error: ${response.statusCode}';
    }
  }
}
