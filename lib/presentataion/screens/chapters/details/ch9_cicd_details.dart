import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9CICDDetailsScreen extends StatelessWidget {
  const Ch9CICDDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CI/CD & Releases'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.cloud_done_rounded, 'Automation, Code Signing & Stores'),
          const SizedBox(height: 20),
          _card(text, color, 'Code Signing', [
            'Android: keystore, key.properties, and Gradle config.',
            'iOS: certificates, provisioning profiles, and automatic signing.',
            'Store secrets in CI via encrypted variables; never commit to repo.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'GitHub Actions Workflow', [
            'Use actions/setup-java and subosito/flutter-action for toolchains.',
            'Cache pub and Gradle; run flutter test/analyze before build.',
            'Upload artifacts and create GitHub releases on tags.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Fastlane & Deployment', [
            'Automate screenshots, metadata, and store submissions.',
            'Use lanes for beta (internal) vs production tracks.',
            'Notify teams on release via Slack/Discord integrations.',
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


