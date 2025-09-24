import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch3WrappingWidgetsDetailsScreen extends StatelessWidget {
  const Ch3WrappingWidgetsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wrapping Widgets'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _wrapList(text, color),
          const SizedBox(height: 20),
          _wrapExplanations(text, color),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.wrap_text, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Padding, Center, Align & more', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _wrapExplanations(TextTheme text, ColorScheme color) {
    final items = <(String, String)>[
      ('Padding', 'Adds inner space. Use EdgeInsets.symmetric for clarity. Avoid nesting excessive Paddings.'),
      ('Center', 'Centers a single child within available space; lightweight, common for empty states.'),
      ('Align', 'Aligns child using Alignment(-1..1). Useful in Stack or within sized parents.'),
      ('Expanded', 'Expands a child to fill remaining space in Row/Column; combine with flex for ratios.'),
      ('Flexible', 'Allows child to take available space but respects its own size if smaller.'),
      ('FittedBox', 'Scales child to fit its bounds; useful for large text/icons in tight spaces.'),
      ('AspectRatio', 'Forces width:height ratio (e.g., 16:9 video). Place inside sized parent for predictable layout.'),
      ('ConstrainedBox', 'Imposes additional constraints like min/max sizes when parent is unconstrained.'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Detailed explanations', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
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

  Widget _wrapList(TextTheme text, ColorScheme color) {
    final items = <(IconData, String, String)>[
      (Icons.padding, 'Padding', 'Add inner spacing around a child'),
      (Icons.center_focus_weak, 'Center', 'Center a child within its parent'),
      (Icons.align_horizontal_center, 'Align', 'Position a child using Alignment'),
      (Icons.open_in_full, 'Expanded', 'Take remaining space in Row/Column'),
      (Icons.height, 'SizedBox', 'Add fixed width/height or spacing'),
      (Icons.fit_screen, 'FittedBox', 'Scale child to fit bounds'),
      (Icons.aspect_ratio, 'AspectRatio', 'Force a width:height ratio'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          for (final (icon, title, subtitle) in items)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(icon, color: color.primary),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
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
        Expanded(child: Text('Wrapping widgets fine-tune layout without changing core logic.', style: text.bodyMedium)),
      ]),
    );
  }
}


