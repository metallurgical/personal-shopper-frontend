import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/reset_password_usecase.dart';
import 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordUseCase _useCase;
  ResetPasswordCubit(this._useCase) : super(const ResetPasswordInitial());

  Future<void> reset({
    required String resetToken,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const ResetPasswordLoading());
    final result = await _useCase(
      resetToken: resetToken,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
    result.fold(
      (f) => emit(ResetPasswordFailure(f.message)),
      (_) => emit(const ResetPasswordSuccess()),
    );
  }
}
