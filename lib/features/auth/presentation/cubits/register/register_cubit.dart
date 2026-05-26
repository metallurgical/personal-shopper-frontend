import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/register_usecase.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase _useCase;
  RegisterCubit(this._useCase) : super(const RegisterInitial());

  Future<void> register({
    required String name,
    required String email,
    required String phoneCountryCode,
    required String phoneNumber,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const RegisterLoading());
    final result = await _useCase(
      RegisterParams(
        name: name,
        email: email,
        phoneCountryCode: phoneCountryCode,
        phoneNumber: phoneNumber,
        password: password,
        passwordConfirmation: passwordConfirmation,
      ),
    );
    result.fold(
      (f) => emit(RegisterFailure(f.message)),
      (u) => emit(RegisterSuccess(u)),
    );
  }
}
