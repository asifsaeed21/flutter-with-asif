import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class Ch3StatelessStatefulDetailsScreen extends StatefulWidget {
  const Ch3StatelessStatefulDetailsScreen({super.key});

  @override
  State<Ch3StatelessStatefulDetailsScreen> createState() => _Ch3StatelessStatefulDetailsScreenState();
}

class _Ch3StatelessStatefulDetailsScreenState extends State<Ch3StatelessStatefulDetailsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String text) {}

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    const String statelessCode = '';
    const String statefulCode = '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless vs Stateful Widgets'),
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
          children: [
            _buildHeader(color, text),
            const SizedBox(height: 20),
            _buildOverview(color, text),
            const SizedBox(height: 20),
            // Example section removed per request
            _buildLifecycle(color, text),
            const SizedBox(height: 20),
            _buildUseCases(color, text),
            const SizedBox(height: 20),
            _buildCommonMistakes(color, text),
            const SizedBox(height: 20),
            _buildTips(color, text),
            const SizedBox(height: 20),
            _buildSummary(color, text),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ColorScheme color, TextTheme text) {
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
            child: Icon(Icons.compare_arrows, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Choose the right widget for the job',
              style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverview(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Overview', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(
              'StatelessWidget: UI only depends on constructor inputs (immutable). Good for labels, icons, and purely presentational pieces. '
              'StatefulWidget: holds mutable state in its State class; call setState() to trigger rebuilds when data changes (e.g., counters, toggles, async results).',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.85)),
            ),
          ],
        ),
      ),
    );
  }

  // Example widgets removed

  Widget _buildLifecycle(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Lifecycle (Stateful)', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            _lifecycleRow(text, color, 'initState()', 'One-time initialization'),
            _lifecycleRow(text, color, 'didChangeDependencies()', 'Called when dependencies change'),
            _lifecycleRow(text, color, 'build()', 'Renders the UI; can be called often'),
            _lifecycleRow(text, color, 'setState()', 'Triggers a rebuild with updated state'),
            _lifecycleRow(text, color, 'dispose()', 'Cleanup before widget is removed'),
          ],
        ),
      ),
    );
  }

  Widget _lifecycleRow(TextTheme text, ColorScheme color, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(Icons.timelapse, size: 18, color: color.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                Text(subtitle, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCases(ColorScheme color, TextTheme text) {
    final items = <(IconData, String, String)>[
      (Icons.visibility, 'Stateless', 'Static headers, icons, pure decorative elements'),
      (Icons.timer, 'Stateful', 'Counters, toggles, inputs reacting to user events'),
      (Icons.cloud, 'Stateful + async', 'Fetching data then updating the UI'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Practical use-cases', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final (icon, title, desc) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Icon(icon, color: color.primary),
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

  Widget _buildCommonMistakes(ColorScheme color, TextTheme text) {
    final mistakes = <String, String>{
      'Putting heavy work in build()': 'Move to initState() or callbacks; build() can run many times.',
      'Using Stateful when Stateless is enough': 'If UI depends only on inputs, prefer StatelessWidget.',
      'Forgetting dispose()': 'Close controllers/streams/timers to avoid memory leaks.',
      'Calling setState() after dispose()': 'Guard async callbacks with mounted before setState.',
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Common mistakes', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final entry in mistakes.entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.error_outline, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(entry.key, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(entry.value, style: text.bodySmall?.copyWith(color: color.onSurfaceVariant)),
                ])),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _buildTips(ColorScheme color, TextTheme text) {
    final tips = <String>[
      'Extract widgets to keep build() small and readable.',
      'Minimize the area that rebuilds: lift state up or down as needed.',
      'Use ValueListenableBuilder/AnimatedBuilder for granular rebuilds.',
      'Consider state management (Provider/Riverpod/BLoC) for shared state.',
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Pro tips', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final tip in tips)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Icon(Icons.lightbulb, color: color.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(tip, style: text.bodySmall)),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _buildSummary(ColorScheme color, TextTheme text) {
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
                Text(
                  'Use StatelessWidget when UI depends only on input data. '
                  'Use StatefulWidget when UI must react to internal state changes.',
                  style: text.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


