import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/forgot_password_usecase.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordUseCase _useCase;
  ForgotPasswordCubit(this._useCase) : super(const ForgotPasswordInitial());

  Future<void> sendResetCode(String email) async {
    emit(const ForgotPasswordLoading());
    final result = await _useCase(email);
    result.fold(
      (f) => emit(ForgotPasswordFailure(f.message)),
      (_) => emit(ForgotPasswordSuccess(email)),
    );
  }
}
