import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch4ImportantWidgetsDetailsScreen extends StatelessWidget {
  const Ch4ImportantWidgetsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Important UI Components'),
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
          _group(text, color, 'Basics', [
            _tile(text, color, Icons.text_fields, 'Text', 'Display styled text on screen'),
            _tile(text, color, Icons.image, 'Image', 'Asset and network images'),
            _tile(text, color, Icons.smart_button, 'Icon', 'Material and custom icons'),
          ]),
          const SizedBox(height: 12),
          _group(text, color, 'Layout', [
            _tile(text, color, Icons.view_stream, 'Row / Column', 'Horizontal and vertical layout'),
            _tile(text, color, Icons.layers, 'Stack', 'Overlapping children with Positioned'),
            _tile(text, color, Icons.crop_square, 'Container / Card', 'Box model with decoration'),
          ]),
          const SizedBox(height: 12),
          _group(text, color, 'Lists', [
            _tile(text, color, Icons.list_alt, 'ListView', 'Scrollable list of widgets'),
            _tile(text, color, Icons.grid_view, 'GridView', 'Scrollable grid of widgets'),
            _tile(text, color, Icons.data_array, 'ListTile', 'Standard row with leading/trailing'),
          ]),
          const SizedBox(height: 12),
          _example(text, color),
          const SizedBox(height: 40),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.widgets, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Know your core widgets', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _group(TextTheme text, ColorScheme color, String title, List<Widget> children) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(TextTheme text, ColorScheme color, IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        Icon(icon, color: color.primary),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          Text(subtitle, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ])),
      ]),
    );
  }

  Widget _example(TextTheme text, ColorScheme color) {
    const code = '''Row(
  children: const [
    Icon(Icons.favorite, color: Colors.red),
    SizedBox(width: 8),
    Text('Favorites', style: TextStyle(fontWeight: FontWeight.w600)),
  ],
)''';
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.3),
              color.primaryContainer.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Example',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.outline.withOpacity(0.3)),
                ),
                child: SelectableText(
                  code,
                  style: text.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: color.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


