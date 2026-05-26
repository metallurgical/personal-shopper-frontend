import 'package:flutter/material.dart';
import '../../../../core/config/palette_config.dart';

enum HeroVariant { welcome, register, forgot, checkEmail, success, intro1, intro2, intro3 }

class HeroIllustration extends StatelessWidget {
  final HeroVariant variant;
  const HeroIllustration({super.key, required this.variant});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).extension<PaletteConfig>()!;
    return SizedBox.expand(child: Stack(fit: StackFit.expand, children: [
      // Gradient backdrop
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [p.light, p.accentDeep, p.accent],
          ),
        ),
      ),
      // Soft blob top-left
      Positioned(
        left: -30, top: -20,
        child: Container(
          width: 140, height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: p.pale.withOpacity(0.55),
          ),
        ),
      ),
      // Soft blob top-right
      Positioned(
        right: -20, top: 20,
        child: Container(
          width: 110, height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: p.light.withOpacity(0.5),
          ),
        ),
      ),
      // Central element
      Center(child: _buildCentral(p)),
    ]));
  }

  Widget _buildCentral(PaletteConfig p) {
    switch (variant) {
      case HeroVariant.welcome:
        return _BagDecor(p: p);
      case HeroVariant.register:
        return _IconDecor(p: p, icon: Icons.person_add_outlined);
      case HeroVariant.forgot:
      case HeroVariant.checkEmail:
        return _IconDecor(p: p, icon: Icons.mail_outline_rounded, square: true);
      case HeroVariant.success:
        return _IconDecor(p: p, icon: Icons.check_circle_outline_rounded, size: 100);
      case HeroVariant.intro1:
        return _IconDecor(p: p, icon: Icons.storefront_outlined, square: true);
      case HeroVariant.intro2:
        return _IconDecor(p: p, icon: Icons.tune_rounded, square: true);
      case HeroVariant.intro3:
        return _IconDecor(p: p, icon: Icons.local_shipping_outlined, square: true);
    }
  }
}

class _IconDecor extends StatelessWidget {
  final PaletteConfig p;
  final IconData icon;
  final bool square;
  final double size;

  const _IconDecor({required this.p, required this.icon, this.square = false, this.size = 90});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: square ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: square ? BorderRadius.circular(24) : null,
        boxShadow: [
          BoxShadow(
            color: p.accentDeep.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(icon, size: size * 0.5, color: p.accent),
    );
  }
}

class _BagDecor extends StatelessWidget {
  final PaletteConfig p;
  const _BagDecor({required this.p});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Row(mainAxisSize: MainAxisSize.min, children: [
        _Handle(), const SizedBox(width: 18), _Handle(),
      ]),
      Container(
        width: 130, height: 140,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: p.accentDeep.withOpacity(0.25),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Icon(Icons.shopping_bag_outlined, size: 52, color: p.accent),
      ),
    ]);
  }
}

class _Handle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36, height: 44,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFDE3C1), width: 8),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );
  }
}
