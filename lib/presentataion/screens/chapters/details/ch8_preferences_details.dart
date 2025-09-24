import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8PreferencesDetailsScreen extends StatelessWidget {
  const Ch8PreferencesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preferences & Secure Storage'),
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
          _card(text, color, 'Use cases', [
            'Flags and simple settings → shared_preferences.',
            'Tokens and secrets → flutter_secure_storage.',
            'Serialize complex objects to JSON strings when needed.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Key management', [
            'Centralize keys in one place to avoid collisions.',
            'Use prefixes/namespaces per feature (e.g., user.theme).',
            'Avoid leaking PII in keys or values.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'SharedPreferences example', '''
final prefs = await SharedPreferences.getInstance();
await prefs.setBool('seenOnboarding', true);
final seen = prefs.getBool('seenOnboarding') ?? false;
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Store complex object (JSON)', '''
class Settings { final String theme; Settings(this.theme);
  Map<String, dynamic> toJson() => {'theme': theme};
  factory Settings.fromJson(Map<String, dynamic> j) => Settings(j['theme'] as String);
}

final prefs = await SharedPreferences.getInstance();
final json = jsonEncode(Settings('dark').toJson());
await prefs.setString('app.settings', json);
final stored = prefs.getString('app.settings');
final settings = stored != null ? Settings.fromJson(jsonDecode(stored)) : Settings('light');
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Secure storage example', '''
final storage = const FlutterSecureStorage();
await storage.write(key: 'access_token', value: token);
final token = await storage.read(key: 'access_token');
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Security caveats', [
            'On Android <23, secure storage may use fallback; consider biometrics.',
            'On web, storage semantics differ; avoid storing secrets client-side.',
            'Always clear secrets on logout and when user is deleted.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Migrations & clearing', [
            'Provide versioned schema for preferences to migrate safely.',
            'Use remove() or clear() cautiously; scope to prefix.',
            'Backup/restore with user opt-in only.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.save_alt, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Local Storage', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


