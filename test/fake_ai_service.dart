
import 'package:hotel_reservation_app/ai_service.dart';
class FakeAiService implements AiService {
  FakeAiService({
    this.answer = '',
    this.error,
  });

  final String answer;
  final Object? error;

  @override
  Future<String> ask(String prompt) async {
    if (error != null) {
      throw error!;
    }

    return answer;
  }
}
