import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/resend_otp_usecase.dart';
import '../../../domain/usecases/verify_otp_usecase.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final VerifyOtpUseCase _verifyUseCase;
  final ResendOtpUseCase _resendUseCase;

  OtpCubit(this._verifyUseCase, this._resendUseCase) : super(const OtpInitial());

  Future<void> verify({required String email, required String code}) async {
    emit(const OtpLoading());
    final result = await _verifyUseCase(email: email, code: code);
    result.fold(
      (f) => emit(OtpFailure(f.message)),
      (resetToken) => emit(OtpSuccess(resetToken)),
    );
  }

  Future<void> resend({required String email}) async {
    emit(const OtpResendLoading());
    final result = await _resendUseCase(email: email);
    result.fold(
      (f) => emit(OtpResendFailure(f.message)),
      (_) => emit(const OtpResendSuccess()),
    );
  }
}
