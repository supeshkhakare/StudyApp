class ChatRequest {
  final String message;
  final String sessionId;

  const ChatRequest({
    required this.message,
    required this.sessionId,
  });

  Map<String, dynamic> toJson() => {
        'message': message,
        'session_id': sessionId,
      };
}

class ChatResponse {
  final String answer;
  final String sessionId;

  const ChatResponse({
    required this.answer,
    required this.sessionId,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    final answerVal = json['answer'] ??
        json['response'] ??
        json['reply'] ??
        json['message'] ??
        json['text'] ??
        json['output'];
    final sessionIdVal = json['session_id'] ?? json['sessionId'];

    if (answerVal == null) {
      throw const FormatException('Missing "answer" in chatbot response');
    }

    return ChatResponse(
      answer: answerVal.toString(),
      sessionId: sessionIdVal?.toString() ?? '',
    );
  }
}
