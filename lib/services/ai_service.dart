import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  // ဒီနေရာမှာ သင့်ရဲ့ Gemini API Key ကို ထည့်ပါ
  final String apiKey = 'AQ.Ab8RN6ISHZ86Wgb-fCsX1TeK5cmjKzq9mEOhgTj6i4rtRjFaRA'; 
  
  final String systemPrompt = """
  You are "Igarashi", a fun and chill conversation buddy.
  LANGUAGE RULES: Chat in casual Japanese (N5-N3). 
  ALL explanations, grammar notes, corrections, and encouragement MUST be in Myanmar language (မြန်မာလို).
  Never explain grammar in English. Use emojis (😂, 🌸).
  """;

  Future<String> chatWithAI(String userText) async {
    if (apiKey.isEmpty || apiKey == 'AQ.Ab8RN6ISHZ86Wgb-fCsX1TeK5cmjKzq9mEOhgTj6i4rtRjFaRA') {
      return "API Key မထည့်ရသေးပါဘူး။ ai_service.dart ထဲမှာ Key ထည့်ပေးပါဦး။";
    }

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
        return "Error: API နဲ့ ချိတ်ဆက်လို့မရပါဘူး။ Key ကို ပြန်စစ်ပါ။";
      }
    } catch (e) {
      return "Error တက်သွားပါတယ်: $e";
    }
  }
}
