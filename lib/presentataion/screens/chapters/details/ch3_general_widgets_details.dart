import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch3GeneralWidgetsDetailsScreen extends StatelessWidget {
  const Ch3GeneralWidgetsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('General Widgets Overview'),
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
            _commonList(text, color),
            const SizedBox(height: 20),
            _detailedList(text, color),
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
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.view_module, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text('A tour of useful widgets', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _overview(TextTheme text, ColorScheme color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Flutter provides a rich catalog of widgets for layout, input, animation, and more. '
          'Here are commonly used ones you will reach for daily.',
          style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85)),
        ),
      ),
    );
  }

  Widget _commonList(TextTheme text, ColorScheme color) {
    final items = <(IconData, String, String)>[
      (Icons.smart_button, 'ElevatedButton', 'Call to action with elevation'),
      (Icons.text_fields, 'TextField', 'User text input'),
      (Icons.image, 'Image', 'Display images from asset/network'),
      (Icons.switch_left, 'Switch', 'Toggle boolean values'),
      (Icons.check_box, 'Checkbox', 'Multiple selection'),
      (Icons.radio_button_checked, 'Radio', 'Single selection'),
      (Icons.menu, 'Drawer', 'Side navigation'),
      (Icons.tab, 'TabBar', 'Top tab navigation'),
      (Icons.snippet_folder, 'Card', 'Surface with rounded corners and elevation'),
      (Icons.child_friendly_outlined, 'Chip', 'Compact elements representing attributes'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            for (final (icon, title, subtitle) in items)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: color.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  Icon(icon, color: color.primary),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                    Text(subtitle, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                  ])),
                ]),
              ),
          ],
        ),
      ),
    );
  }

  Widget _detailedList(TextTheme text, ColorScheme color) {
    final items = <(String, String)>[
      ('ElevatedButton', 'Primary action button with elevation. Prefer FilledButton in Material 3 for modern look.'),
      ('TextButton', 'Low-emphasis button. Use for secondary actions without elevation.'),
      ('OutlinedButton', 'Button with outline. Good for neutral actions next to a primary button.'),
      ('TextField', 'Text input control. Manage with a controller; secure fields use obscureText.'),
      ('Image', 'Display images from assets, network, memory, or file. Use fit and alignment.'),
      ('Switch/Checkbox/Radio', 'Boolean or selection controls. Keep state in widget and sync with UI.'),
      ('Drawer', 'Side panel navigation for less-frequent destinations.'),
      ('TabBar/TabBarView', 'Top tab navigation with swipeable content.'),
      ('Card', 'Container with rounded corners and elevation for grouping content.'),
      ('Chip', 'Compact representations of attributes, filters, or actions.'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Detailed explanations', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, desc) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                ])),
              ]),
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
        Expanded(child: Text('Pick widgets by behavior first, then style using theming and composition.', style: text.bodyMedium)),
      ]),
    );
  }
}


