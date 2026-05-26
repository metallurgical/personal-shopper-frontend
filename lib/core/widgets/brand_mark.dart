import 'package:flutter/material.dart';
import '../config/palette_config.dart';

class BrandMark extends StatelessWidget {
  final double size;
  final String? overrideName;

  const BrandMark({super.key, this.size = 28, this.overrideName});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    final color = palette.accent;
    final name = overrideName ?? 'Personal Shopper';

    return Row(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: size * 1.05,
        height: size * 1.05,
        child: CustomPaint(painter: _LogoPainter(color: color)),
      ),
      const SizedBox(width: 8),
      Text(
        name,
        style: TextStyle(
          fontSize: size * 0.95,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: -0.6,
        ),
      ),
    ]);
  }
}

class _LogoPainter extends CustomPainter {
  final Color color;
  const _LogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rr = RRect.fromLTRBR(0, 0, size.width, size.height, Radius.circular(size.width * 0.28));

    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color, color.withOpacity(0.55)],
      ).createShader(rect);
    canvas.drawRRect(rr, bgPaint);

    final circlePaint = Paint();
    // Left circle
    circlePaint.color = Colors.white;
    canvas.drawCircle(
      Offset(size.width * 0.375, size.height * 0.5),
      size.width * 0.28,
      circlePaint,
    );
    // Right circle (semi-transparent)
    circlePaint.color = Colors.white.withOpacity(0.55);
    canvas.drawCircle(
      Offset(size.width * 0.656, size.height * 0.5),
      size.width * 0.28,
      circlePaint,
    );
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.color != color;
}
