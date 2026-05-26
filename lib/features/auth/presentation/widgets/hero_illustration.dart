import 'dart:math' show sin, pi;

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
    if (variant == HeroVariant.welcome)  return _WelcomeHero(p: p);
    if (variant == HeroVariant.register) return _RegisterHero(p: p);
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
