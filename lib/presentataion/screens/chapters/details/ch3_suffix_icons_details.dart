import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class Ch3SuffixIconsDetailsScreen extends StatelessWidget {
  const Ch3SuffixIconsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String code = '''TextField(
  decoration: InputDecoration(
    labelText: 'Password',
    suffixIcon: Icon(Icons.visibility_off),
    border: OutlineInputBorder(),
  ),
)''';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Suffix Icons Usage'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _overview(text, color),
          const SizedBox(height: 20),
          _code(text, color, code),
          const SizedBox(height: 20),
          _summary(text, color),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.subtitles, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Icons at the end of inputs and widgets', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Suffix icons indicate actions or status, e.g., show/hide password, clear text, or loading states.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('TextField with suffixIcon', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            IconButton(onPressed: () => Clipboard.setData(ClipboardData(text: code)), icon: Icon(Icons.copy, color: color.primary)),
          ]),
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

  Widget _summary(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.primaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(Icons.check_circle, color: color.primary),
        const SizedBox(width: 12),
        Expanded(child: Text('Use suffix icons for concise, discoverable actions aligned to inputs.', style: text.bodyMedium)),
      ]),
    );
  }
}


