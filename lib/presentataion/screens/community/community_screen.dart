import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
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
        title: const Text('Community'),
        leading: null,
        elevation: 0,
      ),
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
          // Community header (top)
          SliverToBoxAdapter(
            child: _CommunityHeader()
                .animate()
                .fadeIn(duration: 2000.ms, curve: Curves.easeOut)
                .moveY(begin: -100, end: 0, duration: 2000.ms, curve: Curves.easeOutCubic),
          ),
          // Community features (left)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: _CommunityFeatures(onCardTap: _showDetailModal)
                  .animate()
                  .fadeIn(duration: 2000.ms, curve: Curves.easeOut)
                  .moveX(begin: -size.width, end: 0, duration: 2000.ms, curve: Curves.easeOutCubic),
            ),
          ),
          // Community stats (right)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: _CommunityStats(onCardTap: _showDetailModal)
                  .animate()
                  .fadeIn(duration: 2000.ms, curve: Curves.easeOut)
                  .moveX(begin: size.width, end: 0, duration: 2000.ms, curve: Curves.easeOutCubic),
            ),
          ),
          // Community activities (bottom)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: _CommunityActivities()
                  .animate()
                  .fadeIn(duration: 2000.ms, curve: Curves.easeOut)
                  .moveY(begin: 100, end: 0, duration: 2000.ms, curve: Curves.easeOutCubic),
            ),
          ),
          // Bottom spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
            ],
          ),
          // Modal overlay
          if (_selectedCard != null)
            _CommunityDetailModalCard(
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

// Community Header Widget
class _CommunityHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.95),
            color.primaryContainer.withOpacity(0.9),
            color.secondary.withOpacity(0.4),
            color.tertiary.withOpacity(0.2),
          ],
          stops: const [0.0, 0.4, 0.8, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: color.primary.withOpacity(0.1),
            blurRadius: 40,
            offset: const Offset(0, 20),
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
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.people_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Join Our Community',
                  style: text.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Connect with fellow Flutter developers, share projects, get help, and grow together!',
            style: text.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// Community Features Widget
class _CommunityFeatures extends StatelessWidget {
  final Function(Map<String, dynamic>, String) onCardTap;
  
  const _CommunityFeatures({required this.onCardTap});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    final features = [
      {
        'icon': Icons.chat_rounded, 
        'title': 'Discussions', 
        'subtitle': 'Ask questions',
        'desc': 'Engage in meaningful conversations with fellow Flutter developers, ask questions, share knowledge, and learn from the community.',
        'points': [
          'Ask technical questions and get expert answers',
          'Share your learning experiences and insights',
          'Participate in code reviews and feedback sessions',
        ],
        'color': Colors.blueAccent
      },
      {
        'icon': Icons.share_rounded, 
        'title': 'Project Sharing', 
        'subtitle': 'Projects',
        'desc': 'Showcase your Flutter projects, get feedback, and inspire others with your creative solutions and innovative ideas.',
        'points': [
          'Share your latest Flutter applications',
          'Get constructive feedback and suggestions',
          'Inspire others with your creative solutions',
        ],
        'color': Colors.blueAccent
      },
      {
        'icon': Icons.help_rounded, 
        'title': 'Get Help', 
        'subtitle': 'Get support',
        'desc': 'Get immediate help and support from experienced developers when you encounter challenges in your Flutter journey.',
        'points': [
          'Get quick solutions to technical problems',
          'Receive guidance from experienced developers',
          'Access troubleshooting resources and guides',
        ],
        'color': Colors.blueAccent
      },
      {
        'icon': Icons.event_rounded, 
        'title': 'Events', 
        'subtitle': 'Join our meetups',
        'desc': 'Participate in community events, workshops, and meetups to network, learn, and stay updated with the latest Flutter trends.',
        'points': [
          'Attend virtual and in-person meetups',
          'Participate in coding workshops and hackathons',
          'Network with industry professionals',
        ],
        'color': Colors.blueAccent
      },
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Community Features',
          style: text.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: color.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.15,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: features.length,
          itemBuilder: (context, index) {
            final feature = features[index];
            return GestureDetector(
              onTap: () => onCardTap(feature, 'Community Features'),
              child: _FeatureCard(
                icon: feature['icon'] as IconData,
                title: feature['title'] as String,
                subtitle: feature['subtitle'] as String,
                color: color.primary,
              ),
            ).animate(delay: (index * 100).ms)
                .fadeIn(duration: 400.ms)
                .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0), curve: Curves.easeOutBack)
                .moveY(begin: 20, end: 0, curve: Curves.easeOutCubic);
          },
        ),
      ],
    );
  }
}

// Feature Card Widget
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.08),
            color.withOpacity(0.12),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.withOpacity(0.2),
                  color.withOpacity(0.3),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: text.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: text.bodySmall?.copyWith(
              color: color.withOpacity(0.8),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// Community Stats Widget
class _CommunityStats extends StatelessWidget {
  final Function(Map<String, dynamic>, String) onCardTap;
  
  const _CommunityStats({required this.onCardTap});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    final stats = [
      {
        'icon': Icons.people_rounded, 
        'label': '1.2K+ Members', 
        'color': color.primary,
        'title': '1.2K+ Active Members',
        'desc': 'Our community has grown to over 1,200 active Flutter developers from around the world, creating a diverse and vibrant learning environment.',
        'points': [
          'Diverse global community of developers',
          'Active participation in discussions and projects',
          'Regular engagement in community events',

        ],
        'chipColor': Colors.blueAccent
      },
      {
        'icon': Icons.chat_rounded, 
        'label': '500+ Discussions', 
        'color': color.secondary,
        'title': '500+ Technical Discussions',
        'desc': 'Over 500 meaningful technical discussions have taken place, covering everything from basic Flutter concepts to advanced development techniques.',
        'points': [
          'Comprehensive coverage of Flutter topics',
          'Expert answers and solutions provided',
          'Active participation from community members',
        ],
        'chipColor': Colors.blueAccent
      },
      {
        'icon': Icons.code_rounded, 
        'label': '200+ Projects', 
        'color': color.tertiary,
        'title': '200+ Shared Projects',
        'desc': 'Community members have shared over 200 Flutter projects, showcasing their creativity, skills, and innovative solutions.',
        'points': [
          'Diverse range of project types and complexity',
          'Open-source contributions and collaborations',
          'Code reviews and feedback sessions',
        ],
        'chipColor': Colors.blueAccent
      },
      {
        'icon': Icons.star_rounded, 
        'label': '50+ Contributors', 
        'color': color.primary,
        'title': '50+ Active Contributors',
        'desc': 'More than 50 dedicated community members actively contribute to discussions, projects, and community initiatives.',
        'points': [
          'Regular content creation and sharing',
          'Mentorship and guidance for newcomers',
          'Community event organization and participation',

        ],
        'chipColor': Colors.blueAccent
      },
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Community Stats',
          style: text.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: color.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: stats.map((stat) => GestureDetector(
            onTap: () => onCardTap(stat, 'Community Statistics'),
            child: _StatChip(
              icon: stat['icon'] as IconData,
              label: stat['label'] as String,
              color: stat['color'] as Color,
            ),
          )).toList(),
        ),
      ],
    );
  }
}

// Stat Chip Widget
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  
  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: text.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Community Activities Widget
class _CommunityActivities extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    final activities = [
      {'title': 'Community Discussion', 'subtitle': 'Join our WhatsApp group', 'icon': Icons.emoji_events_rounded},
      {'title': 'Project Showcase', 'subtitle': 'Share your latest projects', 'icon': Icons.rocket_launch_rounded},
      {'title': 'Q&A Sessions', 'subtitle': 'Get answers from experts', 'icon': Icons.question_answer_rounded},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upcoming Activities',
          style: text.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: color.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        ...activities.asMap().entries.map((entry) {
          final index = entry.key;
          final activity = entry.value;
          final String title = activity['title'] as String;
          return _ActivityCard(
            title: title,
            subtitle: activity['subtitle'] as String,
            icon: activity['icon'] as IconData,
            heroTag: 'qa_activity_$index',
            onTap: () {
              if (title == 'Q&A Sessions') {
                context.push('/community/qa');
              } else if (title == 'Project Showcase') {
                context.push('/projects');
              } else if (title == 'Community Discussion') {
                final Uri uri = Uri.parse('https://chat.whatsapp.com/KfvuuBYteV5BKf2LKsdD9v');
                launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
          ).animate(delay: (index * 150).ms)
              .fadeIn(duration: 500.ms)
              .slideX(begin: 0.3, end: 0, curve: Curves.easeOutCubic)
              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.0, 1.0), curve: Curves.easeOutBack);
        }).toList(),
      ],
    );
  }
}

// Activity Card Widget
class _ActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String? heroTag;
  final VoidCallback? onTap;
  
  const _ActivityCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.heroTag,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    
    Widget cardContent = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.surface,
              color.surface.withOpacity(0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.outline.withOpacity(0.1), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.shadow.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: color.shadow.withOpacity(0.04),
              blurRadius: 30,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.primary.withOpacity(0.15),
                    color.primary.withOpacity(0.25),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: color.primary.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(icon, color: color.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: color.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: text.bodySmall?.copyWith(
                      color: color.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: color.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );

    if (heroTag != null) {
      return Hero(
        tag: heroTag!,
        child: cardContent,
      );
    }
    
    return cardContent;
  }
}

// =====================
// Community Detail Modal Card
// =====================
class _CommunityDetailModalCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final String section;
  final VoidCallback onClose;

  const _CommunityDetailModalCard({
    super.key,
    required this.card,
    required this.section,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final color = card['chipColor'] as Color? ?? card['color'] as Color? ?? Theme.of(context).colorScheme.primary;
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
                            'Key Highlights:',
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
