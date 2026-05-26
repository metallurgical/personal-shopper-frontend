import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({required String email, required String password});
  Future<AuthResponseModel> register({required String name, required String email, required String password});
  Future<String> forgotPassword({required String email});
  Future<bool> verifyOtp({required String email, required String code});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // TODO: inject Dio here once Laravel API is ready
  const AuthRemoteDataSourceImpl();

  @override
  Future<AuthResponseModel> login({required String email, required String password}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override
  Future<AuthResponseModel> register({required String name, required String email, required String password}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override
  Future<String> forgotPassword({required String email}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override
  Future<bool> verifyOtp({required String email, required String code}) =>
      throw UnimplementedError('Laravel API not yet integrated');
}
