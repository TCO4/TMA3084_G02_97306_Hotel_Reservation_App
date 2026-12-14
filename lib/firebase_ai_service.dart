
import 'dart:async';

import 'package:firebase_ai/firebase_ai.dart';

import 'ai_service.dart';

class FirebaseAiService implements AiService {
  final GenerativeModel _model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-3.5-flash-lite',
  );

  @override
  Future<String> ask(String prompt) async {
    try {
      final response = await _model
          .generateContent([
            Content.text(prompt),
          ])
          .timeout(const Duration(seconds: 60));

      final answer = response.text?.trim() ?? '';

      if (answer.isEmpty) {
        throw AiException('No answer received from Gemini.');
      }

      return answer;
    } on TimeoutException {
      throw AiException(
        'The request timed out after 60 seconds. Please try again.',
      );
    } on QuotaExceeded {
      throw RateLimitException();
    } on FirebaseAIException catch (e) {
      throw AiException(e.message);
    }
  }
}
