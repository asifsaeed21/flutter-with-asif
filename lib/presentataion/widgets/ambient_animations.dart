import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PeopleWalkAnimation extends StatelessWidget {
  final double height;
  const PeopleWalkAnimation({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final walkers = <Widget>[];
          for (int i = 0; i < 8; i++) {
            final isRunner = i % 2 == 0;
            final icon = isRunner ? Icons.directions_run : Icons.directions_walk;
            final size = isRunner ? 44.0 : 36.0;
            final yOffset = 8.0 + (i % 3) * 12.0;
            final speedMs = 7000 + i * 900;
            walkers.add(
              Positioned(
                bottom: yOffset,
                left: -80,
                child: Icon(icon, size: size, color: color.primary)
                    .animate(onPlay: (c) => c.repeat())
                    .moveX(begin: -80, end: width + 40, duration: speedMs.ms, curve: Curves.linear)
                    .then()
                    .moveY(begin: 0, end: -6, duration: 900.ms, curve: Curves.easeInOut)
                    .then()
                    .moveY(begin: -6, end: 0, duration: 900.ms, curve: Curves.easeInOut)
                    .then(delay: (150 * i).ms),
              ),
            );
          }
          return Stack(children: walkers);
        },
      ),
    );
  }
}

class BubblesBackground extends StatelessWidget {
  const BubblesBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return IgnorePointer(
      child: Positioned.fill(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;
            final bubbles = <Widget>[];
            const bubbleCount = 64;
            for (int i = 0; i < bubbleCount; i++) {
              final fraction = (i + 1) / (bubbleCount + 1);
              final left = width * fraction + (i.isEven ? 12.0 : -12.0);
              final bubbleSize = 8.0 + (i % 6) * 8.0;
              final startY = height - bubbleSize - 2.0; // start exactly at bottom edge
              final endY = -bubbleSize - 10.0; // travel completely off the top
              final delay = (i * 160).ms;
              final duration = (3200 + (i % 5) * 700).ms;
              final drift = (i.isEven ? 18.0 : -18.0);
              bubbles.add(
                Positioned(
                  left: left % width,
                  top: startY,
                  child: Container(
                    width: bubbleSize,
                    height: bubbleSize,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          color.primary.withOpacity(0.35),
                          color.primary.withOpacity(0.12),
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: color.primary.withOpacity(0.18),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  )
                      .animate(onPlay: (c) => c.repeat())
                      .moveY(begin: 0, end: endY - startY, duration: duration, curve: Curves.linear)
                      .moveX(begin: 0, end: drift, duration: 2200.ms, curve: Curves.easeInOut)
                      .then()
                      .moveX(begin: drift, end: -drift, duration: 2200.ms, curve: Curves.easeInOut)
                      .then()
                      .moveX(begin: -drift, end: 0, duration: 2200.ms, curve: Curves.easeInOut)
                      .fadeIn(duration: 1000.ms, delay: delay),
                ),
              );
            }
            return Stack(children: bubbles);
          },
        ),
      ),
    );
  }
}


