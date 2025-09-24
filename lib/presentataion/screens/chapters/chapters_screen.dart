import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/presentataion/widgets/ambient_animations.dart';

class ChaptersScreen extends StatelessWidget {
  const ChaptersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final List<_Chapter> chapters = const [
      _Chapter(
        title: 'Chapter 1: Introduction to Flutter & Dart',
        subtitle:
            'What/Why Flutter, setup, project structure, hot reload vs restart',
        route: '/chapter/1',
      ),
      _Chapter(
        title: 'Chapter 2: Basic Dart Concepts',
        subtitle:
            'Variables, functions, OOP, null safety, try on DartPad',
        route: '/chapter/2',
      ),
      _Chapter(
        title: 'Chapter 3: Widgets Overview',
        subtitle:
            'Stateless vs Stateful, widget tree, core widgets and lists',
        route: '/chapter/3',
      ),
      _Chapter(
        title: 'Chapter 4: Layout & UI Components',
        subtitle:
            'From Figma to Flutter, spacing, icons, theming and styles',
        route: '/chapter/4',
      ),
      _Chapter(
        title: 'Chapter 5: Navigation & Routing',
        subtitle:
            'Navigator, named routes, drawers and bottom navigation',
        route: '/chapter/5',
      ),
      _Chapter(
        title: 'Chapter 6: State Management',
        subtitle:
            'setState, Provider, and intro to BLoC/Riverpod',
        route: '/chapter/6',
      ),
      _Chapter(
        title: 'Chapter 7: APIs & Data Handling',
        subtitle:
            'REST, JSON conversion, http package, Postman, sample APIs',
        route: '/chapter/7',
      ),
      _Chapter(
        title: 'Chapter 8: Firebase & Backend',
        subtitle:
            'Auth, Firestore, Shared Preferences, realtime data and queries',
        route: '/chapter/8',
      ),
      _Chapter(
        title: 'Chapter 9: Advanced Flutter',
        subtitle:
            'Maps, notifications, GitHub projects, clean architecture',
        route: '/chapter/9',
      ),
    ];

    final location = GoRouterState.of(context).uri.toString();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapters'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemBuilder: (context, index) {
          if (index == 0) {
            // Add a big header before the first card
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Start Learning',
                  style: text.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color.primary,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Master Flutter step by step with hands-on chapters.',
                  style: text.bodyLarge?.copyWith(
                    color: color.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                _ChapterCard(chapter: chapters[index]),
              ],
            );
          }
          final chapter = chapters[index];
          return _ChapterCard(chapter: chapter);
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: chapters.length,
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: color.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tip: Start with the basics and practice by building small UIs.',
                      style: text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AppNavBar(currentLocation: location),
        ],
      ),
    );
  }
}

class _Chapter {
  final String title;
  final String subtitle;
  final String route;
  const _Chapter({required this.title, required this.subtitle, required this.route});
}

class _ChapterCard extends StatelessWidget {
  final _Chapter chapter;
  const _ChapterCard({required this.chapter});

  // Optionally, assign a unique icon per chapter
  IconData _iconForChapter(String title) {
    if (title.contains('Introduction')) return Icons.rocket_launch_rounded;
    if (title.contains('Dart')) return Icons.code_rounded;
    if (title.contains('Widgets')) return Icons.widgets_rounded;
    if (title.contains('Layout')) return Icons.view_quilt_rounded;
    if (title.contains('Navigation')) return Icons.navigation_rounded;
    if (title.contains('State')) return Icons.sync_alt_rounded;
    if (title.contains('APIs')) return Icons.cloud_rounded;
    if (title.contains('Firebase')) return Icons.cloud_done_rounded;
    if (title.contains('Advanced')) return Icons.auto_awesome_rounded;
    return Icons.menu_book_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        context.go(chapter.route);
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                color.primary.withOpacity(0.13),
                color.secondary.withOpacity(0.09),
                color.tertiary.withOpacity(0.07),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: color.primary.withOpacity(0.08),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(color: color.primary.withOpacity(0.10)),
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: color.primaryContainer.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: color.primary.withOpacity(0.10),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: Border.all(color: color.primary.withOpacity(0.13)),
                ),
                child: Icon(_iconForChapter(chapter.title), color: color.primary, size: 28),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chapter.title,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: color.primary,
                        fontSize: 18,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      chapter.subtitle,
                      style: text.bodyMedium?.copyWith(
                        color: color.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}


