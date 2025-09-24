import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5NavigatorBasicsDetailsScreen extends StatelessWidget {
  const Ch5NavigatorBasicsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigator 1.0 (Imperative)'),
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
          _bullets(text, color, 'Core APIs', const [
            'Navigator.of(context).push and .pop',
            'MaterialPageRoute for transitions',
            'Pop with result: Navigator.pop(context, value)',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Common patterns', const [
            'pushReplacement to replace the current page',
            'pushAndRemoveUntil to reset the stack (e.g., after login)',
            'WillPopScope to intercept system back',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Push a page
Navigator.of(context).push(
  MaterialPageRoute(builder: (_) => const DetailsPage()),
);

// Pop with result
Navigator.of(context).pop('done');
'''),
          const SizedBox(height: 12),
          _code(text, color, '''
// Replace current page
Navigator.of(context).pushReplacement(
  MaterialPageRoute(builder: (_) => const Dashboard()),
);

// Clear stack and go to home
Navigator.of(context).pushAndRemoveUntil(
  MaterialPageRoute(builder: (_) => const HomeScreen()),
  (route) => false,
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Keep route creation in a dedicated place to avoid duplication',
            'Prefer small, testable widgets; avoid large build functions',
            'Return typed results and handle nulls safely',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Pitfalls', const [
            'Memory leaks from keeping heavy routes alive',
            'Inconsistent back behavior if routes are manually filtered',
            'Harder URL sync on web compared to declarative routers',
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
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.navigation, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Imperative stacks with push/pop', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _bullets(TextTheme text, ColorScheme color, String title, List<String> bullets) {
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

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Examples', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.surfaceContainerHighest, borderRadius: BorderRadius.circular(8), border: Border.all(color: color.outline.withOpacity(0.3))),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


