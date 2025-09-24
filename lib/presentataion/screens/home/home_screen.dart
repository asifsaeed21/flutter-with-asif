import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/presentataion/widgets/ambient_animations.dart';
import 'dart:ui';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? _selectedCard;
  String? _selectedSection;

  void _showDetailModal(Map<String, dynamic> card, String section) {
    setState(() {
      _selectedCard = card;
      _selectedSection = section;
    });
  }

  void _closeDetailModal() {
    setState(() {
      _selectedCard = null;
      _selectedSection = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    final location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter With Asif'),
        leading: null,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app_rounded),
            tooltip: 'Exit App',
            onPressed: () async {
              final shouldExit = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Exit App'),
                  content: const Text('Are you sure you want to exit the app?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(true);
                      },
                      child: const Text('Exit'),
                    ),
                  ],
                ),
              );
              if (shouldExit == true) {
                SystemNavigator.pop();
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main content
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Hero section
              SliverToBoxAdapter(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 400),
                  builder: (context, value, child) => Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: child,
                    ),
                  ),
                  child: _HeroSection(small: true),
                ),
              ),
              // Flutter showcase section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(-10 * (1 - value), 0),
                        child: child,
                      ),
                    ),
                    child: _FlutterShowcaseSection(small: true),
                  ),
                ),
              ),
              // Trending Topics section (new)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(10 * (1 - value), 0),
                        child: child,
                      ),
                    ),
                    child: _TrendingTopicsSection(
                      small: true,
                      onCardTap: (card) => _showDetailModal(card, 'Trending Topics'),
                    ),
                  ),
                ),
              ),
              // Why Choose Flutter section (new)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 10 * (1 - value)),
                        child: child,
                      ),
                    ),
                    child: _WhyChooseFlutterSection(
                      onCardTap: (card) => _showDetailModal(card, 'Why Choose Flutter'),
                    ),
                  ),
                ),
              ),
              // Beauty of Flutter section (new)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 10 * (1 - value)),
                        child: child,
                      ),
                    ),
                    child: _BeautyOfFlutterSection(
                      onCardTap: (card) => _showDetailModal(card, 'Beauty of Flutter'),
                    ),
                  ),
                ),
              ),
              // Benefits of Flutter section (new)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 10 * (1 - value)),
                        child: child,
                      ),
                    ),
                    child: _BenefitsOfFlutterSection(
                      onCardTap: (card) => _showDetailModal(card, 'Benefits of Flutter'),
                    ),
                  ),
                ),
              ),
              // Bottom spacing
              const SliverToBoxAdapter(
                child: SizedBox(height: 40),
              ),
            ],
          ),
          // Modal overlay
          if (_selectedCard != null)
            DetailModalCard(
              card: _selectedCard!,
              section: _selectedSection!,
              onClose: _closeDetailModal,
            ),
        ],
      ),
      bottomNavigationBar: AppNavBar(currentLocation: location),
    );
  }
}
// Flutter Showcase Section Widget
class _FlutterShowcaseSection extends StatelessWidget {
  final bool small;

  const _FlutterShowcaseSection({this.small = false});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.secondary.withOpacity(0.15),
            color.tertiary.withOpacity(0.08),
            color.primary.withOpacity(0.05),
          ],
          stops: const [0.0, 0.6, 1.0],
        ),
        border: Border.all(color: color.primary.withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: color.secondary.withOpacity(0.05),
            blurRadius: 25,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.auto_awesome_rounded, color: color.primary, size: 20),
              ),
              const SizedBox(width: 8),
              Text(
                'Flutter Magic ✨',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Build stunning cross-platform apps with Flutter\'s powerful widgets and smooth animations',
            style: text.bodySmall?.copyWith(
              color: color.onSurface.withOpacity(0.8),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _FlutterFeatureChip(icon: Icons.rocket_launch_rounded, label: 'Fast Work'),
              const SizedBox(width: 5),
              _FlutterFeatureChip(icon: Icons.palette_rounded, label: 'Best UI'),
              const SizedBox(width: 5),
              _FlutterFeatureChip(icon: Icons.devices_rounded, label: 'Attractive'),
            ],
          ),
        ],
      ),
    );
  }
}

// Flutter Feature Chip Widget
class _FlutterFeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FlutterFeatureChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.12),
            color.primary.withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.primary.withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: text.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: color.primary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// Trending Topics Section Widget
class _TrendingTopicsSection extends StatelessWidget {
  final bool small;
  final Function(Map<String, dynamic>)? onCardTap;

  const _TrendingTopicsSection({this.small = false, this.onCardTap});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final trendingTopics = [
      {
        'title': 'State Management',
        'icon': Icons.settings_rounded,
        'color': color.primary,
        'desc': 'Efficiently manage and share app data across widgets.',
        'points': [
          'Provider, Riverpod, Bloc, GetX, MobX',
          'Global & local state separation',
          'Improves scalability and maintainability',
          'Essential for large apps',
        ],
        'tips': [
          'Start with Provider for simple apps',
          'Use Riverpod or Bloc for advanced needs',
        ],
      },
      {
        'title': 'Animations',
        'icon': Icons.animation_rounded,
        'color': color.secondary,
        'desc': 'Bring your UI to life with smooth, expressive animations.',
        'points': [
          'Implicit & explicit animations',
          'Hero transitions for seamless navigation',
          'Custom AnimationControllers',
          'Enhances user engagement',
        ],
        'tips': [
          'Use AnimatedContainer for easy effects',
          'Keep animations short and meaningful',
        ],
      },
      {
        'title': 'Navigation',
        'icon': Icons.navigation_rounded,
        'color': color.tertiary,
        'desc': 'Handle routing and deep linking with ease.',
        'points': [
          'Navigator 1.0 & 2.0 APIs',
          'go_router & auto_route packages',
          'Supports deep linking',
          'Custom page transitions',
        ],
        'tips': [
          'Use go_router for simple, declarative navigation',
        ],
      },
      {
        'title': 'Responsive UI',
        'icon': Icons.recommend_outlined,
        'color': color.primary,
        'desc': 'Build layouts that adapt to any screen size or orientation.',
        'points': [
          'MediaQuery & LayoutBuilder',
          'Flexible & Expanded widgets',
          'Adaptive design for mobile, tablet, web',
          'Consistent experience everywhere',
        ],
        'tips': [
          'Test on multiple devices',
          'Use Flex widgets for dynamic layouts',
        ],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: color.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.trending_up_rounded, color: color.secondary, size: 16),
            ),
            const SizedBox(width: 6),
            Text(
              'Trending Topics',
              style: text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: color.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: trendingTopics.length,
            itemBuilder: (context, index) {
              final topic = trendingTopics[index];
              return Container(
                width: 100,
                margin: EdgeInsets.only(right: index < trendingTopics.length - 1 ? 8 : 0),
                child: _TrendingTopicCard(
                  title: topic['title'] as String,
                  icon: topic['icon'] as IconData,
                  color: topic['color'] as Color,
                  desc: topic['desc'] as String,
                  delay: index * 100,
                  onTap: () => onCardTap?.call(topic),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TrendingTopicCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String desc;
  final int delay;
  final VoidCallback? onTap;

  const _TrendingTopicCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.desc,
    required this.delay,
    this.onTap,
  });

  @override
  State<_TrendingTopicCard> createState() => _TrendingTopicCardState();
}

class _TrendingTopicCardState extends State<_TrendingTopicCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: MouseRegion(
            onEnter: (_) {
              setState(() => _isHovered = true);
              _controller.forward();
            },
            onExit: (_) {
              setState(() => _isHovered = false);
              _controller.reverse();
            },
            child: GestureDetector(
              onTap: widget.onTap,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.color.withOpacity(0.1),
                      widget.color.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: widget.color.withOpacity(_isHovered ? 0.3 : 0.15),
                    width: _isHovered ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(_isHovered ? 0.2 : 0.1),
                      blurRadius: _isHovered ? 12 : 6,
                      offset: Offset(0, _isHovered ? 6 : 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: widget.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        widget.icon,
                        color: widget.color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.title,
                      style: text.labelSmall?.copyWith(
                        fontWeight: FontWeight.w300,
                        color: widget.color,
                        fontSize: 9,
                      ),
                      textAlign: TextAlign.start,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ).animate().fadeIn(delay: widget.delay.ms).moveX(begin: 20, end: 0, curve: Curves.easeOut);
  }
}

// Hero Section Widget
class _HeroSection extends StatelessWidget {
  final bool small;
  const _HeroSection({this.small = false});
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isMain = !small;
    return Container(
      margin: EdgeInsets.all(isMain ? 24 : 12),
      padding: EdgeInsets.all(isMain ? 24 : 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isMain ? 28 : 16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.92),
            color.primaryContainer.withOpacity(0.85),
            color.secondary.withOpacity(0.35),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.22),
            blurRadius: isMain ? 24 : 12,
            offset: Offset(0, isMain ? 10 : 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(isMain ? 10 : 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  borderRadius: BorderRadius.circular(isMain ? 14 : 10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.13),
                      blurRadius: isMain ? 7 : 4,
                      offset: Offset(0, isMain ? 2 : 1),
                    ),
                  ],
                ),
                child: FlutterLogo(size: isMain ? 38 : 22),
              ),
              SizedBox(width: isMain ? 18 : 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Welcome to ',
                          style: text.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            height: 1.2,
                            fontSize: isMain ? 26 : 16,
                          ),
                        ),
                        Text(
                          'Flutter',
                          style: text.headlineSmall?.copyWith(
                            color: Colors.yellowAccent,
                            fontWeight: FontWeight.w900,
                            height: 1.2,
                            fontSize: isMain ? 26 : 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isMain ? 8 : 3),
                    Text(
                      'Master Flutter development with interactive tutorials, real projects, and expert guidance. Build amazing apps! 🚀',
                      style: text.bodyLarge?.copyWith(
                        color: Colors.white.withOpacity(0.93),
                        height: 1.4,
                        fontSize: isMain ? 16 : 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMain ? 16 : 6),
          Row(
            children: [
              _HeroStatChip(icon: Icons.school_rounded, label: 'Best Tutorials', color: Colors.white, small: !isMain),
              SizedBox(width: isMain ? 6 : 2),
              _HeroStatChip(icon: Icons.code_rounded, label: 'Coding', color: Colors.white, small: !isMain),
              SizedBox(width: isMain ? 6 : 2),
              _HeroStatChip(icon: Icons.rocket_launch_rounded, label: 'Live Projects', color: Colors.white, small: !isMain),
            ],
          ),
        ],
      ),
    );
  }
}

// Hero Stat Chip Widget
class _HeroStatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool small;

  const _HeroStatChip({
    required this.icon,
    required this.label,
    required this.color,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: text.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _WhyChooseFlutterSection extends StatelessWidget {
  final Function(Map<String, dynamic>)? onCardTap;
  const _WhyChooseFlutterSection({this.onCardTap});
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cards = [
      {
        'icon': Icons.flash_on_rounded,
        'title': 'Hot Reload',
        'desc': 'See code changes instantly without losing state.',
        'color': color.primary,
        'points': [
          'Instant UI updates',
          'No need to restart app',
          'Speeds up development',
        ],
        'tips': [
          'Use for rapid prototyping',
        ],
      },
      {
        'icon': Icons.public_rounded,
        'title': 'Open Source',
        'desc': 'Flutter is free and open-source, backed by Google.',
        'color': color.secondary,
        'points': [
          'Source code on GitHub',
          'Large community contributions',
          'Customizable for your needs',
        ],
        'tips': [
          'Explore pub.dev for open packages',
        ],
      },
      {
        'icon': Icons.people_alt_rounded,
        'title': 'Huge Community',
        'desc': 'Join a global network of Flutter developers.',
        'color': color.tertiary,
        'points': [
          'Thousands of packages',
          'Active forums and meetups',
          'Plenty of tutorials and guides',
        ],
        'tips': [
          'Ask questions on StackOverflow',
        ],
      },
      {
        'icon': Icons.trending_up_rounded,
        'title': 'High Demand',
        'desc': 'Flutter skills are highly sought after worldwide.',
        'color': color.primary,
        'points': [
          'Single codebase for multiple platforms',
          'Used by startups and enterprises',
          'Growing job market',
        ],
        'tips': [
          'Showcase Flutter projects in your portfolio',
        ],
      },
      {
        'icon': Icons.star_rounded,
        'title': 'Big Projects',
        'desc': 'Trusted by top companies for production apps.',
        'color': color.secondary,
        'points': [
          'Used by Google, Alibaba, BMW',
          'Handles large-scale apps',
          'Strong performance and reliability',
        ],
        'tips': [
          'Study open-source Flutter apps for inspiration',
        ],
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.info_outline_rounded, color: color.primary, size: 18),
            const SizedBox(width: 6),
            Text(
              'Why Choose Flutter?',
              style: text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: color.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: index < cards.length - 1 ? 10 : 0),
                child: InfoCard(
                  icon: card['icon'] as IconData,
                  title: card['title'] as String,
                  desc: card['desc'] as String,
                  color: card['color'] as Color,
                  delay: index * 80,
                  onTap: () => onCardTap?.call(card),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FlutterInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;
  final int delay;
  final VoidCallback? onTap;
  const _FlutterInfoCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.color,
    required this.delay,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.13),
              color.withOpacity(0.07),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.18), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.09),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: text.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: color,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              desc,
              style: text.bodySmall?.copyWith(
                color: color.withOpacity(0.8),
                fontSize: 10,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms).moveY(begin: 20, end: 0, curve: Curves.easeOut);
  }
}

class _BeautyOfFlutterSection extends StatelessWidget {
  final Function(Map<String, dynamic>)? onCardTap;
  const _BeautyOfFlutterSection({this.onCardTap});
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cards = [
      {
        'icon': Icons.color_lens_rounded,
        'title': 'Beautiful UIs',
        'desc': 'Design stunning, custom user interfaces.',
        'color': color.primary,
        'points': [
          'Full control over every pixel',
          'Rich set of widgets',
          'Easy to theme and style',
        ],
        'tips': [
          'Use ThemeData for consistent styling',
        ],
      },
      {
        'icon': Icons.animation_rounded,
        'title': 'Custom Animations',
        'desc': 'Create smooth, expressive transitions and effects.',
        'color': color.secondary,
        'points': [
          'Built-in animation widgets',
          'Custom AnimationControllers',
          'Micro-interactions and transitions',
        ],
        'tips': [
          'Keep animations subtle for best UX',
        ],
      },
      {
        'icon': Icons.phone_iphone_rounded,
        'title': 'Material & Cupertino',
        'desc': 'Native look and feel for Android and iOS.',
        'color': color.secondary,
        'points': [
          'Material widgets for Android',
          'Cupertino widgets for iOS',
          'Mix and match for custom look',
        ],
        'tips': [
          'Use Platform.isIOS/Android for platform checks',
        ],
      },
      {
        'icon': Icons.dashboard_customize_rounded,
        'title': 'Adaptive Layouts',
        'desc': 'Looks great on any device or screen size.',
        'color': color.primary,
        'points': [
          'MediaQuery & LayoutBuilder',
          'Flexible, responsive widgets',
          'Consistent UX across platforms',
        ],
        'tips': [
          'Preview on multiple devices in Flutter DevTools',
        ],
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome_rounded, color: color.secondary, size: 18),
            const SizedBox(width: 6),
            Text(
              'Beauty of Flutter',
              style: text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: color.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: index < cards.length - 1 ? 10 : 0),
                child: InfoCard(
                  icon: card['icon'] as IconData,
                  title: card['title'] as String,
                  desc: card['desc'] as String,
                  color: card['color'] as Color,
                  delay: index * 80,
                  onTap: () => onCardTap?.call(card),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BenefitsOfFlutterSection extends StatelessWidget {
  final Function(Map<String, dynamic>)? onCardTap;
  const _BenefitsOfFlutterSection({this.onCardTap});
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cards = [
      {
        'icon': Icons.code_rounded,
        'title': 'Single Codebase',
        'desc': 'Write once, run anywhere: Android, iOS, web, desktop.',
        'color': color.primary,
        'points': [
          'One codebase for all platforms',
          'Reduces bugs and maintenance',
          'Consistent user experience',
        ],
        'tips': [
          'Use conditional imports for platform-specific code',
        ],
      },
      {
        'icon': Icons.speed_rounded,
        'title': 'Fast Development',
        'desc': 'Build and iterate quickly with hot reload and great tooling.',
        'color': color.secondary,
        'points': [
          'Rich set of pre-built widgets',
          'Hot reload for instant updates',
          'Excellent documentation',
        ],
        'tips': [
          'Use Flutter DevTools for debugging',
        ],
      },
      {
        'icon': Icons.memory_rounded,
        'title': 'Native Performance',
        'desc': 'Compiled to native ARM code for high performance.',
        'color': color.secondary,
        'points': [
          '60fps+ smooth animations',
          'Skia rendering engine',
          'Direct access to platform APIs',
        ],
        'tips': [
          'Profile your app with the Performance tab',
        ],
      },
      {
        'icon': Icons.groups_rounded,
        'title': 'Strong Community',
        'desc': 'Get support, updates, and resources from the Flutter community.',
        'color': color.primary,
        'points': [
          'Regular framework updates',
          'Thousands of open-source packages',
          'Active forums and events',
        ],
        'tips': [
          'Join Flutter Discord or Reddit for networking',
        ],
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.workspace_premium_rounded, color: color.tertiary, size: 18),
            const SizedBox(width: 6),
            Text(
              'Benefits of Flutter',
              style: text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: color.tertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: index < cards.length - 1 ? 10 : 0),
                child: InfoCard(
                  icon: card['icon'] as IconData,
                  title: card['title'] as String,
                  desc: card['desc'] as String,
                  color: card['color'] as Color,
                  delay: index * 80,
                  onTap: () => onCardTap?.call(card),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// =====================
// Reusable Modal Card
// =====================
class DetailModalCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final String section;
  final VoidCallback onClose;

  const DetailModalCard({
    super.key,
    required this.card,
    required this.section,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final color = card['color'] as Color? ?? Theme.of(context).colorScheme.primary;
    final text = Theme.of(context).textTheme;
    return Stack(
      children: [
        // Blurred background
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                color: color.withOpacity(0.25),
              ),
            ),
          ),
        ),
        // Centered modal card
        Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.90,
              constraints: const BoxConstraints(maxWidth: 420),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.withOpacity(0.18),
                    color.withOpacity(0.08),
                    Colors.white.withOpacity(0.95),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.22),
                    blurRadius: 32,
                    offset: const Offset(0, 12),
                  ),
                ],
                border: Border.all(color: color.withOpacity(0.25), width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.close_rounded, color: color, size: 28),
                      onPressed: onClose,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.13),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      card['icon'] as IconData,
                      color: color,
                      size: 54,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    card['title'] as String? ?? '',
                    style: text.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  if (card['desc'] != null)
                    Text(
                      card['desc'] as String,
                      style: text.bodyLarge?.copyWith(
                        color: color.withOpacity(0.95),
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  if (card['points'] != null && (card['points'] as List).isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Key Points:', style: text.labelLarge?.copyWith(color: color, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 6),
                    ...List<Widget>.from(
                      (card['points'] as List).map((point) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle_rounded, color: color, size: 18),
                            const SizedBox(width: 8),
                            Expanded(child: Text(point, style: text.bodyMedium?.copyWith(color: color.withOpacity(0.95), fontWeight: FontWeight.w500))),
                          ],
                        ),
                      )),
                    ),
                  ],
                  if (card['tips'] != null && (card['tips'] as List).isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Tips:', style: text.labelLarge?.copyWith(color: color, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 6),
                    ...List<Widget>.from(
                      (card['tips'] as List).map((tip) => Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.lightbulb_rounded, color: color, size: 16),
                            const SizedBox(width: 8),
                            Expanded(child: Text(tip, style: text.bodySmall?.copyWith(color: color.withOpacity(0.9), fontWeight: FontWeight.w500))),
                          ],
                        ),
                      )),
                    ),
                  ],
                  if (section.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        section,
                        style: text.labelMedium?.copyWith(
                          color: color.withOpacity(0.8),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// =====================
// Reusable Info Card Widget
// =====================
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;
  final int delay;
  final VoidCallback? onTap;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
    required this.color,
    required this.delay,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.13),
              color.withOpacity(0.07),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.18), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.09),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: text.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: color,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // Removed desc from card UI
            // const SizedBox(height: 4),
            // Text(
            //   desc,
            //   style: text.bodySmall?.copyWith(
            //     color: color.withOpacity(0.8),
            //     fontSize: 10,
            //     height: 1.3,
            //   ),
            //   maxLines: 2,
            //   overflow: TextOverflow.ellipsis,
            // ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms).moveY(begin: 20, end: 0, curve: Curves.easeOut);
  }
}
