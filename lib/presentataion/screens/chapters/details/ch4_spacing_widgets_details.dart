import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

class Ch4SpacingWidgetsDetailsScreen extends StatelessWidget {
  const Ch4SpacingWidgetsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spacing Widgets'),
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
            _sizedBox(text, color),
            const SizedBox(height: 12),
            _padding(text, color),
            const SizedBox(height: 12),
            _spacerExpanded(text, color),
            const SizedBox(height: 12),
            _gapVsPadding(text, color),
            const SizedBox(height: 12),
            _example(text, color),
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
          colors: [
            color.primary.withOpacity(0.92),
            color.primaryContainer.withOpacity(0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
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
            child: Icon(Icons.space_bar, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Control spacing precisely',
              style: text.titleLarge?.copyWith(
                color: color.onPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sizedBox(TextTheme text, ColorScheme color) {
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
                'SizedBox',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Adds fixed width/height or acts as an invisible box.',
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 8),
            _code(text, color, 'const SizedBox(height: 12)'),
          ],
          ),
        ),
      ),
    );
  }

  Widget _padding(TextTheme text, ColorScheme color) {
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
                'Padding',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Inner spacing for a child widget.',
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 8),
            _code(
              text,
              color,
              'Padding(padding: const EdgeInsets.all(16), child: child)',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _spacerExpanded(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.3),
              color.tertiaryContainer.withOpacity(0.2),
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
                'Spacer & Expanded',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Distribute remaining space in Row/Column.',
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 8),
            _CodeExampleCard(
              title: 'Expanded and Spacer together',
              description:
                  'Let text take free space; push trailing \nicon to the end.',
              code: '''
Row(
  children: const [
    Icon(Icons.home),
    SizedBox(width: 12),
    Expanded(child: Text('Address line goes here...')),
    Spacer(),
    Icon(Icons.chevron_right),
  ],
);
''',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _gapVsPadding(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.3),
              color.secondary.withOpacity(0.1),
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
                'Gap vs Padding',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Use SizedBox for gaps between siblings; use Padding for inner spacing of a child.',
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 12),
            _CodeExampleCard(
              title: 'Choosing the right spacing',
              description: 'Demonstrates when to apply \nPadding vs SizedBox.',
              code: '''
// Gap between siblings
Row(children: const [
  Icon(Icons.favorite),
  SizedBox(width: 8),
  Text('Likes'),
]);

// Inner spacing of a single child
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: DecoratedBox(
    decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
    child: const Text('Chip'),
  ),
);
''',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _example(TextTheme text, ColorScheme color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.tips_and_updates, color: color.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Prefer SizedBox for gaps; avoid magic numbers by defining constants.',
              style: text.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    return Container(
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
    );
  }
}

class _CodeExampleCard extends StatefulWidget {
  final String title;
  final String description;
  final String code;

  const _CodeExampleCard({
    required this.title,
    required this.description,
    required this.code,
  });

  @override
  State<_CodeExampleCard> createState() => _CodeExampleCardState();
}

class _CodeExampleCardState extends State<_CodeExampleCard> {
  bool _expanded = true;
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Row(children: [Text(
              widget.description,
              style: text.bodySmall?.copyWith(color: color.onSurfaceVariant),
            ),]),
            const SizedBox(width: 8),
            Row(
              children: [
                Icon(Icons.code, color: color.primary),
                const SizedBox(width: 8),

                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  icon: Icon(
                    _expanded ? Icons.close_fullscreen : Icons.open_in_full,
                    size: 18,
                  ),
                  label: Text(_expanded ? 'Hide code' : 'Show code'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 4),
                TextButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: widget.code));
                    if (!mounted) return;
                    setState(() => _copied = true);
                    await Future.delayed(const Duration(milliseconds: 900));
                    if (!mounted) return;
                    setState(() => _copied = false);
                  },
                  icon: Icon(_copied ? Icons.check : Icons.copy, size: 18),
                  label: Text(_copied ? 'Copied' : 'Copy'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            if (_expanded) ...[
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
                  widget.code,
                  style: text.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: color.onSurface,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
