import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter8Screen extends StatefulWidget {
  const Chapter8Screen({super.key});

  @override
  State<Chapter8Screen> createState() => _Chapter8ScreenState();
}

class _Chapter8ScreenState extends State<Chapter8Screen> {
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
        title: const Text('Chapter 8: Backend with Firebase'),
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
              icon: Icons.settings_ethernet,
              title: 'Project Setup & Initialization',
              summary: 'Add Firebase to Flutter, setup for Android/iOS/Web, env & configs.',
              route: '/chapter/8/setup',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.9),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.vpn_key,
              title: 'Firebase Authentication',
              summary: 'Email/Password, Google/Apple, phone auth, linking, persistence.',
              route: '/chapter/8/auth',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.85),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.storage,
              title: 'Cloud Firestore CRUD',
              summary: 'Collections, documents, batched writes, transactions, converters.',
              route: '/chapter/8/firestore-crud',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.secondaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 350.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.search,
              title: 'Advanced Queries & Indexes',
              summary: 'where, orderBy, compound queries, indexes, pagination patterns.',
              route: '/chapter/8/queries',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.75),
                color.tertiary.withOpacity(0.3),
              ],
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.sync,
              title: 'Realtime Streams & Offline',
              summary: 'Snapshots, listeners, latency compensation, local cache & sync.',
              route: '/chapter/8/realtime',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.25),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 550.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.rule,
              title: 'Security Rules & Modeling',
              summary: 'Data modeling, allow/deny, custom claims, testing rules.',
              route: '/chapter/8/rules',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 650.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.save_alt,
              title: 'Shared Preferences & Secure Storage',
              summary: 'Tokens, simple flags, encryption, and best practices.',
              route: '/chapter/8/preferences',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 750.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.architecture,
              title: 'Architecture & Repository Pattern',
              summary: 'Layering with services, repositories, DTOs, and dependency injection.',
              route: '/chapter/8/architecture',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.2),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 850.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.compare_arrows,
              title: 'Firestore vs Realtime Database',
              summary: 'Trade-offs, pricing, structure, and when to choose each.',
              route: '/chapter/8/firestore-vs-rtdb',
              color: color,
              text: text,
              gradientColors: [
                color.tertiary.withOpacity(0.25),
                color.tertiaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 950.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.cloud_upload,
              title: 'Cloud Storage & Media',
              summary: 'Upload/download files, security, metadata, and caching.',
              route: '/chapter/8/storage',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.7),
                color.secondaryContainer.withOpacity(0.5),
              ],
            ).animate().fadeIn(delay: 1050.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.design_services,
              title: 'End-to-End Workflow',
              summary: 'From auth to data flows, error handling, and performance.',
              route: '/chapter/8/workflow',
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
            child: Icon(Icons.cloud, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Firebase Backend for Flutter',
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
