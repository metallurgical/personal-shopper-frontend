import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/screen_card.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';

class AuthSuccessPage extends StatelessWidget {
  const AuthSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: HeroSplitLayout(
          heroHeight: 320,
          hero: const HeroIllustration(variant: HeroVariant.success),
          card: ScreenCard(
            child: Column(children: [
              const Text(
                "You're all set!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Welcome to Personal Shopper. Let's find you a trusted shopper.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, color: AppColors.body, height: 1.55),
              ),
              const SizedBox(height: 28),
              // Decorative starter tiles
              Row(children: [
                for (final colors in [
                  [const Color(0xFFFDE3C1), const Color(0xFFF6A878)],
                  [const Color(0xFFDBE5FF), const Color(0xFF8AA6F7)],
                  [const Color(0xFFFFD9E6), const Color(0xFFF47BA6)],
                ])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: AspectRatio(
                        aspectRatio: 3 / 4,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: colors,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 16,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
              const SizedBox(height: 28),
              AppButton(
                label: 'Start exploring',
                onPressed: () => context.go('/home'),
              ),
              const SizedBox(height: 14),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text(
                  'Back to login',
                  style: TextStyle(fontSize: 13, color: AppColors.body),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
