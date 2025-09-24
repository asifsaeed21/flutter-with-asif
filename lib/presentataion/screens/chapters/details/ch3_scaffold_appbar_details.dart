import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/collapsible_code.dart';
import 'package:go_router/go_router.dart';

class Ch3ScaffoldAppBarDetailsScreen extends StatelessWidget {
  const Ch3ScaffoldAppBarDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String scaffoldSnippet = '''Scaffold(
  appBar: AppBar(
    title: const Text('Title'),
    actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
  ),
  body: const Center(child: Text('Content')),
  floatingActionButton: FloatingActionButton(onPressed: () {}),
)''';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scaffold & AppBar'),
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
            _code(text, color, scaffoldSnippet),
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
        gradient: LinearGradient(
          colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(Icons.web_asset, color: color.onPrimary, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text('The page structure container', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Overview', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Scaffold provides basic visual layout structure: AppBar, Body, FAB, Drawer, BottomBar.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
          const SizedBox(height: 8),
          Text('AppBar typically holds the title and actions; customize elevation, shape, and colors.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
        ]),
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Example', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          CollapsibleCode(title: 'Show code', code: code),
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
        Expanded(child: Text('Use Scaffold to compose pages; AppBar anchors navigation and actions.', style: text.bodyMedium)),
      ]),
    );
  }
}


