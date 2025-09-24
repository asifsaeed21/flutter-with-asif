import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter4Screen extends StatefulWidget {
  const Chapter4Screen({super.key});

  @override
  State<Chapter4Screen> createState() => _Chapter4ScreenState();
}

class _Chapter4ScreenState extends State<Chapter4Screen> {
  final ScrollController _scrollController = ScrollController();

  final Map<String, bool> _expanded = {
    'layoutBasics': false,
    'importantWidgets': false,
    'spacingWidgets': false,
    'widgetInspection': false,
    'animationsStyling': false,
    'figmaToFlutter': false,
    'layoutImportance': false,
  };

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 4: Layout & UI Components'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/learning'),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(color, text)
                .animate()
                .fadeIn(duration: 500.ms)
                .slideY(begin: -0.15, end: 0),
            const SizedBox(height: 20),

            _NavigationCard(
              icon: Icons.view_quilt,
              title: 'Layout and UI Components in Flutter',
              summary:
                  'Understand how Flutter builds UIs with widgets, composition, and layout constraints.',
              route: '/chapter/4/layout-basics',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.8),
                color.tertiary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.widgets,
              title: 'Most Important UI Components (with examples)',
              summary: 'Explore the core building blocks you will use every day.',
              route: '/chapter/4/important-widgets',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.8),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.space_bar,
              title: 'How to Use Spacing Widgets',
              summary:
                  'Master spacing with SizedBox, Padding, Spacer and Expanded for responsive layouts.',
              route: '/chapter/4/spacing-widgets',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.75),
                color.secondaryContainer.withOpacity(0.7),
              ],
            ).animate().fadeIn(delay: 350.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.bug_report,
              title: 'Widget Inspection Techniques',
              summary:
                  'Use Flutter DevTools, Widget Inspector and debug flags to analyze layout.',
              route: '/chapter/4/widget-inspection',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.animation,
              title: 'Managing Animations and Styling',
              summary:
                  'Smooth micro-interactions with animations; keep styling consistent via Theme.',
              route: '/chapter/4/animations-styling',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.10),
                color.secondaryContainer.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 550.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.design_services,
              title: 'Designing Flutter UI based on Figma Design',
              summary:
                  'Translate Figma frames to Flutter widgets with consistent spacing and typography.',
              route: '/chapter/4/figma-to-flutter',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.8),
                color.tertiary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 650.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.architecture,
              title: 'Importance of Layout with Widgets in Flutter Apps',
              summary:
                  'Good layout improves usability, accessibility, and maintainability across screens.',
              route: '/chapter/4/layout-importance',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.8),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 750.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  void _toggle(String key) {}

  Widget _buildHeader(ColorScheme color, TextTheme text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.primary.withOpacity(0.95),
            color.primaryContainer.withOpacity(0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.22),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.onPrimary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.view_compact, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Build Beautiful Layouts in Flutter',
                  style: text.titleLarge?.copyWith(
                    color: color.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Learn layout techniques, essential widgets, spacing, inspection tools, animations, and how to translate Figma to Flutter.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLayoutBasicsDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Key ideas:'),
        SizedBox(height: 8),
        _DetailBullet('Everything is a widget: layout, styling, interaction.'),
        _DetailBullet('Compose UIs by nesting widgets to build complex layouts.'),
        _DetailBullet('Constraints go down, sizes go up, and parents set positions.'),
        _DetailBullet('Use Row/Column for linear layout; Stack for overlap.'),
      ],
    );
  }

  Widget _buildImportantWidgetsDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailSectionTitle('Core widgets:'),
        _DetailBullet('Text, Icon, Image'),
        _DetailBullet('Row, Column, Stack'),
        _DetailBullet('Container, Card, ListTile'),
        _DetailBullet('ListView, GridView'),
        SizedBox(height: 8),
        _DetailSectionTitle('Example:'),
        _CodeBlock(
          code:
              'Row(\n  children: const [\n    Icon(Icons.favorite, color: Colors.red),\n    SizedBox(width: 8),\n    Text(\'Favorites\', style: TextStyle(fontWeight: FontWeight.w600)),\n  ],\n)'
        ),
      ],
    );
  }

  Widget _buildSpacingWidgetsDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailBullet('SizedBox: fixed width/height gaps or constraints.'),
        _DetailBullet('Padding: inner spacing inside a widget.'),
        _DetailBullet('Spacer: flexible empty space inside Row/Column.'),
        _DetailBullet('Expanded: take remaining space with flex.'),
        SizedBox(height: 8),
        _CodeBlock(
          code:
              'Row(\n  children: const [\n    Icon(Icons.home),\n    SizedBox(width: 12),\n    Expanded(child: Text(\'Address line goes here...\')),\n    Spacer(),\n    Icon(Icons.chevron_right),\n  ],\n)'
        ),
      ],
    );
  }

  Widget _buildWidgetInspectionDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailSectionTitle('Tools:'),
        _DetailBullet('Flutter DevTools: Widget tree, layout explorer, performance.'),
        _DetailBullet('Widget Inspector: select elements on device.'),
        _DetailBullet('debugPaintSizeEnabled: visualize padding/margins.'),
        _DetailBullet('Semantics debugger for accessibility checks.'),
      ],
    );
  }

  Widget _buildAnimationsStylingDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailBullet('Use AnimatedContainer, AnimatedOpacity for simple effects.'),
        _DetailBullet('Leverage implicit vs explicit animations appropriately.'),
        _DetailBullet('Keep colors/typography in ThemeData for consistency.'),
        _DetailBullet('Prefer small motion durations (150–300ms) for micro-interactions.'),
      ],
    );
  }

  Widget _buildFigmaToFlutterDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailSectionTitle('Process:'),
        _DetailBullet('Export spacing, font sizes, colors, and corner radii as tokens.'),
        _DetailBullet('Match Figma constraints with Row/Column/Flexible/Expanded.'),
        _DetailBullet('Use Assets for images and maintain aspect ratios.'),
        _DetailBullet('Build reusable widgets for repeated components.'),
      ],
    );
  }

  Widget _buildLayoutImportanceDetails(ColorScheme color, TextTheme text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _DetailBullet('Consistent layout improves learnability and navigation.'),
        _DetailBullet('Responsive designs adapt gracefully to different screens.'),
        _DetailBullet('Clean widget trees are easier to test and maintain.'),
        _DetailBullet('Accessibility and readability depend on spacing and hierarchy.'),
      ],
    );
  }
}

class _NavigationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String summary;
  final String route;
  final ColorScheme color;
  final TextTheme text;
  final List<Color> gradientColors;

  const _NavigationCard({
    required this.icon,
    required this.title,
    required this.summary,
    required this.route,
    required this.color,
    required this.text,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        summary,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push(route),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSectionTitle extends StatelessWidget {
  final String text;
  const _DetailSectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _DetailBullet extends StatelessWidget {
  final String text;
  const _DetailBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  final String code;
  const _CodeBlock({required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Theme.of(context).colorScheme.outline.withOpacity(0.3)),
      ),
      child: SelectableText(
        code,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontFamily: 'monospace',
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}


