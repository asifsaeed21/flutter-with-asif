import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5BottomNavigationDetailsScreen extends StatelessWidget {
  const Ch5BottomNavigationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Navigation & ShellRoute'),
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
            'Preserve tab state with shell and branch Navigators',
            'Use BottomNavigationBar or NavigationBar',
            'Map tabs to subroutes',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Shell with three tabs
ShellRoute(
  builder: (context, state, child) => TabsShell(child: child),
  routes: [
    GoRoute(path: '/home', builder: (_, __) => const HomeTab()),
    GoRoute(path: '/search', builder: (_, __) => const SearchTab()),
    GoRoute(path: '/profile', builder: (_, __) => const ProfileTab()),
  ],
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'URL and selection sync', const [
            'Drive selectedIndex from the current location path',
            'Use context.goNamed from tab taps to keep history clean',
            'Keep each tab’s nested stack independent',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Map location to index
int currentIndexForLocation(String location) {
  if (location.startsWith('/home')) return 0;
  if (location.startsWith('/search')) return 1;
  if (location.startsWith('/profile')) return 2;
  return 0;
}
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Avoid recreating tab screens on tab switch',
            'Keep expensive list states (scroll) preserved per tab',
            'Use names/const for tab roots to avoid typos',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Pitfalls', const [
            'Resetting tab state because of rebuilding the shell widget',
            'Pushing deep nested routes from the shell instead of tab context',
            'Ambiguous URLs when tabs share overlapping paths',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.navigation, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Tabs with persistent state', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


