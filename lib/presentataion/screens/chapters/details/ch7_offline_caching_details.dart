import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7OfflineCachingDetailsScreen extends StatelessWidget {
  const Ch7OfflineCachingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connectivity, Caching & Offline'),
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
          _card(text, color, 'Strategies', [
            'Use If-None-Match/ETag or If-Modified-Since.',
            'Cache successful responses with TTL and validation.',
            'Queue writes offline and sync when connected.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Packages', [
            'connectivity_plus for network status.',
            'hive or shared_preferences for lightweight cache.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Queueing writes', [
            'Persist pending mutations with idempotency keys.',
            'Replay when online; resolve conflicts with last-write-wins or merge.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Conflict resolution', [
            'Prefer server as source of truth; merge client diffs carefully.',
            'Show conflict UI when user input is at risk of being lost.',
          ]),
          const SizedBox(height: 32),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.offline_pin_outlined, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Responsive to connectivity', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


