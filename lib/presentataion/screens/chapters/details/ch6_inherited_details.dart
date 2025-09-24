import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6InheritedDetailsScreen extends StatelessWidget {
  const Ch6InheritedDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('InheritedWidget & InheritedModel'),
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
            'Expose data down the widget tree efficiently.',
            'DependOnInheritedWidgetOfExactType registers rebuild dependencies.',
            'InheritedModel allows partial rebuilds by aspect keys.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Custom InheritedWidget', '''
class ThemeController extends InheritedWidget {
  const ThemeController({required this.isDark, required super.child, super.key});
  final bool isDark;
  static ThemeController of(BuildContext context) =>
    context.dependOnInheritedWidgetOfExactType<ThemeController>()!;
  @override
  bool updateShouldNotify(ThemeController old) => isDark != old.isDark;
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Wrap high in tree for wide access; keep payload lean.',
            'Use InheritedModel for granular rebuilds (e.g., locale & theme).',
            'Prefer Provider/Riverpod for easier APIs unless custom is needed.',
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
        gradient: LinearGradient(colors: [color.primaryContainer.withOpacity(0.75), color.tertiary.withOpacity(0.3)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.device_hub_outlined, color: color.onPrimaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Propagate state without tight coupling', style: text.titleLarge?.copyWith(color: color.onPrimaryContainer, fontWeight: FontWeight.w800))),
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


