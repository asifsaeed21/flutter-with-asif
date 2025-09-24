import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7ErrorHandlingDetailsScreen extends StatelessWidget {
  const Ch7ErrorHandlingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Handling, Retries & Timeouts'),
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
          _card(text, color, 'Patterns', [
            'Map HTTP codes to domain errors.',
            'Wrap calls with timeout; catch SocketException and TimeoutException.',
            'Retry with exponential backoff for transient errors (e.g., 503).',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Error mapping example', [
            '400 → ValidationError(details), 401 → AuthError, 404 → NotFound, 5xx → ServerError.',
            'Network exceptions → NetworkUnavailable or Timeout.',
            'Expose friendly UI messages; log technical details.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Retry pseudo-code', '''
for (var attempt = 0; attempt < 3; attempt++) {
  try {
    final res = await client.get(uri).timeout(const Duration(seconds: 8));
    if (res.statusCode == 200) return res;
  } catch (_) {}
  await Future.delayed(Duration(milliseconds: 300 * (attempt + 1)));
}
throw Exception('Give up');
'''),
          const SizedBox(height: 12),
          _card(text, color, 'UI states', [
            'Loading: show progress indicators with accessible labels.',
            'Empty: show helpful placeholder and action to retry/fetch.',
            'Error: show message, retry button, and diagnostics for dev mode.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.health_and_safety_outlined, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Resilient networking', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
            decoration: BoxDecoration(color: color.surfaceContainerHighest, borderRadius: BorderRadius.circular(8), border: Border.all(color: color.outline.withOpacity(0.3))),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


