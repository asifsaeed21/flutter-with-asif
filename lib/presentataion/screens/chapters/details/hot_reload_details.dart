import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HotReloadDetailsScreen extends StatelessWidget {
  const HotReloadDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hot Reload vs Hot Restart'),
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
                        child: Icon(Icons.refresh, color: color.onPrimary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Hot Reload vs Hot Restart',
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
                    'Understanding Flutter\'s powerful development features',
                    style: text.bodyMedium?.copyWith(
                      color: color.onPrimary.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 20),

            // Hot Reload Section
            _buildSectionCard(
              '🔥 Hot Reload: Flutter\'s Game-Changing Feature',
              'Hot Reload is Flutter\'s most revolutionary development feature - it\'s the secret sauce that makes Flutter development incredibly fast and enjoyable. This feature allows you to see your code changes instantly without losing your app\'s current state, transforming the development experience from frustrating to delightful.\n\n**🎯 What Makes Hot Reload Special:**\n\n**The Magic Behind Hot Reload:**\n• **Instant Updates**: See changes in under a second\n• **State Preservation**: Your app\'s current state is maintained\n• **No Restart Required**: No need to restart the entire app\n• **Seamless Experience**: Changes appear as if by magic\n\n**Why Developers Love It:**\n• **Rapid Iteration**: Test different designs and features quickly\n• **Better Debugging**: Quickly identify and fix issues\n• **Increased Productivity**: Spend more time coding, less time waiting\n• **Enhanced Creativity**: Experiment freely without fear of losing progress\n\n**🔧 How Hot Reload Works Under the Hood:**\n\n**The Technical Process:**\n• **Code Analysis**: Flutter analyzes the difference between old and new code\n• **Widget Tree Update**: Updates only the changed parts of the widget tree\n• **State Preservation**: Maintains the current state of your app\n• **Rendering**: Re-renders only the affected widgets\n• **Performance**: Optimized to minimize impact on app performance\n\n**What Happens During Hot Reload:**\n• **Dart VM**: The Dart Virtual Machine updates the running code\n• **Widget Tree**: Flutter rebuilds only the changed widgets\n• **State Management**: App state is preserved and maintained\n• **UI Update**: Changes appear instantly on the screen\n• **Performance**: Minimal impact on app performance\n\n**✅ What Hot Reload Can Update:**\n\n**UI and Styling Changes:**\n• **Colors and Themes**: Change app colors, themes, and styling\n• **Text and Typography**: Modify text content, fonts, and typography\n• **Layout and Positioning**: Adjust widget positioning and layout\n• **Widget Properties**: Change widget properties and parameters\n• **Asset Updates**: Update images, fonts, and other assets\n\n**Code Changes:**\n• **StatelessWidget Modifications**: Update stateless widget implementations\n• **Widget Tree Changes**: Modify widget hierarchy and structure\n• **Function Updates**: Update function implementations\n• **Variable Changes**: Modify local variables and constants\n• **Import Updates**: Add or remove import statements\n\n**❌ What Hot Reload Cannot Update:**\n\n**Structural Changes:**\n• **Global Variable Initializations**: Changes to global variables\n• **main() Function**: Modifications to the main function\n• **Class Field Initializations**: Changes to class field initializations\n• **Generic Type Arguments**: Updates to generic type parameters\n• **Native Code**: Changes to platform-specific native code\n\n**When to Use Hot Restart:**\n• **State Changes**: When you need to reset app state\n• **Global Variables**: When global variables need to be updated\n• **Initialization Changes**: When initialization logic changes\n• **Native Code**: When platform-specific code is modified\n\n**🚀 How to Use Hot Reload Effectively:**\n\n**VS Code Integration:**\n• **Auto Hot Reload**: Save file (Ctrl+S) to trigger hot reload automatically\n• **Manual Hot Reload**: Press Ctrl+Shift+F5 for manual hot reload\n• **Hot Restart**: Press Ctrl+Shift+F5 twice for hot restart\n• **Command Palette**: Use "Flutter: Hot Reload" command\n\n**Android Studio Integration:**\n• **Lightning Bolt Icon**: Click the lightning bolt icon in the toolbar\n• **Hot Reload Button**: Use the dedicated hot reload button\n• **Keyboard Shortcut**: Use Ctrl+\\ (Windows/Linux) or Cmd+\\ (macOS)\n• **Menu Option**: Use Run → Hot Reload from the menu\n\n**Command Line Usage:**\n• **Terminal Command**: Press \'r\' while app is running\n• **Hot Restart**: Press \'R\' (capital R) for hot restart\n• **Quit**: Press \'q\' to quit the app\n• **Help**: Press \'h\' to see all available commands\n\n**💡 Pro Tips for Hot Reload:**\n\n**Best Practices:**\n• **Save Frequently**: Save your files regularly to trigger hot reload\n• **Small Changes**: Make small, incremental changes for better results\n• **Test Immediately**: Test changes immediately after hot reload\n• **Use Hot Restart**: When hot reload doesn\'t work, use hot restart\n\n**Troubleshooting:**\n• **Hot Reload Not Working**: Try hot restart instead\n• **Changes Not Visible**: Check if the change is in a hot reloadable area\n• **App Crashes**: Use hot restart to reset app state\n• **Performance Issues**: Restart the app if performance degrades\n\n**🎉 Benefits of Hot Reload:**\n\n**Development Efficiency:**\n• **Instant Feedback**: See changes immediately without waiting\n• **Faster Iteration**: Test different approaches quickly\n• **Better Debugging**: Quickly identify and fix issues\n• **Increased Productivity**: Spend more time coding, less time waiting\n\n**User Experience:**\n• **State Preservation**: Users don\'t lose their current state\n• **Smooth Development**: Seamless development experience\n• **Better Testing**: Test real user scenarios without losing state\n• **Enhanced Creativity**: Experiment freely with different designs\n\n**The Bottom Line:**\nHot Reload is more than just a development tool - it\'s a game-changer that transforms how you develop Flutter applications. It enables rapid iteration, better debugging, and a more enjoyable development experience. Master hot reload, and you\'ll wonder how you ever developed without it!',
              Icons.flash_on,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Hot Restart Section
            _buildSectionCard(
              '🔄 Hot Restart: When You Need a Fresh Start',
              'Hot Restart is Flutter\'s solution for when Hot Reload isn\'t enough. While Hot Reload is perfect for UI changes, Hot Restart handles the structural changes that require a complete app restart. Understanding when and how to use Hot Restart is crucial for efficient Flutter development.\n\n**🎯 What is Hot Restart?**\n\n**Definition:**\n• **Complete Restart**: Restarts your Flutter app from scratch\n• **State Reset**: App state is reset to initial values\n• **Full Recompilation**: Recompiles the entire application\n• **Fresh Instance**: Creates a new app instance\n\n**Why It\'s Necessary:**\n• **Structural Changes**: Handles changes that Hot Reload cannot process\n• **State Reset**: Resets app state when needed\n• **Complete Updates**: Applies all types of code changes\n• **Reliability**: Ensures all changes are properly applied\n\n**🔧 How Hot Restart Works:**\n\n**The Restart Process:**\n• **App Termination**: Stops the current app instance\n• **Code Recompilation**: Recompiles the entire application\n• **Fresh Start**: Starts a new app instance\n• **State Reset**: App state is reset to initial values\n• **Full Update**: All changes are applied from scratch\n\n**What Happens During Hot Restart:**\n• **Dart VM**: The Dart Virtual Machine restarts\n• **Widget Tree**: The entire widget tree is rebuilt\n• **State Management**: All app state is reset\n• **Initialization**: App initialization runs again\n• **UI Rendering**: The entire UI is re-rendered\n\n**⏱️ When to Use Hot Restart:**\n\n**Structural Changes:**\n• **main() Function**: Changes to the main function\n• **Global Variables**: Modifications to global variables\n• **Class Fields**: Changes to class field initializations\n• **Generic Types**: Updates to generic type arguments\n• **Native Code**: Changes to platform-specific code\n\n**State Management:**\n• **State Reset**: When you need to reset app state\n• **Initialization Changes**: When initialization logic changes\n• **Configuration Updates**: When app configuration changes\n• **Dependency Changes**: When dependencies are modified\n\n**Troubleshooting:**\n• **Hot Reload Fails**: When Hot Reload doesn\'t work\n• **App Crashes**: When the app crashes after changes\n• **Performance Issues**: When app performance degrades\n• **Memory Issues**: When memory usage becomes problematic\n\n**🚀 How to Use Hot Restart:**\n\n**VS Code Integration:**\n• **Command Palette**: Use "Flutter: Hot Restart" command\n• **Keyboard Shortcut**: Press Ctrl+Shift+F5 twice\n• **Menu Option**: Use Run → Hot Restart from the menu\n• **Auto Restart**: Some changes automatically trigger hot restart\n\n**Android Studio Integration:**\n• **Restart Button**: Click the circular arrow restart button\n• **Menu Option**: Use Run → Hot Restart from the menu\n• **Keyboard Shortcut**: Use Ctrl+Shift+F5 (Windows/Linux) or Cmd+Shift+F5 (macOS)\n• **Toolbar**: Use the restart button in the toolbar\n\n**Command Line Usage:**\n• **Terminal Command**: Press \'R\' (capital R) while app is running\n• **Flutter Run**: Use `flutter run` then press \'R\'\n• **Help Command**: Press \'h\' to see all available commands\n• **Quit and Restart**: Press \'q\' to quit, then run `flutter run` again\n\n**⚖️ Hot Reload vs Hot Restart Comparison:**\n\n**Speed and Performance:**\n• **Hot Reload**: ~1 second (very fast)\n• **Hot Restart**: ~2-3 seconds (slower but still fast)\n• **Full Restart**: ~10-30 seconds (much slower)\n\n**State Management:**\n• **Hot Reload**: ✅ Preserves app state\n• **Hot Restart**: ❌ Resets app state\n• **Full Restart**: ❌ Resets app state\n\n**Change Types:**\n• **Hot Reload**: UI changes, styling, most widget changes\n• **Hot Restart**: All changes including structural ones\n• **Full Restart**: All changes including native code\n\n**Use Cases:**\n• **Hot Reload**: Daily development, UI tweaks, styling\n• **Hot Restart**: Structural changes, debugging, testing\n• **Full Restart**: Native code changes, major updates\n\n**💡 Best Practices for Hot Restart:**\n\n**When to Use:**\n• **Structural Changes**: Use for changes that affect app structure\n• **State Reset**: Use when you need to reset app state\n• **Troubleshooting**: Use when Hot Reload doesn\'t work\n• **Testing**: Use for testing app initialization and startup\n\n**Development Workflow:**\n• **Start with Hot Reload**: Try Hot Reload first for UI changes\n• **Switch to Hot Restart**: Use Hot Restart when Hot Reload fails\n• **Combine Both**: Use both tools for efficient development\n• **Document Changes**: Keep track of which changes require Hot Restart\n\n**Performance Considerations:**\n• **Minimize Usage**: Use Hot Reload when possible to save time\n• **Batch Changes**: Make multiple changes before Hot Restart\n• **Test Efficiently**: Test changes in logical groups\n• **Monitor Performance**: Watch for performance degradation\n\n**🔍 Troubleshooting Hot Restart Issues:**\n\n**Common Problems:**\n• **Slow Restart**: Check system performance and available resources\n• **Restart Fails**: Verify code changes are valid and complete\n• **State Issues**: Ensure app state is properly managed\n• **Memory Issues**: Monitor memory usage and restart if needed\n\n**Solutions:**\n• **System Optimization**: Close unnecessary applications\n• **Code Validation**: Check for syntax errors and issues\n• **Resource Management**: Monitor system resources\n• **Regular Restarts**: Restart the app periodically for optimal performance\n\n**The Bottom Line:**\nHot Restart is an essential tool in your Flutter development arsenal. While Hot Reload handles most day-to-day changes, Hot Restart ensures that all types of changes can be applied efficiently. Understanding when to use each tool will make you a more productive Flutter developer and help you build better applications faster.',
              Icons.restart_alt,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Comparison Section
            _buildSectionCard(
              '⚖️ Hot Reload vs Hot Restart: Choosing the Right Tool',
              'Understanding the differences between Hot Reload and Hot Restart is crucial for efficient Flutter development. Each tool has its strengths and use cases, and knowing when to use which one will make you a more productive developer.\n\n**🎯 Quick Comparison Overview:**\n\n**Hot Reload:**\n• **Speed**: ~1 second (lightning fast)\n• **State**: ✅ Preserves app state\n• **Use Case**: UI changes, styling, widget modifications\n• **Limitations**: Cannot handle structural changes\n• **Best For**: Daily development, UI tweaks, styling changes\n\n**Hot Restart:**\n• **Speed**: ~2-3 seconds (still very fast)\n• **State**: ❌ Resets app state\n• **Use Case**: Structural changes, main() modifications\n• **Advantage**: Handles all types of changes\n• **Best For**: Structural changes, debugging, testing\n\n**📊 Detailed Feature Comparison:**\n\n**Performance Metrics:**\n• **Hot Reload**: ~1 second (very fast)\n• **Hot Restart**: ~2-3 seconds (fast)\n• **Full Restart**: ~10-30 seconds (slow)\n• **Development Impact**: Hot Reload saves significant time during development\n\n**State Management:**\n• **Hot Reload**: ✅ Preserves all app state\n• **Hot Restart**: ❌ Resets app state to initial values\n• **Full Restart**: ❌ Resets app state to initial values\n• **User Experience**: Hot Reload maintains user context\n\n**Change Types Supported:**\n• **Hot Reload**: UI changes, styling, most widget changes\n• **Hot Restart**: All changes including structural ones\n• **Full Restart**: All changes including native code\n• **Flexibility**: Hot Restart handles more change types\n\n**🔍 Decision Matrix: When to Use Which Tool:**\n\n**Use Hot Reload For:**\n• **UI Changes**: Modifying widget properties and layouts\n• **Styling Changes**: Updating colors, fonts, and visual elements\n• **Widget Modifications**: Changing widget behavior and appearance\n• **Animation Updates**: Modifying animation properties\n• **Text Changes**: Updating text content and formatting\n• **Layout Adjustments**: Changing spacing, alignment, and positioning\n\n**Use Hot Restart For:**\n• **main() Function**: Changes to the main function\n• **Global Variables**: Modifications to global variables\n• **Class Fields**: Changes to class field initializations\n• **Generic Types**: Updates to generic type arguments\n• **Native Code**: Changes to platform-specific code\n• **State Management**: When you need to reset app state\n\n**Use Full Restart For:**\n• **Native Code Changes**: Modifications to platform-specific code\n• **Major Updates**: Significant changes to app structure\n• **Dependency Changes**: Updates to external dependencies\n• **Configuration Changes**: Changes to app configuration\n• **Performance Issues**: When app performance degrades\n\n**💡 Best Practices for Tool Selection:**\n\n**Development Workflow:**\n• **Start with Hot Reload**: Always try Hot Reload first for UI changes\n• **Switch to Hot Restart**: Use Hot Restart when Hot Reload doesn\'t work\n• **Use Full Restart**: Use full restart for native code changes\n• **Combine Tools**: Use both tools for efficient development\n\n**Efficiency Tips:**\n• **Batch Changes**: Make multiple changes before using Hot Restart\n• **Test Incrementally**: Test changes in small groups\n• **Monitor Performance**: Watch for performance degradation\n• **Document Changes**: Keep track of which changes require which tool\n\n**Troubleshooting Strategy:**\n• **Hot Reload Fails**: Switch to Hot Restart\n• **Hot Restart Fails**: Use full restart\n• **App Crashes**: Use full restart to ensure clean state\n• **Performance Issues**: Use full restart to reset memory\n\n**🚀 Advanced Usage Patterns:**\n\n**Development Phases:**\n• **UI Development**: Use Hot Reload for rapid iteration\n• **Feature Development**: Use Hot Restart for structural changes\n• **Testing Phase**: Use full restart for comprehensive testing\n• **Debugging**: Use Hot Restart to reset state and test scenarios\n\n**Team Collaboration:**\n• **Code Reviews**: Use Hot Restart to test changes from team members\n• **Feature Integration**: Use full restart when integrating new features\n• **Bug Fixes**: Use Hot Restart to test bug fixes\n• **Performance Testing**: Use full restart for performance testing\n\n**The Bottom Line:**\nChoosing between Hot Reload and Hot Restart is about understanding what each tool does best. Hot Reload is perfect for rapid UI iteration, while Hot Restart handles the structural changes that Hot Reload cannot. By using both tools effectively, you can develop Flutter applications faster and more efficiently than ever before.',
              Icons.compare_arrows,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Development Workflow Section
            _buildSectionCard(
              '🛠️ Mastering the Hot Reload Development Workflow',
              'Hot Reload transforms your Flutter development experience by enabling rapid iteration and real-time feedback. Here\'s how to build an efficient development workflow that maximizes the power of Hot Reload.\n\n**🚀 Setting Up Your Development Environment:**\n\n**Initial Setup:**\n• **Start Your App**: Run `flutter run` to launch your application\n• **Choose Your Platform**: Select emulator, simulator, or physical device\n• **Enable Hot Reload**: Ensure Hot Reload is active in your IDE\n• **Configure Auto-Save**: Set up automatic file saving for seamless experience\n\n**IDE Configuration:**\n• **VS Code**: Install Flutter and Dart extensions\n• **Android Studio**: Enable Flutter plugin and configure settings\n• **Auto-Save**: Enable auto-save to trigger Hot Reload automatically\n• **Keyboard Shortcuts**: Learn Hot Reload shortcuts for your IDE\n\n**🔄 The Hot Reload Development Cycle:**\n\n**Step 1: Make Your Changes**\n• **UI Modifications**: Change colors, fonts, layouts, and styling\n• **Widget Updates**: Modify widget properties and behavior\n• **Content Changes**: Update text, images, and other content\n• **Save Your Work**: Save the file to trigger Hot Reload\n\n**Step 2: See Instant Results**\n• **Real-Time Updates**: Changes appear instantly in your app\n• **State Preservation**: App state is maintained during updates\n• **No Restart Required**: App continues running without interruption\n• **Immediate Feedback**: See results of your changes immediately\n\n**Step 3: Iterate and Refine**\n• **Quick Adjustments**: Make small tweaks and see results instantly\n• **A/B Testing**: Test different designs and layouts quickly\n• **User Experience**: Evaluate changes from user perspective\n• **Continuous Improvement**: Refine your app based on real-time feedback\n\n**🎯 Advanced Development Techniques:**\n\n**State Management with Hot Reload:**\n• **Preserve State**: Keep user data and app state during updates\n• **Test Scenarios**: Test different user states and scenarios\n• **Form Data**: Maintain form inputs and user selections\n• **Navigation State**: Keep current screen and navigation history\n\n**Debugging with Hot Reload:**\n• **Print Statements**: Add debug prints and see results instantly\n• **Breakpoints**: Set breakpoints and test fixes quickly\n• **Error Handling**: Test error scenarios and fixes in real-time\n• **Performance Monitoring**: Monitor performance changes instantly\n\n**UI/UX Development:**\n• **Design Iteration**: Experiment with different designs quickly\n• **Responsive Testing**: Test layouts on different screen sizes\n• **Animation Testing**: Test animations and transitions in real-time\n• **Accessibility**: Test accessibility features and improvements\n\n**🔧 When to Use Hot Restart:**\n\n**Structural Changes:**\n• **main() Function**: Changes to the main function\n• **Global Variables**: Modifications to global variables\n• **Class Fields**: Changes to class field initializations\n• **Generic Types**: Updates to generic type arguments\n\n**State Reset Scenarios:**\n• **Testing Initialization**: Test app startup and initialization\n• **Clean State**: Reset app state for testing\n• **Configuration Changes**: Test configuration updates\n• **Dependency Updates**: Test new dependencies and packages\n\n**🔄 Optimizing Your Workflow:**\n\n**Efficiency Tips:**\n• **Batch Changes**: Make multiple related changes before testing\n• **Logical Grouping**: Group changes by feature or functionality\n• **Test Incrementally**: Test changes in small, logical groups\n• **Document Changes**: Keep track of what changes require Hot Restart\n\n**Performance Optimization:**\n• **Monitor Performance**: Watch for performance degradation\n• **Memory Usage**: Monitor memory usage during development\n• **Battery Impact**: Test battery usage on physical devices\n• **Network Performance**: Test network-related changes\n\n**Team Collaboration:**\n• **Code Reviews**: Use Hot Reload to test changes from team members\n• **Feature Integration**: Test feature integration with Hot Restart\n• **Bug Fixes**: Test bug fixes and improvements quickly\n• **Knowledge Sharing**: Share development techniques with team\n\n**🚀 Pro Tips for Maximum Productivity:**\n\n**Development Best Practices:**\n• **Keep App Testable**: Maintain app in a testable state\n• **Meaningful Names**: Use descriptive variable and function names\n• **Modular Code**: Write modular, testable code\n• **Documentation**: Document complex changes and requirements\n\n**Testing Strategy:**\n• **Multiple Devices**: Test on emulator, simulator, and physical devices\n• **Different Platforms**: Test on both Android and iOS\n• **Various Screen Sizes**: Test on different screen sizes and orientations\n• **Performance Testing**: Test performance on different devices\n\n**The Bottom Line:**\nMastering the Hot Reload development workflow is about understanding when to use each tool and how to structure your development process for maximum efficiency. By combining Hot Reload for rapid iteration with Hot Restart for structural changes, you can develop Flutter applications faster and more effectively than ever before.',
              Icons.work,
              color,
              text,
            ),

            const SizedBox(height: 16),
            _buildSectionCard(
              '🔧 Troubleshooting Hot Reload Issues: Solutions for Common Problems',
              'While Hot Reload is incredibly reliable, you may occasionally encounter issues that prevent it from working as expected. Understanding these common problems and their solutions will help you maintain a smooth development experience.\n\n**🚨 Common Hot Reload Issues and Solutions:**\n\n**Issue 1: Hot Reload Not Working**\n• **Symptoms**: Changes don\'t appear after saving files\n• **Causes**: Code changes that Hot Reload cannot handle\n• **Solutions**:\n  - Use Hot Restart (press \'R\' in terminal)\n  - Check for syntax errors in your code\n  - Verify that your changes are valid Dart code\n  - Ensure your app is running in debug mode\n\n**Issue 2: Changes Not Visible**\n• **Symptoms**: Code changes are saved but not reflected in the app\n• **Causes**: Cached widgets, state issues, or compilation errors\n• **Solutions**:\n  - Try Hot Restart to clear cached widgets\n  - Check the debug console for error messages\n  - Verify that your changes are syntactically correct\n  - Restart the app if issues persist\n\n**Issue 3: App Crashes After Hot Reload**\n• **Symptoms**: App crashes or becomes unresponsive after Hot Reload\n• **Causes**: Invalid code changes, state corruption, or memory issues\n• **Solutions**:\n  - Use Hot Restart to reset app state\n  - Check for null pointer exceptions or other runtime errors\n  - Verify that your changes don\'t break existing functionality\n  - Use full restart if Hot Restart doesn\'t resolve the issue\n\n**Issue 4: Performance Issues**\n• **Symptoms**: App becomes slow or unresponsive after multiple Hot Reloads\n• **Causes**: Too many Hot Reloads, memory leaks, or resource accumulation\n• **Solutions**:\n  - Restart the app periodically to clear memory\n  - Monitor memory usage in your IDE\n  - Check for memory leaks in your code\n  - Use Hot Restart instead of Hot Reload for performance testing\n\n**Issue 5: Native Code Changes**\n• **Symptoms**: Changes to platform-specific code don\'t appear\n• **Causes**: Hot Reload cannot update native code\n• **Solutions**:\n  - Use Hot Restart for native code changes\n  - Use full restart for major native code updates\n  - Test native code changes on physical devices\n  - Verify that native code changes are properly integrated\n\n**🔍 Advanced Troubleshooting Techniques:**\n\n**Debugging Hot Reload Issues:**\n• **Check Debug Console**: Look for error messages and warnings\n• **Verify Code Syntax**: Ensure your code is syntactically correct\n• **Test Incrementally**: Make small changes and test each one\n• **Use Breakpoints**: Set breakpoints to debug issues\n• **Monitor Performance**: Watch for performance degradation\n\n**State Management Issues:**\n• **State Corruption**: Use Hot Restart to reset app state\n• **Memory Leaks**: Check for memory leaks in your code\n• **Resource Management**: Ensure proper resource cleanup\n• **Dependency Issues**: Verify that dependencies are properly managed\n\n**Platform-Specific Issues:**\n• **Android Issues**: Test on different Android versions and devices\n• **iOS Issues**: Test on different iOS versions and simulators\n• **Web Issues**: Test on different browsers and screen sizes\n• **Desktop Issues**: Test on different operating systems\n\n**🛠️ Best Practices to Prevent Issues:**\n\n**Code Quality:**\n• **Clean Code**: Keep your code clean and well-structured\n• **Modular Design**: Write modular, testable code\n• **Error Handling**: Implement proper error handling\n• **Documentation**: Document complex code and changes\n\n**Development Practices:**\n• **Incremental Changes**: Make small, incremental changes\n• **Regular Testing**: Test changes frequently and thoroughly\n• **Version Control**: Use version control to track changes\n• **Code Reviews**: Review code changes before committing\n\n**Environment Management:**\n• **SDK Updates**: Keep your Flutter SDK updated\n• **Dependency Management**: Keep dependencies up to date\n• **IDE Configuration**: Configure your IDE properly\n• **Device Testing**: Test on real devices, not just emulators\n\n**🚀 When to Use Different Restart Methods:**\n\n**Hot Restart (Recommended):**\n• **Structural Changes**: Changes to main() function or global variables\n• **State Reset**: When you need to reset app state\n• **Hot Reload Fails**: When Hot Reload doesn\'t work\n• **Performance Issues**: When app performance degrades\n\n**Full Restart (When Necessary):**\n• **New Dependencies**: After adding new dependencies\n• **Native Code Changes**: Major changes to platform-specific code\n• **Persistent Issues**: When Hot Reload and Hot Restart both fail\n• **Major Refactoring**: After significant code restructuring\n\n**The Bottom Line:**\nTroubleshooting Hot Reload issues is about understanding the limitations of the tool and knowing when to use alternative methods. By following best practices and understanding common issues, you can maintain a smooth and efficient development experience with Flutter.',
              Icons.bug_report,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Advanced Tips Section
            _buildSectionCard(
              '💡 Advanced Tips for Mastering Hot Reload',
              'Hot Reload is more than just a development tool—it\'s a game-changer that can transform how you build Flutter applications. Here are advanced techniques and strategies to maximize your productivity and create better apps faster.\n\n**🚀 Optimizing Your Code Structure for Hot Reload:**\n\n**Widget Design Principles:**\n• **Small and Focused**: Keep widgets small and focused on single responsibilities\n• **Const Constructors**: Use const constructors wherever possible for better performance\n• **Stateless Widgets**: Prefer StatelessWidget over StatefulWidget when state isn\'t needed\n• **Composition over Inheritance**: Use composition to build complex UIs from simple widgets\n\n**State Management Best Practices:**\n• **Avoid Complex Mutations**: Keep state changes simple and predictable\n• **Immutable State**: Use immutable state objects when possible\n• **State Separation**: Separate UI state from business logic\n• **Hot Reload Compatibility**: Structure state management for Hot Reload compatibility\n\n**Code Organization:**\n• **Modular Architecture**: Organize code into logical modules and packages\n• **Clear Dependencies**: Keep dependencies clear and well-defined\n• **Separation of Concerns**: Separate UI, business logic, and data layers\n• **Testable Code**: Write code that\'s easy to test and debug\n\n**🎨 Leveraging Hot Reload for Rapid Prototyping:**\n\n**UI/UX Experimentation:**\n• **Design Iteration**: Experiment with different UI designs and layouts\n• **Color Schemes**: Test various color palettes and themes\n• **Typography**: Try different fonts and text styles\n• **Layout Variations**: Test different layout configurations and responsive designs\n\n**Interactive Prototyping:**\n• **User Flows**: Prototype and test different user interaction flows\n• **Navigation Patterns**: Experiment with different navigation patterns\n• **Animation Effects**: Test various animation and transition effects\n• **Gesture Handling**: Prototype different gesture and touch interactions\n\n**A/B Testing with Hot Reload:**\n• **Design Variations**: Test different design variations quickly\n• **User Experience**: Compare different user experience approaches\n• **Performance Impact**: Test the performance impact of different designs\n• **Accessibility**: Test accessibility features and improvements\n\n**🔧 Advanced Development Techniques:**\n\n**Debugging with Hot Reload:**\n• **Real-Time Debugging**: Use Hot Reload for real-time debugging and testing\n• **State Inspection**: Inspect and modify app state during development\n• **Error Handling**: Test error scenarios and error handling mechanisms\n• **Performance Monitoring**: Monitor performance changes in real-time\n\n**Testing Strategies:**\n• **Unit Testing**: Use Hot Reload to test individual components and functions\n• **Widget Testing**: Test widget behavior and interactions\n• **Integration Testing**: Test app integration and user flows\n• **Regression Testing**: Use Hot Reload to test for regressions\n\n**Performance Optimization:**\n• **Memory Management**: Monitor and optimize memory usage\n• **Rendering Performance**: Test and optimize rendering performance\n• **Network Performance**: Test network-related functionality\n• **Battery Usage**: Monitor and optimize battery usage\n\n**🛠️ Integrating Hot Reload with Flutter Ecosystem:**\n\n**Flutter DevTools Integration:**\n• **Performance Profiling**: Use DevTools with Hot Reload for performance analysis\n• **Memory Profiling**: Monitor memory usage and leaks\n• **Network Monitoring**: Track network requests and responses\n• **Widget Inspector**: Use Widget Inspector with Hot Reload for UI debugging\n\n**Testing Framework Integration:**\n• **Unit Tests**: Run unit tests with Hot Reload for rapid iteration\n• **Widget Tests**: Test widgets with Hot Reload for quick feedback\n• **Integration Tests**: Use Hot Reload for integration testing\n• **Golden Tests**: Test UI consistency with Hot Reload\n\n**CI/CD Pipeline Integration:**\n• **Automated Testing**: Integrate Hot Reload with automated testing pipelines\n• **Code Quality**: Use Hot Reload with code quality tools\n• **Performance Testing**: Integrate performance testing with Hot Reload\n• **Deployment**: Use Hot Reload for testing deployment configurations\n\n**👥 Team Collaboration and Knowledge Sharing:**\n\n**Code Review Process:**\n• **Real-Time Reviews**: Use Hot Reload for real-time code reviews\n• **Change Validation**: Validate changes with Hot Reload during reviews\n• **Knowledge Transfer**: Share Hot Reload techniques with team members\n• **Best Practices**: Document and share Hot Reload best practices\n\n**Team Standards:**\n• **Development Workflow**: Establish team standards for Hot Reload usage\n• **Code Quality**: Set standards for code quality and Hot Reload compatibility\n• **Testing Practices**: Define testing practices that leverage Hot Reload\n• **Documentation**: Document Hot Reload usage and best practices\n\n**🚀 Pro Tips for Maximum Productivity:**\n\n**Development Efficiency:**\n• **Keyboard Shortcuts**: Master Hot Reload keyboard shortcuts for your IDE\n• **Auto-Save**: Configure auto-save to trigger Hot Reload automatically\n• **Multiple Monitors**: Use multiple monitors for code and app side-by-side\n• **Device Testing**: Test on multiple devices and screen sizes\n\n**Performance Optimization:**\n• **Regular Restarts**: Restart the app periodically to maintain performance\n• **Memory Monitoring**: Monitor memory usage and restart when needed\n• **Resource Management**: Manage system resources efficiently\n• **Battery Optimization**: Optimize for battery usage on mobile devices\n\n**Quality Assurance:**\n• **Incremental Testing**: Test changes incrementally and thoroughly\n• **Regression Testing**: Test for regressions with each change\n• **User Experience**: Always consider user experience in your changes\n• **Accessibility**: Test accessibility features and improvements\n\n**The Bottom Line:**\nMastering Hot Reload is about understanding its capabilities and limitations, and using it as part of a comprehensive development strategy. By combining Hot Reload with other Flutter tools and best practices, you can build better applications faster and more efficiently than ever before.',
              Icons.tips_and_updates,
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
    ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.2, end: 0);
  }
}
