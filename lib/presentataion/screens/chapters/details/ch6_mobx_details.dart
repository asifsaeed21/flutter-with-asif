import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6MobXDetailsScreen extends StatelessWidget {
  const Ch6MobXDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('MobX'),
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
          _card(text, color, 'Concepts', [
            'Observables, actions, reactions.',
            'Code generation for boilerplate reduction.',
            'Observer widgets for reactive UI.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Keep observables minimal; derive computed values.',
            'Batch updates within actions for performance.',
            'Use reactions/disposers to manage lifecycle.',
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
        gradient: LinearGradient(colors: [color.primaryContainer.withOpacity(0.7), color.secondaryContainer.withOpacity(0.5)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.track_changes_outlined, color: color.onPrimaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Reactive state with observables', style: text.titleLarge?.copyWith(color: color.onPrimaryContainer, fontWeight: FontWeight.w800))),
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
}


