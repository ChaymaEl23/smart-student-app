import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/chat_response.dart';

class ChatbotService {
  // Pour Windows : http://localhost:8000
  // Pour Android émulateur : http://10.0.2.2:8000
  static const String baseUrl = "http://localhost:8000";

  Future<ChatResponse> askQuestion(String question) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/rag-chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'question': question}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ChatResponse.fromJson(data);
      } else {
        throw Exception('Erreur API: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur connexion: $e');
    }
  }
}