import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WhatIsFlutterDetailsScreen extends StatelessWidget {
  const WhatIsFlutterDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('What is Flutter?'),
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
                        child: Icon(Icons.info_outline, color: color.onPrimary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'What is Flutter?',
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
                    'A comprehensive guide to understanding Flutter and its capabilities',
                    style: text.bodyMedium?.copyWith(
                      color: color.onPrimary.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 20),

            // Introduction Section
            _buildSectionCard(
              '🌟 What is Flutter?',
              'Flutter is Google\'s revolutionary open-source UI software development kit that has transformed how developers build applications. Since its introduction in 2017, Flutter has become the go-to framework for creating beautiful, high-performance applications across multiple platforms.\n\n**The Flutter Advantage:**\nFlutter allows you to write code once and deploy it everywhere - mobile phones, tablets, web browsers, and desktop computers. This means you can reach a massive audience with a single codebase, dramatically reducing development time and costs.\n\n**Why Developers Love Flutter:**\n• **Single Codebase**: Build for iOS, Android, web, and desktop simultaneously\n• **Native Performance**: Compiled to native ARM code for maximum speed\n• **Beautiful UI**: Create stunning, pixel-perfect interfaces\n• **Fast Development**: Hot reload lets you see changes instantly\n• **Strong Community**: Backed by Google with millions of developers worldwide\n\nFlutter isn\'t just another framework - it\'s a complete ecosystem that empowers developers to create exceptional user experiences across all platforms.',
              Icons.lightbulb_outline,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Key Features Section
            _buildSectionCard(
              '✨ Flutter\'s Powerful Features',
              'Flutter comes packed with features that make it the preferred choice for modern app development. These capabilities set it apart from traditional development approaches and provide developers with unprecedented flexibility.\n\n**🚀 Performance & Speed:**\nFlutter\'s architecture is designed for speed. It compiles directly to native ARM code, eliminating the JavaScript bridge that slows down other cross-platform frameworks. This means your apps run at 60 FPS with smooth animations and responsive interactions.\n\n**🎨 Rich Widget Ecosystem:**\n• **Material Design**: Complete implementation of Google\'s design language\n• **Cupertino Widgets**: Authentic iOS-style components\n• **Custom Widgets**: Create your own reusable components\n• **Layout Widgets**: Flexible Row, Column, Stack, and Grid systems\n• **Animation Widgets**: Built-in support for complex animations\n\n**⚡ Development Experience:**\n• **Hot Reload**: See changes in under a second without losing state\n• **Hot Restart**: Quick app restart for structural changes\n• **Rich Debugging Tools**: Flutter Inspector and Dart DevTools\n• **Excellent IDE Support**: VS Code and Android Studio integration\n\n**🌍 Cross-Platform Excellence:**\n• **Mobile**: iOS and Android with native performance\n• **Web**: Progressive web apps with desktop-like experience\n• **Desktop**: Windows, macOS, and Linux applications\n• **Embedded**: IoT and embedded device support\n\n**🔧 Modern Development Tools:**\n• **Dart Language**: Type-safe, object-oriented programming\n• **Strong Typing**: Catch errors at compile time\n• **Garbage Collection**: Automatic memory management\n• **Async/Await**: Built-in support for asynchronous programming',
              Icons.star_outline,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Architecture Section
            _buildSectionCard(
              '🏗️ Flutter\'s Layered Architecture',
              'Flutter\'s architecture is a masterpiece of engineering that enables both high performance and developer productivity. Understanding this architecture helps you appreciate why Flutter is so powerful and efficient.\n\n**The Three-Layer Architecture:**\n\n**🎯 Framework Layer (Dart)**\nThis is where you spend most of your time as a developer. The framework layer provides:\n• **Widget System**: Everything is a widget - buttons, text, layouts\n• **Material & Cupertino**: Pre-built UI components for both platforms\n• **Animation Framework**: Smooth, performant animations\n• **Gesture System**: Touch, mouse, and keyboard interactions\n• **State Management**: Tools for managing app state\n\n**⚙️ Engine Layer (C++)**\nThe engine is the powerhouse that makes Flutter fast:\n• **Skia Graphics Engine**: High-performance 2D rendering (used by Chrome)\n• **Dart Runtime**: Executes your Dart code efficiently\n• **Text Rendering**: Beautiful typography and text layout\n• **Platform Channels**: Communication with native code\n• **Memory Management**: Efficient allocation and garbage collection\n\n**🔌 Embedder Layer (Platform-Specific)**\nThis layer adapts Flutter to each platform:\n• **Android**: Java/Kotlin integration with Android APIs\n• **iOS**: Objective-C/Swift integration with iOS APIs\n• **Web**: JavaScript compilation and DOM manipulation\n• **Desktop**: Native window management and system integration\n\n**Why This Architecture Matters:**\n• **Performance**: Direct compilation to native code\n• **Consistency**: Same behavior across all platforms\n• **Flexibility**: Easy to add new platforms\n• **Maintainability**: Clear separation of concerns\n• **Scalability**: Handles complex applications efficiently',
              Icons.architecture,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Dart Language Section
            _buildSectionCard(
              '💎 The Dart Programming Language',
              'Dart is the secret sauce that makes Flutter so powerful and developer-friendly. It\'s a modern, object-oriented language designed specifically for building user interfaces and applications.\n\n**Why Dart for Flutter?**\nGoogle chose Dart for Flutter because it combines the best features of modern programming languages while being optimized for UI development. It\'s fast, safe, and productive.\n\n**🎯 Key Language Features:**\n\n**Type Safety & Performance:**\n• **Strong Typing**: Catch errors at compile time, not runtime\n• **Null Safety**: Prevents null pointer exceptions\n• **Type Inference**: Smart type detection reduces boilerplate code\n• **Optimized Compilation**: Both JIT and AOT compilation modes\n\n**🔄 Development Experience:**\n• **Hot Reload**: JIT compilation enables instant code updates\n• **Hot Restart**: Quick app restarts for structural changes\n• **Rich IDE Support**: Excellent autocomplete and debugging\n• **Package Manager**: Built-in dependency management\n\n**⚡ Performance Characteristics:**\n• **JIT Compilation**: Fast development cycles with hot reload\n• **AOT Compilation**: Optimized production performance\n• **Garbage Collection**: Automatic memory management\n• **Single-threaded**: Predictable execution model\n\n**🌐 Modern Language Features:**\n• **Async/Await**: Clean asynchronous programming\n• **Streams**: Reactive programming support\n• **Mixins**: Flexible code reuse\n• **Generics**: Type-safe collections and functions\n• **Extension Methods**: Add functionality to existing classes\n\n**📚 Learning Curve:**\nDart is designed to be approachable:\n• **Familiar Syntax**: Similar to Java, C#, or JavaScript\n• **Comprehensive Documentation**: Extensive learning resources\n• **Active Community**: Helpful developers and tutorials\n• **Google Backing**: Continuous improvements and updates\n\n**Real-World Benefits:**\n• **Faster Development**: Less boilerplate than Java or C#\n• **Fewer Bugs**: Strong typing prevents common errors\n• **Better Performance**: Optimized for mobile and web\n• **Future-Proof**: Modern language with ongoing evolution',
              Icons.code,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Use Cases Section
            _buildSectionCard(
              '🎯 When to Choose Flutter',
              'Flutter isn\'t just another framework - it\'s a strategic choice that can transform your development process. Understanding when Flutter is the right choice helps you make informed decisions for your projects.\n\n**🚀 Perfect Use Cases for Flutter:**\n\n**Cross-Platform Development:**\nWhen you need to reach users on multiple platforms without maintaining separate codebases. Flutter excels at:\n• **Mobile Apps**: iOS and Android with native performance\n• **Web Applications**: Progressive web apps with desktop-like experience\n• **Desktop Software**: Windows, macOS, and Linux applications\n• **Embedded Systems**: IoT devices and smart displays\n\n**🎨 Custom UI Requirements:**\nFlutter shines when you need:\n• **Pixel-Perfect Designs**: Exact control over every visual element\n• **Brand Consistency**: Identical look and feel across all platforms\n• **Complex Animations**: Smooth, performant animations and transitions\n• **Custom Components**: Unique UI elements not available in native frameworks\n\n**⚡ Performance-Critical Applications:**\n• **Games**: 2D games with smooth 60 FPS performance\n• **Media Apps**: Video players, image editors, and streaming apps\n• **Real-time Apps**: Chat applications, live updates, and collaboration tools\n• **Data Visualization**: Charts, graphs, and interactive dashboards\n\n**💼 Business Scenarios:**\n\n**Startups & SMEs:**\n• **Cost Efficiency**: Single development team for multiple platforms\n• **Faster Time-to-Market**: Rapid prototyping and iteration\n• **Resource Optimization**: Focus on features, not platform differences\n\n**Enterprise Applications:**\n• **Consistent User Experience**: Same interface across all devices\n• **Maintenance Efficiency**: Single codebase to maintain and update\n• **Team Productivity**: Developers can work on all platforms\n\n**🎮 Specific Application Types:**\n• **E-commerce Apps**: Shopping, payments, and product catalogs\n• **Social Media**: Feeds, messaging, and content sharing\n• **Productivity Tools**: Note-taking, task management, and collaboration\n• **Educational Apps**: Learning platforms, quizzes, and interactive content\n• **Healthcare Apps**: Patient management, telemedicine, and health tracking\n• **Financial Apps**: Banking, investment, and payment solutions\n\n**When Flutter Might Not Be Ideal:**\n• **Heavy Native Dependencies**: Apps requiring extensive platform-specific APIs\n• **Legacy System Integration**: Complex integration with existing native code\n• **Platform-Specific Features**: Apps that heavily rely on unique platform capabilities\n• **Small, Simple Apps**: Single-platform apps with basic requirements',
              Icons.business_center,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Comparison Section
            _buildSectionCard(
              '⚖️ Flutter vs The Competition',
              'Choosing the right framework is crucial for your project\'s success. Let\'s see how Flutter stacks up against the most popular alternatives in the market.\n\n**🔥 Flutter vs React Native:**\n\n**Flutter Advantages:**\n• **Performance**: Native compilation vs JavaScript bridge\n• **UI Consistency**: Identical look across platforms\n• **Custom Animations**: Superior animation capabilities\n• **Single Language**: Dart vs JavaScript + native languages\n• **Hot Reload**: More reliable and faster than React Native\'s Fast Refresh\n\n**React Native Advantages:**\n• **Larger Community**: More developers and resources\n• **Mature Ecosystem**: Longer time in the market\n• **Web Integration**: Better web development experience\n\n**🏆 Flutter vs Xamarin:**\n\n**Flutter Advantages:**\n• **Single Language**: Dart vs C# + platform-specific languages\n• **Better Performance**: More efficient rendering engine\n• **Active Development**: Google\'s continuous investment\n• **Modern Architecture**: Built for modern app development\n• **Cross-Platform UI**: True cross-platform interface\n\n**Xamarin Advantages:**\n• **Enterprise Focus**: Strong enterprise tooling\n• **Native API Access**: Direct access to platform APIs\n• **Microsoft Ecosystem**: Integration with Microsoft tools\n\n**⚡ Flutter vs Native Development:**\n\n**Flutter Advantages:**\n• **Single Codebase**: One app for all platforms\n• **Faster Development**: Rapid prototyping and iteration\n• **Consistent UI**: Same design across platforms\n• **Cost Effective**: One team for multiple platforms\n• **Hot Reload**: Instant feedback during development\n\n**Native Development Advantages:**\n• **Platform Optimization**: Maximum platform-specific performance\n• **Full API Access**: Complete access to platform features\n• **Platform Guidelines**: Perfect adherence to platform conventions\n• **Mature Tooling**: Established development tools\n\n**📊 Performance Comparison:**\n\n**Startup Time:**\n• **Flutter**: Fast (AOT compilation)\n• **React Native**: Slower (JavaScript bridge)\n• **Native**: Fastest (direct compilation)\n\n**Runtime Performance:**\n• **Flutter**: Near-native (60 FPS)\n• **React Native**: Good (JavaScript overhead)\n• **Native**: Maximum (platform optimized)\n\n**Development Speed:**\n• **Flutter**: Very Fast (hot reload + single codebase)\n• **React Native**: Fast (hot reload)\n• **Native**: Slower (separate codebases)\n\n**🎯 The Verdict:**\nFlutter excels when you need:\n• **Cross-platform consistency**\n• **Custom UI designs**\n• **Fast development cycles**\n• **Cost-effective solutions**\n• **Modern development experience**\n\nChoose native development when you need:\n• **Maximum platform-specific performance**\n• **Extensive platform API usage**\n• **Perfect platform guideline adherence**',
              Icons.compare_arrows,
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
