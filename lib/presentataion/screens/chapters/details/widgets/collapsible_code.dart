import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CollapsibleCode extends StatefulWidget {
  final String title;
  final String code;
  final bool initiallyExpanded;

  const CollapsibleCode({super.key, required this.title, required this.code, this.initiallyExpanded = false});

  @override
  State<CollapsibleCode> createState() => _CollapsibleCodeState();
}

class _CollapsibleCodeState extends State<CollapsibleCode> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  void _copy() {
    Clipboard.setData(ClipboardData(text: widget.code));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Code copied'), duration: Duration(seconds: 2), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: _expanded ? 'Collapse' : 'Expand',
                  onPressed: () => setState(() => _expanded = !_expanded),
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more, color: color.primary),
                ),
                IconButton(
                  tooltip: 'Copy code',
                  onPressed: _copy,
                  icon: Icon(Icons.copy, color: color.primary),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: _CollapsedPreview(code: widget.code, text: text, color: color),
              secondChild: _ExpandedCode(code: widget.code, text: text, color: color),
              crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ),
      ),
    );
  }
}

class _CollapsedPreview extends StatelessWidget {
  final String code;
  final TextTheme text;
  final ColorScheme color;
  const _CollapsedPreview({required this.code, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    final lines = code.split('\n');
    final preview = lines.take(6).join('\n');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.outline.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SelectableText(
            preview,
            style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface),
          ),
          if (lines.length > 6) ...[
            const SizedBox(height: 6),
            Text('... tap to expand', style: text.labelSmall?.copyWith(color: color.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }
}

class _ExpandedCode extends StatelessWidget {
  final String code;
  final TextTheme text;
  final ColorScheme color;
  const _ExpandedCode({required this.code, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 280),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.outline.withOpacity(0.3)),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: SelectableText(
            code,
            style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface),
          ),
        ),
      ),
    );
  }
}


