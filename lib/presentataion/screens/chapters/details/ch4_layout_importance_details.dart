import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch4LayoutImportanceDetailsScreen extends StatelessWidget {
  const Ch4LayoutImportanceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Why Layout Matters'),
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
          _benefits(text, color),
          const SizedBox(height: 12),
          _responsiveness(text, color),
          const SizedBox(height: 12),
          _maintainability(text, color),
          const SizedBox(height: 12),
          _checklist(text, color),
          const SizedBox(height: 40),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.architecture, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Layout is product experience', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _benefits(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Benefits',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Improves readability and scanability'),
              _bullet(text, color, 'Enhances usability and conversions'),
              _bullet(text, color, 'Supports accessibility best practices'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _responsiveness(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.3),
              color.primaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Responsiveness',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Layouts adapt to different screen sizes'),
              _bullet(text, color, 'Use Flexible, Expanded, MediaQuery, LayoutBuilder'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _maintainability(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.3),
              color.tertiaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Maintainability',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Extract reusable widgets'),
              _bullet(text, color, 'Keep widget trees shallow and semantic'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checklist(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondary.withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Layout quality checklist',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Spacing follows 4/8pt scale throughout'),
              _bullet(text, color, 'Typography hierarchy is clear and consistent'),
              _bullet(text, color, 'Interactive targets are at least 44×44 logical pixels'),
              _bullet(text, color, 'No overflow on small devices; content remains readable'),
              _bullet(text, color, 'Common components extracted and reused'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bullet(TextTheme text, ColorScheme color, String s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.check_circle, color: color.primary, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(s, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.9)))),
      ]),
    );
  }
}


