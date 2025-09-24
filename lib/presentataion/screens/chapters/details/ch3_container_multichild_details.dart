import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch3ContainerMultiChildDetailsScreen extends StatelessWidget {
  const Ch3ContainerMultiChildDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Container & Multi-child'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _containerInfo(text, color),
          const SizedBox(height: 20),
          _multiChildInfo(text, color),
          const SizedBox(height: 20),
          _containerExamples(text, color),
          const SizedBox(height: 20),
          _comparisons(text, color),
          const SizedBox(height: 20),
          _summary(text, color),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.layers, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Style boxes and manage multiple children', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _containerExamples(TextTheme text, ColorScheme color) {
    final items = <(String, String)>[
      ('Decoration', 'Use BoxDecoration for background color, gradient, border, and shadows.'),
      ('Constraints', 'Use constraints to limit min/max sizes when parent gives unbounded space.'),
      ('Transform', 'Rotate/scale the child using transform; beware of hit-testing after transform.'),
      ('Clip', 'For rounded corners beyond decoration, wrap with ClipRRect.'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Container usage patterns', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, desc) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                ])),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _comparisons(TextTheme text, ColorScheme color) {
    final items = <(String, String)>[
      ('Row vs Wrap', 'Wrap flows children to next line automatically; Row will overflow if there is no space.'),
      ('Stack vs Column', 'Stack overlaps children; Column arranges vertically. Choose based on desired layout.'),
      ('ListView vs Column+Scroll', 'Prefer ListView.builder for long lists for performance and lazy building.'),
      ('GridView vs ListView', 'GridView for multi-column layouts; ListView for single column.'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Comparisons', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, desc) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Icon(Icons.compare_arrows, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                ])),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _containerInfo(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Container', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Adds padding, margin, border, background, constraints and transforms around a child.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
        ]),
      ),
    );
  }

  Widget _multiChildInfo(TextTheme text, ColorScheme color) {
    final items = <(String, String)>[
      ('Row/Column', 'Linear layouts with flexible sizing using Expanded/Flexible'),
      ('Stack', 'Overlap children and position using Positioned'),
      ('ListView', 'Scrollable list of variable length'),
      ('GridView', 'Scrollable grid with fixed or dynamic cross-axis count'),
      ('Wrap', 'Flow children into lines, great for chips and tags'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Multi-child Layouts', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, subtitle) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                Icon(Icons.view_compact_alt, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(subtitle, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                ])),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _summary(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.primaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(Icons.check_circle, color: color.primary),
        const SizedBox(width: 12),
        Expanded(child: Text('Container styles a child; multi-child widgets arrange multiple children.', style: text.bodyMedium)),
      ]),
    );
  }
}


