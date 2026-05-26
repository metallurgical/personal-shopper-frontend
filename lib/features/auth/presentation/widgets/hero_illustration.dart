import 'dart:math' show sin, cos, pi;

import 'package:flutter/material.dart';

import '../../../../core/config/palette_config.dart';

enum HeroVariant { welcome, register, forgot, checkEmail, success, intro1, intro2, intro3 }

// ─── Public widget ────────────────────────────────────────────────────────────

class HeroIllustration extends StatelessWidget {
  final HeroVariant variant;
  const HeroIllustration({super.key, required this.variant});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).extension<PaletteConfig>()!;
    // These variants get their own animated hero widgets.
    if (variant == HeroVariant.welcome)    return _WelcomeHero(p: p);
    if (variant == HeroVariant.register)   return _RegisterHero(p: p);
    if (variant == HeroVariant.forgot)     return _ForgotHero(p: p);
    if (variant == HeroVariant.checkEmail) return _OtpHero(p: p);
    if (variant == HeroVariant.success)    return _SuccessHero(p: p);
    return SizedBox.expand(
      child: Stack(fit: StackFit.expand, children: [
        _GradientBg(p: p),
        Positioned(left: -30, top: -20, child: _Blob(size: 140, color: p.pale.withOpacity(0.55))),
        Positioned(right: -20, top: 20,  child: _Blob(size: 110, color: p.light.withOpacity(0.5))),
        Center(child: _buildCentral(p)),
      ]),
    );
  }

  Widget _buildCentral(PaletteConfig p) {
    switch (variant) {
      case HeroVariant.welcome:     return const SizedBox.shrink();
      case HeroVariant.register:    return _IconDecor(p: p, icon: Icons.person_add_outlined);
      case HeroVariant.forgot:
      case HeroVariant.checkEmail:  return _IconDecor(p: p, icon: Icons.mail_outline_rounded, square: true);
      case HeroVariant.success:     return _IconDecor(p: p, icon: Icons.check_circle_outline_rounded, size: 100);
      case HeroVariant.intro1:      return _IconDecor(p: p, icon: Icons.storefront_outlined, square: true);
      case HeroVariant.intro2:      return _IconDecor(p: p, icon: Icons.tune_rounded, square: true);
      case HeroVariant.intro3:      return _IconDecor(p: p, icon: Icons.local_shipping_outlined, square: true);
    }
  }
}

// ─── Animated welcome hero ────────────────────────────────────────────────────

class _WelcomeHero extends StatefulWidget {
  final PaletteConfig p;
  const _WelcomeHero({required this.p});
  @override
  State<_WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<_WelcomeHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = _ctrl.value * 2 * pi;
        return SizedBox.expand(
          child: ClipRect(
            child: Stack(children: [
              // Gradient background
              Positioned.fill(child: _GradientBg(p: p)),

              // Soft blobs
              Positioned(left: -30, top: -20, child: _Blob(size: 140, color: p.pale.withOpacity(0.55))),
              Positioned(right: -20, top: 20,  child: _Blob(size: 110, color: p.light.withOpacity(0.5))),

              // ╋  top-left — small, floats up/down
              Positioned(
                top: 40 + 6 * sin(t),
                left: 28,
                child: _Plus(size: 18, color: Colors.white.withOpacity(0.72)),
              ),

              // ╋  top-right — larger, phase-shifted
              Positioned(
                top: 28 + 5 * sin(t + pi / 3),
                right: 24,
                child: _Plus(size: 28, color: Colors.white.withOpacity(0.90)),
              ),

              // ○  circle ring — left mid
              Positioned(
                left: 22,
                bottom: 72 + 5 * sin(t + pi),
                child: _Ring(size: 24, color: Colors.white.withOpacity(0.50)),
              ),

              // ▪  orange square — right, tilted CW
              Positioned(
                right: 28,
                top: 110 + 5 * sin(t + pi * 0.6),
                child: Transform.rotate(
                  angle: pi / 5,
                  child: const _ColorTile(color: Color(0xFFF59B6C), size: 16),
                ),
              ),

              // ▪  teal square — bottom-left, tilted CCW
              Positioned(
                left: 36,
                bottom: 50 + 4 * sin(t + pi * 1.2),
                child: Transform.rotate(
                  angle: -pi / 7,
                  child: const _ColorTile(color: Color(0xFF5BC8CC), size: 13),
                ),
              ),

              // Shopping bag — centred with a gentle vertical float
              Center(
                child: Transform.translate(
                  offset: Offset(0, 4 * sin(t + pi * 0.5)),
                  child: _BagDecor(p: p),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

// ─── Animated register hero ───────────────────────────────────────────────────

class _RegisterHero extends StatefulWidget {
  final PaletteConfig p;
  const _RegisterHero({required this.p});
  @override
  State<_RegisterHero> createState() => _RegisterHeroState();
}

class _RegisterHeroState extends State<_RegisterHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))
      ..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = _ctrl.value * 2 * pi;
        return SizedBox.expand(
          child: ClipRect(
            child: Stack(children: [
              // Pastel gradient — lighter than login, top-to-bottom
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [p.pale.withOpacity(0.70), p.light, p.accent],
                    ),
                  ),
                ),
              ),

              // Soft blob top-left (larger, airy)
              Positioned(
                left: -40, top: -30,
                child: _Blob(size: 160, color: Colors.white.withOpacity(0.30)),
              ),
              // Soft blob top-right
              Positioned(
                right: -20, top: 10,
                child: _Blob(size: 120, color: p.light.withOpacity(0.45)),
              ),

              // Tilted card — left, floats slowly
              Positioned(
                left: -12,
                top: 18 + 4 * sin(t + pi * 0.8),
                child: Transform.rotate(
                  angle: -pi / 10,
                  child: Container(
                    width: 78, height: 110,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [p.pale, p.light],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: p.accentDeep.withOpacity(0.18),
                          blurRadius: 16, offset: const Offset(4, 8),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Tilted card — right, different phase
              Positioned(
                right: -8,
                top: 12 + 4 * sin(t + pi * 1.4),
                child: Transform.rotate(
                  angle: pi / 11,
                  child: Container(
                    width: 68, height: 96,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [p.light.withOpacity(0.85), p.accent.withOpacity(0.70)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: p.accentDeep.withOpacity(0.18),
                          blurRadius: 16, offset: const Offset(-4, 8),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ╋  top-right — floats
              Positioned(
                top: 26 + 5 * sin(t + pi / 4),
                right: 26,
                child: _Plus(size: 22, color: Colors.white.withOpacity(0.80)),
              ),

              // ╋  bottom-left — smaller
              Positioned(
                bottom: 52 + 4 * sin(t + pi * 1.1),
                left: 26,
                child: _Plus(size: 16, color: Colors.white.withOpacity(0.60)),
              ),

              // ○  ring — left mid
              Positioned(
                left: 18,
                top: 100 + 4 * sin(t + pi * 0.5),
                child: _Ring(size: 20, color: Colors.white.withOpacity(0.45)),
              ),

              // Avatar sphere — centred, gentle float
              Center(
                child: Transform.translate(
                  offset: Offset(0, 4 * sin(t + pi * 0.35)),
                  child: _AvatarDecor(p: p),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

// ─── Avatar illustration (register page) ─────────────────────────────────────

class _AvatarDecor extends StatelessWidget {
  final PaletteConfig p;
  const _AvatarDecor({required this.p});

  @override
  Widget build(BuildContext context) {
    const diameter = 130.0;
    return SizedBox(
      width: diameter, height: diameter,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Sphere — radial gradient fakes a 3-D light source
          Container(
            width: diameter, height: diameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.40, -0.40),
                radius: 0.85,
                colors: [
                  Colors.white.withOpacity(0.90),
                  p.light,
                  p.accent,
                ],
                stops: const [0.0, 0.50, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: p.accentDeep.withOpacity(0.32),
                  blurRadius: 32,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              size: 68,
              color: Colors.white,
            ),
          ),

          // Orange ╋ badge — bottom-right of the sphere
          Positioned(
            right: -2, bottom: 6,
            child: Container(
              width: 34, height: 34,
              decoration: const BoxDecoration(
                color: Color(0xFFF59B6C),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x66F59B6C),
                    blurRadius: 10, offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Animated forgot-password hero ───────────────────────────────────────────

class _ForgotHero extends StatefulWidget {
  final PaletteConfig p;
  const _ForgotHero({required this.p});
  @override
  State<_ForgotHero> createState() => _ForgotHeroState();
}

class _ForgotHeroState extends State<_ForgotHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = _ctrl.value * 2 * pi;
        return SizedBox.expand(
          child: ClipRect(
            child: Stack(children: [
              Positioned.fill(child: _GradientBg(p: p)),
              Positioned(left: -30, top: -20, child: _Blob(size: 140, color: p.pale.withOpacity(0.45))),
              Positioned(right: -20, top: 10,  child: _Blob(size: 100, color: p.light.withOpacity(0.40))),

              // ╋ top-left
              Positioned(
                top: 32 + 5 * sin(t),
                left: 26,
                child: _Plus(size: 18, color: Colors.white.withOpacity(0.70)),
              ),
              // ╋ top-right
              Positioned(
                top: 26 + 5 * sin(t + pi / 3),
                right: 22,
                child: _Plus(size: 22, color: Colors.white.withOpacity(0.85)),
              ),

              // Small diamonds — bottom-left cluster
              Positioned(
                left: 20, bottom: 52 + 3 * sin(t + pi * 0.7),
                child: _Diamond(size: 14, color: Colors.white.withOpacity(0.55)),
              ),
              Positioned(
                left: 40, bottom: 38 + 3 * sin(t + pi * 0.9),
                child: _Diamond(size: 10, color: Colors.white.withOpacity(0.40)),
              ),
              Positioned(
                left: 14, bottom: 34 + 3 * sin(t + pi * 1.1),
                child: _Diamond(size: 8,  color: Colors.white.withOpacity(0.30)),
              ),

              // Arch + key — centred, gentle float
              Center(
                child: Transform.translate(
                  offset: Offset(0, 4 * sin(t + pi * 0.4)),
                  child: _ArchIllustration(p: p),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _ArchIllustration extends StatelessWidget {
  final PaletteConfig p;
  const _ArchIllustration({required this.p});

  @override
  Widget build(BuildContext context) {
    const w = 104.0;
    const h = 148.0;
    return SizedBox(
      width: w, height: h,
      child: Stack(alignment: Alignment.center, children: [
        // Arch body — semi-transparent fill + white border
        Container(
          width: w, height: h,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: const BorderRadius.only(
              topLeft:  Radius.circular(w / 2),
              topRight: Radius.circular(w / 2),
            ),
            border: Border.all(color: Colors.white.withOpacity(0.70), width: 3.5),
            boxShadow: [
              BoxShadow(
                color: p.accentDeep.withOpacity(0.20),
                blurRadius: 24, offset: const Offset(0, 10),
              ),
            ],
          ),
        ),
        // Key icon inside the arch
        const Positioned(
          bottom: 37.0,   // h(148) * 0.25
          child: Icon(Icons.key_rounded, size: 52, color: Color(0xFFFFBF45)),
        ),
      ]),
    );
  }
}

// ─── Animated OTP / check-email hero ─────────────────────────────────────────

class _OtpHero extends StatefulWidget {
  final PaletteConfig p;
  const _OtpHero({required this.p});
  @override
  State<_OtpHero> createState() => _OtpHeroState();
}

class _OtpHeroState extends State<_OtpHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = _ctrl.value * 2 * pi;
        return SizedBox.expand(
          child: ClipRect(
            child: Stack(children: [
              // Slightly lighter gradient for OTP
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [p.pale.withOpacity(0.60), p.light, p.accent],
                    ),
                  ),
                ),
              ),
              Positioned(left: -30, top: -20, child: _Blob(size: 150, color: Colors.white.withOpacity(0.25))),
              Positioned(right: -20, top: 10,  child: _Blob(size: 100, color: p.light.withOpacity(0.40))),

              // ╋ top-right
              Positioned(
                top: 28 + 5 * sin(t + pi / 4),
                right: 24,
                child: _Plus(size: 22, color: Colors.white.withOpacity(0.80)),
              ),
              // ╋ bottom-right smaller
              Positioned(
                bottom: 48 + 4 * sin(t + pi * 0.9),
                right: 30,
                child: _Plus(size: 16, color: Colors.white.withOpacity(0.55)),
              ),
              // ╋ top-left
              Positioned(
                top: 34 + 4 * sin(t + pi * 0.5),
                left: 28,
                child: _Plus(size: 14, color: Colors.white.withOpacity(0.55)),
              ),

              // Envelope — centred, gentle float
              Center(
                child: Transform.translate(
                  offset: Offset(0, 4 * sin(t + pi * 0.3)),
                  child: _EnvelopeIllustration(p: p),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _EnvelopeIllustration extends StatelessWidget {
  final PaletteConfig p;
  const _EnvelopeIllustration({required this.p});

  @override
  Widget build(BuildContext context) {
    const w = 158.0;
    const h = 118.0;
    return SizedBox(
      width: w, height: h,
      child: Stack(clipBehavior: Clip.none, children: [
        // Envelope body + flap painted together
        CustomPaint(size: const Size(w, h), painter: _EnvelopePainter(p: p)),
        // Notification dot — top-right of envelope
        const Positioned(
          top: 6, right: 12,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFEF5350),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Color(0x55EF5350), blurRadius: 8, offset: Offset(0, 3)),
              ],
            ),
            child: SizedBox(width: 14, height: 14),
          ),
        ),
      ]),
    );
  }
}

class _EnvelopePainter extends CustomPainter {
  final PaletteConfig p;
  const _EnvelopePainter({required this.p});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Body occupies the lower 75% of the bounding box
    final bodyTop = h * 0.28;

    final bodyPaint = Paint()..color = Colors.white.withOpacity(0.92);
    final foldPaint = Paint()
      ..color = Colors.white.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final shadowPaint = Paint()
      ..color = const Color(0x22000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    // Drop shadow for body
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(2, bodyTop + 4, w - 2, h + 6,
        bottomLeft: const Radius.circular(14), bottomRight: const Radius.circular(14)),
      shadowPaint,
    );

    // Envelope body (white rounded-bottom rect)
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(0, bodyTop, w, h,
        bottomLeft: const Radius.circular(14), bottomRight: const Radius.circular(14)),
      bodyPaint,
    );

    // Inner V-fold lines (the closed-flap diamond on the front)
    final leftFold = Path()
      ..moveTo(0, bodyTop)
      ..lineTo(w * 0.46, h * 0.68)
      ..lineTo(0, h);
    final rightFold = Path()
      ..moveTo(w, bodyTop)
      ..lineTo(w * 0.54, h * 0.68)
      ..lineTo(w, h);
    canvas.drawPath(leftFold,  foldPaint);
    canvas.drawPath(rightFold, foldPaint);

    // Open flap (triangle pointing up from body top edge)
    final flapPaint = Paint()..color = Colors.white.withOpacity(0.78);
    final flapPath = Path()
      ..moveTo(0,       bodyTop)
      ..lineTo(w / 2,  0)
      ..lineTo(w,       bodyTop)
      ..close();
    canvas.drawPath(flapPath, flapPaint);
  }

  @override
  bool shouldRepaint(_EnvelopePainter old) => false;
}

// ─── Animated success hero ────────────────────────────────────────────────────

class _SuccessHero extends StatefulWidget {
  final PaletteConfig p;
  const _SuccessHero({required this.p});
  @override
  State<_SuccessHero> createState() => _SuccessHeroState();
}

class _SuccessHeroState extends State<_SuccessHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = _ctrl.value * 2 * pi;
        const gold = Color(0xFFFFD060);
        return SizedBox.expand(
          child: ClipRect(
            child: Stack(children: [
              // Light airy gradient — success feels brighter
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [p.pale.withOpacity(0.55), p.light, p.accent],
                    ),
                  ),
                ),
              ),
              Positioned(left: -30, top: -20, child: _Blob(size: 150, color: Colors.white.withOpacity(0.22))),
              Positioned(right: -20, top: 10,  child: _Blob(size: 100, color: p.light.withOpacity(0.35))),

              // ✦ sparkle — top-left
              Positioned(
                top: 38 + 5 * sin(t),
                left: 30,
                child: _Sparkle(size: 18, color: gold.withOpacity(0.90)),
              ),
              // ✦ sparkle — top-right
              Positioned(
                top: 28 + 5 * sin(t + pi / 3),
                right: 28,
                child: const _Sparkle(size: 22, color: Color(0xFFFFD060)),
              ),
              // ╋ plus — right mid (smaller)
              Positioned(
                right: 22,
                bottom: 68 + 4 * sin(t + pi * 0.6),
                child: _Plus(size: 14, color: gold.withOpacity(0.75)),
              ),
              // ✦ sparkle — bottom-left
              Positioned(
                left: 24,
                bottom: 50 + 4 * sin(t + pi * 1.1),
                child: _Sparkle(size: 14, color: gold.withOpacity(0.80)),
              ),

              // Scalloped badge — centred, gentle float
              Center(
                child: Transform.translate(
                  offset: Offset(0, 4 * sin(t + pi * 0.45)),
                  child: _ScallopBadge(p: p),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _ScallopBadge extends StatelessWidget {
  final PaletteConfig p;
  const _ScallopBadge({required this.p});

  @override
  Widget build(BuildContext context) {
    const size = 120.0;
    return SizedBox(
      width: size, height: size,
      child: Stack(alignment: Alignment.center, children: [
        CustomPaint(
          size: const Size(size, size),
          painter: _ScallopPainter(color: Colors.white.withOpacity(0.82)),
        ),
        const Icon(Icons.check_rounded, size: 52, color: Colors.white),
      ]),
    );
  }
}

class _ScallopPainter extends CustomPainter {
  final Color color;
  const _ScallopPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final bigR   = size.width * 0.37;
    final bumpR  = size.width * 0.085;
    const N = 16;
    final paint = Paint()..color = color;

    // Scallop circles around the perimeter
    for (var i = 0; i < N; i++) {
      final a = i / N * 2 * pi - pi / 2;
      canvas.drawCircle(
        Offset(cx + (bigR + bumpR * 0.55) * cos(a),
               cy + (bigR + bumpR * 0.55) * sin(a)),
        bumpR,
        paint,
      );
    }
    // Filled centre
    canvas.drawCircle(Offset(cx, cy), bigR, paint);
  }

  @override
  bool shouldRepaint(_ScallopPainter old) => old.color != color;
}

// ─── Shared gradient background ───────────────────────────────────────────────

class _GradientBg extends StatelessWidget {
  final PaletteConfig p;
  const _GradientBg({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [p.light, p.accentDeep, p.accent],
      ),
    ),
  );
}

// ─── Decoration helpers ───────────────────────────────────────────────────────

class _Blob extends StatelessWidget {
  final double size;
  final Color color;
  const _Blob({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

/// Cross / plus sign drawn with two rounded-cap strokes.
class _Plus extends StatelessWidget {
  final double size;
  final Color color;
  const _Plus({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: CustomPaint(painter: _PlusPainter(color: color, stroke: size * 0.18)),
  );
}

class _PlusPainter extends CustomPainter {
  final Color color;
  final double stroke;
  const _PlusPainter({required this.color, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawLine(Offset(0, cy), Offset(size.width, cy), paint);
    canvas.drawLine(Offset(cx, 0), Offset(cx, size.height), paint);
  }

  @override
  bool shouldRepaint(_PlusPainter old) => old.color != color || old.stroke != stroke;
}

/// Hollow circle outline.
class _Ring extends StatelessWidget {
  final double size;
  final Color color;
  const _Ring({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: size * 0.12),
      ),
    ),
  );
}

/// Rotated square — used as a diamond decoration.
class _Diamond extends StatelessWidget {
  final double size;
  final Color color;
  const _Diamond({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: pi / 4,
    child: Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.15),
      ),
    ),
  );
}

/// 4-pointed star (sparkle) drawn with a custom path.
class _Sparkle extends StatelessWidget {
  final double size;
  final Color color;
  const _Sparkle({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: CustomPaint(painter: _SparklePainter(color: color)),
  );
}

class _SparklePainter extends CustomPainter {
  final Color color;
  const _SparklePainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final outer = size.width / 2;
    final inner = outer * 0.28;
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final a = i * pi / 4 - pi / 2;
      final r = i.isEven ? outer : inner;
      final pt = Offset(cx + r * cos(a), cy + r * sin(a));
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }
  @override
  bool shouldRepaint(_SparklePainter old) => old.color != color;
}

/// Small rounded square in a vivid accent colour.
class _ColorTile extends StatelessWidget {
  final Color color;
  final double size;
  const _ColorTile({required this.color, required this.size});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(size * 0.30),
      boxShadow: [
        BoxShadow(color: color.withOpacity(0.45), blurRadius: 8, offset: const Offset(0, 3)),
      ],
    ),
  );
}

// ─── Shopping bag ─────────────────────────────────────────────────────────────

class _BagDecor extends StatelessWidget {
  final PaletteConfig p;
  const _BagDecor({required this.p});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      const Row(mainAxisSize: MainAxisSize.min, children: [
        _Handle(), SizedBox(width: 18), _Handle(),
      ]),
      Container(
        width: 130, height: 140,
        decoration: BoxDecoration(
          // Subtle gradient gives the 3-D feel from the design.
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFEBE6F6)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            // Main depth shadow
            BoxShadow(
              color: p.accentDeep.withOpacity(0.30),
              blurRadius: 36,
              offset: const Offset(0, 16),
            ),
            // Top-left highlight for lift / 3-D feel
            const BoxShadow(
              color: Color(0x28FFFFFF),
              blurRadius: 8,
              offset: Offset(-3, -3),
            ),
          ],
        ),
        child: Icon(Icons.shopping_bag_outlined, size: 56, color: p.accent),
      ),
    ]);
  }
}

class _Handle extends StatelessWidget {
  const _Handle();
  @override
  Widget build(BuildContext context) => Container(
    width: 36, height: 44,
    decoration: BoxDecoration(
      border: Border.all(color: const Color(0xFFF5C9A0), width: 8),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
  );
}

// ─── Generic icon decor (register / forgot / otp / success / intro) ──────────

class _IconDecor extends StatelessWidget {
  final PaletteConfig p;
  final IconData icon;
  final bool square;
  final double size;
  const _IconDecor({required this.p, required this.icon, this.square = false, this.size = 90});

  @override
  Widget build(BuildContext context) => Container(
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
