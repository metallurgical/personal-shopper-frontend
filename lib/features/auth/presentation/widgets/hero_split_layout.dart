import 'package:flutter/material.dart';

class HeroSplitLayout extends StatelessWidget {
  final double heroHeight;
  final Widget hero;
  final Widget card;
  final VoidCallback? onBack;

  const HeroSplitLayout({
    super.key,
    required this.heroHeight,
    required this.hero,
    required this.card,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: heroHeight,
        child: Stack(fit: StackFit.expand, children: [
          hero,
          if (onBack != null)
            Positioned(
              top: 60, left: 20,
              child: _BackButton(onTap: onBack!),
            ),
        ]),
      ),
      Expanded(
        child: Transform.translate(
          offset: const Offset(0, -32),
          child: card,
        ),
      ),
    ]);
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Color(0x1F000000), blurRadius: 14, offset: Offset(0, 4)),
          ],
        ),
        child: const Icon(Icons.chevron_left_rounded, color: Color(0xFF1A1430), size: 24),
      ),
    );
  }
}
