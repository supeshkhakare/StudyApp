import 'dart:convert';
import 'package:dio/dio.dart';
import '../constants/api_config.dart';
import '../../data/models/api_study_plan_model.dart';
import '../../data/models/chat_api_model.dart';

class ApiService {
  final Dio _dio;

  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiConfig.baseUrl,
                connectTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 90),
                sendTimeout: const Duration(seconds: 60),
                headers: {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            );

  /// Call POST /generate-study-plan on the FastAPI backend
  Future<ApiStudyPlanResponse> generateStudyPlan(StudyPlanRequestModel request) async {
    final endpoint = ApiConfig.generateStudyPlan;

    try {
      final response = await _dio.post(
        endpoint,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return ApiStudyPlanResponse.fromJson(data);
        } else if (data is String) {
          final decoded = jsonDecode(data) as Map<String, dynamic>;
          return ApiStudyPlanResponse.fromJson(decoded);
        } else {
          throw ApiPlanException(
            message: 'Unexpected response format from server.',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ApiPlanException(
          message: 'Server returned HTTP ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (dioErr) {
      throw _handleDioError(dioErr);
    } catch (e) {
      if (e is ApiPlanException) rethrow;
      throw ApiPlanException(
        message: 'Failed to generate study plan: ${e.toString()}',
      );
    }
  }

  /// Call POST /chat on the FastAPI Gemini Chatbot backend
  Future<ChatResponse> sendChatMessage(ChatRequest request) async {
    final endpoint = ApiConfig.chat;

    try {
      final response = await _dio.post(
        endpoint,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return ChatResponse.fromJson(data);
        } else if (data is String) {
          final decoded = jsonDecode(data) as Map<String, dynamic>;
          return ChatResponse.fromJson(decoded);
        } else {
          throw ApiPlanException(
            message: 'Unexpected response format from chatbot service.',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ApiPlanException(
          message: 'Server returned HTTP ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (dioErr) {
      throw _handleDioError(dioErr);
    } catch (e) {
      if (e is ApiPlanException) rethrow;
      throw ApiPlanException(
        message: 'Failed to communicate with AI Chatbot: ${e.toString()}',
      );
    }
  }

  /// Health check for the AI Chatbot backend (GET /health)
  Future<bool> checkChatbotHealth() async {
    try {
      final response = await _dio.get(
        ApiConfig.chatbotHealth,
        options: Options(
          receiveTimeout: const Duration(seconds: 5),
          sendTimeout: const Duration(seconds: 5),
        ),
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  ApiPlanException _handleDioError(DioException err) {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;

    String errorMessage = 'Failed to connect to Study Planner service.';
    final List<ApiErrorDetail> errors = [];

    if (data is Map<String, dynamic>) {
      if (data.containsKey('message') && data['message'] != null) {
        errorMessage = data['message'].toString();
      } else if (data.containsKey('detail')) {
        final detail = data['detail'];
        if (detail is String) {
          errorMessage = detail;
        } else if (detail is List) {
          // FastAPI ValidationError array
          final fieldMsgs = <String>[];
          for (var item in detail) {
            if (item is Map) {
              final loc = (item['loc'] as List?)?.join('.') ?? '';
              final msg = item['msg']?.toString() ?? 'Validation error';
              errors.add(ApiErrorDetail(field: loc, message: msg));
              fieldMsgs.add(loc.isNotEmpty ? '$loc: $msg' : msg);
            }
          }
          if (fieldMsgs.isNotEmpty) {
            errorMessage = fieldMsgs.join('\n');
          }
        }
      }

      if (data.containsKey('errors') && data['errors'] is List) {
        for (var item in (data['errors'] as List)) {
          if (item is Map) {
            errors.add(
              ApiErrorDetail(
                field: item['field']?.toString(),
                message: item['message']?.toString() ?? '',
              ),
            );
          }
        }
      }
    }

    final requestUri = err.requestOptions.uri.toString();
    final isChatbotRequest = requestUri.contains('chat-bot') ||
        requestUri.contains('/chat') ||
        requestUri.contains('/health') ||
        requestUri.contains('8000');

    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      if (isChatbotRequest) {
        errorMessage = 'Chatbot request timed out. The server may be waking up (Render free tier cold start). Please try again in a moment.';
      } else {
        errorMessage = 'Request timed out. The server may be waking up (Render free tier cold start). Please try again in a few moments.';
      }
    } else if (err.type == DioExceptionType.connectionError) {
      if (isChatbotRequest) {
        errorMessage = 'Unable to reach AI Chatbot at $requestUri. The service may be starting up on Render. Please check your internet connection and try again.';
      } else {
        errorMessage = 'Unable to reach backend at $requestUri. Please check your internet connection.';
      }
    }

    return ApiPlanException(
      message: errorMessage,
      statusCode: statusCode,
      errors: errors,
    );
  }
}
