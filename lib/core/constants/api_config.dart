import 'package:flutter/foundation.dart';

class ApiConfig {
  ApiConfig._();

  // ===========================================================================
  // 1. AI Study Planner Backend (Hosted on Render)
  // ===========================================================================
  /// Render production deployment URL for Smart Study Planner backend
  static const String defaultStudyPlannerUrl =
      'https://smart-study-planner-9ofh.onrender.com';   

  /// Custom override for Study Planner URL (optional) 
  static String? customStudyPlannerUrl;

  /// Dynamic Base URL for Study Planner:
  /// Uses customStudyPlannerUrl if explicitly set, otherwise defaults to Render backend.
  static String get studyPlannerBaseUrl {
    final url = (customStudyPlannerUrl != null && customStudyPlannerUrl!.trim().isNotEmpty)
        ? customStudyPlannerUrl!.trim()
        : defaultStudyPlannerUrl;
    return url.replaceAll(RegExp(r'/+$'), '');
  }

  // ===========================================================================   
  // 2. AI Chatbot Backend (Hosted on Render)
  // =========================================================================== 
  /// Render production deployment URL for Smart Learning Chatbot backend 
  static const String defaultProductionChatbotUrl =
      'https://chat-bot-backend-o02c.onrender.com';

  /// Localhost URL for Web and Desktop (Windows) local testing
  static const String defaultLocalChatbotUrl = 'http://127.0.0.1:8000';  

  /// Android Emulator loopback to host PC for local testing
  static const String androidEmulatorChatbotUrl = 'http://10.0.2.2:8000';  

  /// Custom override for Chatbot URL (e.g. "http://127.0.0.1:8000" or custom host)
  static String? customChatbotUrl;

  /// Dynamic Base URL for Chatbot:
  /// - Uses [customChatbotUrl] if explicitly provided.
  /// - Defaults to deployed Render backend [defaultProductionChatbotUrl].
  static String get chatbotBaseUrl {
    final url = (customChatbotUrl != null && customChatbotUrl!.trim().isNotEmpty)
        ? customChatbotUrl!.trim()
        : defaultProductionChatbotUrl;
    // Strip trailing slashes to prevent double slashes in endpoint paths
    return url.replaceAll(RegExp(r'/+$'), '');
  }

  // ===========================================================================
  // 3. Backward Compatibility
  // ===========================================================================
  static const String defaultProductionUrl = defaultStudyPlannerUrl;
  static String? get customBaseUrl => customStudyPlannerUrl;
  static set customBaseUrl(String? val) => customStudyPlannerUrl = val;
  static String get baseUrl => studyPlannerBaseUrl;

  // ===========================================================================
  // 4. API Endpoints
  // ===========================================================================
  /// POST /generate-study-plan (Study Planner backend on Render)
  static String get generateStudyPlan => '$studyPlannerBaseUrl/generate-study-plan';

  /// POST /chat (AI Chatbot backend on Render)
  static String get chat => '$chatbotBaseUrl/chat';

  /// GET /health (AI Chatbot health check endpoint)
  static String get chatbotHealth => '$chatbotBaseUrl/health';

  /// GET /docs (AI Chatbot Swagger documentation)
  static String get chatbotDocs => '$chatbotBaseUrl/docs';
}
