import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5GoRouterAdvancedDetailsScreen extends StatelessWidget {
  const Ch5GoRouterAdvancedDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('go_router Advanced'),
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
          _bullets(text, color, 'Topics', const [
            'Nested routes and ShellRoute',
            'Redirection and route guards',
            'Deep linking and state restoration basics',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Shell with bottom navigation
final router = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/feed', builder: (_, __) => const FeedScreen()),
        GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
  ],
  redirect: (context, state) {
    // Example guard
    final loggedIn = false;
    if (!loggedIn && state.uri.toString().startsWith('/profile')) {
      return '/login';
    }
    return null;
  },
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Redirection patterns', const [
            'Auth gate: redirect to /login when not authenticated',
            'Onboarding/first-run redirect',
            'Role-based route restrictions',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Async redirect with a refreshListenable
final auth = AuthNotifier();
final router = GoRouter(
  refreshListenable: auth,
  redirect: (context, state) async {
    if (!auth.ready) return null; // wait until state is ready
    if (!auth.loggedIn && state.matchedLocation != '/login') return '/login';
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    // ...
  ],
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Error handling & restoration', const [
            'Use errorBuilder to render a friendly 404/500 page',
            'Leverage RestorationScope for state restoration',
            'Provide fallbacks for unknown routes',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
final router = GoRouter(
  routes: [
    // routes ...
  ],
  errorBuilder: (context, state) => ErrorScreen(error: state.error),
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Prefer named routes for cross-module navigation',
            'Keep redirect logic pure and fast; avoid heavy async work',
            'Place auth/profile state in a ChangeNotifier or Riverpod provider and wire via refreshListenable',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Pitfalls', const [
            'Redirect loops from incorrect conditions',
            'Catching every path with a greedy route before specific ones',
            'Too many nested levels causing confusing URLs',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.account_tree, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Nested routes, shells and guards', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


