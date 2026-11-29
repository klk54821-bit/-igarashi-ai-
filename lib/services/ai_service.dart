import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_tts/flutter_tts.dart';

class AIService {
  final String apiKey = 'AQ.Ab8RN6ISHZ86Wgb-fCsX1TeK5cmjKzq9mEOhgTj6i4rtRjFaRA'; 
  final FlutterTts _flutterTts = FlutterTts();

  AIService() {
    // ဂျပန်စကားပြောအောင် သတ်မှတ်မယ်
    _flutterTts.setLanguage("ja-JP");
    _flutterTts.setSpeechRate(0.5); 
    _flutterTts.setPitch(1.0);
  }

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
        String reply = data['candidates'][0]['content']['parts'][0]['text'];
        
        // ဂျပန်စာသားတွေကို ရှာပြီး အသံထွက်ဖတ်ခိုင်းမယ် (မြန်မာစာတွေ မပါအောင် ဖျက်ပြီး)
        String japaneseOnly = reply.replaceAll(RegExp(r'[\u1000-\u109F]'), ''); 
        speak(japaneseOnly);
        
        return reply;
      } else {
        return "Error: API နဲ့ ချိတ်ဆက်လို့မရပါဘူး။";
      }
    } catch (e) {
      return "Error တက်သွားပါတယ်: $e";
    }
  }

  // အသံထွက်ဖတ်တဲ့ Function
  Future<void> speak(String text) async {
    await _flutterTts.speak(text);
  }

  // အသံဖတ်နေတာကို ရပ်တဲ့ Function
  Future<void> stopSpeaking() async {
    await _flutterTts.stop();
  }
}
