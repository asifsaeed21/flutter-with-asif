import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5PassingDataDetailsScreen extends StatelessWidget {
  const Ch5PassingDataDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passing Data & Results'),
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
          _bullets(text, color, 'Ways to pass data', const [
            'Path params: /user/:id',
            'Query params: ?tab=posts',
            'Extras object via state.extra',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Navigate with path param and query
context.go('/user/42?tab=posts');

// Navigate with extra
context.push('/checkout', extra: Cart(items: list));

// Read values
final id = state.pathParameters['id'];
final tab = state.uri.queryParameters['tab'];
final cart = state.extra as Cart?;
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Returning results', const [
            'Imperative Navigator.pop(context, result)',
            'Use await context.push(...) to get result',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Caller waits for a result
final result = await context.push<String>('/picker');
if (result != null) {
  // use result
}
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Typed navigation', const [
            'Use typed models for extras for safer code',
            'Prefer small DTOs over passing entire stateful objects',
            'Validate required fields at the target screen',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// Define a typed payload
class ProductArgs {
  final String id;
  final String? ref;
  const ProductArgs(this.id, {this.ref});
}

// Navigate with extras
context.push('/product', extra: const ProductArgs('p-123', ref: 'promo'));

// Read extras safely
final args = state.extra as ProductArgs?;
if (args == null) {
  return const ErrorScreen(message: 'Missing product args');
}
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Keep URLs stable; avoid breaking links by changing param names',
            'Never trust inputs—sanitize IDs and query values',
            'Document required/optional params for shared routes',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.swap_horiz, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Send data between pages', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


