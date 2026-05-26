import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/reset_password/reset_password_cubit.dart';
import '../cubits/reset_password/reset_password_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/password_strength_bar.dart';

class ResetPasswordPage extends StatefulWidget {
  final String resetToken;
  const ResetPasswordPage({super.key, required this.resetToken});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl  = TextEditingController();
  bool _showPw        = false;
  bool _showConfirmPw = false;
  bool _confirmTouched = false;
  bool _submitted     = false;

  bool get _passwordsMatch =>
      _passwordCtrl.text.isNotEmpty &&
      _confirmCtrl.text == _passwordCtrl.text;

  bool get _valid =>
      Validators.password(_passwordCtrl.text, minLength: 8) == null && _passwordsMatch;

  @override
  void initState() {
    super.initState();
    _passwordCtrl.addListener(_rebuild);
    _confirmCtrl.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    _passwordCtrl.removeListener(_rebuild);
    _confirmCtrl.removeListener(_rebuild);
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    setState(() => _submitted = true);
    if (!_valid) return;
    context.read<ResetPasswordCubit>().reset(
      resetToken: widget.resetToken,
      password: _passwordCtrl.text,
      passwordConfirmation: _confirmCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state is ResetPasswordSuccess) {
          AppSnackBar.showSuccess(context, 'Password reset! Please log in.');
          context.go('/login');
        }
        if (state is ResetPasswordFailure) {
          AppSnackBar.showError(context, state.message);
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: HeroSplitLayout(
            heroHeight: 240,
            hero: const HeroIllustration(variant: HeroVariant.forgot),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Set new password',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.6,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Your new password must be at least 8 characters.',
                      style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.45),
                    ),
                    const SizedBox(height: 22),
                    AppTextField(
                      placeholder: 'New password',
                      controller: _passwordCtrl,
                      obscureText: !_showPw,
                      autoFocus: true,
                      leadingIcon: const Icon(Icons.lock_outline_rounded),
                      errorText: _submitted ? Validators.password(_passwordCtrl.text, minLength: 8) : null,
                      onChanged: (_) => setState(() {}),
                      trailingWidget: IconButton(
                        icon: Icon(
                          _showPw ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: AppColors.body, size: 20,
                        ),
                        onPressed: () => setState(() => _showPw = !_showPw),
                      ),
                    ),
                    const SizedBox(height: 10),
                    PasswordStrengthBar(password: _passwordCtrl.text),
                    const SizedBox(height: 12),
                    AppTextField(
                      placeholder: 'Confirm new password',
                      controller: _confirmCtrl,
                      obscureText: !_showConfirmPw,
                      leadingIcon: const Icon(Icons.lock_outline_rounded),
                      errorText: (_submitted || _confirmTouched) &&
                          _confirmCtrl.text.isNotEmpty &&
                          !_passwordsMatch
                          ? 'Passwords do not match'
                          : null,
                      onChanged: (_) => setState(() => _confirmTouched = true),
                      trailingWidget: IconButton(
                        icon: Icon(
                          _showConfirmPw
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.body, size: 20,
                        ),
                        onPressed: () => setState(() => _showConfirmPw = !_showConfirmPw),
                      ),
                    ),
                    const SizedBox(height: 26),
                    BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                      builder: (ctx, state) => AppButton(
                        label: 'Reset password',
                        isLoading: state is ResetPasswordLoading,
                        onPressed: _valid ? () => _submit(ctx) : null,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Text(
                        'Remembered it? ',
                        style: TextStyle(fontSize: 13, color: AppColors.body),
                      ),
                      GestureDetector(
                        onTap: () => context.go('/login'),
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
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
