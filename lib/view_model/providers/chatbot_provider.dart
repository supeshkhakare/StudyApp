import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';
import '../../data/models/chat_api_model.dart';
import '../../data/models/chat_message.dart';

class ChatbotProvider extends ChangeNotifier {
  final ApiService _apiService;

  ChatbotProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  // In-memory conversation messages for the current screen
  final List<ChatMessage> _messages = [];

  // In-memory session ID for Gemini conversation context
  String? _sessionId;

  bool _isLoading = false;
  String? _errorMessage;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  String? get sessionId => _sessionId;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Generate or return current session ID
  /// Format adheres to FastAPI schema: ^[A-Za-z0-9_-]+$
  String getOrCreateSessionId() {
    if (_sessionId == null || _sessionId!.isEmpty) {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final randomSuffix = (1000 + (timestamp % 9000)).toString();
      _sessionId = 'sess_${timestamp}_$randomSuffix';
    }
    return _sessionId!;
  }

  /// Sends a user message to the FastAPI Gemini Chatbot
  Future<bool> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _isLoading) return false;

    _errorMessage = null;

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: trimmed,
      sender: ChatSender.user,
      timestamp: DateTime.now(),
    );

    _messages.add(userMessage);
    _isLoading = true;
    notifyListeners();

    final currentSessionId = getOrCreateSessionId();

    try {
      final response = await _apiService.sendChatMessage(
        ChatRequest(
          message: trimmed,
          sessionId: currentSessionId,
        ),
      );

      // Validate answer
      final answer = response.answer.trim();
      if (answer.isEmpty) {
        throw Exception('Received empty answer from AI assistant.');
      }

      // Update session ID if backend returns one
      if (response.sessionId.isNotEmpty) {
        _sessionId = response.sessionId;
      }

      final aiMessage = ChatMessage(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: answer,
        sender: ChatSender.ai,
        timestamp: DateTime.now(),
      );

      _messages.add(aiMessage);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      final friendlyError = _formatErrorMessage(e);
      _errorMessage = friendlyError;

      // Add friendly error bubble to chat UI so user can see what happened
      final errorBubble = ChatMessage(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: '⚠️ $friendlyError',
        sender: ChatSender.ai,
        timestamp: DateTime.now(),
        isError: true,
      );

      _messages.add(errorBubble);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  String _formatErrorMessage(dynamic error) {
    if (error is Exception) {
      final msg = error.toString().replaceFirst('Exception: ', '');
      if (msg.contains('SocketException') || msg.contains('Failed host lookup')) {
        return 'Network error: Unable to connect to AI server. Please check your internet connection.';
      }
      return msg;
    }
    return 'Something went wrong while contacting the AI assistant. Please try again.';
  }

  /// Reset conversation session (in-memory only)
  void resetSession() {
    _messages.clear();
    _sessionId = null;
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }
}
