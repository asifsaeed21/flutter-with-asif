import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6SetStateDetailsScreen extends StatelessWidget {
  const Ch6SetStateDetailsScreen({super.key});

  get value => null;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('setState() & Local State'),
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
          _card(text, color, 'When to use setState()', [
            'Widget-private state: text input, toggles, animations.',
            'Short-lived state that does not need to be shared.',
            'Avoid for complex or cross-tree shared state.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Basic pattern', '''
class Counter extends StatefulWidget { const Counter({super.key}); }
class _CounterState extends State<Counter> {
  int value = 0;
  void increment() => setState(() => value++);
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text('$value'),
      IconButton(onPressed: increment, icon: const Icon(Icons.add)),
    ]);
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Best practices', [
            'Lift state up to closest common ancestor if siblings need it.',
            'Split large widgets to limit rebuild scopes.',
            'Use Keys to preserve state across re-ordering.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Lifting state up', '''
class Parent extends StatefulWidget { const Parent({super.key}); }
class _ParentState extends State<Parent> {
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SelectorBar(selected: selected, onChange: (i) => setState(() => selected = i)),
      Content(index: selected),
    ]);
  }
}
'''),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.secondary.withOpacity(0.9), color.secondaryContainer.withOpacity(0.6)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onSecondary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.refresh, color: color.onSecondary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Local UI state, the simplest tool', style: text.titleLarge?.copyWith(color: color.onSecondaryContainer, fontWeight: FontWeight.w800))),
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


