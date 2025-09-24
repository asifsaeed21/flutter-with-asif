import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

class Ch4AnimationsStylingDetailsScreen extends StatelessWidget {
  const Ch4AnimationsStylingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Animations & Styling'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(text, color),
            const SizedBox(height: 20),
            _implicit(text, color),
            const SizedBox(height: 12),
            _explicit(text, color),
            const SizedBox(height: 12),
            _theming(text, color),
            const SizedBox(height: 12),
            _microInteractions(text, color),
            const SizedBox(height: 12),
            _performance(text, color),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.primary.withOpacity(0.92),
            color.primaryContainer.withOpacity(0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.onPrimary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.animation, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Smooth and consistent UIs',
              style: text.titleLarge?.copyWith(
                color: color.onPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _implicit(TextTheme text, ColorScheme color) {
    const code = '''
AnimatedContainer(
  duration: Duration(milliseconds: 250),
  curve: Curves.easeInOut,
  width: toggled ? 200 : 120,
  color: toggled ? Colors.blue : Colors.orange,
  child: child,
);
''';
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Implicit animations',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'AnimatedContainer, AnimatedOpacity, AnimatedAlign',
            ),
            _bullet(text, color, 'Best for simple, single-property changes'),
            const SizedBox(height: 8),
            _CodeExampleCard(
              title: 'AnimatedContainer basics',
              description:
                  'Smoothly animate between size and \ncolor states with minimal code.',
              code: code,
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _explicit(TextTheme text, ColorScheme color) {
    const code = '''
class FadeIn extends StatefulWidget {
  final Widget child;
  const FadeIn({super.key, required this.child});
  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  )..forward();
  late final Animation<double> opacity = CurvedAnimation(parent: controller, curve: Curves.easeOut);
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => FadeTransition(opacity: opacity, child: widget.child);
}
''';
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.3),
              color.primaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explicit animations',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(text, color, 'AnimationController for precise control'),
            _bullet(text, color, 'Use Tween, CurvedAnimation, AnimatedBuilder'),
            const SizedBox(height: 8),
            _CodeExampleCard(
              title: 'FadeIn with AnimationController',
              description: 'Reusable explicit animation using \nFadeTransition.',
              code: code,
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _theming(TextTheme text, ColorScheme color) {
    const code = '''
ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  textTheme: GoogleFonts.interTextTheme(),
);
''';
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.3),
              color.tertiaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Styling with Theme',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(text, color, 'Keep colors and typography in ThemeData'),
            _bullet(text, color, 'Use Theme.of(context) in widgets'),
            const SizedBox(height: 8),
            _CodeExampleCard(
              title: 'ThemeData example',
              description: 'Centralize colors and typography for \nconsistency.',
              code: code,
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _microInteractions(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondary.withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Micro-interactions',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Prefer 150–300ms durations for subtle UI feedback',
            ),
            _bullet(
              text,
              color,
              'Use Curve.easeOut for entrances; easeIn for exits',
            ),
            _bullet(
              text,
              color,
              'Avoid animating layout heavily to prevent jank',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _performance(TextTheme text, ColorScheme color) {
    const code = '''
// Avoid rebuilding heavy widgets during animation
AnimatedBuilder(
  animation: controller,
  child: const Icon(Icons.favorite),
  builder: (context, child) {
    return Transform.scale(
      scale: 0.9 + controller.value * 0.1,
      child: child,
    );
  },
);
''';
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.3),
              color.secondaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Performance tips',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Reuse child parameter of AnimatedBuilder to avoid rebuilds',
            ),
            _bullet(
              text,
              color,
              'Prefer implicit animations for simple property changes',
            ),
            _bullet(text, color, 'Profile with Performance view in DevTools'),
            const SizedBox(height: 8),
            _CodeExampleCard(
              title: 'AnimatedBuilder child optimization',
              description: 'Keep static subtrees out of the builder.',
              code: code,
            ),
          ],
        ),
      ),
    ));
  }

  Widget _bullet(TextTheme text, ColorScheme color, String s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: color.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              s,
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.outline.withOpacity(0.3)),
      ),
      child: SelectableText(
        code,
        style: text.bodySmall?.copyWith(
          fontFamily: 'monospace',
          color: color.onSurface,
        ),
      ),
    );
  }
}

class _CodeExampleCard extends StatefulWidget {
  final String title;
  final String description;
  final String code;

  const _CodeExampleCard({
    required this.title,
    required this.description,
    required this.code,
  });

  @override
  State<_CodeExampleCard> createState() => _CodeExampleCardState();
}

class _CodeExampleCardState extends State<_CodeExampleCard> {
  bool _expanded = true;
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  widget.description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.code, color: color.primary),
                const SizedBox(width: 8),

                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  icon: Icon(
                    _expanded ? Icons.close_fullscreen : Icons.open_in_full,
                    size: 18,
                  ),
                  label: Text(_expanded ? 'Hide code' : 'Show code'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 4),
                TextButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: widget.code));
                    if (!mounted) return;
                    setState(() => _copied = true);
                    await Future.delayed(const Duration(milliseconds: 900));
                    if (!mounted) return;
                    setState(() => _copied = false);
                  },
                  icon: Icon(_copied ? Icons.check : Icons.copy, size: 18),
                  label: Text(_copied ? 'Copied' : 'Copy'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            if (_expanded) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.outline.withOpacity(0.3)),
                ),
                child: SelectableText(
                  widget.code,
                  style: text.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: color.onSurface,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
