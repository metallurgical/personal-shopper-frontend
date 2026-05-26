import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/config/app_config.dart';
import 'core/di/injection_container.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubits/forgot_password/forgot_password_cubit.dart';
import 'features/auth/presentation/cubits/login/login_cubit.dart';
import 'features/auth/presentation/cubits/otp/otp_cubit.dart';
import 'features/auth/presentation/cubits/register/register_cubit.dart';
import 'features/auth/presentation/cubits/reset_password/reset_password_cubit.dart';
import 'features/auth/presentation/pages/auth_success_page.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';
import 'features/auth/presentation/pages/intro_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/otp_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/auth/presentation/pages/reset_password_page.dart';
import 'features/home/home_placeholder_page.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        final prefs = await SharedPreferences.getInstance();
        return (prefs.getBool('intro_seen') ?? false) ? '/login' : '/intro';
      },
    ),
    GoRoute(
      path: '/intro',
      builder: (_, __) => const IntroPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (_, __) => BlocProvider(
        create: (_) => sl<LoginCubit>(),
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: '/register',
      builder: (_, __) => BlocProvider(
        create: (_) => sl<RegisterCubit>(),
        child: const RegisterPage(),
      ),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (_, __) => BlocProvider(
        create: (_) => sl<ForgotPasswordCubit>(),
        child: const ForgotPasswordPage(),
      ),
    ),
    GoRoute(
      path: '/verify-otp',
      builder: (_, state) {
        final email = state.extra as String? ?? '';
        return BlocProvider(
          create: (_) => sl<OtpCubit>(),
          child: OtpPage(email: email),
        );
      },
    ),
    GoRoute(
      path: '/reset-password',
      builder: (_, state) {
        final resetToken = state.extra as String? ?? '';
        return BlocProvider(
          create: (_) => sl<ResetPasswordCubit>(),
          child: ResetPasswordPage(resetToken: resetToken),
        );
      },
    ),
    GoRoute(
      path: '/auth-success',
      builder: (_, __) => const AuthSuccessPage(),
    ),
    GoRoute(
      path: '/home',
      builder: (_, __) => const HomePlaceholderPage(),
    ),
  ],
  errorBuilder: (_, state) => Scaffold(
    body: Center(child: Text('Page not found: ${state.error}')),
  ),
);

class PersonalShopperApp extends StatelessWidget {
  const PersonalShopperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig.defaults.appName,
      theme: AppTheme.fromConfig(AppConfig.defaults),
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
