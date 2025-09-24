import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/presentataion/widgets/ambient_animations.dart';
import 'dart:ui';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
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

    final projects = const [
      {
        'title': 'Rakapay App',
        'subtitle': 'Fintech • Get paid faster',
        'icon': Icons.payments_rounded,
        'route': '/projects/rakapay',
        'featured': true,
      },
      {
        'title': 'Guild Management ',
        'subtitle': 'Assign work •  records • ',
        'icon': Icons.groups_rounded,
        'route': '/projects/guild',
        'featured': true,
      },
      {
        'title': 'Online Car Store',
        'subtitle': 'Cars • Repair • Accessories',
        'icon': Icons.directions_car_rounded,
        'route': '/projects/car',
        'featured': true,
      },
    ];

    final location = GoRouterState.of(context).uri.toString();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/home');
            }
          },
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
            // Enhanced hero banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    color.primary.withOpacity(0.15),
                    color.tertiary.withOpacity(0.12),
                    color.secondary.withOpacity(0.08),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: color.outline.withOpacity(0.15)),
                boxShadow: [
                  BoxShadow(
                    color: color.primary.withOpacity(0.20),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: color.tertiary.withOpacity(0.10),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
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
                          color: color.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: color.primary.withOpacity(0.3)),
                        ),
                        child: Icon(Icons.rocket_launch_rounded, color: color.primary, size: 18),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Premium Flutter Projects',
                              style: text.titleMedium?.copyWith(
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Crafted with passion • Built for excellence',
                              style: text.bodySmall?.copyWith(
                                color: color.onSurface.withOpacity(0.7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _buildHeroChip(context, Icons.speed_rounded, 'Lightning Fast', _showDetailModal),
                      _buildHeroChip(context, Icons.palette_rounded, 'Stunning Design', _showDetailModal),
                      _buildHeroChip(context, Icons.architecture_rounded, 'Clean Code', _showDetailModal),
                      _buildHeroChip(context, Icons.verified_rounded, 'Production Ready', _showDetailModal),
                      _buildHeroChip(context, Icons.auto_awesome_rounded, 'Modern UI', _showDetailModal),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Projects count indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.surface.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.outline.withOpacity(0.1)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.apps_rounded, size: 14, color: color.primary),
                  const SizedBox(width: 4),
                  Text(
                    '${projects.length} Premium Projects',
                    style: text.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color.onSurface.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  final project = projects[index];
                  final String title = project['title'] as String;
                  final String subtitle = project['subtitle'] as String;
                  final IconData icon = project['icon'] as IconData? ?? Icons.apps_rounded;
                  final String? route = project['route'] as String?;
                  final bool featured = project['featured'] as bool? ?? false;

                  return _ProjectCard(
                    title: title,
                    subtitle: subtitle,
                    icon: icon,
                    highlight: featured,
                    onTap: () {
                      if (route != null) {
                        context.push(route);
                      }
                    },
                    index: index,
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
              ],
            ),
          ),
          // Modal overlay
          if (_selectedCard != null)
            _ProjectsDetailModalCard(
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



// Enhanced hero chip with better styling and animations
Widget _buildHeroChip(BuildContext context, IconData icon, String label, Function(Map<String, dynamic>, String) onCardTap) {
  final color = Theme.of(context).colorScheme;
  final text = Theme.of(context).textTheme;
  
  // Define detailed content for each chip
  final chipData = {
    'Lightning Fast': {
      'icon': Icons.speed_rounded,
      'title': 'Lightning Fast',
      'desc': 'Optimized performance with blazing-fast load times and smooth animations that provide an exceptional user experience.',
      'points': [
        'Optimized rendering performance',
        'Efficient state management',
        'Lazy loading implementation',
        'Memory optimization techniques',
        'Smooth 60fps animations'
      ],
      'color': Colors.blueAccent
    },
    'Stunning Design': {
      'icon': Icons.palette_rounded,
      'title': 'Stunning Design',
      'desc': 'Beautiful, modern UI designs that captivate users with attention to detail and exceptional visual appeal.',
      'points': [
        'Material Design 3 principles',
        'Custom animations and transitions',
        'Responsive design patterns',
        'Accessibility compliance',
        'Brand-consistent theming'
      ],
      'color': Colors.blueAccent
    },
    'Clean Code': {
      'icon': Icons.architecture_rounded,
      'title': 'Clean Code',
      'desc': 'Well-structured, maintainable code following industry best practices and clean architecture principles.',
      'points': [
        'SOLID principles implementation',
        'Comprehensive documentation',
        'Unit and widget testing',
        'Code review processes',
        'Refactoring and optimization'
      ],
      'color': Colors.blueAccent
    },
    'Production Ready': {
      'icon': Icons.verified_rounded,
      'title': 'Production Ready',
      'desc': 'Enterprise-grade applications built with scalability, security, and reliability in mind for real-world deployment.',
      'points': [
        'Error handling and logging',
        'Security best practices',
        'Performance monitoring',
        'Scalable architecture',
        'CI/CD pipeline integration'
      ],
      'color': Colors.blueAccent
    },
    'Modern UI': {
      'icon': Icons.auto_awesome_rounded,
      'title': 'Modern UI',
      'desc': 'Contemporary user interfaces that leverage the latest design trends and cutting-edge UI components.',
      'points': [
        'Latest Flutter widgets',
        'Custom component libraries',
        'Dark/light theme support',
        'Gesture-based interactions',
        'Platform-specific adaptations'
      ],
      'color': Colors.blueAccent
    },
  };
  
  final data = chipData[label]!;
  
  return GestureDetector(
    onTap: () => onCardTap(data, 'Project Features'),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            color.surface.withOpacity(0.8),
            color.surface.withOpacity(0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.outline.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: color.tertiary.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: color.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, size: 12, color: color.primary),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: text.labelSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    ),
  );
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.index,
    this.highlight = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final int index;
  final bool highlight;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return AnimatedScale(
      duration: 120.ms,
      scale: _pressed ? 0.98 : 1,
      child: InkWell(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // Enhanced glow backdrop with multiple shadows
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: (widget.highlight ? color.primary : color.tertiary).withOpacity(0.25),
                    blurRadius: 20,
                    spreadRadius: 1,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: (widget.highlight ? color.primary : color.secondary).withOpacity(0.15),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: color.primary.withOpacity(0.08),
                    blurRadius: 8,
                    spreadRadius: 0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      (widget.highlight ? color.primary : color.secondary).withOpacity(0.12),
                      color.tertiary.withOpacity(0.10),
                      color.surface.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: (widget.highlight ? color.primary : color.outline).withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                padding: const EdgeInsets.all(12),
                child: Stack(
                  children: [
                    // Enhanced decorative shapes with animations
                    Positioned(
                      right: -10,
                      top: -10,
                      child: _CircleDecoration(
                        color: color.primary.withOpacity(0.15), 
                        size: 70,
                      ),
                    ),
                    Positioned(
                      left: -15,
                      bottom: -15,
                      child: _CircleDecoration(
                        color: color.tertiary.withOpacity(0.12), 
                        size: 90,
                      ),
                    ),
                    Positioned(
                      right: 15,
                      top: 30,
                      child: _CircleDecoration(
                        color: color.secondary.withOpacity(0.08), 
                        size: 40,
                      ),
                    ),

                    // Enhanced content with better animations
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                color.surface.withOpacity(0.9),
                                color.surface.withOpacity(0.7),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            border: Border.all(
                              color: (widget.highlight ? color.primary : color.outline).withOpacity(0.2),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: color.primary.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.icon, 
                            color: widget.highlight ? color.primary : color.tertiary, 
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: text.titleSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          textAlign: TextAlign.center,
                          style: text.bodySmall?.copyWith(
                            color: color.onSurface.withOpacity(0.8),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Enhanced featured badge with better animations
            if (widget.highlight)
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        color.primary.withOpacity(0.15),
                        color.primary.withOpacity(0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: color.primary.withOpacity(0.3),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.primary.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star_rounded, 
                        size: 12, 
                        color: color.primary,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'Featured', 
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CircleDecoration extends StatelessWidget {
  const _CircleDecoration({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

Widget _miniTag(BuildContext context, IconData icon, String text) {
  final color = Theme.of(context).colorScheme;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: color.surface.withOpacity(0.7),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: color.outline.withOpacity(0.1)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color.primary),
        const SizedBox(width: 4),
        Text(text, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}

// =====================
// Projects Detail Modal Card
// =====================
class _ProjectsDetailModalCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final String section;
  final VoidCallback onClose;

  const _ProjectsDetailModalCard({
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
                            'Key Features:',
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

