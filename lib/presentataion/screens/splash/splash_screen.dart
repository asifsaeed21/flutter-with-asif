import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _dropTranslateY; // water drop falls from top
  late final Animation<double> _logoScale; // flutter logo scales in after drop lands
  late final Animation<double> _runnerX; // person walks from left to right
  late final Animation<double> _titleTranslateX; // title fly-in from right
  late final Animation<double> _titleOpacity; // title fades in while flying
  late final Animation<double> _subtitleOpacity; // subtitle fade
  late final Animation<double> _rippleRadius; // NEW: for ripple effect
  late final Animation<double> _logoGlow; // NEW: for logo glow

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          context.go('/home');
        }
      });

    _dropTranslateY = Tween<double>(begin: -220, end: 0)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.45, curve: Curves.easeIn)));

    _logoScale = Tween<double>(begin: 0.6, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.45, 0.7, curve: Curves.easeOutBack)));

    _runnerX = Tween<double>(begin: -1.1, end: 1.1)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _titleTranslateX = Tween<double>(begin: 240, end: 0)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.55, 0.85, curve: Curves.easeOutBack)));
    _titleOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.55, 0.85, curve: Curves.easeOut)));
    _subtitleOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.68, 0.95, curve: Curves.easeIn)));

    _rippleRadius = Tween<double>(begin: 0, end: 70)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.45, 0.6, curve: Curves.easeOutCubic)));
    _logoGlow = Tween<double>(begin: 0, end: 20)
        .animate(CurvedAnimation(parent: _controller, curve: const Interval(0.45, 0.7, curve: Curves.easeOut)));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: color.background,
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = _controller.value;
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(color.primary, color.secondary, 0.5 + 0.5 * math.sin(t * math.pi))!.withOpacity(0.25),
                      Color.lerp(color.tertiary, color.primary, 0.5 - 0.5 * math.cos(t * math.pi))!.withOpacity(0.18),
                      color.background,
                    ],
                  ),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 420,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    color.primary.withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 800.ms),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final bool showDrop = _controller.value < 0.45;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Ripple effect when drop lands
                        if (!showDrop && _rippleRadius.value > 0)
                          CustomPaint(
                            painter: _RipplePainter(_rippleRadius.value, color.primaryContainer.withOpacity(0.18)),
                            size: const Size(120, 120),
                          ),
                        Transform.translate(
                          offset: Offset(0, _dropTranslateY.value),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            switchInCurve: Curves.easeOut,
                            switchOutCurve: Curves.easeIn,
                            transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                            child: Container(
                              key: ValueKey<bool>(showDrop),
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: color.primaryContainer,
                                shape: BoxShape.circle,
                                boxShadow: !showDrop && _logoGlow.value > 0
                                    ? [
                                        BoxShadow(
                                          color: color.primary.withOpacity(0.5),
                                          blurRadius: _logoGlow.value,
                                          spreadRadius: 2,
                                        ),
                                      ]
                                    : [],
                              ),
                              child: Center(
                                child: showDrop
                                    ? Icon(Icons.water_drop_rounded, size: 72, color: color.primary)
                                    : Transform.scale(
                                        scale: _logoScale.value,
                                        child: const FlutterLogo(size: 72),
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Wave animated title
                    Opacity(
                      opacity: _titleOpacity.value,
                      child: Transform.translate(
                        offset: Offset(_titleTranslateX.value, -2),
                        child: _WaveText(
                          'Flutter With Asif',
                          textStyle: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                          progress: _controller.value,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Opacity(
                      opacity: _subtitleOpacity.value,
                      child: Transform.translate(
                        offset: Offset(0, 8 * (1 - _subtitleOpacity.value)),
                        child: Text(
                          'Learn • Build • Share',
                          style: text.bodyLarge?.copyWith(
                            color: color.onBackground.withOpacity(0.7),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 48.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ).animate(onPlay: (c) => c.repeat()).moveX(begin: -18, end: 18, duration: 1000.ms),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ).animate(onPlay: (c) => c.repeat(reverse: true)).moveX(begin: 18, end: -18, duration: 1000.ms),
                ],
              ),
            ),
          ),
          // Walking person animation along the bottom from left to right
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Align(
                alignment: Alignment(_runnerX.value, 0.95),
                child: Icon(
                  Icons.directions_walk_rounded,
                  color: color.primary,
                  size: 36,
                )
                    .animate(target: 1)
                    .shimmer(duration: 1200.ms),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Custom painter for ripple effect
class _RipplePainter extends CustomPainter {
  final double radius;
  final Color color;
  _RipplePainter(this.radius, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawCircle(size.center(Offset.zero), radius, paint);
  }
  @override
  bool shouldRepaint(_RipplePainter old) => old.radius != radius || old.color != color;
}

// Widget for wave animated text
class _WaveText extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final double progress;
  const _WaveText(this.text, {this.textStyle, required this.progress, super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(text.length, (i) {
        final char = text[i];
        final delay = i * 0.04;
        final wave = math.sin((progress * 2 - delay) * math.pi) * 8 * (progress > delay ? 1 : 0);
        return Transform.translate(
          offset: Offset(0, wave),
          child: Text(char, style: textStyle),
        );
      }),
    );
  }
}


