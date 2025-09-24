import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7HttpBasicsDetailsScreen extends StatelessWidget {
  const Ch7HttpBasicsDetailsScreen({super.key});

  get token => null;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('http Package Basics'),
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
          _card(text, color, 'Setup', [
            'Add http: ^1.x to pubspec.yaml and run flutter pub get.',
            'Import: import \u007b http as http \u007d from package:http/http.dart.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Building URIs', [
            'Use Uri.https(host, path, queryParameters) to avoid manual string concat.',
            'Always percent-encode query values via Uri helpers.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'GET example', '''
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchUsers() async {
  final uri = Uri.parse('https://reqres.in/api/users?page=1');
  final res = await http.get(uri).timeout(const Duration(seconds: 10));
  if (res.statusCode == 200) {
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return body['data'] as List<dynamic>;
  }
  throw Exception('Failed with status: ');
}
'''),
          const SizedBox(height: 12),
          _example(text, color, 'POST example', '''
final uri = Uri.parse('https://reqres.in/api/users');
final res = await http.post(uri,
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({'name': 'morpheus', 'job': 'leader'}),
);
'''),
          const SizedBox(height: 12),
          _example(text, color, 'PUT/PATCH/DELETE examples', '''
await http.put(Uri.parse('https://example/api/users/1'), body: jsonEncode({...}));
await http.patch(Uri.parse('https://example/api/users/1'), body: jsonEncode({'name': 'Neo'}));
await http.delete(Uri.parse('https://example/api/users/1'));
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Custom BaseClient', [
            'Extend http.BaseClient to inject headers (auth), logging, timeouts.',
            'Reuse a single client; close it in dispose() or at app shutdown.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'BaseClient snippet', '''
class AuthClient extends http.BaseClient {
  final http.Client _inner;
  final String token;
  AuthClient(this._inner, this.token);
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $token';
    return _inner.send(request).timeout(const Duration(seconds: 12));
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Tips', [
            'Always set timeouts to avoid hangs.',
            'Prefer Uri for building query parameters.',
            'Use try/catch and surface friendly messages to UI.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.http, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Make HTTP requests', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


