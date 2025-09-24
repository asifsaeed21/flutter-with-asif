import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9CleanArchitectureDetailsScreen extends StatelessWidget {
  const Ch9CleanArchitectureDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clean Architecture in Flutter'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.architecture_rounded, 'Layers, Use Cases, and DI'),
          const SizedBox(height: 20),
          _card(text, color, 'Layering & Boundaries', [
            'Domain: entities, value objects, and use cases (pure Dart, no Flutter).',
            'Data: repositories implementations, datasources (API/DB), mappers/DTOs.',
            'Presentation: UI widgets + state management consume domain use cases.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Use Cases & Repositories', [
            'Each use case exposes a single intent: e.g., FetchUserProfile, UpdateCart.',
            'Repositories are interfaces in domain; implemented in data with mapping.',
            'Errors modeled via Either/Result types; avoid throwing across layers.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Dependency Injection', [
            'Use get_it or Riverpod/Provider for DI and scoping lifecycles.',
            'Register abstractions to implementations at composition root.',
            'Keep UI testable by injecting fakes/mocks for repositories/use cases.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Testing Strategy', [
            'Unit test domain use cases without Flutter binding.',
            'Integration test repository and datasource boundaries with mocks/stubs.',
            'Widget/golden tests for presentation with fake use cases.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Project Structure Tips', [
            'Keep DTOs and mappers close to datasources.',
            'Group by feature (feature-first) with nested domain/data/presentation.',
            'Enforce strict import rules to prevent circular dependencies.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color, IconData icon, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95)))),
                ]),
              )),
        ]),
      ),
    );
  }
}


