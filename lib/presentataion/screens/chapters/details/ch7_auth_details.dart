import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7AuthDetailsScreen extends StatelessWidget {
  const Ch7AuthDetailsScreen({super.key});

  get token => null;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Authentication & Headers'),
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
          _card(text, color, 'Approaches', [
            'API keys, Basic, Bearer (JWT/OAuth2).',
            'Attach Authorization header to each request.',
            'Rotate tokens and handle refresh flows securely.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Bearer header', '''
final headers = {'Authorization': 'Bearer $token', 'Accept': 'application/json'};
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Storage', [
            'Use flutter_secure_storage for secrets on device.',
            'Never commit tokens to source control.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'OAuth2 & refresh', [
            'Persist access and refresh tokens; refresh on 401/expiry.',
            'Use a synchronized refresh flow to avoid token stampedes.',
            'Backends should implement short-lived access tokens.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Refresh flow sketch', '''
if (res.statusCode == 401 && hasRefreshToken) {
  await refreshTokenOnce(); // ensure single inflight refresh
  retryOriginalRequest();
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Transport security', [
            'Always use HTTPS; reject invalid certificates in prod.',
            'Consider certificate pinning (http overrides or dio interceptors).',
            'Strip sensitive data from logs and crash reports.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.vpn_key_outlined, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Secure your requests', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


