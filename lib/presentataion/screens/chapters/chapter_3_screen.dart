import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Chapter3Screen extends StatelessWidget {
  const Chapter3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final List<_TopicCardData> topics = [
      _TopicCardData(
        title: 'Stateless vs Stateful Widgets',
        subtitle: 'Understand lifecycle and when to use which',
        icon: Icons.device_hub,
        route: '/chapter/3/stateless-vs-stateful',
        maxSubtitleLines: 4,
      ),
      _TopicCardData(
        title: 'Widget Tree',
        subtitle: 'Hierarchy, parent-child, and composition',
        icon: Icons.account_tree,
        route: '/chapter/3/widget-tree',
      ),
      _TopicCardData(
        title: 'Core Widgets',
        subtitle: 'Text, Row, Column and more',
        icon: Icons.widgets,
        route: '/chapter/3/core-widgets',
      ),
      _TopicCardData(
        title: 'General Widgets',
        subtitle: 'Overview of commonly used widgets',
        icon: Icons.view_module,
        route: '/chapter/3/general-widgets',
      ),
      _TopicCardData(
        title: 'Scaffold & AppBar',
        subtitle: 'Page structure and top bars',
        icon: Icons.web_asset,
        route: '/chapter/3/scaffold-appbar',
      ),
      _TopicCardData(
        title: 'Assets & Network Images',
        subtitle: 'Load images from assets and web',
        icon: Icons.image,
        route: '/chapter/3/assets-images',
      ),
      _TopicCardData(
        title: 'Single vs Multiple Layout',
        subtitle: 'Layouts, nesting and composition',
        icon: Icons.view_quilt,
        route: '/chapter/3/layouts',
      ),
      _TopicCardData(
        title: 'MaterialApp & Common Widgets',
        subtitle: 'App root and frequent components',
        icon: Icons.mobile_friendly,
        route: '/chapter/3/materialapp-common',
        maxSubtitleLines: 4,
      ),
      _TopicCardData(
        title: 'Wrapping Widgets',
        subtitle: 'Padding, Center, Align, Expanded',
        icon: Icons.wrap_text,
        route: '/chapter/3/wrapping-widgets',
      ),
      _TopicCardData(
        title: 'Container & Multi-child',
        subtitle: 'Container, Stack, ListView, Grid',
        icon: Icons.layers,
        route: '/chapter/3/container-multichild',
      ),
      _TopicCardData(
        title: 'Suffix Icons Usage',
        subtitle: 'Suffix icons in inputs and widgets',
        icon: Icons.subtitles,
        route: '/chapter/3/suffix-icons',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 3: Flutter UI Basics'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/learning'),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _buildHeader(color, text),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = topics[index];
                  return _TopicCard(
                    data: item,
                    color: color,
                    text: text,
                    onTap: () => context.push(item.route),
                  );
                },
                childCount: topics.length,
              ),
            ),
          ),
        ],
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
                child: Icon(Icons.school, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Learn Flutter UI Fundamentals',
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
            'Explore widgets, layout, and app structure through short, focused lessons.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicCardData {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final int? maxSubtitleLines;

  const _TopicCardData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    this.maxSubtitleLines,
  });
}

class _TopicCard extends StatelessWidget {
  final _TopicCardData data;
  final ColorScheme color;
  final TextTheme text;
  final VoidCallback onTap;

  const _TopicCard({
    required this.data,
    required this.color,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.85),
              color.tertiary.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.primary.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(data.icon, color: color.primary),
              ),
              const SizedBox(height: 12),
              Text(
                data.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: (text.titleSmall ?? const TextStyle()).copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: (text.titleSmall?.fontSize ?? 16) - 1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                data.subtitle,
                maxLines: data.maxSubtitleLines ?? 3,
                overflow: TextOverflow.ellipsis,
                style: (text.bodySmall ?? const TextStyle()).copyWith(
                  color: color.onSurface.withOpacity(0.75),
                  fontSize: (text.bodySmall?.fontSize ?? 12) - 0.5,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'View',
                    style: text.labelMedium?.copyWith(color: color.primary),
                  ),
                  Icon(Icons.arrow_forward_rounded, color: color.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
