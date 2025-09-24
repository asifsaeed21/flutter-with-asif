import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/presentataion/widgets/ambient_animations.dart';
import 'dart:ui';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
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

    final resources = const [
      _Resource('Official Links', Icons.link_outlined, '/resources/official-links'),
      _Resource('YouTube', Icons.ondemand_video_outlined, '/resources/youtube'),
    ];

    final location = GoRouterState.of(context).uri.toString();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resources'),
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
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
            // Intro card (top)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.primary.withOpacity(0.12),
                    color.secondary.withOpacity(0.08),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: color.primary.withOpacity(0.20),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.primary.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.star_rounded,
                      color: color.onPrimary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore expertly curated resources',
                          style: text.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: color.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 4,
                          runSpacing: 2,
                          children: [
                            _InfoBadge(icon: Icons.rocket_launch_rounded, label: 'I mastered Flutter using these \nresources', onCardTap: _showDetailModal),
                            _InfoBadge(icon: Icons.handyman_rounded, label: 'Built real apps faster and better', onCardTap: _showDetailModal),
                            _InfoBadge(icon: Icons.school_rounded, label: 'From fundamentals to \nadvanced, step by step', onCardTap: _showDetailModal),
                            _InfoBadge(icon: Icons.verified_rounded, label: 'Trusted: official docs and \nexpert videos', onCardTap: _showDetailModal),
                            _InfoBadge(icon: Icons.trending_up_rounded, label: 'Consistent progress, visible \nresults', onCardTap: _showDetailModal),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Grid with two cards (left)
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemCount: resources.length,
                itemBuilder: (context, index) {
                  final r = resources[index];
                  return _AnimatedResourceCard(
                    resource: r,
                    onTap: () {
                      if (r.route.isNotEmpty) {
                        context.go(r.route);
                      }
                    },
                    index: index,
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            // People walking animation (bottom)
            const PeopleWalkAnimation(height: 120),
              ],
            ),
          ),
          // Modal overlay
          if (_selectedCard != null)
            _ResourcesDetailModalCard(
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

class _Resource {
  final String title;
  final IconData icon;
  final String route;
  const _Resource(this.title, this.icon, this.route);
}


class _AnimatedResourceCard extends StatefulWidget {
  final _Resource resource;
  final VoidCallback onTap;
  final int index;
  const _AnimatedResourceCard({required this.resource, required this.onTap, required this.index});

  @override
  State<_AnimatedResourceCard> createState() => _AnimatedResourceCardState();
}

class _AnimatedResourceCardState extends State<_AnimatedResourceCard> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.97 : (_hovered ? 1.02 : 1.0),
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: color.primary.withOpacity(_hovered ? 0.16 : 0.08),
                  blurRadius: _hovered ? 18 : 10,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Card(
              elevation: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.primary.withOpacity(0.08),
                      color.secondary.withOpacity(0.06),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(widget.resource.icon, color: color.primary, size: 38)
                        .animate()
                        .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: 350.ms)
                        .shake(hz: 0.7, curve: Curves.easeOut, duration: 1200.ms),
                    const SizedBox(height: 10),
                    Text(
                      widget.resource.title,
                      style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(duration: 300.ms)
                        .moveY(begin: 6, end: 0, duration: 300.ms, curve: Curves.easeOut),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: (80 * widget.index).ms).moveY(begin: 10, end: 0);
  }
}

// moved animations to widgets/ambient_animations.dart

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Function(Map<String, dynamic>, String) onCardTap;
  
  const _InfoBadge({
    required this.icon, 
    required this.label,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    // Define detailed content for each badge
    final badgeData = {
      'I mastered Flutter using these \nresources': {
        'icon': Icons.rocket_launch_rounded,
        'title': 'I Mastered Flutter',
        'desc': 'These carefully curated resources helped me master Flutter development from beginner to expert level, enabling me to build production-ready applications.',
        'points': [
          'Comprehensive learning path from basics to advanced',
          'Hands-on projects and real-world examples',
          'Expert guidance and best practices',
        ],
        'color': Colors.blueAccent
      },
      'Built real apps faster and better': {
        'icon': Icons.handyman_rounded,
        'title': 'Built Real Apps',
        'desc': 'These resources enabled me to build real-world applications faster and with better quality, reducing development time while improving code quality.',
        'points': [
          'Faster development with proven patterns',
          'Better code architecture and structure',
          'Reduced debugging and maintenance time',
        ],
        'color': Colors.blueAccent
      },
      'From fundamentals to \nadvanced, step by step': {
        'icon': Icons.school_rounded,
        'title': 'Step-by-Step Learning',
        'desc': 'A structured learning approach that takes you from Flutter fundamentals to advanced concepts, ensuring solid understanding at each level.',
        'points': [
          'Progressive learning curriculum',
          'Clear explanations of complex concepts',
          'Practical exercises and coding challenges',
        ],
        'color': Colors.blueAccent
      },
      'Trusted: official docs and \nexpert videos': {
        'icon': Icons.verified_rounded,
        'title': 'Trusted Resources',
        'desc': 'All resources are carefully vetted, including official Flutter documentation and expert-created content from industry professionals.',
        'points': [
          'Official Flutter documentation and guides',
          'Expert-created video tutorials and courses',
          'Community-verified learning materials',
        ],
        'color': Colors.blueAccent
      },
      'Consistent progress, visible \nresults': {
        'icon': Icons.trending_up_rounded,
        'title': 'Visible Progress',
        'desc': 'Track your learning journey with measurable progress and visible results, ensuring consistent growth in your Flutter development skills.',
        'points': [
          'Measurable skill development milestones',
          'Portfolio projects to showcase progress',
          'Regular assessments and feedback',
        ],
        'color': Colors.blueAccent
      },
    };
    
    final data = badgeData[label]!;
    
    return GestureDetector(
      onTap: () => onCardTap(data, 'Learning Resources'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.primary.withOpacity(0.14), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color.primary),
            const SizedBox(width: 6),
            Text(
              label,
              style: text.bodySmall?.copyWith(
                color: color.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 11,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 250.ms).moveY(begin: 6, end: 0, duration: 250.ms);
  }
}

// =====================
// Resources Detail Modal Card
// =====================
class _ResourcesDetailModalCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final String section;
  final VoidCallback onClose;

  const _ResourcesDetailModalCard({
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
            elevation: 20,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    color.withOpacity(0.05),
                  ],
                ),
                border: Border.all(color: color.withOpacity(0.2), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                    spreadRadius: 0,
                  ),
                ],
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
                  Text(
                    section,
                    style: text.bodyMedium?.copyWith(
                      color: color.withOpacity(0.7),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  if (card['desc'] != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        card['desc'] as String,
                        style: text.bodyLarge?.copyWith(
                          color: color.withOpacity(0.95),
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  if (card['points'] != null && (card['points'] as List).isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Key Benefits:',
                            style: text.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...((card['points'] as List).map((point) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin: const EdgeInsets.only(top: 8, right: 12),
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    point as String,
                                    style: text.bodyMedium?.copyWith(
                                      color: color.withOpacity(0.9),
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )).toList()),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

