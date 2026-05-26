import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/brand_mark.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/login/login_cubit.dart';
import '../cubits/login/login_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/social_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPw    = false;
  bool _remember  = true;
  bool _submitted = false;

  bool get _valid =>
      Validators.email(_emailCtrl.text) == null &&
      Validators.password(_passwordCtrl.text) == null;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    setState(() => _submitted = true);
    if (!_valid) return;
    context.read<LoginCubit>().login(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) context.go('/home');
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: HeroSplitLayout(
            heroHeight: 300,
            hero: const HeroIllustration(variant: HeroVariant.welcome),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(children: [
                  const BrandMark(size: 26),
                  const SizedBox(height: 18),
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.8,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sign in to manage your grocery orders.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.45),
                  ),
                  const SizedBox(height: 24),
                  AppTextField(
                    placeholder: 'Email address',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    leadingIcon: const Icon(Icons.mail_outline_rounded),
                    errorText: _submitted ? Validators.email(_emailCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    placeholder: 'Password',
                    controller: _passwordCtrl,
                    obscureText: !_showPw,
                    leadingIcon: const Icon(Icons.lock_outline_rounded),
                    errorText: _submitted ? Validators.password(_passwordCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                    trailingWidget: IconButton(
                      icon: Icon(
                        _showPw ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.body, size: 20,
                      ),
                      onPressed: () => setState(() => _showPw = !_showPw),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppCheckbox(
                        value: _remember,
                        onChanged: (v) => setState(() => _remember = v),
                        label: const Text('Remember me'),
                      ),
                      TextButton(
                        onPressed: () => context.push('/forgot-password'),
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (ctx, state) => AppButton(
                      label: "Let's start",
                      isLoading: state is LoginLoading,
                      onPressed: _valid ? () => _submit(ctx) : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Row(children: [
                    Expanded(child: Divider(color: Color(0xFFECE6F5))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.body,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0xFFECE6F5))),
                  ]),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SocialButton(provider: SocialProvider.google),
                      SizedBox(width: 12),
                      SocialButton(provider: SocialProvider.apple),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 13, color: AppColors.body),
                    ),
                    GestureDetector(
                      onTap: () => context.push('/register'),
                      child: Text(
                        'Sign up',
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
