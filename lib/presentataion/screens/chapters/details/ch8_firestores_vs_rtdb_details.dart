import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8FirestoreVsRtdbDetailsScreen extends StatelessWidget {
  const Ch8FirestoreVsRtdbDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firestore vs Realtime Database'),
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
          _card(text, color, 'Firestore', [
            'Document/collection model, strong querying with indexes.',
            'Better for analytics-like read patterns and pagination.',
            'Complex rules and offline support.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Realtime Database', [
            'JSON tree, ultra-low latency streaming.',
            'Great for presence, counters, quick sync.',
            'Simple rules, limited querying.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Cost & performance considerations', [
            'Firestore bills per document read/write and storage; indexes add write cost.',
            'RTDB bills per bandwidth and storage; can be cheaper for hot streams.',
            'Design queries and indexes to minimize over-fetch.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Hybrid patterns', [
            'Firestore for core data models and search; RTDB for presence/typing.',
            'Use Cloud Functions to mirror minimal presence data across DBs.',
            'Keep single source of truth for ownership and authorization.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Migration guidance', [
            'Start with Firestore for most apps; add RTDB for real-time signals.',
            'If moving from RTDB → Firestore, flatten and index data; preserve keys.',
            'Use batch exports and one-time migration scripts with Admin SDK.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.compare_arrows, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Firestore vs RTDB', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95))))
                ]),
              )),
        ]),
      ),
    );
  }
}


