import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  final String apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
  final String endpoint =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent";

  Future<String?> generateText(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse("$endpoint?key=$apiKey"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ]
        }),
      );

      if (response.statusCode != 200) {
        throw Exception("Gemini API failed: ${response.body}");
      }

      final data = jsonDecode(response.body);

      final text = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];
      return text?.toString();
    } catch (e) {
      print("Gemini error: $e");
      return null;
    }
  }
}


/* import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  final String apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
  final String baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

  Future<String?> generateText(String prompt) async {
    try {
      final model = GenerativeModel(
        model: "gemini-1.5-flash",
        apiKey: dotenv.env["GEMINI_API_KEY"]!,
      );

      final response = await model.generateContent([Content.text(prompt)]);

      // ✅ null-safety
      if (response == null ||
          response.candidates.isEmpty ||
          response.candidates.first.content.parts.isEmpty) {
        return null;
      }

      return response.candidates.first.content.parts.first.toString();
    } catch (e) {
      debugPrint("Gemini error: $e");
      return null;
    }
  }
}
 */