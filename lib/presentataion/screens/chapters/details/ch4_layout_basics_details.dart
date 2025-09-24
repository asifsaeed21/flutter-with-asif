import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

class Ch4LayoutBasicsDetailsScreen extends StatelessWidget {
  const Ch4LayoutBasicsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout & UI Components'),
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
            _principles(text, color),
            const SizedBox(height: 20),
            _constraints(text, color),
            const SizedBox(height: 20),
            _rowColumnStack(text, color),
            const SizedBox(height: 20),
            _commonLayouts(text, color),
            const SizedBox(height: 20),
            _antiPatterns(text, color),
            const SizedBox(height: 20),
            _troubleshooting(text, color),
            const SizedBox(height: 20),
            _tips(text, color),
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
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.view_quilt, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Everything is a widget', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _principles(TextTheme text, ColorScheme color) {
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
                'Core principles',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Compose UIs by nesting small widgets.'),
              _bullet(text, color, 'Keep widgets focused; extract reusable pieces.'),
              _bullet(text, color, 'Prefer immutable StatelessWidget where possible.'),
              _bullet(text, color, 'Use StatefulWidget for local, ephemeral state.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _constraints(TextTheme text, ColorScheme color) {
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
                'Constraints → Sizes → Positions',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Parents pass constraints down; children pick a size within them.'),
              _bullet(text, color, 'Child reports its size up; parent places the child.'),
              const SizedBox(height: 12),
              _CodeExampleCard(
                title: 'Common constraint patterns',
                description: 'Frequently used building blocks for \nsizing and placing widgets.',
                code: '''
// Fixed spacing
const SizedBox(height: 8);

// Inner padding
Padding(
  padding: const EdgeInsets.all(16),
  child: child,
);

// Manual alignment within available space
Align(
  alignment: Alignment.centerRight,
  child: child,
);

// Cap width on large screens (responsive)
ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 600),
  child: child,
);
''',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rowColumnStack(TextTheme text, ColorScheme color) {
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
                'Row, Column, Stack',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Row: horizontal layout with mainAxis/ crossAxis controls.'),
              _bullet(text, color, 'Column: vertical layout; prefer ListView for long content.'),
              _bullet(text, color, 'Stack: overlap children; position with Positioned.'),
              const SizedBox(height: 12),
          _CodeExampleCard(
            title: 'Typical Row header',
            description: 'Distribute items with spaceBetween \nwhile keeping alignment tidy.',
            code: '''
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Icon(Icons.home),
    Text('Title'),
    Icon(Icons.more_vert),
  ],
);
''',
          ),
          const SizedBox(height: 12),
          _CodeExampleCard(
            title: 'Stack with Positioned',
            description: 'Overlay a badge on top of an avatar \nusing Stack.',
            code: '''
Stack(
  clipBehavior: Clip.none,
  children: [
    const CircleAvatar(radius: 24, backgroundImage: AssetImage('assets/images/profile.jpg')),
    Positioned(
      right: -2,
      bottom: -2,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.green,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
      ),
    ),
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

  Widget _commonLayouts(TextTheme text, ColorScheme color) {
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
                'Common layout recipes',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
              const SizedBox(height: 8),
              _bullet(text, color, 'Two-column: leading content + trailing actions using Row and Spacer.'),
              _bullet(text, color, 'Form pages: ListView + padding + SizedBox gaps between fields.'),
              _bullet(text, color, 'Centered fixed-width content for tablets/desktop using ConstrainedBox.'),
              const SizedBox(height: 12),
          _CodeExampleCard(
            title: 'Centered constrained body',
            description: 'Great baseline for responsive pages \non wide screens.',
            code: '''
Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 640),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: child,
    ),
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

  Widget _antiPatterns(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.errorContainer.withOpacity(0.3),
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
                'Common pitfalls (and fixes)',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
          const SizedBox(height: 8),
          _bullet(text, color, 'Overflow on small screens → wrap text or use Flexible/Expanded.'),
          _bullet(text, color, 'Deeply nested Rows/Columns → extract widgets or use LayoutBuilder.'),
          _bullet(text, color, 'Magic numbers for spacing → define constants or use SizedBox.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _troubleshooting(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.3),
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
                'Troubleshooting techniques',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
          const SizedBox(height: 8),
          _bullet(text, color, 'Turn on debugPaintSizeEnabled to visualize constraints.'),
          _bullet(text, color, 'Wrap content with ColoredBox or Container to see bounds.'),
          _bullet(text, color, 'Use LayoutBuilder to log incoming constraints.'),
          const SizedBox(height: 12),
          _CodeExampleCard(
            title: 'Quick constraints logger',
            description: 'Print constraints to debug console \nwhen building.',
            code: '''
LayoutBuilder(
  builder: (context, constraints) {
    debugPrint('maxW: \\, maxH: \\');
    return child;
  },
);
''',
          ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tips(TextTheme text, ColorScheme color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.primaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(Icons.lightbulb, color: color.primary),
        const SizedBox(width: 12),
        Expanded(child: Text('Design mobile-first. Extract widgets early. Keep trees shallow.', style: text.bodyMedium)),
      ]),
    );
  }

  Widget _bullet(TextTheme text, ColorScheme color, String s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.check_circle, color: color.primary, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(s, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.9)))),
      ]),
    );
  }

  Widget _code(TextTheme text, ColorScheme color, String code) {
    // Kept for backward compatibility where used; prefer _CodeExampleCard.
    return Container(
      margin: const EdgeInsets.only(top: 8),
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.surfaceContainerHighest, borderRadius: BorderRadius.circular(8), border: Border.all(color: color.outline.withOpacity(0.3))),
      child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
    );
  }
}



class _CodeExampleCard extends StatefulWidget {
  final String title;
  final String description;
  final String code;

  const _CodeExampleCard({required this.title, required this.description, required this.code});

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
                    style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Row(
              children: [
                Text(
                  widget.description,
                  style: text.bodySmall?.copyWith(color: color.onSurfaceVariant),
                ),
              ],
            ),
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
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                  icon: Icon(
                    _copied ? Icons.check : Icons.copy,
                    size: 18,
                  ),
                  label: Text(_copied ? 'Copied' : 'Copy'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),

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

