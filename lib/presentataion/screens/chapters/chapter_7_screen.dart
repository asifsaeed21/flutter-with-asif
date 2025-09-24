import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter7Screen extends StatefulWidget {
  const Chapter7Screen({super.key});

  @override
  State<Chapter7Screen> createState() => _Chapter7ScreenState();
}

class _Chapter7ScreenState extends State<Chapter7Screen> {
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
        title: const Text('Chapter 7: APIs & Data Handling'),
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
              icon: Icons.public,
              title: 'APIs Overview & REST Basics',
              summary: 'HTTP methods, resources, status codes, idempotency, and best practices.',
              route: '/chapter/7/overview',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.9),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.http,
              title: 'http Package Basics',
              summary: 'GET, POST, PUT, DELETE with timeouts and simple headers.',
              route: '/chapter/7/http-basics',
              color: color,
              text: text,
              gradientColors: [
                color.secondaryContainer.withOpacity(0.85),
                color.secondary.withOpacity(0.35),
              ],
            ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.data_object,
              title: 'JSON Parsing with dart:convert',
              summary: 'Encode/decode, dynamic maps, and defensive parsing.',
              route: '/chapter/7/json-parsing',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.secondaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 350.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.class_outlined,
              title: 'Model Classes & fromJson/toJson',
              summary: 'Immutable models, copyWith, equality, and validation.',
              route: '/chapter/7/models',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.75),
                color.tertiary.withOpacity(0.3),
              ],
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.layers,
              title: 'Repository Pattern & Data Layer',
              summary: 'Separation of concerns, DTOs, mappers, and testing seams.',
              route: '/chapter/7/repository',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.25),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 550.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.health_and_safety_outlined,
              title: 'Error Handling, Retries & Timeouts',
              summary: 'Status codes, exceptions, retry with backoff, and UI states.',
              route: '/chapter/7/error-handling',
              color: color,
              text: text,
              gradientColors: [
                color.tertiaryContainer.withOpacity(0.8),
                color.primaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 650.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.vpn_key_outlined,
              title: 'Authentication & Headers',
              summary: 'Bearer tokens, API keys, SecureStorage, and refresh logic.',
              route: '/chapter/7/auth',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.65),
              ],
            ).animate().fadeIn(delay: 750.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.view_list_outlined,
              title: 'Pagination, Filtering & Sorting',
              summary: 'Page/offset patterns, infinite scroll, and debounced queries.',
              route: '/chapter/7/pagination',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.2),
                color.secondaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 850.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.upload_file,
              title: 'File Upload/Download & Multipart',
              summary: 'Send files, progress callbacks, and saving to disk.',
              route: '/chapter/7/upload-download',
              color: color,
              text: text,
              gradientColors: [
                color.tertiary.withOpacity(0.25),
                color.tertiaryContainer.withOpacity(0.6),
              ],
            ).animate().fadeIn(delay: 950.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.offline_pin_outlined,
              title: 'Connectivity, Caching & Offline',
              summary: 'ETags, cache-control, local cache, and offline queues.',
              route: '/chapter/7/offline-caching',
              color: color,
              text: text,
              gradientColors: [
                color.primaryContainer.withOpacity(0.7),
                color.secondaryContainer.withOpacity(0.5),
              ],
            ).animate().fadeIn(delay: 1050.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.api,
              title: 'Using reqres.in Sample API',
              summary: 'Hands-on examples for list, details, create and delete.',
              route: '/chapter/7/reqres',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.2),
                color.primary.withOpacity(0.2),
              ],
            ).animate().fadeIn(delay: 1150.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.bug_report_outlined,
              title: 'Postman & API Testing',
              summary: 'Collections, environments, tests, and sharing with team.',
              route: '/chapter/7/postman',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.25),
                color.tertiary.withOpacity(0.25),
              ],
            ).animate().fadeIn(delay: 1250.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.rule_folder_outlined,
              title: 'Unit Testing API Code',
              summary: 'Mock clients, golden flows, and hermetic tests.',
              route: '/chapter/7/testing',
              color: color,
              text: text,
              gradientColors: [
                color.secondary.withOpacity(0.25),
                color.primaryContainer.withOpacity(0.55),
              ],
            ).animate().fadeIn(delay: 1350.ms, duration: 450.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 16),

            _TopicCard(
              icon: Icons.sync_alt_outlined,
              title: 'json_serializable Overview',
              summary: 'Annotate models and generate parsing code safely.',
              route: '/chapter/7/json-serializable',
              color: color,
              text: text,
              gradientColors: [
                color.primary.withOpacity(0.2),
                color.secondary.withOpacity(0.2),
              ],
            ).animate().fadeIn(delay: 1450.ms, duration: 450.ms).slideX(begin: 0.1, end: 0),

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
            child: Icon(Icons.cloud_sync, color: color.onPrimary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'APIs & Data Handling in Flutter',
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

