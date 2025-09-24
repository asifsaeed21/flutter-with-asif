import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5TransitionPatternsDetailsScreen extends StatelessWidget {
  const Ch5TransitionPatternsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Transitions & Animations'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _bullets(text, color, 'Patterns', const [
            'Fade, slide, and scale transitions',
            'CustomTransitionPage in go_router',
            'Consistent durations and curves',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Custom transition per route
GoRoute(
  path: '/details',
  pageBuilder: (context, state) => CustomTransitionPage(
    child: const DetailsScreen(),
    transitionsBuilder: (context, animation, sec, child) => FadeTransition(
      opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 250),
  ),
);
'''),
          const SizedBox(height: 12),
          _code(text, color, '''
// Slide transition
GoRoute(
  path: '/settings',
  pageBuilder: (context, state) => CustomTransitionPage(
    child: const SettingsScreen(),
    transitionsBuilder: (context, animation, sec, child) => SlideTransition(
      position: animation.drive(Tween(begin: const Offset(1, 0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic))),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 300),
  ),
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Hero animations', const [
            'Wrap shared elements with Hero and matching tags',
            'Keep semantics and shapes consistent across screens',
            'Limit to a few heroes per transition for clarity',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Hero example
Hero(
  tag: 'avatar:42',
  child: CircleAvatar(radius: 24, backgroundImage: AssetImage('assets/images/profile.jpg')),
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Use a small set of standard transitions app-wide',
            'Avoid long durations; 200–350ms feels responsive',
            'Prefer easeInOut, easeOutCubic curves for natural motion',
          ]),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.movie_filter, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Polished transitions', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _bullets(TextTheme text, ColorScheme color, String title, List<String> bullets) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle, color: color.primary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.9)))),
                ]),
              )),
        ]),
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Examples', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.surfaceContainerHighest, borderRadius: BorderRadius.circular(8), border: Border.all(color: color.outline.withOpacity(0.3))),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


