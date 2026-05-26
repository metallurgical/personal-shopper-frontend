import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/token_storage.dart';
import '../models/auth_request_models.dart';
import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({required String email, required String password});
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String phoneCountryCode,
    required String phoneNumber,
    required String password,
    required String passwordConfirmation,
  });
  Future<String> forgotPassword({required String email});
  Future<String> verifyOtp({required String email, required String code});
  Future<void> resendOtp({required String email});
  Future<void> resetPassword({
    required String resetToken,
    required String password,
    required String passwordConfirmation,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  const AuthRemoteDataSourceImpl(this._apiClient, this._tokenStorage);

  Dio get _dio => _apiClient.dio;

  @override
  Future<AuthResponseModel> login({required String email, required String password}) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.login,
        data: LoginRequest(email: email, password: password).toJson(),
      );
      final model = AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
      await _tokenStorage.writeToken(model.token);
      return model;
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  @override
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String phoneCountryCode,
    required String phoneNumber,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: RegisterRequest(
          name: name,
          email: email,
          phoneCountryCode: phoneCountryCode,
          phoneNumber: phoneNumber,
          password: password,
          passwordConfirmation: passwordConfirmation,
        ).toJson(),
      );
      final model = AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
      await _tokenStorage.writeToken(model.token);
      return model;
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  @override
  Future<String> forgotPassword({required String email}) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.forgotPassword,
        data: ForgotPasswordRequest(email: email).toJson(),
      );
      return (response.data as Map<String, dynamic>)['message'] as String? ??
          'Password reset link sent.';
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  @override
  Future<String> verifyOtp({required String email, required String code}) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.verifyOtp,
        data: VerifyOtpRequest(email: email, code: code).toJson(),
      );
      final data = (response.data as Map<String, dynamic>)['data'];
      return (data as Map<String, dynamic>)['reset_token'] as String;
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  @override
  Future<void> resetPassword({
    required String resetToken,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      await _dio.post(
        ApiEndpoints.resetPassword,
        data: ResetPasswordRequest(
          resetToken: resetToken,
          password: password,
          passwordConfirmation: passwordConfirmation,
        ).toJson(),
      );
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  @override
  Future<void> resendOtp({required String email}) async {
    try {
      await _dio.post(
        ApiEndpoints.resendOtp,
        data: ResendOtpRequest(email: email).toJson(),
      );
    } on DioException catch (e) {
      _rethrowDomainException(e);
    }
  }

  /// The ErrorInterceptor has already wrapped the DioException.error
  /// with a domain exception. Extract it so callers see it directly.
  Never _rethrowDomainException(DioException e) {
    if (e.error is ServerException) throw e.error as ServerException;
    if (e.error is NetworkException) throw e.error as NetworkException;
    throw const ServerException('Unexpected error');
  }
}
