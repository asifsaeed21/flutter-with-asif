import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5NavigationOverviewDetailsScreen extends StatelessWidget {
  const Ch5NavigationOverviewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Overview'),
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
          _card(text, color, 'What is navigation?', [
            'Managing a stack of pages (screens).',
            'Moving between screens and returning results.',
            'Keeping URLs in sync on web.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Routing approaches', [
            'Navigator 1.0 (imperative push/pop).',
            'Navigator 2.0 (declarative) and libraries built on top.',
            'go_router: simple declarative API with deep links.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Terminology', [
            'Route: configuration that maps a path to a screen (builder/page).',
            'Path parameters: values inside the path (e.g., /user/:id).',
            'Query parameters: key/value in URL after ? (e.g., ?tab=posts).',
            'Deep link: external URL opening a specific screen in your app.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Choose an approach', [
            'Small demos: Navigator 1.0 is quick and simple.',
            'Production apps: Prefer declarative routing (e.g., go_router).',
            'Web support: go_router keeps URL and state in sync easily.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Basic concepts', '''
// Pages are stacked; last in is visible
// You can push a new page and later pop it

Navigator.of(context).push(
  MaterialPageRoute(builder: (_) => const DetailsPage()),
);
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Declarative example (go_router)', '''
// Navigate by path
context.go('/inbox/42?filter=unread');

// Read values in the route builder
GoRoute(
  path: '/inbox/:threadId',
  builder: (context, state) {
    final threadId = state.pathParameters['threadId'];
    final filter = state.uri.queryParameters['filter'];
    return ThreadScreen(threadId: threadId, filter: filter);
  },
);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Best practices', [
            'Define a single router in an app-wide location.',
            'Prefer named routes or route constants to avoid typos.',
            'Keep route parsing and screen concerns separate.',
            'Use small, predictable transitions and consistent durations.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Common pitfalls', [
            'Mixing imperative and declarative styles inconsistently.',
            'Forgetting to handle back navigation on web.',
            'Not validating required path parameters.',
            'Tight coupling navigation to widget business logic.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Testing tips', [
            'Use WidgetTester to pump the app with a test router.',
            'Verify initialLocation, redirects and deep links.',
            'Test back button behavior on Android and browser back on web.',
          ]),
          const SizedBox(height: 32),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.map, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Understand navigation stacks', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _card(TextTheme text, ColorScheme color, String title, List<String> bullets) {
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

  Widget _example(TextTheme text, ColorScheme color, String title, String code) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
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


