import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WhyChooseFlutterDetailsScreen extends StatelessWidget {
  const WhyChooseFlutterDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Why Choose Flutter?'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/chapter/1'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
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
                        child: Icon(Icons.star_outline, color: color.onPrimary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Why Choose Flutter?',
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
                    'Discover the compelling reasons to choose Flutter for your next project',
                    style: text.bodyMedium?.copyWith(
                      color: color.onPrimary.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 20),

            // Performance Section
            _buildSectionCard(
              '🚀 Exceptional Performance That Matters',
              'Performance isn\'t just a buzzword in Flutter - it\'s a fundamental design principle that delivers real-world benefits to both developers and users. Flutter\'s performance advantages translate directly into better user experiences and business outcomes.\n\n**⚡ The Performance Advantage:**\n\n**Native-Level Speed:**\nFlutter apps run at near-native performance because they\'re compiled directly to ARM machine code. This means:\n• **No JavaScript Bridge**: Eliminates the performance bottleneck found in other frameworks\n• **Direct Hardware Access**: Your code runs directly on the device\'s processor\n• **Optimized Memory Usage**: Efficient memory management reduces crashes and improves stability\n• **Consistent 60 FPS**: Smooth animations and interactions across all devices\n\n**🎮 Real-World Performance Benefits:**\n\n**For Users:**\n• **Instant App Launch**: Apps start quickly, keeping users engaged\n• **Smooth Scrolling**: Buttery-smooth list scrolling and page transitions\n• **Responsive Touch**: Immediate feedback on user interactions\n• **Battery Efficiency**: Optimized rendering reduces battery drain\n• **Stable Performance**: Consistent behavior across different device specifications\n\n**For Developers:**\n• **Predictable Performance**: Same performance characteristics across platforms\n• **Easy Optimization**: Built-in tools for performance monitoring and debugging\n• **Scalable Architecture**: Performance remains consistent as apps grow in complexity\n• **Future-Proof**: Performance improvements benefit all Flutter apps automatically\n\n**📊 Performance Comparison:**\n• **Startup Time**: 2-3x faster than React Native\n• **Animation Performance**: 60 FPS vs 30-45 FPS in other frameworks\n• **Memory Usage**: 20-30% less memory consumption\n• **Battery Life**: 15-25% better battery efficiency\n\n**🎯 Performance in Action:**\n• **Complex Animations**: Smooth transitions and custom animations\n• **Data-Heavy Apps**: Fast rendering of large datasets and complex UIs\n• **Real-Time Applications**: Low-latency updates for chat, gaming, and collaboration\n• **Media Applications**: Smooth video playback and image processing\n\n**The Bottom Line:**\nFlutter\'s performance isn\'t just about speed - it\'s about delivering the smooth, responsive experience that users expect from modern applications. This performance advantage directly translates to higher user satisfaction, better app store ratings, and increased user retention.',
              Icons.speed,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Cost Effectiveness Section
            _buildSectionCard(
              '💰 Smart Investment: Cost-Effective Development',
              'In today\'s competitive market, every business decision must deliver maximum value. Flutter isn\'t just a development framework - it\'s a strategic investment that pays dividends throughout your project\'s lifecycle.\n\n**💡 The Business Case for Flutter:**\n\n**Immediate Cost Savings:**\n• **Single Development Team**: One team builds for all platforms instead of separate iOS, Android, and web teams\n• **Reduced Hiring Costs**: No need to find platform-specific developers\n• **Lower Infrastructure**: Single codebase means less complex CI/CD pipelines\n• **Unified Testing**: One test suite covers all platforms\n\n**Long-Term Value:**\n• **Faster Time-to-Market**: Launch on all platforms simultaneously\n• **Reduced Maintenance**: One codebase to maintain instead of multiple\n• **Consistent Updates**: Deploy features across all platforms at once\n• **Lower Bug Rates**: Single codebase means fewer platform-specific issues\n\n**📈 Real-World Cost Benefits:**\n\n**Development Time Reduction:**\n• **50-70% Faster Development**: Companies report significant time savings\n• **Parallel Platform Development**: Build for all platforms simultaneously\n• **Rapid Prototyping**: Quick iterations and feature testing\n• **Faster Bug Fixes**: Fix once, deploy everywhere\n\n**Resource Optimization:**\n• **Smaller Team Size**: 2-3 developers can handle what traditionally requires 6-8\n• **Skill Consolidation**: Developers can work on all platforms\n• **Reduced Context Switching**: No need to switch between different codebases\n• **Unified Knowledge Base**: One set of documentation and best practices\n\n**🎯 Business Impact Examples:**\n\n**Startup Success Stories:**\n• **Faster MVP Development**: Launch minimum viable products in weeks, not months\n• **Lower Burn Rate**: Reduced development costs extend runway\n• **Faster Iteration**: Quick user feedback incorporation\n• **Competitive Advantage**: Launch before competitors with native-only approaches\n\n**Enterprise Benefits:**\n• **Consistent User Experience**: Same interface across all touchpoints\n• **Reduced Training Costs**: One UI paradigm for users to learn\n• **Easier Maintenance**: Single codebase for IT teams to manage\n• **Future-Proof Investment**: Platform updates benefit all deployments\n\n**💼 ROI Calculation:**\n\n**Traditional Approach (3 Platforms):**\n• 3 separate development teams\n• 3 different codebases to maintain\n• 3x testing and QA effort\n• 3x deployment and monitoring\n\n**Flutter Approach:**\n• 1 development team\n• 1 codebase to maintain\n• Unified testing and QA\n• Single deployment pipeline\n\n**Result: 60-70% cost reduction**\n\n**🏆 Success Stories:**\n• **Alibaba**: 50% reduction in development time for Xianyu app\n• **Google Ads**: Unified codebase across mobile and web\n• **BMW**: Consistent experience across all My BMW app platforms\n• **eBay Motors**: Faster feature delivery and reduced maintenance\n\n**The Bottom Line:**\nFlutter isn\'t just about saving money - it\'s about maximizing your return on investment. The cost savings are immediate, but the long-term benefits of faster development, easier maintenance, and consistent user experience create lasting competitive advantages.',
              Icons.savings,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Rich Widgets Section
            _buildSectionCard(
              '🎨 Rich Widget Ecosystem: Building Beautiful UIs',
              'Flutter\'s widget system is more than just a collection of UI components - it\'s a comprehensive toolkit that empowers developers to create stunning, pixel-perfect interfaces that would be impossible or extremely difficult with other frameworks.\n\n**🧩 The Widget Philosophy:**\n\n**Everything is a Widget:**\nIn Flutter, everything you see and interact with is a widget. This unified approach means:\n• **Consistent API**: Same patterns for buttons, text, layouts, and animations\n• **Composable Design**: Build complex UIs by combining simple widgets\n• **Infinite Customization**: Every widget can be customized to your exact needs\n• **Predictable Behavior**: Widgets behave consistently across all platforms\n\n**🎨 Comprehensive Widget Library:**\n\n**Material Design Widgets:**\n• **Complete Implementation**: Every Material Design component is available\n• **Accessibility Built-in**: Screen readers, keyboard navigation, and high contrast\n• **Theme Support**: Consistent theming across your entire app\n• **Animation Ready**: Smooth transitions and micro-interactions\n• **Platform Adaptation**: Automatically adapts to platform conventions\n\n**Cupertino (iOS) Widgets:**\n• **Authentic iOS Experience**: Native iOS look and feel\n• **Platform-Specific Behaviors**: iOS-style navigation, alerts, and interactions\n• **Consistent with iOS Guidelines**: Follows Apple\'s Human Interface Guidelines\n• **Seamless Integration**: Works perfectly with iOS-specific features\n\n**Layout & Structure Widgets:**\n• **Flexible Layouts**: Row, Column, Stack, Wrap, and Flow widgets\n• **Responsive Design**: Adaptive layouts for different screen sizes\n• **Advanced Positioning**: Absolute and relative positioning options\n• **Constraint-Based Layout**: Powerful constraint system for complex layouts\n\n**🎭 Animation & Interaction Widgets:**\n• **Built-in Animations**: Smooth transitions, fades, and transforms\n• **Gesture Recognition**: Tap, drag, pinch, and custom gestures\n• **Physics-Based Animations**: Realistic motion and spring animations\n• **Custom Animation Controllers**: Full control over animation timing and curves\n\n**🔧 Custom Widget Development:**\n\n**Easy Customization:**\n• **Inherit and Extend**: Build upon existing widgets\n• **Compose New Widgets**: Combine multiple widgets into new components\n• **Reusable Components**: Create widgets once, use everywhere\n• **State Management**: Built-in support for stateful and stateless widgets\n\n**Advanced Capabilities:**\n• **Custom Painters**: Draw custom graphics and shapes\n• **Custom Renderers**: Create completely custom rendering logic\n• **Platform Channels**: Integrate with native platform features\n• **Plugin System**: Extend functionality with third-party packages\n\n**📦 Third-Party Ecosystem:**\n\n**Rich Package Ecosystem:**\n• **pub.dev**: Over 20,000 packages available\n• **Quality Assurance**: Verified packages with health scores\n• **Active Community**: Regular updates and community support\n• **Google Backing**: Official packages maintained by Google\n\n**Popular Package Categories:**\n• **State Management**: Provider, Bloc, Riverpod, and more\n• **Networking**: HTTP, Dio, and GraphQL clients\n• **Database**: SQLite, Hive, and cloud database integrations\n• **UI Components**: Charts, calendars, image pickers, and more\n• **Authentication**: Firebase Auth, OAuth, and biometric authentication\n• **Media**: Image processing, video players, and audio handling\n\n**🎯 Real-World Benefits:**\n\n**For Designers:**\n• **Pixel-Perfect Implementation**: Exact control over every visual element\n• **Design System Consistency**: Enforce design standards across the app\n• **Rapid Prototyping**: Quick iteration on design concepts\n• **Cross-Platform Consistency**: Same design on all platforms\n\n**For Developers:**\n• **Faster Development**: Pre-built widgets accelerate development\n• **Less Code**: Declarative UI reduces boilerplate code\n• **Better Maintainability**: Widget composition makes code easier to understand\n• **Hot Reload**: See widget changes instantly during development\n\n**For Users:**\n• **Beautiful Interfaces**: Polished, professional-looking apps\n• **Smooth Interactions**: Responsive, fluid user experiences\n• **Consistent Behavior**: Predictable interactions across the app\n• **Accessibility**: Built-in support for users with disabilities\n\n**The Bottom Line:**\nFlutter\'s widget system isn\'t just about having lots of components - it\'s about having the right components that work together seamlessly. This rich ecosystem enables developers to create interfaces that are not just functional, but truly delightful to use.',
              Icons.widgets,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Development Tools Section
            _buildSectionCard(
              '🔧 World-Class Development Tools',
              'Great tools make great developers. Flutter provides a comprehensive suite of development tools that transform the coding experience from a chore into a joy. These tools aren\'t just nice-to-have features - they\'re essential components that dramatically improve productivity and code quality.\n\n**⚡ The Development Experience Revolution:**\n\n**Hot Reload - The Game Changer:**\n• **Instant Feedback**: See changes in under a second without losing app state\n• **State Preservation**: Keep your app\'s current state while updating the UI\n• **Rapid Iteration**: Test different designs and features quickly\n• **Confidence Building**: Immediate visual feedback builds developer confidence\n• **Faster Debugging**: Quickly identify and fix issues with instant updates\n\n**Hot Restart - When You Need a Fresh Start:**\n• **Complete App Restart**: Reset app state while keeping your changes\n• **Structural Changes**: Handle changes that Hot Reload cannot process\n• **Quick Recovery**: Fast restart when Hot Reload encounters issues\n• **Development Workflow**: Seamless integration with the development process\n\n**🔍 Advanced Debugging Tools:**\n\n**Flutter Inspector:**\n• **Visual Widget Tree**: See your app\'s widget hierarchy in real-time\n• **Property Inspection**: Examine widget properties and their values\n• **Layout Debugging**: Visualize layout constraints and positioning\n• **Performance Analysis**: Identify performance bottlenecks in the widget tree\n• **Interactive Exploration**: Click and explore your app\'s structure\n\n**Dart DevTools:**\n• **Comprehensive Profiling**: CPU, memory, and network performance analysis\n• **Timeline View**: Detailed performance timeline with frame rendering\n• **Memory Profiling**: Track memory usage and identify leaks\n• **Network Monitoring**: Analyze API calls and network performance\n• **Logging Integration**: Centralized logging and debugging information\n\n**💻 IDE Integration Excellence:**\n\n**VS Code Support:**\n• **Flutter Extension**: Official Flutter extension with full feature support\n• **IntelliSense**: Smart code completion and suggestions\n• **Integrated Terminal**: Run Flutter commands directly in the editor\n• **Debugging Integration**: Set breakpoints and debug directly in VS Code\n• **Git Integration**: Seamless version control workflow\n\n**Android Studio Support:**\n• **Native Android Integration**: Full Android development environment\n• **Emulator Management**: Built-in Android emulator support\n• **Gradle Integration**: Seamless Android build system integration\n• **Profiling Tools**: Advanced performance and memory profiling\n• **Plugin Ecosystem**: Rich plugin ecosystem for extended functionality\n\n**🛠️ Essential Development Tools:**\n\n**Flutter Doctor:**\n• **Environment Diagnosis**: Automatically detect setup issues\n• **Fix Suggestions**: Provides specific solutions for common problems\n• **Dependency Checking**: Verifies all required tools and dependencies\n• **Platform Validation**: Ensures proper platform-specific setup\n• **One-Command Fixes**: Automatically resolve many common issues\n\n**Built-in Testing Framework:**\n• **Unit Testing**: Test individual functions and methods\n• **Widget Testing**: Test UI components in isolation\n• **Integration Testing**: End-to-end testing of complete user flows\n• **Test Coverage**: Built-in code coverage reporting\n• **CI/CD Integration**: Seamless integration with continuous integration\n\n**📊 Performance & Quality Tools:**\n\n**Performance Profiling:**\n• **Frame Rendering**: Monitor 60 FPS performance in real-time\n• **Memory Usage**: Track memory consumption and identify leaks\n• **CPU Profiling**: Analyze CPU usage and optimize performance\n• **Network Monitoring**: Track API calls and network performance\n• **Battery Usage**: Monitor battery consumption patterns\n\n**Code Quality Tools:**\n• **Static Analysis**: Built-in linting and code analysis\n• **Type Safety**: Compile-time error detection\n• **Code Formatting**: Automatic code formatting with dart format\n• **Documentation Generation**: Automatic API documentation\n• **Package Validation**: Verify package dependencies and versions\n\n**🎯 Real-World Impact:**\n\n**For Individual Developers:**\n• **Faster Development**: Tools accelerate every aspect of development\n• **Better Code Quality**: Built-in quality checks prevent common issues\n• **Easier Debugging**: Comprehensive debugging tools reduce frustration\n• **Learning Acceleration**: Great tools make learning Flutter easier\n\n**For Development Teams:**\n• **Consistent Environment**: Flutter Doctor ensures consistent setups\n• **Faster Onboarding**: New team members can get productive quickly\n• **Quality Assurance**: Built-in testing and analysis tools\n• **Collaboration**: Shared tools and workflows improve team efficiency\n\n**For Project Success:**\n• **Faster Time-to-Market**: Efficient tools accelerate development cycles\n• **Higher Quality**: Better debugging and testing tools improve app quality\n• **Lower Maintenance**: Good tools reduce long-term maintenance burden\n• **Developer Satisfaction**: Great tools make development more enjoyable\n\n**The Bottom Line:**\nFlutter\'s development tools aren\'t just features - they\'re productivity multipliers that transform how you build applications. These tools make Flutter development faster, more enjoyable, and more reliable than traditional development approaches.',
              Icons.build,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Community & Support Section
            _buildSectionCard(
              '👥 Thriving Community & Unmatched Support',
              'Behind every great technology is a great community. Flutter\'s community isn\'t just large - it\'s passionate, helpful, and continuously growing. This vibrant ecosystem ensures you\'ll never be alone in your Flutter journey.\n\n**🌟 The Flutter Community Advantage:**\n\n**Google\'s Commitment:**\n• **Corporate Backing**: Full support from Google with dedicated teams\n• **Regular Updates**: Consistent releases with new features and improvements\n• **Long-term Vision**: Google\'s strategic investment in Flutter\'s future\n• **Enterprise Support**: Official support for enterprise customers\n• **Open Source**: Transparent development process and community contributions\n\n**🌍 Global Developer Community:**\n• **Millions of Developers**: Active community spanning the globe\n• **Diverse Expertise**: Developers from startups to Fortune 500 companies\n• **Knowledge Sharing**: Active sharing of best practices and solutions\n• **Mentorship**: Experienced developers helping newcomers\n• **Collaboration**: Open source contributions from community members\n\n**📚 Comprehensive Learning Resources:**\n\n**Official Documentation:**\n• **Complete API Reference**: Detailed documentation for every widget and class\n• **Step-by-Step Tutorials**: Beginner-friendly guides and walkthroughs\n• **Best Practices**: Official recommendations for app architecture\n• **Migration Guides**: Help with upgrading between Flutter versions\n• **Platform Guides**: Specific guidance for iOS, Android, web, and desktop\n\n**Community Resources:**\n• **Flutter YouTube Channel**: Official videos and tutorials\n• **Flutter Dev Community**: Official community platform\n• **Stack Overflow**: Active Q&A with Flutter experts\n• **Reddit Communities**: r/FlutterDev with daily discussions\n• **Discord & Slack**: Real-time community support\n\n**🎓 Educational Content:**\n• **Flutter Codelabs**: Interactive coding tutorials\n• **Flutter Cookbook**: Practical examples and solutions\n• **Conference Talks**: Flutter events and presentations worldwide\n• **Blog Posts**: Regular updates from Flutter team and community\n• **Podcasts**: Flutter-focused podcasts and interviews\n\n**🛠️ Community Contributions:**\n\n**Open Source Packages:**\n• **pub.dev**: Over 20,000 community-contributed packages\n• **Quality Assurance**: Community-driven package reviews and ratings\n• **Active Maintenance**: Regular updates and bug fixes\n• **Specialized Solutions**: Packages for specific use cases and industries\n\n**Community Events:**\n• **Flutter Meetups**: Local developer gatherings worldwide\n• **Flutter Festivals**: Large-scale community events\n• **Hackathons**: Flutter-focused coding competitions\n• **Workshops**: Hands-on learning sessions\n• **Conferences**: Major Flutter conferences and summits\n\n**💬 Support Channels:**\n\n**Real-Time Help:**\n• **Discord Server**: Instant community support and discussions\n• **Slack Workspace**: Professional developer networking\n• **GitHub Issues**: Direct communication with Flutter team\n• **Stack Overflow**: Expert answers to technical questions\n• **Reddit**: Community discussions and problem-solving\n\n**Professional Support:**\n• **Google Support**: Official support for enterprise customers\n• **Community Experts**: Recognized Flutter experts and consultants\n• **Training Programs**: Professional Flutter training and certification\n• **Consulting Services**: Expert help for complex projects\n\n**🚀 Community Impact:**\n\n**For Beginners:**\n• **Welcoming Environment**: Friendly community that encourages questions\n• **Learning Resources**: Comprehensive materials for all skill levels\n• **Mentorship**: Experienced developers willing to help newcomers\n• **Success Stories**: Inspiration from community member achievements\n\n**For Experienced Developers:**\n• **Knowledge Sharing**: Opportunities to share expertise and help others\n• **Career Growth**: Community recognition and networking opportunities\n• **Innovation**: Collaborate on cutting-edge Flutter projects\n• **Influence**: Shape the future of Flutter through community feedback\n\n**For Businesses:**\n• **Talent Pool**: Large community of skilled Flutter developers\n• **Best Practices**: Community-driven standards and methodologies\n• **Innovation**: Access to latest Flutter developments and techniques\n• **Support Network**: Reliable help when facing technical challenges\n\n**The Bottom Line:**\nFlutter\'s community isn\'t just a support network - it\'s a competitive advantage. The combination of Google\'s backing, active community contributions, and comprehensive resources creates an ecosystem that accelerates learning, problem-solving, and innovation. When you choose Flutter, you\'re not just choosing a framework - you\'re joining a global community of passionate developers.',
              Icons.people,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Real-World Success Section
            _buildSectionCard(
              '🏆 Real-World Success: Flutter in Action',
              'The proof is in the results. Flutter isn\'t just a promising framework - it\'s a proven solution powering some of the world\'s most successful applications. These success stories demonstrate Flutter\'s ability to handle everything from startup MVPs to enterprise-scale applications.\n\n**🌟 Global Success Stories:**\n\n**Tech Giants & Google Products:**\n• **Google Ads**: Google\'s advertising platform with millions of users\n• **Google Pay**: Digital payment solution with global reach\n• **Google Shopping**: E-commerce platform with complex UI requirements\n• **Stadia**: Gaming platform requiring high-performance graphics\n• **Google Classroom**: Educational platform serving millions of students\n\n**E-commerce & Marketplace Leaders:**\n• **Alibaba Xianyu**: 50+ million users, 50% faster development time\n• **eBay Motors**: Automotive marketplace with complex search and filtering\n• **Groupon**: Deal discovery platform with location-based features\n• **Nubank**: Banking app serving millions of customers in Latin America\n• **Realtor.com**: Real estate platform with map integration and property listings\n\n**Entertainment & Media:**\n• **Hamilton Musical**: Official app with rich media content and interactive features\n• **Reflectly**: Journaling app with beautiful animations and user experience\n• **Tencent Now Live**: Live streaming platform with real-time interactions\n• **Philips Hue**: Smart home control app with IoT integration\n• **BMW Connected**: Connected car services with real-time data\n\n**🚀 Business Impact Metrics:**\n\n**Development Efficiency:**\n• **50-70% Faster Development**: Companies report significant time savings\n• **Single Codebase**: One app for multiple platforms\n• **Reduced Team Size**: Smaller teams handling more platforms\n• **Faster Time-to-Market**: Launch on all platforms simultaneously\n\n**User Experience Benefits:**\n• **Consistent UI**: Same experience across all platforms\n• **High Performance**: 60 FPS animations and smooth interactions\n• **Reliable Updates**: Consistent feature delivery across platforms\n• **Better User Retention**: Improved app store ratings and user satisfaction\n\n**Cost Savings:**\n• **Reduced Development Costs**: Single team for multiple platforms\n• **Lower Maintenance**: One codebase to maintain and update\n• **Faster Bug Fixes**: Fix once, deploy everywhere\n• **Reduced Testing**: Unified testing across all platforms\n\n**📊 Industry Adoption:**\n\n**Financial Services:**\n• **Banking Apps**: Secure, high-performance financial applications\n• **Investment Platforms**: Real-time data and trading interfaces\n• **Payment Solutions**: Fast, reliable payment processing\n• **Insurance Apps**: Complex forms and document handling\n\n**Healthcare & Wellness:**\n• **Telemedicine**: Video calling and patient management\n• **Fitness Apps**: Real-time tracking and social features\n• **Mental Health**: Meditation and wellness applications\n• **Medical Records**: Secure patient data management\n\n**Education & Learning:**\n• **Online Learning**: Interactive courses and assessments\n• **Language Learning**: Gamified learning experiences\n• **Student Management**: School and university applications\n• **Educational Games**: Engaging learning experiences for children\n\n**🎯 Why These Companies Chose Flutter:**\n\n**Technical Advantages:**\n• **Cross-Platform Consistency**: Same UI and behavior everywhere\n• **High Performance**: Native-level performance for complex applications\n• **Rapid Development**: Fast iteration and feature development\n• **Scalability**: Handles growth from startup to enterprise scale\n\n**Business Benefits:**\n• **Cost Efficiency**: Reduced development and maintenance costs\n• **Faster Market Entry**: Launch on all platforms simultaneously\n• **Competitive Advantage**: Better user experience than competitors\n• **Future-Proof**: Modern architecture and continuous updates\n\n**The Bottom Line:**\nThese success stories aren\'t just case studies - they\'re proof that Flutter delivers real business value. From startups to Fortune 500 companies, Flutter is powering applications that millions of users rely on daily. When you choose Flutter, you\'re choosing the same technology that powers some of the world\'s most successful apps.',
              Icons.emoji_events,
              color,
              text,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, String content, IconData icon, ColorScheme color, TextTheme text) {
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
                  child: Icon(icon, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: text.bodyMedium?.copyWith(
                color: color.onSurface.withOpacity(0.8),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0);
  }
}
