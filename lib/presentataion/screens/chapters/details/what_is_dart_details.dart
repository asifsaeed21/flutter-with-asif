import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WhatIsDartDetailsScreen extends StatefulWidget {
  const WhatIsDartDetailsScreen({super.key});

  @override
  State<WhatIsDartDetailsScreen> createState() => _WhatIsDartDetailsScreenState();
}

class _WhatIsDartDetailsScreenState extends State<WhatIsDartDetailsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code copied to clipboard!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('What is Dart?'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            _buildHeaderCard(color, text),
            const SizedBox(height: 20),

            // Introduction Section
            _buildIntroductionCard(color, text),
            const SizedBox(height: 20),

            // Key Features Section
            _buildKeyFeaturesCard(color, text),
            const SizedBox(height: 20),

            // Dart vs Other Languages Section
            _buildComparisonCard(color, text),
            const SizedBox(height: 20),

            // Dart History Section
            _buildHistoryCard(color, text),
            const SizedBox(height: 20),

            // Use Cases Section
            _buildUseCasesCard(color, text),
            const SizedBox(height: 20),

            // Getting Started Section
            _buildGettingStartedCard(color, text),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(ColorScheme color, TextTheme text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.primary.withOpacity(0.92),
            color.primaryContainer.withOpacity(0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.25),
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
                child: Icon(Icons.code, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Understanding Dart',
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
            'Dart is a modern, object-oriented programming language designed for building fast, scalable applications.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildIntroductionCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.8),
              color.tertiary.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.info_outline, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'What is Dart?',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Dart is a client-optimized programming language developed by Google. It\'s designed to be easy to learn, highly productive, and deployable across multiple platforms.',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 16),
            _buildFeatureRow(
              Icons.speed,
              'Fast Performance',
              'Compiled to native ARM code for maximum speed on mobile devices',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.security,
              'Type Safe',
              'Strong typing system prevents runtime errors and improves code quality',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.extension,
              'Flexible',
              'Supports both object-oriented and functional programming paradigms',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.memory,
              'Memory Efficient',
              'Garbage collection and efficient memory management',
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildKeyFeaturesCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.8),
              color.secondary.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.star_outline, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Key Features',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFeatureCard(
              '🎯',
              'Null Safety',
              'Prevents null reference errors at compile time',
              color,
              text,
            ),
            _buildFeatureCard(
              '⚡',
              'Hot Reload',
              'See changes instantly during development',
              color,
              text,
            ),
            _buildFeatureCard(
              '🔧',
              'Rich Standard Library',
              'Comprehensive set of built-in libraries and APIs',
              color,
              text,
            ),
            _buildFeatureCard(
              '🌐',
              'Cross-Platform',
              'Run on mobile, web, desktop, and server',
              color,
              text,
            ),
            _buildFeatureCard(
              '📦',
              'Package Manager',
              'pub.dev provides thousands of packages',
              color,
              text,
            ),
            _buildFeatureCard(
              '🎨',
              'Modern Syntax',
              'Clean, readable, and expressive code',
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildComparisonCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.75),
              color.secondaryContainer.withOpacity(0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.compare_arrows, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Dart vs Other Languages',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildComparisonRow(
              'Dart vs JavaScript',
              'Dart is compiled, type-safe, and has better performance',
              Icons.javascript,
              color,
              text,
            ),
            _buildComparisonRow(
              'Dart vs Java',
              'Dart has more concise syntax and better null safety',
              Icons.code,
              color,
              text,
            ),
            _buildComparisonRow(
              'Dart vs Swift',
              'Dart is cross-platform while Swift is iOS-specific',
              Icons.phone_iphone,
              color,
              text,
            ),
            _buildComparisonRow(
              'Dart vs Kotlin',
              'Dart has better Flutter integration and hot reload',
              Icons.android,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildHistoryCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.primary.withOpacity(0.25),
              color.primaryContainer.withOpacity(0.65),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.history, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Dart History',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildHistoryItem(
              '2011',
              'Dart was first announced by Google',
              'Initial release as a web programming language',
              color,
              text,
            ),
            _buildHistoryItem(
              '2013',
              'Dart 1.0 released',
              'First stable version with core features',
              color,
              text,
            ),
            _buildHistoryItem(
              '2017',
              'Flutter announced',
              'Dart became the language for Flutter development',
              color,
              text,
            ),
            _buildHistoryItem(
              '2018',
              'Dart 2.0 released',
              'Major rewrite with sound type system',
              color,
              text,
            ),
            _buildHistoryItem(
              '2020',
              'Null Safety introduced',
              'Dart 2.12 with null safety by default',
              color,
              text,
            ),
            _buildHistoryItem(
              '2023',
              'Dart 3.0 released',
              'Pattern matching and sealed classes',
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildUseCasesCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.secondary.withOpacity(0.10),
              color.secondaryContainer.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.apps, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Use Cases',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildUseCaseCard(
              '📱',
              'Mobile Apps',
              'Flutter apps for iOS and Android',
              color,
              text,
            ),
            _buildUseCaseCard(
              '🌐',
              'Web Applications',
              'Progressive web apps and web frontends',
              color,
              text,
            ),
            _buildUseCaseCard(
              '🖥️',
              'Desktop Apps',
              'Cross-platform desktop applications',
              color,
              text,
            ),
            _buildUseCaseCard(
              '⚙️',
              'Backend Services',
              'Server-side applications and APIs',
              color,
              text,
            ),
            _buildUseCaseCard(
              '🎮',
              'Games',
              '2D and 3D game development',
              color,
              text,
            ),
            _buildUseCaseCard(
              '🔧',
              'CLI Tools',
              'Command-line utilities and scripts',
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1000.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildGettingStartedCard(ColorScheme color, TextTheme text) {
    const String helloDartCode = '''void main() {
  // This is the entry point of a Dart program
  print('Hello, Dart!');
  
  // Variables
  String name = 'Flutter Developer';
  int age = 25;
  bool isLearning = true;
  
  // Functions
  String greet(String person) {
    return 'Hello, \$person!';
  }
  
  // Call the function
  print(greet(name));
  
  // Lists
  List<String> languages = ['Dart', 'Flutter', 'Mobile'];
  print('Learning: \${languages.join(', ')}');
}''';

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.75),
              color.secondaryContainer.withOpacity(0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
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
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.play_arrow, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Getting Started',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Here\'s a simple Dart program to get you started:',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'hello_dart.dart',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(helloDartCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    helloDartCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.primaryContainer.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: color.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Run this code in DartPad or your local Dart environment!',
                      style: text.bodyMedium?.copyWith(color: color.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildFeatureRow(IconData icon, String title, String subtitle, ColorScheme color, TextTheme text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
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
                Text(
                  subtitle,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(String emoji, String title, String description, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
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
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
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
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String year, String title, String description, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.primary,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              year,
              style: text.labelSmall?.copyWith(
                color: color.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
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
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCaseCard(String emoji, String title, String description, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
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
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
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
