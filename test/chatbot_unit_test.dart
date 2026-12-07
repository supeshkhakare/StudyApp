import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/core/constants/api_config.dart';
import 'package:smart_study_app/core/services/api_service.dart';
import 'package:smart_study_app/data/models/chat_api_model.dart';
import 'package:smart_study_app/data/models/chat_message.dart';
import 'package:smart_study_app/view_model/providers/chatbot_provider.dart';

class FakeApiService extends ApiService {
  final List<ChatRequest> capturedRequests = [];
  String nextAnswer = 'Test AI response';
  String? returnSessionId;

  @override
  Future<ChatResponse> sendChatMessage(ChatRequest request) async {
    capturedRequests.add(request);
    return ChatResponse(
      answer: nextAnswer,
      sessionId: returnSessionId ?? request.sessionId,
    );
  }
}

void main() {
  group('Chatbot Deployed Backend & Session ID Integration', () {
    test('ApiConfig chatbotBaseUrl and endpoints match deployed Render URL', () {
      expect(
        ApiConfig.chatbotBaseUrl,
        equals('https://chat-bot-backend-o02c.onrender.com'),
      );
      expect(
        ApiConfig.chat,
        equals('https://chat-bot-backend-o02c.onrender.com/chat'),
      );
      expect(
        ApiConfig.chatbotHealth,
        equals('https://chat-bot-backend-o02c.onrender.com/health'),
      );
    });

    test('ChatRequest.toJson produces correct schema with session_id', () {
      const request = ChatRequest(message: 'Hello NextLearn', sessionId: 'sess_999');
      final json = request.toJson();

      expect(json['message'], equals('Hello NextLearn'));
      expect(json['session_id'], equals('sess_999'));
    });

    test('ChatResponse.fromJson parses answer and session_id correctly', () {
      final response1 = ChatResponse.fromJson({
        'answer': 'I am your study assistant.',
        'session_id': 'sess_12345',
      });
      expect(response1.answer, equals('I am your study assistant.'));
      expect(response1.sessionId, equals('sess_12345'));

      // Also parses alternative key 'response'
      final response2 = ChatResponse.fromJson({
        'response': 'Alternative response format.',
        'session_id': 'sess_12345',
      });
      expect(response2.answer, equals('Alternative response format.'));
    });

    test('ChatbotProvider maintains session_id across multiple messages', () async {
      final fakeApi = FakeApiService();
      final provider = ChatbotProvider(apiService: fakeApi);

      expect(provider.messages, isEmpty);

      // 1. Send first message
      final result1 = await provider.sendMessage('What is an operating system?');
      expect(result1, isTrue);
      expect(provider.messages.length, 2);
      expect(provider.messages[0].sender, equals(ChatSender.user));
      expect(provider.messages[0].text, equals('What is an operating system?'));
      expect(provider.messages[1].sender, equals(ChatSender.ai));
      expect(provider.messages[1].text, equals('Test AI response'));

      final firstSessionId = provider.sessionId;
      expect(firstSessionId, isNotNull);
      expect(fakeApi.capturedRequests.length, 1);
      expect(fakeApi.capturedRequests.first.sessionId, equals(firstSessionId));

      // 2. Send second message (follow up)
      fakeApi.nextAnswer = 'An OS manages hardware resources.';
      final result2 = await provider.sendMessage('Give me examples.');
      expect(result2, isTrue);
      expect(provider.messages.length, 4);
      expect(provider.messages[2].text, equals('Give me examples.'));
      expect(provider.messages[3].text, equals('An OS manages hardware resources.'));

      // Ensure session_id remained identical across both requests
      expect(fakeApi.capturedRequests.length, 2);
      expect(fakeApi.capturedRequests[1].sessionId, equals(firstSessionId));
      expect(provider.sessionId, equals(firstSessionId));
    });
  });
}

