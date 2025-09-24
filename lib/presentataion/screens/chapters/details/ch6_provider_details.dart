import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6ProviderDetailsScreen extends StatelessWidget {
  const Ch6ProviderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider'),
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
          _card(text, color, 'Concept', [
            'Expose values down the tree using InheritedWidget under the hood.',
            'ChangeNotifierProvider, Provider, FutureProvider, StreamProvider etc.',
            'Consumer and Selector for fine-grained rebuilds.',
          ]),
          const SizedBox(height: 12),
           _example(text, color, 'ChangeNotifier + Provider', '''
class CartModel extends ChangeNotifier { /* ... */ }

return ChangeNotifierProvider(
  create: (_) => CartModel(),
  child: Consumer<CartModel>(
     builder: (_, cart, __) => Text(''),
  ),
);
 '''),
           const SizedBox(height: 12),
           _links(context, text, color, {
             'Provider Types & Consumers': '/chapter/6/provider/types',
             'Selectors & Performance': '/chapter/6/provider/selectors',
           }),
           const SizedBox(height: 12),
          _card(text, color, 'Best practices', ['Avoid doing heavy work inside ChangeNotifier; use services.',
            'Split models into multiple providers to reduce rebuild scope.',
            'Prefer Selector for performance-critical subtrees.',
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
        gradient: LinearGradient(colors: [color.secondary.withOpacity(0.25), color.secondaryContainer.withOpacity(0.55)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onSecondaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.nature_people_outlined, color: color.onSecondaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Scoped dependencies and updates', style: text.titleLarge?.copyWith(color: color.onSecondaryContainer, fontWeight: FontWeight.w800))),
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

  Widget _links(BuildContext context, TextTheme text, ColorScheme color, Map<String, String> titleToRoute) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Deep dives', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...titleToRoute.entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => GoRouter.of(context).push(e.value),
                  child: Row(children: [
                    Icon(Icons.link, size: 18, color: color.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e.key, style: text.bodyMedium)),
                  ]),
                ),
              )),
        ]),
      ),
    );
  }
}


