import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch6GetXDetailsScreen extends StatelessWidget {
  const Ch6GetXDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX'),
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
          _card(text, color, 'Components', [
            'GetxController for state and lifecycle management.',
            'Obx for reactive UI binding to Rx types.',
            'Built-in DI and routing helpers.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Caveats', [
            'Tight coupling if overused; keep boundaries clear.',
            'Prefer clear architecture and avoid global singletons.',
            'Be mindful of memory leaks; dispose controllers.',
          ]),
          const SizedBox(height: 12),
          _links(context, text, color),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.tertiary.withOpacity(0.25), color.tertiaryContainer.withOpacity(0.6)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onTertiaryContainer.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.extension_outlined, color: color.onTertiaryContainer, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Reactive + utilities toolkit', style: text.titleLarge?.copyWith(color: color.onTertiaryContainer, fontWeight: FontWeight.w800))),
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

  Widget _links(BuildContext context, TextTheme text, ColorScheme color) {
    final entries = <MapEntry<String, String>>[
      const MapEntry('GetX State & Rx Types', '/chapter/6/getx/state'),
      const MapEntry('Dependency Injection', '/chapter/6/getx/di'),
      const MapEntry('Routing with GetX', '/chapter/6/getx/routing'),
    ];
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Deep dives', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...entries.map((e) => Padding(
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


