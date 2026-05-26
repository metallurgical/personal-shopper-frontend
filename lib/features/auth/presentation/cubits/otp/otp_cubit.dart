import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/verify_otp_usecase.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final VerifyOtpUseCase _useCase;
  OtpCubit(this._useCase) : super(const OtpInitial());

  Future<void> verify({required String email, required String code}) async {
    emit(const OtpLoading());
    final result = await _useCase(email: email, code: code);
    result.fold(
      (f) => emit(OtpFailure(f.message)),
      (_) => emit(const OtpSuccess()),
    );
  }
}
