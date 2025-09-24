import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6GetXStateDetailsScreen extends StatelessWidget {
  const Ch6GetXStateDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX: State & Rx Types'),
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
          _card(text, color, 'Rx basics', [
            'Rx<T> wraps a value and notifies listeners on change.',
            'Obx listens and rebuilds when Rx values change.',
            'Use .value to read/write, or Rx shortcuts like 0.obs.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Counter with RxInt (pseudocode)', '''
class CounterController extends GetxController {
  final count = 0.obs;
  void inc() => count.value++;
}
// UI
final c = Get.put(CounterController());
Obx(() => Text(''));
IconButton(onPressed: c.inc, icon: Icon(Icons.add));
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Prefer small controllers focused on a single responsibility.',
            'Avoid global singletons unless they are truly app-wide.',
            'Dispose controllers tied to screens to avoid leaks.',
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
        gradient: LinearGradient(colors: [color.tertiaryContainer.withOpacity(0.6), color.tertiary.withOpacity(0.25)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onTertiaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.energy_savings_leaf_outlined, color: color.onTertiaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Reactive primitives', style: text.titleLarge?.copyWith(color: color.onTertiaryContainer, fontWeight: FontWeight.w800))),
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


