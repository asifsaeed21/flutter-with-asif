import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9DesktopWebDetailsScreen extends StatelessWidget {
  const Ch9DesktopWebDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desktop & Web Considerations'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.web_rounded, 'Platform constraints & best practices'),
          const SizedBox(height: 20),
          _card(text, color, 'Desktop UX & Windows', [
            'Support window resizing; use LayoutBuilder and responsive breakpoints.',
            'Use menus, keyboard shortcuts, and system conventions.',
            'File system access via file_picker and path_provider.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Web Constraints', [
            'CanvasKit vs HTML renderers; pick based on animations/text needs.',
            'SEO basics: prerender critical content or provide server-rendered landing.',
            'PWA setup: offline caching, icons, and service worker updates.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Routing & Links', [
            'Use path URL strategy; keep routes shareable and stable.',
            'Open external links safely with url_launcher (noopener/noreferrer).',
            'Handle browser back/forward with proper route state restoration.',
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


