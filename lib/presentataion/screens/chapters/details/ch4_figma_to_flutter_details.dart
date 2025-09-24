import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

class Ch4FigmaToFlutterDetailsScreen extends StatelessWidget {
  const Ch4FigmaToFlutterDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Figma → Flutter'),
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
            _tokens(text, color),
            const SizedBox(height: 12),
            _constraints(text, color),
            const SizedBox(height: 12),
            _assets(text, color),
            const SizedBox(height: 12),
            _reusables(text, color),
            const SizedBox(height: 12),
            _handoff(text, color),
            const SizedBox(height: 12),
            _spacingSystem(text, color),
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
            child: Icon(
              Icons.design_services,
              color: color.onPrimary,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Translate designs accurately',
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

  Widget _tokens(TextTheme text, ColorScheme color) {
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
                'Design tokens',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Spacing scale (4/8px), corner radii, shadows',
            ),
            _bullet(text, color, 'Typography (font family, sizes, weights)'),
            _bullet(text, color, 'Color palette and semantic mapping'),
            const SizedBox(height: 12),
            _CodeExampleCard(
              title: 'Token usage in ThemeData',
              description:
                  'Map Figma tokens to Flutter Theme \nto keep consistency.',
              code: '''
final radius8 = BorderRadius.circular(8);
const spacing8 = 8.0;

final theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
  cardTheme: CardTheme(shape: RoundedRectangleBorder(borderRadius: radius8)),
);
''',
            ),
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
                'Constraints & layout',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Use Row/Column/Flexible/Expanded to match Figma constraints',
            ),
            _bullet(text, color, 'Keep consistent padding and alignment'),
            const SizedBox(height: 12),
            _CodeExampleCard(
              title: 'Reproducing Figma constraints',
              description:
                  'Match left-right padding and vertical \nrhythm from the design.',
              code: '''
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      SizedBox(height: 16),
      Text('Title', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
      SizedBox(height: 8),
      Text('Subtitle'),
    ],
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

  Widget _assets(TextTheme text, ColorScheme color) {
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
                'Assets & images',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(text, color, 'Export @2x/@3x where required'),
            _bullet(
              text,
              color,
              'Preserve aspect ratios with AspectRatio or fitted widgets',
            ),
            const SizedBox(height: 12),
            _CodeExampleCard(
              title: 'Preserving aspect ratio',
              description: 'Keep images consistent with Figma \ndimensions.',
              code: '''
AspectRatio(
  aspectRatio: 16/9,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.asset('assets/images/profile.jpg', fit: BoxFit.cover),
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

  Widget _reusables(TextTheme text, ColorScheme color) {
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
                'Reusable components',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(text, color, 'Extract repeated UI into small widgets'),
            _bullet(
              text,
              color,
              'Follow single-responsibility; pass data via parameters',
            ),
            const SizedBox(height: 12),
            _CodeExampleCard(
              title: 'Extracting a button from Figma',
              description: 'Create a primary button to reuse \nacross screens.',
              code: '''
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton({super.key, required this.label, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
''',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _handoff(TextTheme text, ColorScheme color) {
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
                'Figma → Flutter handoff',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Use Figma Inspect panel to read spacing, sizes, and font specs',
            ),
            _bullet(
              text,
              color,
              'Name components clearly and mirror that in widget names',
            ),
            _bullet(
              text,
              color,
              'Document states (hover, pressed, disabled) and map to Flutter',
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _spacingSystem(TextTheme text, ColorScheme color) {
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.3),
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
                'Spacing system',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            const SizedBox(height: 8),
            _bullet(
              text,
              color,
              'Adopt 4/8pt grid; stick to multiples for rhythm',
            ),
            _bullet(
              text,
              color,
              'Define constants to avoid magic numbers in code',
            ),
          ],
        ),
      ),
    ));
  }

  Widget _bullet(TextTheme text, ColorScheme color, String s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: color.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              s,
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.9),
              ),
            ),
          ),
        ],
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
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  widget.description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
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
