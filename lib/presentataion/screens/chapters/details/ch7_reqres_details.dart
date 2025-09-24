import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7ReqresDetailsScreen extends StatelessWidget {
  const Ch7ReqresDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Using reqres.in Sample API'),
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
          _card(text, color, 'Endpoints', [
            'GET https://reqres.in/api/users?page=1',
            'GET https://reqres.in/api/users/2',
            'POST https://reqres.in/api/users',
            'DELETE https://reqres.in/api/users/2',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'List users (GET)', '''
final res = await http.get(Uri.parse('https://reqres.in/api/users?page=1'));
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Create user (POST)', '''
final res = await http.post(Uri.parse('https://reqres.in/api/users'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({'name': 'morpheus', 'job': 'leader'}),
);
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Delete user (DELETE)', '''
final res = await http.delete(Uri.parse('https://reqres.in/api/users/2'));
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Use it for demos only; data resets on the server.',
            'Check docs for delayed responses to test loaders.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.api, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Practice with a real API', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


