import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/palette_config.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/otp/otp_cubit.dart';
import '../cubits/otp/otp_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/otp_input_row.dart';

class OtpPage extends StatefulWidget {
  final String email;
  const OtpPage({super.key, required this.email});
  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  String _code = '';
  int _seconds = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) {
        setState(() => _seconds--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).extension<PaletteConfig>()!.accent;
    final full = _code.length == 6;

    return BlocListener<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpSuccess) context.go('/reset-password', extra: state.resetToken);
        if (state is OtpFailure) AppSnackBar.showError(context, state.message);
        if (state is OtpResendSuccess) {
          _startTimer();
          AppSnackBar.showSuccess(context, 'OTP resent! Check your email.');
        }
        if (state is OtpResendFailure) AppSnackBar.showError(context, state.message);
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: HeroSplitLayout(
            heroHeight: 260,
            hero: const HeroIllustration(variant: HeroVariant.checkEmail),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(children: [
                  const Text(
                    'Check your email',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.8,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14, color: AppColors.body, height: 1.5),
                      children: [
                        const TextSpan(text: 'Enter the 6-digit code we sent to\n'),
                        TextSpan(
                          text: widget.email,
                          style: TextStyle(color: accent, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  OtpInputRow(
                    onChanged: (v) => setState(() => _code = v),
                    onCompleted: (v) => setState(() => _code = v),
                  ),
                  const SizedBox(height: 18),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text(
                      "Didn't receive it? ",
                      style: TextStyle(fontSize: 13, color: AppColors.body),
                    ),
                    BlocBuilder<OtpCubit, OtpState>(
                      builder: (ctx, state) {
                        final isResending = state is OtpResendLoading;
                        final canResend = _seconds == 0 && !isResending;
                        if (isResending) {
                          return SizedBox(
                            width: 14, height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(accent),
                            ),
                          );
                        }
                        return GestureDetector(
                          onTap: canResend
                              ? () => ctx.read<OtpCubit>().resend(email: widget.email)
                              : null,
                          child: Text(
                            _seconds > 0
                                ? 'Resend in 00:${_seconds.toString().padLeft(2, '0')}s'
                                : 'Send again',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: canResend ? accent : const Color(0xFFA8A0BB),
                            ),
                          ),
                        );
                      },
                    ),
                  ]),
                  const SizedBox(height: 24),
                  BlocBuilder<OtpCubit, OtpState>(
                    builder: (ctx, state) => AppButton(
                      label: 'Verify code',
                      isLoading: state is OtpLoading,
                      onPressed: full
                          ? () => ctx.read<OtpCubit>().verify(email: widget.email, code: _code)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
