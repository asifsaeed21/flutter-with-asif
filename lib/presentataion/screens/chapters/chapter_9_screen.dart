import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter9Screen extends StatefulWidget {
  const Chapter9Screen({super.key});

  @override
  State<Chapter9Screen> createState() => _Chapter9ScreenState();
}

class _Chapter9ScreenState extends State<Chapter9Screen> {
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
        title: const Text('Chapter 9: Advanced Flutter'),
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

            _TopicCard(
              icon: Icons.map_rounded,
              title: 'Maps & Geo in Flutter',
              summary: 'Google Maps setup, markers, clustering, polylines, geocoding, geofencing.',
              route: '/chapter/9/maps',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.9),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.navigation_rounded,
              title: 'Navigation & Routing Deep Dive',
              summary: 'go_router advanced, nested routes, shell routes, deep links & web URLs.',
              route: '/chapter/9/advanced-routing',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.85),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.notifications_active_rounded,
              title: 'Notifications (Local & Push)',
              summary: 'FCM, local notifications, topics, scheduling, action buttons, iOS/Android.',
              route: '/chapter/9/notifications',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.secondaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 350.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.hub_outlined,
              title: 'Git & GitHub for Flutter',
              summary: 'Git workflows, GitHub Actions CI/CD, code review, releases & tagging.',
              route: '/chapter/9/github',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.75),
                color.tertiary.withOpacity(0.3),
              ],
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.architecture_rounded,
              title: 'Clean Architecture',
              summary: 'Domain/Data/Presentation layers, use cases, DI, testing & code quality.',
              route: '/chapter/9/clean-architecture',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.25),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 550.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.animation_rounded,
              title: 'Animations & Motion',
              summary: 'Implicit vs explicit, Tween/AnimationController, Rive/Lottie, 60fps tips.',
              route: '/chapter/9/animations',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 650.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.security_rounded,
              title: 'Security & App Hardening',
              summary: 'Secure storage, obfuscation, cert pinning, deep link validation.',
              route: '/chapter/9/security',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 750.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.tune_rounded,
              title: 'Performance & Profiling',
              summary: 'Jank busting, shader warm-up, image caching, DevTools profiling.',
              route: '/chapter/9/performance',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.2),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 850.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.integration_instructions_rounded,
              title: 'Advanced Platform Integration',
              summary: 'Platform channels, background tasks, native views, permissions.',
              route: '/chapter/9/platform-integration',
              color: color,
              text: text,
              gradientColors: [
                color.tertiary.withOpacity(0.25),
                color.tertiaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 950.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.web_rounded,
              title: 'Desktop & Web Considerations',
              summary: 'Flutter web/desktop constraints, file system, window size, SEO basics.',
              route: '/chapter/9/desktop-web',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.7),
                color.secondaryContainer.withOpacity(0.5),
              ],
            ).animate().fadeIn(delay: 1050.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.cloud_done_rounded,
              title: 'CI/CD & Releases',
              summary: 'Fastlane, GitHub Actions, code signing, Play Console & App Store.',
              route: '/chapter/9/cicd',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.2),
                color.primary.withOpacity(0.2),
              ],
            ).animate().fadeIn(delay: 1150.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),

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
            child: Icon(Icons.rocket_launch_rounded, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Advanced Flutter & Production Readiness',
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

class _TopicCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String summary;
  final String route;
  final ColorScheme color;
  final TextTheme text;
  final List<Color> gradientColors;

  const _TopicCard({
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
