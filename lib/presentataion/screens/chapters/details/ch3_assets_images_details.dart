import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/collapsible_code.dart';

class Ch3AssetsImagesDetailsScreen extends StatelessWidget {
  const Ch3AssetsImagesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String pubspecSnippet = '''flutter:
  assets:
    - assets/images/
''';

    const String widgetSnippet = '''// Asset image
Image.asset('assets/images/logo.png', width: 120);

// Network image
Image.network(
  'https://picsum.photos/300',
  width: 120,
  loadingBuilder: (context, child, progress) =>
      progress == null ? child : const CircularProgressIndicator(),
  errorBuilder: (context, error, stack) => const Icon(Icons.broken_image),
);''';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assets & Network Images'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(text, color),
            const SizedBox(height: 20),
            _overview(text, color),
            const SizedBox(height: 20),
            _codeCard(text, color, 'pubspec.yaml', pubspecSnippet),
            const SizedBox(height: 12),
            _codeCard(text, color, 'Using Image widgets', widgetSnippet),
            const SizedBox(height: 20),
            _summary(text, color),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(Icons.image, color: color.onPrimary, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text('Load images from assets and the web', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Declare asset paths in pubspec, then use Image.asset(). For remote images, use Image.network() with loading/error builders for better UX.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
      ),
    );
  }

  Widget _codeCard(TextTheme text, ColorScheme color, String title, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          CollapsibleCode(title: 'Show code', code: code),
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
        Expanded(child: Text('Declare assets once, handle network image loading and errors gracefully.', style: text.bodyMedium)),
      ]),
    );
  }
}


