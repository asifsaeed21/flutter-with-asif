import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/collapsible_code.dart';
import 'package:go_router/go_router.dart';

class Ch3MaterialAppCommonDetailsScreen extends StatelessWidget {
  const Ch3MaterialAppCommonDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String code = '''MaterialApp(
  title: 'My App',
  theme: ThemeData(useMaterial3: true),
  home: const Scaffold(body: Center(child: Text('Hello'))),
)''';

    return Scaffold(
      appBar: AppBar(
        title: const Text('MaterialApp & Common Widgets'),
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
          _capabilities(text, color),
          const SizedBox(height: 20),
          _navigationBasics(text, color),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.mobile_friendly, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('App root and app-wide configuration', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _navigationBasics(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Navigation basics', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Navigator 2.0 libraries (like go_router) define routes at the app root. Use context.go() to replace and context.push() to stack pages.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
          const SizedBox(height: 8),
          Text('Back navigation pops the current route; keep screens small and focused so stacks remain shallow.', style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ]),
      ),
    );
  }

  Widget _capabilities(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Capabilities', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _capRow(text, color, 'Navigation', 'Navigator 2.0 (e.g., go_router) integrates at top-level'),
          _capRow(text, color, 'Theming', 'Provide ThemeData and ColorScheme for consistent UI'),
          _capRow(text, color, 'Localization', 'Set locales, supportedLocales, localizationsDelegates'),
          _capRow(text, color, 'Debug banners', 'Hide/show banner with debugShowCheckedModeBanner'),
        ]),
      ),
    );
  }

  Widget _capRow(TextTheme text, ColorScheme color, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(children: [
        Icon(Icons.check, color: color.primary),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ])),
      ]),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Overview', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('MaterialApp provides navigation, themes, localization, and more. Common widgets: Scaffold, AppBar, Text, Button, ListView, Icon, and Image.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
        ]),
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Minimal setup', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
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
        Expanded(child: Text('Configure MaterialApp once; compose screens with common widgets.', style: text.bodyMedium)),
      ]),
    );
  }
}


