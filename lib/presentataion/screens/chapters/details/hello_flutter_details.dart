import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';

class HelloFlutterDetailsScreen extends StatelessWidget {
  const HelloFlutterDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your First Flutter App'),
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
                        child: Icon(Icons.code, color: color.onPrimary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Your First Flutter App',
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
                    'Step-by-step guide to creating your first Flutter application',
                    style: text.bodyMedium?.copyWith(
                      color: color.onPrimary.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 20),

            // Complete Code Example Section
            _buildCodeSection(
              'Complete Hello Flutter Code',
              'Here\'s the complete code for your first Flutter app. Replace the contents of lib/main.dart with this code:',
              '''import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hello Flutter!'),
      ),
      body: const Center(
        child: Text(
          'Hello, Flutter!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}''',
              context, // ✅ FIX: passing BuildContext
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Code Explanation Section
            _buildSectionCard(
              '🔍 Understanding Your First Flutter App',
              'Congratulations! You\'ve just created your first Flutter app. Now let\'s dive deep into understanding what each part of this code does and why it\'s structured this way. This knowledge will be the foundation for all your future Flutter development.\n\n**🎯 The Big Picture:**\n\n**What This App Does:**\n• Creates a simple mobile application with a blue app bar\n• Displays "Hello, Flutter!" text in the center of the screen\n• Demonstrates Flutter\'s basic widget structure and layout system\n• Shows how Flutter apps are organized and structured\n\n**Why This Structure Matters:**\n• **Modular Design**: Each part has a specific responsibility\n• **Reusability**: Components can be reused and modified\n• **Maintainability**: Clear structure makes code easy to understand and update\n• **Scalability**: This foundation can grow into complex applications\n\n**📋 Code Breakdown - Line by Line:**\n\n**1. Import Statement - The Foundation:**\n```dart\nimport \'package:flutter/material.dart\';\n```\n• **Purpose**: Imports Flutter\'s material design widget library\n• **What It Provides**: Access to all UI components, themes, and layouts\n• **Why Material Design**: Google\'s design system for consistent, beautiful UIs\n• **Essential**: This import is required for most Flutter apps\n\n**2. main() Function - The Entry Point:**\n```dart\nvoid main() {\n  runApp(const MyApp());\n}\n```\n• **Purpose**: Entry point of your Flutter application\n• **runApp()**: Initializes and runs the Flutter app\n• **MyApp**: The root widget that defines your app\'s structure\n• **const**: Optimizes performance by making the widget compile-time constant\n\n**3. MyApp Class - The App Container:**\n• **Purpose**: Root widget that wraps your entire application\n• **StatelessWidget**: Immutable widget that doesn\'t change over time\n• **build() Method**: Returns the widget tree that defines your app\'s UI\n• **MaterialApp**: Provides material design theme, navigation, and app structure\n• **Key Properties**:\n  - `title`: App name shown in task switcher\n  - `theme`: Defines the app\'s visual appearance\n  - `home`: The main screen of your app\n\n**4. MyHomePage Class - The Main Screen:**\n• **Purpose**: Defines the main screen of your application\n• **Scaffold**: Provides basic app structure with AppBar, Body, and other components\n• **AppBar**: Top navigation bar with title and actions\n• **Body**: Main content area of the screen\n• **Center**: Centers its child widget both horizontally and vertically\n• **Text**: Displays the "Hello, Flutter!" message\n\n**🧩 Understanding the Widget Tree:**\n\n**Widget Hierarchy:**\n```\nMyApp (MaterialApp)\n└── MyHomePage (Scaffold)\n    ├── AppBar\n    │   └── Text(\'Hello Flutter!\')\n    └── Body (Center)\n        └── Text(\'Hello, Flutter!\')\n```\n\n**Why This Structure Works:**\n• **Composition**: Complex UIs are built by combining simple widgets\n• **Inheritance**: Each widget can have children and parents\n• **Layout**: Widgets automatically handle positioning and sizing\n• **Responsiveness**: Layout adapts to different screen sizes\n\n**💡 Key Flutter Concepts Demonstrated:**\n\n**Widget System:**\n• **Everything is a Widget**: UI, layout, and behavior are all widgets\n• **Stateless vs Stateful**: This app uses StatelessWidget (no changing state)\n• **Widget Composition**: Build complex UIs by combining simple widgets\n• **Widget Tree**: Hierarchical structure of nested widgets\n\n**Material Design:**\n• **Design System**: Consistent visual language across platforms\n• **Components**: Pre-built UI components like AppBar, Scaffold, Text\n• **Theming**: Consistent colors, typography, and spacing\n• **Accessibility**: Built-in support for screen readers and accessibility\n\n**Layout System:**\n• **Flexible Layout**: Widgets automatically adapt to available space\n• **Centering**: Center widget centers its child both horizontally and vertically\n• **Responsive Design**: Layout works on different screen sizes\n• **Constraint-Based**: Widgets size themselves based on parent constraints\n\n**🚀 What You\'ve Learned:**\n\n**Technical Skills:**\n• **Flutter App Structure**: How Flutter apps are organized\n• **Widget System**: Understanding of Flutter\'s widget-based architecture\n• **Material Design**: Basic knowledge of Google\'s design system\n• **Layout Principles**: How widgets are positioned and sized\n\n**Development Concepts:**\n• **Code Organization**: How to structure Flutter applications\n• **Widget Composition**: Building UIs by combining widgets\n• **Import System**: How to use Flutter\'s package system\n• **App Lifecycle**: Understanding of Flutter app initialization\n\n**The Bottom Line:**\nThis simple "Hello, Flutter!" app demonstrates the fundamental concepts that power all Flutter applications. Understanding this structure is crucial for building more complex apps. Every Flutter app follows this same pattern: import libraries, define a main function, create a root widget, and build the UI using the widget system.',
              Icons.lightbulb_outline,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Widget Tree Section
            _buildSectionCard(
              '🌳 The Widget Tree: Flutter\'s Foundation',
              'The widget tree is the heart of Flutter\'s architecture - it\'s how Flutter organizes, renders, and manages your app\'s user interface. Understanding the widget tree is crucial for building effective Flutter applications and debugging UI issues.\n\n**🎯 What is the Widget Tree?**\n\n**Definition:**\n• **Hierarchical Structure**: A tree-like organization of widgets\n• **Parent-Child Relationships**: Each widget can have children and parents\n• **UI Representation**: The widget tree represents your app\'s entire UI\n• **Rendering Pipeline**: Flutter uses this tree to render your app\n\n**Why It Matters:**\n• **UI Organization**: Provides clear structure for complex interfaces\n• **Performance**: Enables efficient rendering and updates\n• **Debugging**: Makes it easier to identify and fix UI issues\n• **Maintainability**: Clear structure makes code easier to understand\n\n**📊 Visualizing Your App\'s Widget Tree:**\n\n**Your App\'s Structure:**\n```\nMyApp (MaterialApp)\n└── MyHomePage (Scaffold)\n    ├── AppBar\n    │   └── Text(\'Hello Flutter!\')\n    └── Body (Center)\n        └── Text(\'Hello, Flutter!\')\n```\n\n**Tree Analysis:**\n• **Root**: MyApp is the root of the entire widget tree\n• **Branches**: Each widget can have multiple children\n• **Leaves**: Text widgets are leaf nodes (no children)\n• **Depth**: The tree can be as deep as needed for complex UIs\n\n**🔧 Key Widget Tree Concepts:**\n\n**Widget Immutability:**\n• **Cannot Be Modified**: Widgets cannot be changed after creation\n• **New Widgets**: To change UI, create new widgets\n• **Efficient Updates**: Flutter only rebuilds changed parts\n• **Performance**: Immutability enables Flutter\'s fast rendering\n\n**Composition over Inheritance:**\n• **Building Blocks**: Combine simple widgets to create complex UIs\n• **Single Responsibility**: Each widget has one clear purpose\n• **Reusability**: Widgets can be reused in different contexts\n• **Maintainability**: Easy to understand and modify\n\n**Everything is a Widget:**\n• **UI Components**: Buttons, text, images, and layouts\n• **Styling**: Colors, fonts, padding, and margins\n• **Behavior**: Gestures, animations, and interactions\n• **Structure**: Containers, rows, columns, and stacks\n\n**📱 Widget Types and Their Roles:**\n\n**StatelessWidget:**\n• **Immutable**: Cannot change after creation\n• **Use Case**: Static UI elements that don\'t change\n• **Performance**: More efficient than StatefulWidget\n• **Example**: Text, Icon, Image widgets\n\n**StatefulWidget:**\n• **Mutable**: Can change over time\n• **Use Case**: UI elements that respond to user interaction\n• **State Management**: Manages changing data and UI updates\n• **Example**: Forms, counters, interactive buttons\n\n**InheritedWidget:**\n• **Data Sharing**: Shares data down the widget tree\n• **Use Case**: Theme data, configuration, and app state\n• **Efficiency**: Avoids passing data through multiple levels\n• **Example**: Theme, MediaQuery, Localizations\n\n**🏗️ Building Complex Widget Trees:**\n\n**Layout Widgets:**\n• **Row**: Arranges children horizontally\n• **Column**: Arranges children vertically\n• **Stack**: Overlays children on top of each other\n• **Container**: Provides padding, margins, and decoration\n\n**Styling Widgets:**\n• **Padding**: Adds space around a widget\n• **Margin**: Adds space outside a widget\n• **Decoration**: Adds borders, shadows, and backgrounds\n• **Transform**: Rotates, scales, or translates widgets\n\n**Interactive Widgets:**\n• **GestureDetector**: Detects taps, swipes, and other gestures\n• **InkWell**: Provides material design ripple effects\n• **Button**: Handles user interactions\n• **TextField**: Accepts text input from users\n\n**💡 Best Practices for Widget Trees:**\n\n**Organization:**\n• **Logical Structure**: Organize widgets in a logical hierarchy\n• **Separation of Concerns**: Keep different UI concerns separate\n• **Reusable Components**: Extract common widgets into reusable components\n• **Clear Naming**: Use descriptive names for custom widgets\n\n**Performance:**\n• **Minimize Depth**: Avoid unnecessarily deep widget trees\n• **Use const**: Mark widgets as const when possible\n• **Efficient Updates**: Only rebuild widgets that need to change\n• **Widget Caching**: Cache expensive widgets when appropriate\n\n**Maintainability:**\n• **Documentation**: Comment complex widget structures\n• **Testing**: Test widget behavior and interactions\n• **Refactoring**: Regularly refactor and simplify widget trees\n• **Code Review**: Review widget structure in code reviews\n\n**🔍 Debugging Widget Trees:**\n\n**Flutter Inspector:**\n• **Visual Tree**: See your widget tree in real-time\n• **Property Inspection**: Examine widget properties and values\n• **Layout Debugging**: Visualize layout constraints and positioning\n• **Performance Analysis**: Identify performance bottlenecks\n\n**Common Issues:**\n• **Layout Problems**: Incorrect widget hierarchy or constraints\n• **Performance Issues**: Unnecessary widget rebuilds\n• **State Management**: Incorrect state updates and UI changes\n• **Styling Issues**: Conflicting or missing style properties\n\n**The Bottom Line:**\nThe widget tree is Flutter\'s fundamental architecture for building user interfaces. Understanding how widgets are organized, how they interact, and how Flutter renders them is essential for building effective Flutter applications. Master the widget tree, and you\'ll have the foundation for creating beautiful, performant, and maintainable Flutter apps.',
              Icons.account_tree,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Running the App Section
            _buildSectionCard(
              '🚀 Running Your First Flutter App',
              'Now comes the exciting part - running your first Flutter app! This is where you\'ll see your code come to life on a real device or emulator. Follow these steps to get your app running and experience the magic of Flutter development.\n\n**🎯 What You\'ll Accomplish:**\n• Launch your Flutter app on a device or emulator\n• See your code running in real-time\n• Experience Flutter\'s hot reload feature\n• Understand the development workflow\n\n**📱 Step 1: Prepare Your Development Environment**\n\n**Device Options:**\n• **Android Device**: Connect via USB (enable USB debugging)\n• **Android Emulator**: Start an Android Virtual Device (AVD)\n• **iOS Device**: Connect iPhone/iPad (macOS only, requires Apple Developer account)\n• **iOS Simulator**: Start iOS Simulator (macOS only)\n• **Web Browser**: Run on Chrome, Safari, or Edge\n• **Desktop**: Run on Windows, macOS, or Linux\n\n**Prerequisites:**\n• **Flutter SDK**: Ensure Flutter is properly installed\n• **Device Drivers**: Install appropriate device drivers\n• **USB Debugging**: Enable on Android devices\n• **Developer Mode**: Enable on iOS devices\n\n**🔧 Step 2: Launch Your App**\n\n**Command Line Method:**\n• **Open Terminal**: Navigate to your project directory\n• **Run Command**: Execute `flutter run`\n• **Device Selection**: Choose your target device if multiple are available\n• **Wait for Build**: Let Flutter compile and install your app\n\n**IDE Method (VS Code):**\n• **Open Project**: Open your Flutter project in VS Code\n• **Run Command**: Press F5 or use Run menu\n• **Device Selection**: Choose your target device\n• **Debug Mode**: App runs in debug mode with debugging capabilities\n\n**IDE Method (Android Studio):**\n• **Open Project**: Open your Flutter project in Android Studio\n• **Run Button**: Click the green Run button\n• **Device Selection**: Choose your target device\n• **Build Process**: Watch the build progress in the Run window\n\n**🎉 Step 3: What You\'ll See**\n\n**App Launch:**\n• **Splash Screen**: Brief loading screen (if configured)\n• **App Interface**: Your "Hello, Flutter!" app appears\n• **Material Design**: Blue app bar with Material Design styling\n• **Centered Text**: "Hello, Flutter!" text in the center\n• **Smooth Animations**: Flutter\'s smooth transitions and animations\n\n**Development Features:**\n• **Debug Banner**: Red "DEBUG" banner in top-right corner\n• **Performance Overlay**: FPS counter and performance metrics\n• **Hot Reload**: Ready for instant code changes\n• **Debug Console**: Terminal output and error messages\n\n**⚡ Step 4: Experience Hot Reload**\n\n**Making Changes:**\n• **Edit Code**: Change the text in `lib/main.dart`\n• **Save File**: Press Ctrl+S (Windows/Linux) or Cmd+S (macOS)\n• **Hot Reload**: Press \'r\' in terminal or click reload button\n• **Instant Updates**: See changes appear instantly without restarting!\n\n**Hot Reload Benefits:**\n• **Instant Feedback**: See changes in under a second\n• **State Preservation**: App state is maintained during updates\n• **Faster Development**: No need to restart the app\n• **Better Debugging**: Quickly test different solutions\n\n**🔍 Step 5: Understanding the Development Workflow**\n\n**Development Cycle:**\n• **Code**: Write or modify your Flutter code\n• **Save**: Save your changes\n• **Hot Reload**: See changes instantly\n• **Test**: Interact with your app to test functionality\n• **Iterate**: Repeat the cycle for rapid development\n\n**Debugging Features:**\n• **Error Messages**: Clear error messages in the console\n• **Stack Traces**: Detailed information about errors\n• **Performance Metrics**: Real-time performance monitoring\n• **Widget Inspector**: Visual debugging of your widget tree\n\n**🚨 Troubleshooting Common Issues:**\n\n**Setup Problems:**\n• **Flutter Doctor**: Run `flutter doctor` to check your setup\n• **Device Recognition**: Ensure your device is recognized by Flutter\n• **USB Debugging**: Verify USB debugging is enabled on Android\n• **Developer Account**: Ensure proper iOS developer account setup\n\n**Connection Issues:**\n• **USB Cable**: Try a different USB cable\n• **USB Port**: Try a different USB port\n• **Device Restart**: Restart your device and computer\n• **Flutter Restart**: Restart Flutter daemon with `flutter run`\n\n**Build Issues:**\n• **Clean Build**: Run `flutter clean` and rebuild\n• **Dependencies**: Ensure all dependencies are installed\n• **SDK Version**: Check Flutter and Dart SDK versions\n• **Platform Support**: Verify platform-specific requirements\n\n**Performance Issues:**\n• **Device Performance**: Use a more powerful device or emulator\n• **Background Apps**: Close unnecessary background applications\n• **Emulator Settings**: Increase emulator RAM and performance settings\n• **Flutter Performance**: Use Flutter\'s performance profiling tools\n\n**💡 Pro Tips for Running Flutter Apps:**\n\n**Development Efficiency:**\n• **Multiple Devices**: Test on multiple devices simultaneously\n• **Hot Restart**: Use \'R\' (capital R) for full app restart when needed\n• **Debug Mode**: Use debug mode for development, release mode for testing\n• **Performance Monitoring**: Monitor app performance during development\n\n**Best Practices:**\n• **Regular Testing**: Test on both emulator and real devices\n• **Different Screen Sizes**: Test on various screen sizes and orientations\n• **Network Conditions**: Test under different network conditions\n• **User Scenarios**: Test real user scenarios and edge cases\n\n**The Bottom Line:**\nRunning your first Flutter app is a milestone moment in your Flutter development journey. It demonstrates that your development environment is properly configured and that you can successfully build and deploy Flutter applications. The hot reload feature will become your best friend, enabling rapid iteration and faster development cycles.',
              Icons.play_arrow,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Customization Section
            _buildSectionCard(
              '🎨 Customizing Your App: Making It Your Own',
              'Now that you have a working Flutter app, let\'s make it more interesting and personalized! This section will show you how to customize your app\'s appearance, add new elements, and experiment with different Flutter widgets. These customizations will help you understand Flutter\'s flexibility and power.\n\n**🎯 What You\'ll Learn:**\n• How to customize colors and themes\n• How to add icons and images\n• How to style text and typography\n• How to add padding and spacing\n• How to combine multiple widgets\n• How to use hot reload for rapid experimentation\n\n**🌈 1. Changing Colors and Themes**\n\n**Custom Theme Colors:**\n```dart\nMaterialApp(\n  title: \'Hello Flutter\',\n  theme: ThemeData(\n    primarySwatch: Colors.purple,\n    scaffoldBackgroundColor: Colors.grey[100],\n    appBarTheme: AppBarTheme(\n      backgroundColor: Colors.deepPurple,\n      foregroundColor: Colors.white,\n    ),\n  ),\n  home: const MyHomePage(),\n)\n```\n\n**What This Does:**\n• **Primary Color**: Changes the app\'s primary color to purple\n• **Background**: Sets a light grey background for the scaffold\n• **App Bar**: Customizes the app bar color and text color\n• **Theme Consistency**: Ensures consistent colors throughout the app\n\n**🎨 2. Adding Icons and Visual Elements**\n\n**App Bar with Icon:**\n```dart\nAppBar(\n  title: const Text(\'Hello Flutter!\'),\n  leading: const Icon(Icons.flutter_dash),\n  actions: [\n    IconButton(\n      icon: const Icon(Icons.settings),\n      onPressed: () {},\n    ),\n  ],\n)\n```\n\n**What This Adds:**\n• **Leading Icon**: Flutter logo icon on the left side\n• **Action Icons**: Settings icon on the right side\n• **Interactive Elements**: Icons that can respond to user taps\n• **Visual Appeal**: Makes the app bar more interesting and functional\n\n**📝 3. Styling Text and Typography**\n\n**Custom Text Styling:**\n```dart\nText(\n  \'Hello, Flutter!\',\n  style: TextStyle(\n    fontSize: 32,\n    fontWeight: FontWeight.bold,\n    color: Colors.blue,\n    letterSpacing: 2.0,\n    shadows: [\n      Shadow(\n        color: Colors.grey,\n        offset: Offset(2, 2),\n        blurRadius: 4,\n      ),\n    ],\n  ),\n)\n```\n\n**Styling Options:**\n• **Font Size**: Control the size of your text\n• **Font Weight**: Make text bold, light, or normal\n• **Color**: Set custom text colors\n• **Letter Spacing**: Adjust spacing between characters\n• **Shadows**: Add text shadows for depth\n• **Font Family**: Use custom fonts\n\n**📏 4. Adding Padding and Spacing**\n\n**Padding and Margins:**\n```dart\nPadding(\n  padding: const EdgeInsets.all(20),\n  child: Container(\n    margin: const EdgeInsets.symmetric(horizontal: 10),\n    padding: const EdgeInsets.all(16),\n    decoration: BoxDecoration(\n      color: Colors.white,\n      borderRadius: BorderRadius.circular(12),\n      boxShadow: [\n        BoxShadow(\n          color: Colors.grey.withOpacity(0.3),\n          spreadRadius: 2,\n          blurRadius: 5,\n          offset: const Offset(0, 3),\n        ),\n      ],\n    ),\n    child: Text(\'Hello, Flutter!\'),\n  ),\n)\n```\n\n**Spacing Concepts:**\n• **Padding**: Space inside a widget\n• **Margin**: Space outside a widget\n• **EdgeInsets**: Different ways to specify spacing\n• **Container**: Widget that provides decoration and spacing\n• **BoxDecoration**: Adds borders, shadows, and backgrounds\n\n**🧩 5. Combining Multiple Widgets**\n\n**Complex Layout:**\n```dart\nColumn(\n  mainAxisAlignment: MainAxisAlignment.center,\n  children: [\n    Text(\n      \'Hello, Flutter!\',\n      style: TextStyle(\n        fontSize: 28,\n        fontWeight: FontWeight.bold,\n        color: Colors.blue,\n      ),\n    ),\n    const SizedBox(height: 20),\n    Icon(\n      Icons.favorite,\n      color: Colors.red,\n      size: 48,\n    ),\n    const SizedBox(height: 20),\n    ElevatedButton(\n      onPressed: () {\n        // Button action\n      },\n      style: ElevatedButton.styleFrom(\n        backgroundColor: Colors.green,\n        foregroundColor: Colors.white,\n        padding: const EdgeInsets.symmetric(\n          horizontal: 32,\n          vertical: 16,\n        ),\n      ),\n      child: const Text(\'Click Me!\'),\n    ),\n  ],\n)\n```\n\n**Layout Widgets:**\n• **Column**: Arranges children vertically\n• **Row**: Arranges children horizontally\n• **SizedBox**: Adds fixed spacing between widgets\n• **MainAxisAlignment**: Controls how children are aligned\n• **CrossAxisAlignment**: Controls cross-axis alignment\n\n**🚀 6. Advanced Customizations**\n\n**Gradient Background:**\n```dart\nContainer(\n  decoration: BoxDecoration(\n    gradient: LinearGradient(\n      begin: Alignment.topLeft,\n      end: Alignment.bottomRight,\n      colors: [\n        Colors.blue[400]!,\n        Colors.purple[600]!,\n      ],\n    ),\n  ),\n  child: // Your content here\n)\n```\n\n**Animated Container:**\n```dart\nAnimatedContainer(\n  duration: const Duration(seconds: 1),\n  width: 200,\n  height: 200,\n  decoration: BoxDecoration(\n    color: Colors.orange,\n    borderRadius: BorderRadius.circular(20),\n  ),\n  child: const Center(\n    child: Text(\'Animated!\'),\n  ),\n)\n```\n\n**💡 Pro Tips for Customization:**\n\n**Design Principles:**\n• **Consistency**: Use consistent colors, fonts, and spacing\n• **Hierarchy**: Create visual hierarchy with different text sizes\n• **Contrast**: Ensure good contrast for readability\n• **Simplicity**: Don\'t overcomplicate your design\n\n**Development Workflow:**\n• **Hot Reload**: Use hot reload to see changes instantly\n• **Incremental Changes**: Make small changes and test frequently\n• **Documentation**: Refer to Flutter documentation for widget properties\n• **Experimentation**: Try different combinations and see what works\n\n**Performance Considerations:**\n• **const Widgets**: Use const for widgets that don\'t change\n• **Efficient Layouts**: Avoid unnecessary nested widgets\n• **Image Optimization**: Optimize images for mobile devices\n• **Theme Usage**: Use themes for consistent styling\n\n**🎉 What You\'ve Accomplished:**\n\n**Technical Skills:**\n• **Widget Customization**: Learned how to customize Flutter widgets\n• **Layout Design**: Understood how to create complex layouts\n• **Styling**: Mastered text styling and visual design\n• **Hot Reload**: Experienced rapid development with hot reload\n\n**Design Skills:**\n• **Visual Design**: Created more appealing and professional-looking apps\n• **Color Theory**: Applied color principles to app design\n• **Typography**: Used different fonts and text styles effectively\n• **Spacing**: Understood the importance of proper spacing and layout\n\n**The Bottom Line:**\nCustomizing your Flutter app is where the fun really begins! These customizations demonstrate Flutter\'s flexibility and power. You\'ve learned how to create visually appealing, professional-looking apps that stand out from the crowd. Continue experimenting with different widgets, colors, and layouts - the possibilities are endless!',
              Icons.palette,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Next Steps Section
            _buildSectionCard(
              '🚀 Next Steps: Your Flutter Journey Continues',
              'Congratulations! You\'ve successfully created your first Flutter app and learned the fundamental concepts. This is just the beginning of your Flutter development journey. Here\'s a roadmap to help you continue learning and building amazing Flutter applications.\n\n**🎯 What You\'ve Accomplished:**\n• Created your first Flutter application\n• Understood Flutter\'s widget system and architecture\n• Experienced hot reload and rapid development\n• Customized your app\'s appearance and behavior\n• Learned fundamental Flutter development concepts\n\n**📚 Learning Path: Building Your Flutter Skills**\n\n**Phase 1: Master the Basics (Weeks 1-2)**\n• **Essential Widgets**: Container, Row, Column, Stack, Text, Image, Icon, Button\n• **Layout System**: Understanding how widgets arrange themselves\n• **Styling**: Colors, fonts, padding, margins, and alignment\n• **Basic Interactions**: GestureDetector, InkWell, and simple touch events\n\n**Phase 2: Add Interactivity (Weeks 3-4)**\n• **StatefulWidget**: Managing changing UI and app state\n• **Form Handling**: Text fields, validation, and user input\n• **Navigation**: Moving between screens and managing app flow\n• **Data Management**: Working with local data and simple state\n\n**Phase 3: Advanced Features (Weeks 5-8)**\n• **Material Design**: Advanced theming and design principles\n• **Animations**: Creating smooth transitions and animations\n• **Networking**: Making API calls and handling data\n• **Local Storage**: Saving and retrieving data locally\n\n**Phase 4: Real-World Projects (Weeks 9-12)**\n• **Complete Apps**: Building full-featured applications\n• **State Management**: Using Provider, Bloc, or other state management solutions\n• **Testing**: Writing unit tests, widget tests, and integration tests\n• **Deployment**: Publishing apps to app stores\n\n**🛠️ Essential Skills to Master:**\n\n**1. Widget Mastery:**\n• **Layout Widgets**: Row, Column, Stack, Wrap, Flow\n• **Input Widgets**: TextField, Button, Checkbox, Radio, Slider\n• **Display Widgets**: Text, Image, Icon, Card, ListTile\n• **Navigation Widgets**: AppBar, BottomNavigationBar, Drawer\n• **Container Widgets**: Container, Padding, Margin, Center\n\n**2. Layout and Design:**\n• **Flex Layout**: Understanding how widgets size and position themselves\n• **Responsive Design**: Creating layouts that work on different screen sizes\n• **Material Design**: Applying Google\'s design principles\n• **Custom Themes**: Creating consistent visual styles\n• **Accessibility**: Making apps usable for everyone\n\n**3. State Management:**\n• **StatefulWidget**: Managing local widget state\n• **State Management Solutions**: Provider, Bloc, Riverpod, GetX\n• **Data Flow**: Understanding how data moves through your app\n• **Persistence**: Saving data between app sessions\n• **Real-time Updates**: Handling dynamic data changes\n\n**4. User Interaction:**\n• **Gesture Handling**: Taps, swipes, pinches, and other gestures\n• **Form Validation**: Ensuring user input is correct and complete\n• **Navigation**: Moving between screens and managing app flow\n• **User Feedback**: Loading states, error handling, and success messages\n• **Accessibility**: Supporting users with disabilities\n\n**🎨 Practice Projects to Build:**\n\n**Beginner Projects:**\n• **Todo List App**: Learn state management and list handling\n• **Calculator**: Practice layout and mathematical operations\n• **Weather App**: Learn API integration and data display\n• **Photo Gallery**: Master image handling and grid layouts\n\n**Intermediate Projects:**\n• **Chat App**: Real-time messaging and user authentication\n• **E-commerce App**: Product listings, shopping cart, and payments\n• **Social Media App**: User profiles, posts, and interactions\n• **Fitness Tracker**: Data visualization and progress tracking\n\n**Advanced Projects:**\n• **Multi-platform App**: Desktop, web, and mobile versions\n• **Game**: 2D game with animations and interactions\n• **AR/VR App**: Augmented or virtual reality features\n• **IoT App**: Controlling smart devices and sensors\n\n**📖 Essential Resources:**\n\n**Official Documentation:**\n• **Flutter Docs**: https://flutter.dev/docs - Complete Flutter documentation\n• **Widget Catalog**: https://flutter.dev/docs/development/ui/widgets - All available widgets\n• **Cookbook**: https://flutter.dev/docs/cookbook - Practical examples and solutions\n• **Codelabs**: https://codelabs.developers.google.com/?cat=Flutter - Interactive tutorials\n\n**Learning Platforms:**\n• **Flutter YouTube Channel**: Official Flutter videos and tutorials\n• **Udemy**: Comprehensive Flutter courses for all skill levels\n• **Coursera**: University-level Flutter courses\n• **Pluralsight**: Professional Flutter training\n\n**Community Resources:**\n• **Flutter Dev Community**: Official community platform\n• **Stack Overflow**: Q&A for Flutter developers\n• **Reddit**: r/FlutterDev community discussions\n• **Discord**: Real-time Flutter community chat\n\n**💡 Pro Tips for Continued Learning:**\n\n**Learning Strategy:**\n• **Practice Daily**: Code every day, even if just for 30 minutes\n• **Build Projects**: Apply what you learn in real projects\n• **Join Community**: Connect with other Flutter developers\n• **Stay Updated**: Follow Flutter updates and new features\n\n**Development Best Practices:**\n• **Version Control**: Use Git for all your projects\n• **Code Review**: Review your own code and learn from others\n• **Testing**: Write tests for your applications\n• **Documentation**: Document your code and projects\n\n**Career Development:**\n• **Portfolio**: Build a portfolio of your Flutter projects\n• **Open Source**: Contribute to open source Flutter projects\n• **Networking**: Attend Flutter meetups and conferences\n• **Certification**: Consider Flutter certification programs\n\n**🎉 Your Flutter Journey:**\n\n**What\'s Next:**\n• **Start Building**: Begin with simple projects and gradually increase complexity\n• **Join Community**: Connect with other Flutter developers for support and inspiration\n• **Stay Curious**: Keep exploring new Flutter features and capabilities\n• **Share Knowledge**: Help others learn by sharing your experiences\n\n**Remember:**\n• **Learning is a Journey**: Take your time and enjoy the process\n• **Mistakes are Learning**: Don\'t be afraid to make mistakes - they\'re part of learning\n• **Practice Makes Perfect**: The more you code, the better you\'ll become\n• **Stay Motivated**: Set goals and celebrate your achievements\n\n**The Bottom Line:**\nYou\'ve taken the first step in your Flutter development journey. The skills you\'ve learned today are the foundation for building amazing mobile, web, and desktop applications. Continue learning, practicing, and building - the Flutter ecosystem is rich with opportunities for growth and innovation. Your next Flutter app is just a few lines of code away!',
              Icons.navigate_next,
              color,
              text,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeSection(
      String title,
      String description,
      String code,
      BuildContext context,
      ColorScheme color,
      TextTheme text) {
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
                  child: Icon(Icons.code, color: color.primary),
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
              description,
              style:
              text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'main.dart',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(context, code),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    code,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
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
                      'Run flutter run to see your first app!',
                      style: text.bodyMedium?.copyWith(color: color.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildSectionCard(
      String title, String content, IconData icon, ColorScheme color, TextTheme text) {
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

  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code copied to clipboard!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
