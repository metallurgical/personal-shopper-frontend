import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/config/palette_config.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/brand_mark.dart';
import '../../../../core/widgets/screen_card.dart';
import '../widgets/hero_illustration.dart';

const _slides = [
  (
    variant: HeroVariant.intro1,
    title: 'Find your trusted personal shopper',
    body: 'Connect with verified shoppers in your area who handle grocery runs so you don\'t have to.',
  ),
  (
    variant: HeroVariant.intro2,
    title: 'Your list, handled your way',
    body: 'Add items, attach photos, and chat directly with your shopper for a personalised experience.',
  ),
  (
    variant: HeroVariant.intro3,
    title: 'Delivered fresh to your door',
    body: 'Pay securely in-app. Your money is held safely until your groceries arrive.',
  ),
];

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});
  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  int _step = 0;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('intro_seen', true);
    if (mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_step];
    final isLast = _step == _slides.length - 1;
    final palette = Theme.of(context).extension<PaletteConfig>()!;

    return Scaffold(
      body: Stack(children: [
        Column(children: [
          Expanded(
            flex: 6,
            child: HeroIllustration(variant: slide.variant),
          ),
          Expanded(
            flex: 5,
            child: Transform.translate(
              offset: const Offset(0, -32),
              child: ScreenCard(
                child: Column(children: [
                  const BrandMark(size: 20),
                  const SizedBox(height: 14),
                  Text(
                    slide.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                      color: AppColors.ink,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    slide.body,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: AppColors.body,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slides.length, (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6,
                      width: i == _step ? 22 : 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: i == _step ? palette.accent : const Color(0xFFE2DBEF),
                      ),
                    )),
                  ),
                  const Spacer(),
                  AppButton(
                    label: isLast ? 'Get started' : 'Next',
                    onPressed: isLast ? _finish : () => setState(() => _step++),
                  ),
                ]),
              ),
            ),
          ),
        ]),
        // Skip button
        Positioned(
          top: 50, right: 20,
          child: SafeArea(
            child: GestureDetector(
              onTap: _finish,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(color: Color(0x1F000000), blurRadius: 14, offset: Offset(0, 4)),
                  ],
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
