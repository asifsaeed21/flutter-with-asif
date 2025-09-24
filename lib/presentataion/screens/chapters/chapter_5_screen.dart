import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter5Screen extends StatefulWidget {
  const Chapter5Screen({super.key});

  @override
  State<Chapter5Screen> createState() => _Chapter5ScreenState();
}

class _Chapter5ScreenState extends State<Chapter5Screen> {
  final ScrollController _scrollController = ScrollController();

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
        title: const Text('Chapter 5: Navigation & Routing'),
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
              icon: Icons.map,
              title: 'Navigation Overview',
              summary: 'Understand navigation concepts, stacks, and routing strategies in Flutter.',
              route: '/chapter/5/navigation-overview',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.8),
                color.tertiary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.navigation,
              title: 'Navigator 1.0 (Imperative)',
              summary: 'push/pop, MaterialPageRoute, and basic stacks for small-to-mid apps.',
              route: '/chapter/5/navigator-basics',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.8),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.route,
              title: 'go_router Basics',
              summary: 'Declarative routes, navigation by path, parameters, and simple guards.',
              route: '/chapter/5/go-router-basics',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.75),
                color.secondaryContainer.withOpacity(0.7),
              ],
            ).animate().fadeIn(delay: 350.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.account_tree,
              title: 'go_router Advanced',
              summary: 'Nested routes, ShellRoute, redirection, deep linking, and state.',
              route: '/chapter/5/go-router-advanced',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.swap_horiz,
              title: 'Passing Data & Results',
              summary: 'Path/query params, extras, returning values, and typed navigation.',
              route: '/chapter/5/passing-data',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.10),
                color.secondaryContainer.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 550.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.link,
              title: 'Deep Links & Web URLs',
              summary: 'Set up app/URL schemes and route parsing for mobile and web.',
              route: '/chapter/5/deep-links',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.8),
                color.tertiary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 650.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _NavigationCard(
              icon: Icons.navigation,
              title: 'Bottom Navigation & ShellRoute',
              summary: 'Tabs, persistent navigation bars, and stateful branch stacks.',
              route: '/chapter/5/bottom-navigation',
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
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.onPrimary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.alt_route, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Master Routing & Navigation in Flutter',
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
