import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/core/services/api_service.dart';
import 'package:smart_study_app/data/models/chat_api_model.dart';
import 'package:smart_study_app/view_model/providers/chatbot_provider.dart';

void main() {
  test('FastAPI Gemini Chatbot integration test', () async {
    final apiService = ApiService();
    final provider = ChatbotProvider(apiService: apiService);

    // Initial state
    expect(provider.messages, isEmpty);
    expect(provider.isLoading, isFalse);

    // First message
    final success = await provider.sendMessage('Hello, what is 2 + 2? Please answer briefly.');
    expect(success, isTrue);
    expect(provider.messages.length, 2);
    expect(provider.messages.first.text, 'Hello, what is 2 + 2? Please answer briefly.');
    expect(provider.messages.last.sender.toString(), contains('ai'));
    expect(provider.messages.last.text.isNotEmpty, isTrue);
    expect(provider.sessionId, isNotNull);

    final firstSessionId = provider.sessionId;

    // Follow-up message maintaining session context
    final followUpSuccess = await provider.sendMessage('Multiply that result by 3.');
    expect(followUpSuccess, isTrue);
    expect(provider.messages.length, 4);
    expect(provider.sessionId, equals(firstSessionId));
  });
}
