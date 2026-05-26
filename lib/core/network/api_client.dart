import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/app_config.dart';
import '../error/exceptions.dart';
import 'token_storage.dart';

// ─────────────────────────────────────────────────────────────
// Interceptors
// ─────────────────────────────────────────────────────────────

/// Injects the Bearer token (read from [TokenStorage]) into every request.
class _AuthInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;

  _AuthInterceptor(this._tokenStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokenStorage.readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

/// Maps [DioException] → domain-level [NetworkException] / [ServerException].
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        handler.reject(DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: NetworkException(_friendlyMessage(err)),
        ));
        return;

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        final body       = err.response?.data;

        // Extract the human-readable message and optional field-level errors.
        final message     = _extractServerMessage(body) ?? _httpStatusMessage(statusCode);
        final fieldErrors = _extractFieldErrors(body);

        // 401 → clear stale token
        if (statusCode == 401) {
          // TokenStorage is injected at the ApiClient level; we access it
          // through a static reference set during construction (see ApiClient).
          _onUnauthorized?.call();
        }

        handler.reject(DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: ServerException(message, fieldErrors: fieldErrors),
        ));
        return;

      default:
        handler.next(err);
    }
  }

  static void Function()? _onUnauthorized;

  // ── helpers ───────────────────────────────────────────────

  static String _friendlyMessage(DioException err) {
    return switch (err.type) {
      DioExceptionType.connectionTimeout => 'Connection timed out. Please try again.',
      DioExceptionType.sendTimeout      => 'Request timed out. Please try again.',
      DioExceptionType.receiveTimeout   => 'Server took too long to respond.',
      DioExceptionType.connectionError  => 'No internet connection.',
      _                                 => 'Something went wrong.',
    };
  }

  /// Extracts the top-level `message` string from a Laravel error body.
  static String? _extractServerMessage(dynamic body) {
    if (body is Map<String, dynamic>) {
      // Laravel shape: {"message": "...", "errors": {...}}
      final msg = body['message'] as String?;
      return (msg != null && msg.isNotEmpty) ? msg : null;
    }
    return null;
  }

  /// Extracts per-field validation errors from a Laravel `errors` map.
  /// e.g. { "email": ["The email field is required."], "password": [...] }
  static Map<String, List<String>>? _extractFieldErrors(dynamic body) {
    if (body is! Map<String, dynamic>) return null;
    final raw = body['errors'];
    if (raw is! Map<String, dynamic>) return null;
    return raw.map(
      (key, value) => MapEntry(
        key,
        (value as List<dynamic>).map((e) => e.toString()).toList(),
      ),
    );
  }

  static String _httpStatusMessage(int code) => switch (code) {
    400 => 'Bad request.',
    401 => 'Session expired. Please log in again.',
    403 => 'You do not have permission.',
    404 => 'Resource not found.',
    422 => 'Validation failed.',
    429 => 'Too many requests. Please wait.',
    >= 500 => 'Server error. Please try again later.',
    _     => 'Unexpected error ($code).',
  };
}

/// Logs every request/response in debug mode (stripped in release builds).
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('→ ${options.method} ${options.uri}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('← ${response.statusCode} ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('✗ ${err.type} ${err.requestOptions.uri}');
    }
    handler.next(err);
  }
}

// ─────────────────────────────────────────────────────────────
// ApiClient
// ─────────────────────────────────────────────────────────────

class ApiClient {
  late final Dio dio;
  final TokenStorage _tokenStorage;

  ApiClient({
    required TokenStorage tokenStorage,
    String? baseUrl,
  }) : _tokenStorage = tokenStorage {
    // Wire the static 401 callback so the ErrorInterceptor can trigger it.
    _ErrorInterceptor._onUnauthorized = () => _tokenStorage.deleteToken();

    dio = Dio(BaseOptions(
      baseUrl: baseUrl ?? AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    dio.interceptors.addAll([
      _AuthInterceptor(tokenStorage),
      _ErrorInterceptor(),
      if (kDebugMode) _LoggingInterceptor(),
    ]);
  }

  /// Convenience: clear the stored auth token (e.g. on logout).
  Future<void> clearToken() => _tokenStorage.deleteToken();
}
