import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7JsonParsingDetailsScreen extends StatelessWidget {
  const Ch7JsonParsingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSON Parsing with dart:convert'),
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
          _card(text, color, 'Decode & encode', [
            'jsonDecode(String) -> dynamic (Map/List).',
            'jsonEncode(Object) -> String.',
            'Always validate types at boundaries.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Null-safety & defaults', [
            'Use as Map<String, dynamic>? with null-aware operators.',
            'Provide default values when keys are missing.',
            'Guard against empty strings vs null fields.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Decode list of users', '''
import 'dart:convert';

final json = '{"data":[{"id":1,"email":"a@a.com"}] }';
final map = jsonDecode(json) as Map<String, dynamic>;
final List<dynamic> users = map['data'] as List<dynamic>;
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Nested parsing with safe casts', '''
Map<String, dynamic> asMap(Object? v) => v is Map<String, dynamic> ? v : <String, dynamic>{};
String asString(Object? v, [String fallback = '']) => v is String ? v : fallback;

final root = asMap(jsonDecode(source));
final user = asMap(root['user']);
final email = asString(user['email']);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Defensive parsing', [
            'Use as Map<String, dynamic>? and null checks.',
            'Provide defaults when keys are missing.',
            'Fail fast with helpful errors in dev builds.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Custom converters', [
            'Dates: parse ISO-8601 strings with DateTime.parse and toIso8601String.',
            'Numbers: handle int/double variability from APIs.',
            'Enums: map strings to enum values with fallback Unknown.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.data_object, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Working with JSON safely', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


