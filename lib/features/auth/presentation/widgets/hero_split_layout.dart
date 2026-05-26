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
    return Stack(children: [
      // Hero fills the top portion; white fills the rest so the
      // scaffold background never bleeds through below the card.
      Column(children: [
        SizedBox(height: heroHeight, child: hero),
        const Expanded(child: ColoredBox(color: Colors.white)),
      ]),
      // Card is laid out (not just painted) starting 32px above the
      // hero/card seam, overlapping the hero for the scallop effect.
      Positioned(
        top: heroHeight - 32,
        left: 0,
        right: 0,
        bottom: 0,
        child: card,
      ),
      // Back button floats over the hero.
      if (onBack != null)
        Positioned(
          top: 60, left: 20,
          child: _BackButton(onTap: onBack!),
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
