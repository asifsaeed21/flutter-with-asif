import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch5DeepLinksDetailsScreen extends StatelessWidget {
  const Ch5DeepLinksDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deep Links & Web URLs'),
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
          _bullets(text, color, 'Concepts', const [
            'Open app via custom scheme or universal/app links',
            'Map incoming URL to route path',
            'Support web URLs for Flutter web',
          ]),
          const SizedBox(height: 12),
          _code(text, color, '''
// go_router parses browser URL on web automatically
// On Android: configure intent-filters or App Links (assetlinks.json)
// On iOS: set up Universal Links / Associated Domains

// Example route for deep link
GoRoute(
  path: '/product/:id',
  builder: (context, state) => ProductScreen(id: state.pathParameters['id']),
);
'''),
          const SizedBox(height: 12),
          _bullets(text, color, 'Android setup (summary)', const [
            'Add intent-filter in AndroidManifest for https scheme and host',
            'Publish assetlinks.json for verified app links',
            'Test with adb and device browser',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'iOS setup (summary)', const [
            'Enable Associated Domains capability',
            'Host apple-app-site-association file',
            'Test with Notes app or Safari deep link',
          ]),
          const SizedBox(height: 12),
          _bullets(text, color, 'Best practices', const [
            'Keep deep link paths stable and documented',
            'Handle unknown or missing IDs with a friendly error page',
            'Log incoming URLs for diagnostics',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.link, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Handle URLs across platforms', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
          Text('Notes', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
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


