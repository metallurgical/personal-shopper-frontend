import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/forgot_password/forgot_password_cubit.dart';
import '../cubits/forgot_password/forgot_password_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailCtrl = TextEditingController();
  bool _submitted = false;

  bool get _valid => Validators.email(_emailCtrl.text) == null;

  @override
  void dispose() { _emailCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordSuccess) {
          context.push('/verify-otp', extra: state.email);
        }
        if (state is ForgotPasswordFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: HeroSplitLayout(
            heroHeight: 260,
            hero: const HeroIllustration(variant: HeroVariant.forgot),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(children: [
                  const Text(
                    'Forgot password?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.8,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Enter the email linked to your account and we'll send a reset code.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.5),
                  ),
                  const SizedBox(height: 26),
                  AppTextField(
                    placeholder: 'Email address',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    leadingIcon: const Icon(Icons.mail_outline_rounded),
                    autoFocus: true,
                    errorText: _submitted ? Validators.email(_emailCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 22),
                  BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                    builder: (ctx, state) => AppButton(
                      label: 'Send reset code',
                      isLoading: state is ForgotPasswordLoading,
                      onPressed: _valid
                          ? () {
                              setState(() => _submitted = true);
                              ctx.read<ForgotPasswordCubit>().sendResetCode(_emailCtrl.text.trim());
                            }
                          : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text(
                      'Remembered it? ',
                      style: TextStyle(fontSize: 13, color: AppColors.body),
                    ),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Text(
                        'Back to login',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ]),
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
