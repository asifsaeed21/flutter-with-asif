import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/presentataion/widgets/ambient_animations.dart';
import 'dart:ui';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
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
    final location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded),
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
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Premium Hero Section (top)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _PremiumHeroSection(color: color, text: text),
                ),
              ),
              // Success Metrics (left)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _SuccessMetricsSection(
                    color: color, 
                    text: text,
                    onCardTap: _showDetailModal,
                  ),
                ),
              ),
              // Premium Skills Grid (right)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _PremiumSkillsGrid(
                    color: color, 
                    text: text,
                    onCardTap: _showDetailModal,
                  ),
                ),
              ),
              // Achievement Showcase (bottom)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _AchievementShowcase(
                    color: color, 
                    text: text,
                    onCardTap: _showDetailModal,
                  ),
                ),
              ),
              // Premium Contact Section (left)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _PremiumContactSection(color: color, text: text),
                ),
              ),
              // Social Proof Section (right)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _SocialProofSection(color: color, text: text),
                ),
              ),
              // Call to Action (bottom)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _PremiumCTASection(color: color, text: text),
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
            _AboutDetailModalCard(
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

class _PremiumHeroSection extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;

  const _PremiumHeroSection({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.9),
            color.primaryContainer.withOpacity(0.7),
            color.secondary.withOpacity(0.5),
          ],
          stops: const [0.0, 0.6, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          // Profile Section with Premium Design
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: color.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor: color.onPrimary.withOpacity(0.15),
                  backgroundImage: const AssetImage('assets/images/profile.jpg'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Asif Saeed',
                      style: text.titleLarge?.copyWith(
                        color: color.onPrimary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Flutter Developer & Tech Mentor',
                      style: text.bodyMedium?.copyWith(
                        color: color.onPrimary.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: color.onPrimary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: color.onPrimary.withOpacity(0.3)),
                      ),
                      child: Text(
                        '🚀 Available for Projects',
                        style: text.bodySmall?.copyWith(
                          color: color.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Premium Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _PremiumStatChip(
                icon: Icons.rocket_launch_rounded,
                label: '3+ Years',
                value: 'Experience',
                color: color,
                text: text,
              ),
              _PremiumStatChip(
                icon: Icons.apps_rounded,
                label: '15+ Apps',
                value: 'Delivered',
                color: color,
                text: text,
              ),
              _PremiumStatChip(
                icon: Icons.star_rounded,
                label: '4.9★',
                value: 'Rating',
                color: color,
                text: text,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PremiumStatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final ColorScheme color;
  final TextTheme text;

  const _PremiumStatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.onPrimary.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.onPrimary.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: color.onPrimary.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 18, color: color.onPrimary),
          const SizedBox(height: 4),
          Text(
            label,
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: text.bodySmall?.copyWith(
              color: color.onPrimary.withOpacity(0.8),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessMetricsSection extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;
  final Function(Map<String, dynamic>, String) onCardTap;

  const _SuccessMetricsSection({
    required this.color, 
    required this.text,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.secondaryContainer.withOpacity(0.7),
            color.tertiaryContainer.withOpacity(0.5),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.secondary.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.secondary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.trending_up_rounded, color: color.onSecondary, size: 18),
              ),
              const SizedBox(width: 8),
              Text(
                'Success Metrics',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color.onSecondaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Metrics Grid
          GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.6,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 4,
            itemBuilder: (context, index) {
              final metrics = [
                {
                  'icon': Icons.code_rounded, 
                  'title': 'Clean Code',
                  'desc': 'Writing maintainable, readable, and efficient code that follows best practices and industry standards.',
                  'points': [
                    'Follows SOLID principles',
                    'Comprehensive code documentation',
                    'Consistent naming conventions',
                    'Modular architecture design',
                    'Regular code reviews and refactoring'
                  ],
                  'color': Colors.blueAccent
                },
                {
                  'icon': Icons.speed_rounded, 
                  'title': 'Quality',
                  'desc': 'Delivering high-quality applications with robust testing, performance optimization, and user experience focus.',
                  'points': [
                    'Comprehensive unit testing',
                    'Performance optimization',
                    'User experience design',
                    'Cross-platform compatibility',
                    'Accessibility compliance'
                  ],
                  'color': Colors.blueAccent
                },
                {
                  'icon': Icons.security_rounded, 
                  'title': 'Security',
                  'desc': 'Implementing security best practices to protect user data and ensure application integrity.',
                  'points': [
                    'Data encryption and protection',
                    'Secure authentication systems',
                    'API security implementation',
                    'Regular security audits',
                    'Privacy compliance (GDPR, etc.)'
                  ],
                  'color': Colors.blueAccent
                },
                {
                  'icon': Icons.support_agent_rounded, 
                  'title': 'Support',
                  'desc': 'Providing comprehensive support and maintenance services for all delivered applications.',
                  'points': [
                    '24/7 technical support',
                    'Regular updates and maintenance',
                    'Bug fixes and improvements',
                    'Feature enhancements',
                    'Documentation and training'
                  ],
                  'color': Colors.blueAccent
                },
              ];
              final metric = metrics[index];
              return GestureDetector(
                onTap: () => onCardTap(metric, 'Success Metrics'),
                child: _MetricCard(
                  icon: metric['icon'] as IconData,
                  title: metric['title'] as String,
                  subtitle: '',
                  color: color,
                  text: text,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final ColorScheme color;
  final TextTheme text;

  const _MetricCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.blue.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.withOpacity(0.1),
                      Colors.blue.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.blue, size: 16),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: text.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.blue.shade800,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: text.bodySmall?.copyWith(
                color: Colors.blue.shade600,
                fontWeight: FontWeight.w400,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PremiumSkillsGrid extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;
  final Function(Map<String, dynamic>, String) onCardTap;

  const _PremiumSkillsGrid({
    required this.color, 
    required this.text,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    final skills = [
      {
        'icon': Icons.flutter_dash_rounded, 
        'name': 'Flutter', 
        'level': 'Expert', 
        'color': Colors.blueAccent,
        'desc': 'Mastery in Flutter framework for building beautiful, natively compiled applications for mobile, web, and desktop.',
        'points': [
          'Cross-platform development',
          'State management (Provider, Bloc, Riverpod)',
          'Custom widgets and animations',
          'Platform-specific integrations',
          'Performance optimization'
        ]
      },
      {
        'icon': Icons.code_rounded, 
        'name': 'Dart', 
        'level': 'Advanced', 
        'color': Colors.blueAccent,
        'desc': 'Proficient in Dart programming language with strong understanding of object-oriented programming and modern language features.',
        'points': [
          'Object-oriented programming',
          'Asynchronous programming',
          'Null safety implementation',
          'Dart collections and streams',
          'Package development'
        ]
      },
      {
        'icon': Icons.storage_rounded, 
        'name': 'Backend', 
        'level': 'Proficient', 
        'color': Colors.blueAccent,
        'desc': 'Experience in backend development with various technologies for building scalable server-side applications.',
        'points': [
          'Node.js and Express.js',
          'RESTful API development',
          'Database design (MongoDB, PostgreSQL)',
          'Authentication and authorization',
          'Cloud deployment (AWS, Vercel)'
        ]
      },
      {
        'icon': Icons.design_services_rounded, 
        'name': 'UI/UX', 
        'level': 'Expert', 
        'color': Colors.blueAccent,
        'desc': 'Expertise in creating intuitive and visually appealing user interfaces with focus on user experience.',
        'points': [
          'Material Design principles',
          'Custom UI components',
          'Responsive design',
          'User experience research',
          'Accessibility design'
        ]
      },
      {
        'icon': Icons.cloud_rounded, 
        'name': 'Firebase', 
        'level': 'Advanced', 
        'color': Colors.blueAccent,
        'desc': 'Comprehensive knowledge of Firebase services for building scalable and reliable applications.',
        'points': [
          'Firebase Authentication',
          'Cloud Firestore database',
          'Firebase Storage',
          'Cloud Functions',
          'Analytics and Crashlytics'
        ]
      },
      {
        'icon': Icons.architecture_rounded, 
        'name': 'Clean Code', 
        'level': 'Expert', 
        'color': Colors.blueAccent,
        'desc': 'Strong foundation in software engineering principles and clean code practices.',
        'points': [
          'SOLID principles',
          'Design patterns implementation',
          'Code refactoring',
          'Testing strategies',
          'Documentation practices'
        ]
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.psychology_rounded, color: color.onPrimary, size: 16),
            ),
            const SizedBox(width: 8),
            Text(
              'Core Competencies',
              style: text.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8
          ),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: skills.length,
          itemBuilder: (context, index) {
            final skill = skills[index];
            return GestureDetector(
              onTap: () => onCardTap(skill, 'Core Competencies'),
              child: _PremiumSkillCard(
                icon: skill['icon'] as IconData,
                name: skill['name'] as String,
                level: skill['level'] as String,
                color: skill['color'] as Color,
                colorScheme: color,
                textTheme: text,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _PremiumSkillCard extends StatelessWidget {
  final IconData icon;
  final String name;
  final String level;
  final Color color;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _PremiumSkillCard({
    required this.icon,
    required this.name,
    required this.level,
    required this.color,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.blue.withOpacity(0.03),
            blurRadius: 16,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.withOpacity(0.1),
                      Colors.blue.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.blue, size: 14),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      level,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.blue.shade600,
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AchievementShowcase extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;
  final Function(Map<String, dynamic>, String) onCardTap;

  const _AchievementShowcase({
    required this.color, 
    required this.text,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.tertiaryContainer.withOpacity(0.7),
            color.primaryContainer.withOpacity(0.5),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.tertiary.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.tertiary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.emoji_events_rounded, color: color.onTertiary, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                'Recent Achievements',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color.onTertiaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Achievement Cards
          Column(
            children: [
              GestureDetector(
                onTap: () => onCardTap({
                  'icon': Icons.verified_rounded,
                  'title': 'Production Apps',
                  'desc': 'Successfully deployed 15+ applications to both Google Play Store and Apple App Store, covering various industries and use cases.',
                  'points': [
                    '15+ published applications',
                    'Cross-platform compatibility',
                    'High user ratings (4.5+ stars)',
                    'Regular updates and maintenance',
                    'Successful monetization strategies'
                  ],
                  'color': Colors.blueAccent
                }, 'Recent Achievements'),
                child: _AchievementCard(
                  icon: Icons.verified_rounded,
                  title: 'Production Apps',
                  description: 'Successfully deployed 15+ apps to Play Store & App Store',
                  color: color,
                  text: text,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => onCardTap({
                  'icon': Icons.school_rounded,
                  'title': 'Mentorship',
                  'desc': 'Dedicated to helping developers learn and master Flutter development through comprehensive mentoring and educational content.',
                  'points': [
                    '50+ developers mentored',
                    'Online courses and tutorials',
                    'Code review sessions',
                    'Live coding workshops',
                    'Career guidance and support'
                  ],
                  'color': Colors.blueAccent
                }, 'Recent Achievements'),
                child: _AchievementCard(
                  icon: Icons.school_rounded,
                  title: 'Mentorship',
                  description: 'Helped 50+ developers master Flutter development',
                  color: color,
                  text: text,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => onCardTap({
                  'icon': Icons.trending_up_rounded,
                  'title': 'Client Satisfaction',
                  'desc': 'Maintaining exceptional client relationships through quality delivery, clear communication, and ongoing support.',
                  'points': [
                    '100% client satisfaction rate',
                    '5-star average rating',
                    'Repeat client rate: 85%',
                    'On-time project delivery',
                    '24/7 support availability'
                  ],
                  'color': Colors.blueAccent
                }, 'Recent Achievements'),
                child: _AchievementCard(
                  icon: Icons.trending_up_rounded,
                  title: 'Client Satisfaction',
                  description: '100% client satisfaction rate with 5-star reviews',
                  color: color,
                  text: text,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final ColorScheme color;
  final TextTheme text;

  const _AchievementCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.outline.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: color.outline.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color.primary, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: text.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumContactSection extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;

  const _PremiumContactSection({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.08),
            color.primaryContainer.withOpacity(0.2),
          ],
        ),
        border: Border.all(color: color.primary.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.contact_phone_rounded, color: color.onPrimary, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                'Get In Touch',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Contact Methods
          Column(
            children: [
              _ContactMethod(
                icon: Icons.chat_rounded,
                title: 'WhatsApp',
                subtitle: 'Fastest response time',
                value: '+92 335 5707333',
                color: Colors.green,
                colorScheme: color,
                textTheme: text,
                onTap: () => _launchWhatsApp('+923355707333'),
              ),
              const SizedBox(height: 10),
              _ContactMethod(
                icon: Icons.email_rounded,
                title: 'Email',
                subtitle: 'Professional inquiries',
                value: '23-cs-55@students.uettaxila.edu.pk',
                color: Colors.blue,
                colorScheme: color,
                textTheme: text,
                onTap: () => _launchEmail('23-cs-55@students.uettaxila.edu.pk'),
              ),
              const SizedBox(height: 10),
              _ContactMethod(
                icon: Icons.schedule_rounded,
                title: 'Response Time',
                subtitle: 'Usually within 2 hours',
                value: '24/7 Available',
                color: Colors.orange,
                colorScheme: color,
                textTheme: text,
                onTap: null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _launchWhatsApp(String phone) async {
    final url = 'https://wa.me/$phone?text=Hi Asif! I\'d like to discuss a Flutter project.';
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Handle error
    }
  }

  void _launchEmail(String email) async {
    final url = 'mailto:$email?subject=Flutter Project Inquiry&body=Hi Asif,%0D%0A%0D%0AI\'d like to discuss a Flutter project with you.%0D%0A%0D%0ABest regards,';
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Handle error
    }
  }
}

class _ContactMethod extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String value;
  final Color color;
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final VoidCallback? onTap;

  const _ContactMethod({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
    required this.colorScheme,
    required this.textTheme,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: colorScheme.outline.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: colorScheme.outline.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    value,
                    style: textTheme.bodySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: colorScheme.onSurfaceVariant,
                size: 14,
              ),
          ],
        ),
      ),
    );
  }
}

class _SocialProofSection extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;

  const _SocialProofSection({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.secondary.withOpacity(0.08),
            color.secondaryContainer.withOpacity(0.2),
          ],
        ),
        border: Border.all(color: color.secondary.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.secondary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.people_rounded, color: color.onSecondary, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                'Social Proof',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Social Links
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _SocialLink(
                icon: Icons.public_rounded,
                label: 'Portfolio',
                url: 'https://asifsaeed.vercel.app/',
                color: Colors.blue,
                colorScheme: color,
                textTheme: text,
              ),
              _SocialLink(
                icon: Icons.link_rounded,
                label: 'LinkedIn',
                url: 'https://www.linkedin.com/in/m-asif-saeed-5b077a296',
                color: Color(0xFF0A66C2),
                colorScheme: color,
                textTheme: text,
              ),
              _SocialLink(
                icon: Icons.code_rounded,
                label: 'GitHub',
                url: 'https://github.com/asifsaeed21',
                color: Colors.black87,
                colorScheme: color,
                textTheme: text,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;
  final Color color;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _SocialLink({
    required this.icon,
    required this.label,
    required this.url,
    required this.color,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _launchUrl(url),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: colorScheme.outline.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: colorScheme.outline.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchUrl(String url) async {
    if (url == '#') return;
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Handle error
    }
  }
}

class _PremiumCTASection extends StatelessWidget {
  final ColorScheme color;
  final TextTheme text;

  const _PremiumCTASection({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.8),
            color.primaryContainer.withOpacity(0.6),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.rocket_launch_rounded,
            size: 32,
            color: color.onPrimary,
          ),
          const SizedBox(height: 12),
          Text(
            'Ready to Build Something Amazing?',
            style: text.titleSmall?.copyWith(
              color: color.onPrimary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Let\'s turn your vision into reality with cutting-edge Flutter development',
            style: text.bodySmall?.copyWith(
              color: color.onPrimary.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // CTA Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _launchWhatsApp('+923355707333'),
                  icon: Icon(Icons.chat_rounded, size: 16),
                  label: const Text('Start Chat'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: text.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _launchEmail('23-cs-55@students.uettaxila.edu.pk'),
                  icon: Icon(Icons.email_rounded, size: 16),
                  label: const Text('Send Email'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color.surface,
                    foregroundColor: color.primary,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: text.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _launchWhatsApp(String phone) async {
    final url = 'https://wa.me/$phone?text=Hi Asif! I\'d like to discuss a Flutter project.';
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Handle error
    }
  }

  void _launchEmail(String email) async {
    final url = 'mailto:$email?subject=Flutter Project Inquiry&body=Hi Asif,%0D%0A%0D%0AI\'d like to discuss a Flutter project with you.%0D%0A%0D%0ABest regards,';
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Handle error
    }
  }
}

// =====================
// About Detail Modal Card
// =====================
class _AboutDetailModalCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final String section;
  final VoidCallback onClose;

  const _AboutDetailModalCard({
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

