import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9AdvancedRoutingDetailsScreen extends StatelessWidget {
  const Ch9AdvancedRoutingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Routing with go_router'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.navigation_rounded, 'Nested, Shell, Deep Links, and Web URLs'),
          const SizedBox(height: 20),
          _card(text, color, 'Nested Navigation', [
            'Use ShellRoute for persistent UI (e.g., bottom bar) with child routes.',
            'Keep independent navigation stacks per tab via keys.',
            'Share state between shells carefully to avoid leaks.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Deep Links & URL Strategy', [
            'Enable URL path strategy for web-friendly routes.',
            'Map incoming links to GoRoute paths and parse extras safely.',
            'Use named routes and query parameters for shareable links.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Guards & Redirects', [
            'Add redirect logic for auth and onboarding gating.',
            'Defer redirects with async checks (e.g., token validity).',
            'Avoid infinite redirects by checking current location.',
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


