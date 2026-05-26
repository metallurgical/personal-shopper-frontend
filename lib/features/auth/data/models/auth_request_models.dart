/// Lightweight DTOs that map directly to the JSON body
/// the Laravel API expects for each auth endpoint.
class LoginRequest {
  final String email;
  final String password;

  const LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}

class RegisterRequest {
  final String name;
  final String email;
  final String phoneCountryCode;
  final String phoneNumber;
  final String password;
  final String passwordConfirmation;

  const RegisterRequest({
    required this.name,
    required this.email,
    required this.phoneCountryCode,
    required this.phoneNumber,
    required this.password,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone_country_code': phoneCountryCode,
        'phone_number': phoneNumber,
        'password': password,
        'password_confirmation': passwordConfirmation,
      };
}

class ForgotPasswordRequest {
  final String email;

  const ForgotPasswordRequest({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}

class ResetPasswordRequest {
  final String resetToken;
  final String password;
  final String passwordConfirmation;

  const ResetPasswordRequest({
    required this.resetToken,
    required this.password,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toJson() => {
        'reset_token': resetToken,
        'password': password,
        'password_confirmation': passwordConfirmation,
      };
}

class ResendOtpRequest {
  final String email;

  const ResendOtpRequest({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}

class VerifyOtpRequest {
  final String email;
  final String code;

  const VerifyOtpRequest({required this.email, required this.code});

  Map<String, dynamic> toJson() => {
        'email': email,
        'otp': code,
      };
}
