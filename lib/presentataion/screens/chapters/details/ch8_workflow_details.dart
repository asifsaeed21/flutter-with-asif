import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8WorkflowDetailsScreen extends StatelessWidget {
  const Ch8WorkflowDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('End-to-End Workflow'),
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
          _card(text, color, 'Flow overview', [
            'App launches → initialize Firebase.',
            'Auth gate → show sign-in or home.',
            'Home uses streams to render user data and lists.',
            'Mutations use repositories (transactions/batches when needed).',
            'Errors bubble as domain failures → mapped to UI states.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Typical auth gate widget', '''
return StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snap) {
    if (!snap.hasData) return const SignInScreen();
    return const HomeScreen();
  },
);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Environments & configs', [
            'Use multiple Firebase projects (dev/staging/prod).',
            'Generate multiple options files via flutterfire configure.',
            'Switch with flavors or --target main_dev.dart.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Local development', [
            'Use Emulator Suite for Auth/Firestore/Storage.',
            'Seed data and indexes via scripts checked into repo.',
            'Feature flags to toggle experimental features.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Data migrations', [
            'Plan backward-compatible schema changes; deploy in phases.',
            'Write one-off scripts using Admin SDK or Cloud Functions.',
            'Audit and clean up indexes when queries evolve.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'CI/CD pipeline', [
            'Static checks: analyze, format, test.',
            'Integration tests against Emulator Suite.',
            'Build and sign artifacts per flavor.',
            'Gradual rollout and monitor with Crashlytics/Analytics.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'CI steps outline (pseudo)', '''
- setup flutter & java
- flutter pub get
- flutter analyze && flutter test
- start firebase emulators (bg)
- run integration tests pointing to emulator
- flutter build apk --target lib/main_prod.dart
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Release checklist', [
            'Rules locked down; indexes created.',
            'API keys scoped; env vars configured.',
            'App signing, versioning, and privacy policy updated.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.design_services, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('E2E App Workflow', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
}


