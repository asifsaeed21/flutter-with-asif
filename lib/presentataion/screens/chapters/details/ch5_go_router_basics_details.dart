import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5GoRouterBasicsDetailsScreen extends StatelessWidget {
  const Ch5GoRouterBasicsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('go_router Basics'),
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
          _bullets(text, color, 'Key ideas', const [
            'Declarative routes with paths',
            'Navigate using context.go/push',
            'Read params via state.pathParameters and state.uri.queryParameters',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Navigation methods', const [
            'go: replaces the current route (no back to previous)',
            'push: pushes a new route on top (back returns)',
            'replace: like go but for nested use-cases',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Navigate by path
context.go('/profile/42?tab=posts');

// Define a route with a param
GoRoute(
  path: '/profile/:id',
  builder: (context, state) {
    final id = state.pathParameters['id'];
    final tab = state.uri.queryParameters['tab'];
    return ProfileScreen(id: id, tab: tab);
  },
);
'''),
          const SizedBox(height: 12),
          _code(text, color, '''
// Named routes to avoid typos
context.goNamed('profile', pathParameters: {'id': '42'}, queryParameters: {'tab': 'posts'});

GoRoute(
  path: '/profile/:id',
  name: 'profile',
  builder: (context, state) => ProfileScreen(id: state.pathParameters['id']),
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Use names for routes used across the app',
            'Centralize route strings and parameters',
            'Validate and default missing query parameters',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.route, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Declarative routes and URL paths', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


