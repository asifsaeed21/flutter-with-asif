import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7PostmanDetailsScreen extends StatelessWidget {
  const Ch7PostmanDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Postman & API Testing'),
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
          _card(text, color, 'Workflow', [
            'Create collections and folders for your API.',
            'Use environments for base URLs and tokens.',
            'Write tests in the Tests tab to validate responses.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Pre-request scripts', [
            'Generate timestamps, signatures, or dynamic headers.',
            'Store/retrieve values in environment variables.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Tests', [
            'Assert status codes and JSON schemas.',
            'Save values from responses to env variables for chaining.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Sharing', [
            'Export collections to share with teammates.',
            'Sync via Postman cloud workspaces.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.bug_report_outlined, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Design and test APIs', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


