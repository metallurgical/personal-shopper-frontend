import 'package:equatable/equatable.dart';

sealed class OtpState extends Equatable {
  const OtpState();
  @override
  List<Object?> get props => [];
}

class OtpInitial extends OtpState { const OtpInitial(); }
class OtpLoading extends OtpState { const OtpLoading(); }
class OtpSuccess extends OtpState {
  final String resetToken;
  const OtpSuccess(this.resetToken);
  @override
  List<Object?> get props => [resetToken];
}

class OtpFailure extends OtpState {
  final String message;
  const OtpFailure(this.message);
  @override
  List<Object?> get props => [message];
}

class OtpResendLoading extends OtpState { const OtpResendLoading(); }
class OtpResendSuccess extends OtpState { const OtpResendSuccess(); }

class OtpResendFailure extends OtpState {
  final String message;
  const OtpResendFailure(this.message);
  @override
  List<Object?> get props => [message];
}
