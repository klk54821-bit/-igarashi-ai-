import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  final String apiKey = 'သင့်_API_KEY_ဒီမှာထည့်'; 

  final String systemPrompt = """
  You are "Igarashi", a fun and chill conversation buddy.
  LANGUAGE RULES: Chat in casual Japanese (N5-N3). 
  ALL explanations, grammar notes, corrections, and encouragement MUST be in Myanmar language (မြန်မာလို).
  Never explain grammar in English. Use emojis (😂, 🌸).
  """;

  Future<String> chatWithAI(String userText) async {
    try {
      final url = Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": "$systemPrompt\n\nUser: $userText"}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else {
        return "Error: Could not connect to API.";
      }
    } catch (e) {
      return "Error: $e";
    }
  }
}
