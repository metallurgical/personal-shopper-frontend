import 'user_model.dart';

class AuthResponseModel {
  final bool success;
  final String message;
  final String token;
  final UserModel user;

  const AuthResponseModel({
    required this.success,
    required this.message,
    required this.token,
    required this.user,
  });

  /// Parses the Laravel API envelope:
  /// {
  ///   "success": true,
  ///   "message": "Login successful.",
  ///   "data": { "token": "...", "user": { "id": 1, ... } },
  ///   "status_code": 200
  /// }
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return AuthResponseModel(
      success: json['success'] as bool? ?? true,
      message: json['message'] as String? ?? '',
      token: data['token'] as String,
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
    );
  }
}
