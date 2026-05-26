import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/register/register_cubit.dart';
import '../cubits/register/register_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/password_strength_bar.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _phoneCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl  = TextEditingController();
  bool _showPw        = false;
  bool _showConfirmPw = false;
  bool _confirmTouched = false;
  bool _agreed     = false;
  bool _submitted  = false;
  bool _isLoading  = false;

  bool get _passwordsMatch =>
      _passwordCtrl.text.isNotEmpty &&
      _confirmCtrl.text == _passwordCtrl.text;

  bool get _valid =>
      Validators.name(_nameCtrl.text) == null &&
      Validators.email(_emailCtrl.text) == null &&
      Validators.phone(_phoneCtrl.text) == null &&
      Validators.password(_passwordCtrl.text) == null &&
      _passwordsMatch &&
      _agreed;

  void _rebuild() => setState(() {});

  @override
  void initState() {
    super.initState();
    for (final c in [_nameCtrl, _emailCtrl, _phoneCtrl, _passwordCtrl, _confirmCtrl]) {
      c.addListener(_rebuild);
    }
  }

  @override
  void dispose() {
    for (final c in [_nameCtrl, _emailCtrl, _phoneCtrl, _passwordCtrl, _confirmCtrl]) {
      c.removeListener(_rebuild);
      c.dispose();
    }
    super.dispose();
  }

  void _submit(BuildContext context) {
    setState(() => _submitted = true);
    if (!_valid) return;
    context.read<RegisterCubit>().register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phoneCountryCode: '60',
      phoneNumber: Validators.normalisePhone(_phoneCtrl.text),
      password: _passwordCtrl.text,
      passwordConfirmation: _confirmCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterLoading) setState(() => _isLoading = true);
        if (state is RegisterSuccess) {
          setState(() => _isLoading = false);
          context.go('/auth-success');
        }
        if (state is RegisterFailure) {
          setState(() => _isLoading = false);
          AppSnackBar.showError(context, state.message);
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: HeroSplitLayout(
            heroHeight: 220,
            hero: const HeroIllustration(variant: HeroVariant.register),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Get a personal shopper that knows your taste in 60 seconds.',
                    style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.45),
                  ),
                  const SizedBox(height: 22),
                  AppTextField(
                    placeholder: 'Full name',
                    controller: _nameCtrl,
                    leadingIcon: const Icon(Icons.person_outline_rounded),
                    errorText: _submitted ? Validators.name(_nameCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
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
                    placeholder: 'Phone number',
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    leadingIcon: const Icon(Icons.phone_outlined),
                    prefixWidget: const Text(
                      '+60',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                        letterSpacing: 0.2,
                      ),
                    ),
                    errorText: _submitted ? Validators.phone(_phoneCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    placeholder: 'Create password',
                    controller: _passwordCtrl,
                    obscureText: !_showPw,
                    leadingIcon: const Icon(Icons.lock_outline_rounded),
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
                    placeholder: 'Confirm password',
                    controller: _confirmCtrl,
                    obscureText: !_showConfirmPw,
                    leadingIcon: const Icon(Icons.lock_outline_rounded),
                    // Show mismatch error live once the user has started
                    // typing in the confirm field, or on form submit.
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
                  const SizedBox(height: 16),
                  // ── Shopper call-to-action (highlighted) ──
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: accent.withOpacity(0.22), width: 1.2),
                    ),
                    child: Row(children: [
                      Icon(Icons.work_outline_rounded, size: 20, color: accent),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(fontSize: 13, color: AppColors.ink, height: 1.45),
                            children: [
                              TextSpan(
                                text: 'Want to become a shopper? ',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              TextSpan(
                                text: 'Register first, then apply inside the app.',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  AppCheckbox(
                    value: _agreed,
                    onChanged: (v) => setState(() => _agreed = v),
                    label: RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 13, color: AppColors.inkSoft),
                        children: [
                          const TextSpan(text: 'I agree to '),
                          TextSpan(
                            text: 'Terms',
                            style: TextStyle(color: accent, fontWeight: FontWeight.w600),
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: accent, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppButton(
                    label: 'Create account',
                    isLoading: _isLoading,
                    onPressed: _valid ? () => _submit(context) : null,
                  ),
                  const SizedBox(height: 18),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(fontSize: 13, color: AppColors.body),
                    ),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Text(
                        'Log in',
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
