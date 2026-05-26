class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
}

class ServerException implements Exception {
  final String message;

  /// Per-field validation errors from the Laravel `errors` response key.
  /// e.g. {"email": ["The email field is required."], "password": [...]}
  /// May be null when the error is not a validation failure.
  final Map<String, List<String>>? fieldErrors;

  const ServerException(this.message, {this.fieldErrors});

  /// Convenience: first message for a specific field, or null.
  String? fieldError(String field) => fieldErrors?[field]?.firstOrNull;
}
