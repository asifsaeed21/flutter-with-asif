import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6RiverpodDetailsScreen extends StatelessWidget {
  const Ch6RiverpodDetailsScreen({super.key});

  get count => null;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod'),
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
          _card(text, color, 'Key ideas', [
            'Stateless providers (no BuildContext dependency).',
            'ProviderScope at root; ref for reading/watching dependencies.',
            'StateNotifier/Notifier and AsyncValue for async state.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Simple provider (pseudocode)', '''
final countProvider = StateProvider<int>((ref) => 0);

// In a ConsumerWidget build:
final count = ref.watch(countProvider);
IconButton(onPressed: () => ref.read(countProvider.notifier).state++, icon: Icon(Icons.add));
Text('$count');
'''),
          const SizedBox(height: 12),
          _links(context, text, color),
          const SizedBox(height: 12),
          _card(text, color, 'Best practices', [
            'Keep providers small and composable; avoid god-providers.',
            'Prefer immutable state + copyWith for clarity.',
            'Use AsyncValue.guard for error handling and loading.',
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
        gradient: LinearGradient(colors: [color.tertiaryContainer.withOpacity(0.8), color.primaryContainer.withOpacity(0.6)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onTertiaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.auto_awesome_outlined, color: color.onTertiaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Modern, testable state management', style: text.titleLarge?.copyWith(color: color.onTertiaryContainer, fontWeight: FontWeight.w800))),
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
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }

  Widget _links(BuildContext context, TextTheme text, ColorScheme color) {
    final entries = <MapEntry<String, String>>[
      const MapEntry('Provider Types', '/chapter/6/riverpod/providers'),
      const MapEntry('StateNotifier & Notifier', '/chapter/6/riverpod/state-notifier'),
      const MapEntry('AsyncValue & Error Handling', '/chapter/6/riverpod/async'),
    ];
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Deep dives', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => GoRouter.of(context).push(e.value),
                  child: Row(children: [
                    Icon(Icons.link, size: 18, color: color.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e.key, style: text.bodyMedium)),
                  ]),
                ),
              )),
        ]),
      ),
    );
  }
}


