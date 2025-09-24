import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/collapsible_code.dart';

class Ch3CoreWidgetsDetailsScreen extends StatefulWidget {
  const Ch3CoreWidgetsDetailsScreen({super.key});

  @override
  State<Ch3CoreWidgetsDetailsScreen> createState() => _Ch3CoreWidgetsDetailsScreenState();
}

class _Ch3CoreWidgetsDetailsScreenState extends State<Ch3CoreWidgetsDetailsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code copied to clipboard!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String sampleCode = '''Scaffold(
  appBar: AppBar(title: const Text('Core Widgets')),
  body: Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Text('Hello'),
        SizedBox(height: 8),
        Icon(Icons.favorite, color: Colors.pink),
      ],
    ),
  ),
)''';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Core Widgets'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _header(color, text),
            const SizedBox(height: 20),
            _widgetGrid(color, text),
            const SizedBox(height: 20),
            _codeExample(color, text, sampleCode),
            const SizedBox(height: 20),
            _bestPractices(color, text),
            const SizedBox(height: 20),
            _commonConfusions(color, text),
            const SizedBox(height: 20),
            _detailedExplanations(color, text),
            const SizedBox(height: 20),
            _summary(color, text),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _header(ColorScheme color, TextTheme text) {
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
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.onPrimary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.widgets, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Meet the building blocks of Flutter UIs',
              style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailedExplanations(ColorScheme color, TextTheme text) {
    final details = <(String, String)>[
      ('Text', 'Displays styled strings. Use Text.rich for spans; control overflow with maxLines/ellipsis; set semantics for accessibility.'),
      ('Row', 'Horizontal layout. mainAxisAlignment controls spacing; crossAxisAlignment controls vertical alignment. Use Expanded/Flexible to avoid overflow.'),
      ('Column', 'Vertical layout. Same alignment rules; wrap long content in SingleChildScrollView or ListView.'),
      ('Expanded', 'Takes remaining space inside Row/Column; flex shares space among siblings.'),
      ('Flexible', 'Like Expanded but child can size itself within available space.'),
      ('ListView', 'Scrollable list; prefer builder/Separated for performance; use itemExtent when fixed height.'),
      ('Stack', 'Overlapping layout; use Positioned to pin; ensure responsiveness with Align/FractionallySizedBox.'),
      ('GridView', 'Scrollable grid; use SliverGridDelegateWithFixedCrossAxisCount or WithMaxCrossAxisExtent.'),
      ('SizedBox', 'Fixed width/height or spacing. Prefer over Container when only size is needed.'),
      ('Icon', 'Shows icons; use semantic labels for screen readers; harmonize color with theme.'),
      ('Padding', 'Inner spacing. For external spacing, use SizedBox or apply Padding to parent.'),
      ('Align', 'Positions child inside itself using Alignment; handy within Stack or containers.'),
      ('Center', 'Shortcut for Align(alignment: Alignment.center).'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Detailed explanations', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, desc) in details)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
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

  Widget _commonConfusions(ColorScheme color, TextTheme text) {
    final items = <(String, String)>[
      ('Padding vs Margin', 'Flutter uses Padding; outer spacing is via Padding on parent or SizedBox.'),
      ('Expanded vs Flexible', 'Expanded forces child to take remaining space; Flexible lets it share based on flex.'),
      ('Row overflows', 'Use Expanded/Flexible, or wrap content in Flexible widgets or SingleChildScrollView.'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Common confusions', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (title, desc) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.help_outline, color: color.primary),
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

  Widget _widgetGrid(ColorScheme color, TextTheme text) {
    final items = <_CoreItem>[
      _CoreItem('Text', Icons.text_fields, 'Display styled strings'),
      _CoreItem('Icon', Icons.star, 'Material icons'),
      _CoreItem('Row', Icons.view_stream, 'Horizontal layout'),
      _CoreItem('Column', Icons.view_agenda, 'Vertical layout'),
      _CoreItem('Expanded', Icons.open_in_full, 'Flex child that expands'),
      _CoreItem('SizedBox', Icons.crop_square, 'Fixed space or size'),
      _CoreItem('Center', Icons.center_focus_strong, 'Center child'),
      _CoreItem('Padding', Icons.margin, 'Add inner spacing'),
      _CoreItem('Align', Icons.align_horizontal_center, 'Align within parent'),
      _CoreItem('ListView', Icons.list, 'Scrollable list'),
      _CoreItem('GridView', Icons.grid_view, 'Scrollable grid'),
      _CoreItem('Stack', Icons.layers, 'Overlap children'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.4,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return Container(
              decoration: BoxDecoration(
                color: color.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.outline.withOpacity(0.15)),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(item.icon, color: color.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.title,
                        style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _codeExample(ColorScheme color, TextTheme text, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Example', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          CollapsibleCode(title: 'Show code', code: code),
        ]),
      ),
    );
  }

  Widget _bestPractices(ColorScheme color, TextTheme text) {
    final items = <(IconData, String)>[
      (Icons.tune, 'Prefer composition over deeply nested widgets; extract helpers'),
      (Icons.text_fields, 'Use TextTheme for consistent typography'),
      (Icons.color_lens, 'Use ColorScheme to keep colors consistent'),
      (Icons.accessibility, 'Ensure tappable targets have sufficient size'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Best practices', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (icon, tip) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Icon(icon, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(tip, style: text.bodySmall?.copyWith(color: color.onSurface))),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _summary(ColorScheme color, TextTheme text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: color.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Summary', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
                const SizedBox(height: 6),
                Text('Master Text, Row, Column, and layout helpers to build any UI.', style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoreItem {
  final String title;
  final String subtitle;
  final IconData icon;
  _CoreItem(this.title, this.icon, this.subtitle);
}


