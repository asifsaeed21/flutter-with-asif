import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch3LayoutsDetailsScreen extends StatelessWidget {
  const Ch3LayoutsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Single vs Multiple Layouts'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(text, color),
            const SizedBox(height: 20),
            _overview(text, color),
            const SizedBox(height: 20),
            _examples(text, color),
            const SizedBox(height: 20),
            _summary(text, color),
            const SizedBox(height: 40),
          ],
        ),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.view_quilt, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Compose complex UIs with nested layouts', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Single layout: simple screens with few widgets (e.g., Column). Multiple layout: nested Rows/Columns/Stacks for complex pages. Prefer small, focused widgets.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
      ),
    );
  }

  Widget _examples(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Examples', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _exampleRow(text, color, 'Single layout', 'Column(children: [...]) for straightforward vertical screens.'),
          _exampleRow(text, color, 'Multiple layout', 'Row + Column + Expanded + Stack for dashboards and cards.'),
          _exampleRow(text, color, 'Scrolling', 'Wrap with ListView/CustomScrollView to support long content.'),
        ]),
      ),
    );
  }

  Widget _exampleRow(TextTheme text, ColorScheme color, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Icon(Icons.rectangle, color: color.primary),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ])),
      ]),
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
        Expanded(child: Text('Start simple. Add nested layouts as needed. Extract to widgets early.', style: text.bodyMedium)),
      ]),
    );
  }
}


