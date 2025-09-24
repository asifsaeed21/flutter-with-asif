import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6OverviewDetailsScreen extends StatelessWidget {
  const Ch6OverviewDetailsScreen({super.key});

  get count => null;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Management Overview'),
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
          _card(text, color, 'Why state management matters', [
            'Controls how UI reflects data over time.',
            'Ensures predictable updates and fewer bugs.',
            'Enables testability and scalable architecture.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Kinds of state', [
            'Ephemeral (local): UI-only, short-lived, widget-specific.',
            'App state (shared): user session, settings, cart, permissions.',
            'Async state: network requests, caching, error/loading.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Choosing a solution', [
            'Small widgets: setState, ValueNotifier.',
            'Medium apps: Provider, Riverpod, BLoC/Cubit.',
            'Complex apps: Riverpod/BLoC + clear architecture (e.g., Clean).',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'State change drives UI', '''
class Counter extends StatefulWidget { /* ... */ }

class _CounterState extends State<Counter> {
  int count = 0;

  void increment() => setState(() => count++);

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text("$count"),
      IconButton(onPressed: increment, icon: const Icon(Icons.add)),
    ]);
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Principles', [
            'Single source of truth for each piece of data.',
            'Unidirectional data flow: state -> UI -> events -> state.',
            'Minimize rebuild scope with selectors and keys.',
            'Keep side-effects isolated and testable.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.account_tree, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Understand the landscape', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
            decoration: BoxDecoration(
              color: color.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.outline.withOpacity(0.3)),
            ),
            child: SelectableText(
              code,
              style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface),
            ),
          ),
        ]),
      ),
    );
  }
}


