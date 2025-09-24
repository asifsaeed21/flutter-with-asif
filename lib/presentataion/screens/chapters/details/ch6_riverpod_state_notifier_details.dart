import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6RiverpodStateNotifierDetailsScreen extends StatelessWidget {
  const Ch6RiverpodStateNotifierDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod: StateNotifier & Notifier'),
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
          _card(text, color, 'Why use them', [
            'Encapsulate business logic in testable units.',
            'Emit immutable states with copyWith.',
            'Compose with other providers cleanly via ref.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'StateNotifier (pseudocode)', '''
class CounterState { final int value; const CounterState(this.value); }
class CounterNotifier extends StateNotifier<CounterState> {
  CounterNotifier(): super(const CounterState(0));
  void inc() => state = CounterState(state.value + 1);
}
final counterProvider = StateNotifierProvider<CounterNotifier, CounterState>((ref) => CounterNotifier());
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Model loading/error as part of state when needed.',
            'Avoid side-effects in constructors; use onInit or external triggers.',
            'Keep methods small; prefer pure logic + injected services.',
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
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.35), color.primaryContainer.withOpacity(0.6)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.dataset_rounded, color: color.onPrimaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Testable business logic units', style: text.titleLarge?.copyWith(color: color.onPrimaryContainer, fontWeight: FontWeight.w800))),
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
}


