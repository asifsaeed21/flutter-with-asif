import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch3WidgetTreeDetailsScreen extends StatelessWidget {
  const Ch3WidgetTreeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Tree'),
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
            _diagram(text, color),
            const SizedBox(height: 20),
            _explanation(text, color),
            const SizedBox(height: 20),
            _dataFlow(text, color),
            const SizedBox(height: 20),
            _performance(text, color),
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
            child: Icon(Icons.account_tree, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Understand the hierarchy and composition of widgets',
              style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _diagram(TextTheme text, ColorScheme color) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Visual Hierarchy', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _treeRow(text, color, 'MaterialApp'),
                  _treeIndent(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _treeRow(text, color, 'Scaffold'),
                        _treeIndent(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _treeRow(text, color, 'AppBar'),
                              _treeRow(text, color, 'Body'),
                              _treeIndent(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _treeRow(text, color, 'Column'),
                                    _treeIndent(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _treeRow(text, color, 'Text'),
                                          _treeRow(text, color, 'Row'),
                                          _treeIndent(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                _treeRow(text, color, 'Icon'),
                                                _treeRow(text, color, 'Text'),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _treeRow(TextTheme text, ColorScheme color, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(Icons.circle, size: 10, color: color.primary),
          const SizedBox(width: 8),
          Text(title, style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _treeIndent({required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: child,
    );
  }

  Widget _explanation(TextTheme text, ColorScheme color) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Concept', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(
              'Every Flutter app is a tree of widgets. Parents pass data down to children, and '
              'children can communicate events up. Layout is achieved by composing simple widgets '
              'into more complex structures.',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85)),
            ),
            const SizedBox(height: 12),
            Text('Tip: Keep widgets small and reusable.', style: text.bodySmall?.copyWith(color: color.primary)),
          ],
        ),
      ),
    );
  }

  Widget _dataFlow(TextTheme text, ColorScheme color) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Data flow', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Props down: parents pass data via constructor parameters. Events up: children call callbacks to notify parents.', style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85))),
          const SizedBox(height: 8),
          Text('State lifting: move state to the closest common ancestor that needs to read or change it.', style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ]),
      ),
    );
  }

  Widget _performance(TextTheme text, ColorScheme color) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Performance tips', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _perfRow(text, color, 'Extract widgets', 'Smaller widgets rebuild faster and can be reused.'),
          _perfRow(text, color, 'Use const constructors', 'Const widgets are canonicalized and not rebuilt.'),
          _perfRow(text, color, 'Keys', 'Use keys to preserve state when reordering children.'),
        ]),
      ),
    );
  }

  Widget _perfRow(TextTheme text, ColorScheme color, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(children: [
        Icon(Icons.speed, color: color.primary),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          Text(desc, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
        ])),
      ]),
    );
  }

  Widget _summary(TextTheme text, ColorScheme color) {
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
                Text('Build UIs by composing widgets in a parent-child hierarchy.', style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


