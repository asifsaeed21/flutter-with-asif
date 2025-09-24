import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SetupInstructionsDetailsScreen extends StatelessWidget {
  const SetupInstructionsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup Instructions'),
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
                        child: Icon(Icons.settings, color: color.onPrimary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Setup Instructions',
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
                    'Complete guide to setting up Flutter development environment',
                    style: text.bodyMedium?.copyWith(
                      color: color.onPrimary.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 20),

            // System Requirements Section
            _buildSectionCard(
              '🖥️ System Requirements: Setting Up for Success',
              'Before diving into Flutter development, it\'s crucial to ensure your development environment is properly configured. These requirements aren\'t just suggestions - they\'re essential for a smooth, productive Flutter development experience.\n\n**💻 Platform-Specific Requirements:**\n\n**Windows Development:**\n• **Operating System**: Windows 10 or later (64-bit architecture required)\n• **Memory**: 8 GB RAM minimum (16 GB recommended for better performance)\n• **Storage**: 2.8 GB free disk space (more recommended for projects and dependencies)\n• **PowerShell**: Version 5.0 or newer (comes with Windows 10)\n• **Additional Tools**: Git for Windows, Visual Studio Build Tools\n\n**macOS Development:**\n• **Operating System**: macOS 10.14 (Mojave) or later\n• **Memory**: 8 GB RAM minimum (16 GB recommended for iOS development)\n• **Storage**: 2.8 GB free disk space (additional space for Xcode and simulators)\n• **Xcode**: Version 12 or later (required for iOS development)\n• **Command Line Tools**: Xcode command line tools for development\n\n**Linux Development:**\n• **Distribution**: 64-bit Linux distribution (Ubuntu, Debian, Fedora, etc.)\n• **Memory**: 8 GB RAM minimum (16 GB recommended)\n• **Storage**: 2.8 GB free disk space\n• **Development Tools**: GCC compiler, Make, and other build essentials\n• **Additional Packages**: curl, git, unzip, xz-utils\n\n**🚀 Recommended Hardware Specifications:**\n\n**For Optimal Performance:**\n• **CPU**: Multi-core processor (Intel i5/AMD Ryzen 5 or better)\n• **RAM**: 16 GB or more (especially for Android emulation)\n• **Storage**: SSD with at least 50 GB free space\n• **Graphics**: Dedicated graphics card (helpful for emulation and testing)\n\n**For Mobile Development:**\n• **Android**: Physical device or powerful emulator\n• **iOS**: Mac computer (required for iOS development)\n• **USB Ports**: For device debugging and testing\n• **Network**: Stable internet connection for package downloads\n\n**⚡ Performance Considerations:**\n\n**Why These Requirements Matter:**\n• **Compilation Speed**: More RAM and faster CPU = faster builds\n• **Emulator Performance**: Android emulators are resource-intensive\n• **Development Tools**: IDEs and debugging tools require adequate resources\n• **Package Management**: Flutter packages and dependencies need storage space\n• **Hot Reload**: Sufficient RAM ensures smooth hot reload performance\n\n**💡 Pro Tips for Better Performance:**\n• **Close Unnecessary Applications**: Free up RAM for Flutter development\n• **Use SSD Storage**: Significantly faster than traditional hard drives\n• **Enable Hardware Acceleration**: For Android emulators\n• **Regular System Maintenance**: Keep your system updated and optimized\n• **Consider Cloud Development**: Use cloud-based development environments if local hardware is limited\n\n**🔧 Pre-Installation Checklist:**\n\n**Before You Start:**\n• **Check Available Space**: Ensure you have enough disk space\n• **Update Your System**: Install latest OS updates\n• **Close Other Applications**: Free up system resources\n• **Backup Important Data**: Always good practice before major installations\n• **Check Internet Connection**: Stable connection required for downloads\n\n**The Bottom Line:**\nThese requirements aren\'t just technical specifications - they\'re the foundation of a productive Flutter development environment. Investing in adequate hardware and proper setup will save you hours of frustration and significantly improve your development experience.',
              Icons.computer,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Flutter SDK Installation Section
            _buildSectionCard(
              '📥 Step 1: Install Flutter SDK',
              'The Flutter SDK is the heart of your development environment. This step-by-step guide will get you up and running with the latest stable version of Flutter.\n\n**🎯 What You\'ll Accomplish:**\n• Download and install the Flutter SDK\n• Configure your system PATH\n• Verify the installation\n• Run initial diagnostics\n\n**📋 Detailed Installation Steps:**\n\n**Step 1: Download Flutter SDK**\n• **Visit**: https://flutter.dev/docs/get-started/install\n• **Choose Your Platform**: Select the appropriate download for your operating system\n• **Download**: Get the latest stable release (not beta or dev channels)\n• **Extract**: Unzip to a permanent location:\n  - **Windows**: `C:\\flutter` (avoid spaces in path)\n  - **macOS**: `~/flutter` or `/usr/local/flutter`\n  - **Linux**: `~/flutter` or `/opt/flutter`\n\n**Step 2: Configure System PATH**\n\n**Windows Configuration:**\n• **Open System Properties**: Right-click "This PC" → Properties → Advanced System Settings\n• **Environment Variables**: Click "Environment Variables" button\n• **Edit PATH**: Add `C:\\flutter\\bin` to your system PATH\n• **Verify**: Open new Command Prompt and run `flutter --version`\n\n**macOS/Linux Configuration:**\n• **Open Terminal**: Launch your preferred terminal application\n• **Edit Shell Profile**:\n  - **Bash**: `nano ~/.bashrc` or `nano ~/.bash_profile`\n  - **Zsh**: `nano ~/.zshrc`\n• **Add Flutter Path**: Add this line: `export PATH=":/path/to/flutter/bin"`\n• **Reload Profile**: Run `source ~/.bashrc` (or restart terminal)\n\n**Step 3: Verify Installation**\n• **Open Terminal/Command Prompt**: Start a new terminal session\n• **Check Version**: Run `flutter --version`\n• **Expected Output**: You should see Flutter version, Dart version, and build info\n• **Test Commands**: Try `flutter --help` to see available commands\n\n**Step 4: Run Flutter Doctor**\n• **Initial Check**: Run `flutter doctor`\n• **Review Results**: This will show what\'s installed and what\'s missing\n• **Don\'t Panic**: Red X marks are normal - we\'ll fix them in the next steps\n• **Note Issues**: Pay attention to any critical missing components\n\n**🔧 Troubleshooting Common Issues:**\n\n**PATH Not Working:**\n• **Windows**: Restart Command Prompt or restart computer\n• **macOS/Linux**: Check file path and reload shell profile\n• **Verify**: Run `echo ` (macOS/Linux) or `echo %PATH%` (Windows)\n\n**Permission Issues:**\n• **macOS/Linux**: Use `sudo` if needed, but prefer user-level installation\n• **Windows**: Run Command Prompt as Administrator if necessary\n• **File Permissions**: Ensure Flutter directory is readable and writable\n\n**Download Issues:**\n• **Slow Download**: Use a download manager or try different time\n• **Corrupted File**: Re-download and verify file integrity\n• **Network Issues**: Check firewall and proxy settings\n\n**💡 Pro Tips:**\n• **Stable Channel**: Always use stable releases for production development\n• **Clean Installation**: Remove any previous Flutter installations first\n• **Documentation**: Bookmark the official Flutter installation guide\n• **Backup**: Keep a copy of the Flutter SDK for offline installation\n\n**🎉 What\'s Next:**\nOnce Flutter SDK is installed, you\'ll see what additional tools are needed when you run `flutter doctor`. The next steps will guide you through installing Android Studio, VS Code, and other essential development tools.',
              Icons.download,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Android Studio Installation Section
            _buildSectionCard(
              '🤖 Step 2: Install Android Studio',
              'Android Studio is the official IDE for Android development and provides essential tools for Flutter development, including the Android SDK, emulator, and debugging capabilities.\n\n**🎯 What You\'ll Accomplish:**\n• Install Android Studio and Android SDK\n• Set up Android emulator for testing\n• Configure environment variables\n• Verify Android development setup\n\n**📋 Detailed Installation Steps:**\n\n**Step 1: Download and Install Android Studio**\n• **Visit**: https://developer.android.com/studio\n• **Download**: Get the latest stable version for your platform\n• **System Requirements**: Ensure you meet the minimum requirements\n• **Installation**: Run the installer and follow the setup wizard\n• **Initial Setup**: Complete the first-time setup wizard\n\n**Step 2: Install Android SDK Components**\n• **Open SDK Manager**: Tools → SDK Manager (or File → Settings → Appearance & Behavior → System Settings → Android SDK)\n• **SDK Platforms Tab**:\n  - Install "Android 13 (API 33)" or latest stable version\n  - Install "Android 12 (API 31)" for broader compatibility\n  - Install "Android 11 (API 30)" for older device support\n• **SDK Tools Tab**:\n  - ✅ Android SDK Build-Tools (latest version)\n  - ✅ Android SDK Command-line Tools (latest)\n  - ✅ Android SDK Platform-Tools\n  - ✅ Android Emulator\n  - ✅ Intel x86 Emulator Accelerator (HAXM installer)\n\n**Step 3: Create Android Virtual Device (AVD)**\n• **Open AVD Manager**: Tools → AVD Manager\n• **Create Virtual Device**: Click "Create Virtual Device"\n• **Choose Device**: Select a device definition (recommended: Pixel 4 or Pixel 6)\n• **Select System Image**:\n  - Download "API 33" or latest stable version\n  - Choose "x86_64" for Intel processors or "arm64-v8a" for Apple Silicon\n• **Configure AVD**:\n  - Name: "Flutter_Emulator" or similar\n  - Advanced Settings: Allocate adequate RAM (4GB+ recommended)\n• **Finish Setup**: Click "Finish" to create the emulator\n\n**Step 4: Configure Environment Variables**\n\n**Windows Configuration:**\n• **ANDROID_HOME**: Set to `C:\\Users\\YourUsername\\AppData\\Local\\Android\\Sdk`\n• **PATH Addition**: Add `%ANDROID_HOME%\\platform-tools` and `%ANDROID_HOME%\\tools`\n• **System Properties**: Add through System Properties → Environment Variables\n\n**macOS Configuration:**\n• **Edit Shell Profile**: `nano ~/.bashrc` or `nano ~/.zshrc`\n• **Add Variables**:\n  ```bash\n  export ANDROID_HOME=/Library/Android/sdk\n  export PATH=:platform-tools\n  export PATH=/tools\n  ```\n• **Reload Profile**: `source ~/.bashrc` or restart terminal\n\n**Linux Configuration:**\n• **Edit Shell Profile**: `nano ~/.bashrc`\n• **Add Variables**:\n  ```bash\n  export ANDROID_HOME=/Android/Sdk\n  export PATH=/platform-tools\n  export PATH=:/tools\n  ```\n• **Reload Profile**: `source ~/.bashrc`\n\n**Step 5: Accept Android Licenses**\n• **Open Terminal**: Navigate to your Flutter installation\n• **Run Command**: `flutter doctor --android-licenses`\n• **Accept All**: Type "y" and press Enter for each license\n• **Verify**: Run `flutter doctor` to check Android setup\n\n**🔧 Troubleshooting Common Issues:**\n\n**SDK Manager Issues:**\n• **Proxy Settings**: Configure proxy if behind corporate firewall\n• **Disk Space**: Ensure adequate free space (10GB+ recommended)\n• **Permissions**: Run Android Studio as Administrator if needed\n• **Network Issues**: Check internet connection and firewall settings\n\n**Emulator Issues:**\n• **Hardware Acceleration**: Enable Intel HAXM or Hyper-V\n• **RAM Allocation**: Allocate at least 4GB RAM to emulator\n• **Graphics**: Use Hardware - GLES 2.0 for better performance\n• **Slow Performance**: Close other applications, use SSD storage\n\n**Environment Variable Issues:**\n• **PATH Not Working**: Restart terminal/command prompt\n• **Wrong Path**: Verify Android SDK installation location\n• **Permission Denied**: Check file permissions and ownership\n\n**💡 Pro Tips:**\n• **Multiple Emulators**: Create different AVDs for various Android versions\n• **Physical Device**: Use USB debugging with physical Android device\n• **Performance**: Use x86_64 images for better emulator performance\n• **Updates**: Keep Android Studio and SDK components updated\n• **Backup**: Export AVD configurations for easy restoration\n\n**🎉 Verification Steps:**\n• **Run Flutter Doctor**: `flutter doctor` should show green checkmarks for Android\n• **Test Emulator**: Start your AVD and verify it works\n• **ADB Commands**: Test `adb devices` to see connected devices\n• **Flutter Run**: Try `flutter run` on a sample project\n\n**What\'s Next:**\nWith Android Studio installed, you\'re ready to develop and test Android apps. The next step is installing VS Code for an enhanced development experience.',
              Icons.android,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // VS Code Installation Section
            _buildSectionCard(
              '💻 Step 3: Install VS Code (Recommended)',
              'Visual Studio Code is the most popular code editor for Flutter development, offering excellent Flutter support, debugging capabilities, and a rich ecosystem of extensions.\n\n**🎯 What You\'ll Accomplish:**\n• Install VS Code and Flutter extensions\n• Configure Flutter SDK path\n• Set up debugging and development tools\n• Verify VS Code Flutter integration\n\n**📋 Detailed Installation Steps:**\n\n**Step 1: Download and Install VS Code**\n• **Visit**: https://code.visualstudio.com/\n• **Download**: Get the latest version for your platform\n• **Installation**: Run the installer with default settings\n• **First Launch**: Open VS Code and complete initial setup\n• **System Integration**: Allow VS Code to integrate with your system\n\n**Step 2: Install Essential Flutter Extensions**\n• **Open Extensions**: Press `Ctrl+Shift+X` (Windows/Linux) or `Cmd+Shift+X` (macOS)\n• **Search "Flutter"**: Look for "Flutter" by Dart Code (official extension)\n• **Install Flutter**: Click Install (this automatically installs Dart extension)\n• **Additional Extensions**:\n  - **Flutter Widget Snippets**: Code snippets for common widgets\n  - **Bracket Pair Colorizer**: Colorizes matching brackets\n  - **Error Lens**: Shows errors and warnings inline\n  - **GitLens**: Enhanced Git capabilities\n  - **Thunder Client**: API testing within VS Code\n\n**Step 3: Configure Flutter SDK Path**\n• **Open Command Palette**: Press `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (macOS)\n• **Search Command**: Type "Flutter: Change SDK"\n• **Select Path**: Choose your Flutter SDK installation directory\n• **Verify Path**: Ensure the path points to your Flutter installation\n• **Restart VS Code**: Close and reopen VS Code for changes to take effect\n\n**Step 4: Verify Flutter Integration**\n• **Open Command Palette**: Press `Ctrl+Shift+P` or `Cmd+Shift+P`\n• **Run Flutter Doctor**: Type "Flutter: Doctor" and select it\n• **Check Output**: You should see green checkmarks for properly configured components\n• **Test Commands**: Try other Flutter commands from the Command Palette\n\n**🔧 Essential VS Code Settings for Flutter:**\n\n**Recommended Settings:**\n• **Auto Save**: Enable auto-save for better hot reload experience\n• **Format on Save**: Automatically format code when saving\n• **Dart SDK**: Ensure Dart SDK path is correctly set\n• **Flutter SDK**: Verify Flutter SDK path is correct\n• **Emulator**: Set default Android emulator if you have multiple\n\n**Custom Settings (settings.json):**\n```json\n{\n  "dart.flutterSdkPath": "/path/to/flutter",\n  "dart.sdkPath": "/path/to/flutter/bin/cache/dart-sdk",\n  "editor.formatOnSave": true,\n  "editor.codeActionsOnSave": {\n    "source.fixAll": true\n  },\n  "files.autoSave": "afterDelay"\n}\n```\n\n**🚀 VS Code Flutter Features:**\n\n**Development Features:**\n• **IntelliSense**: Smart code completion and suggestions\n• **Hot Reload**: Built-in hot reload and hot restart buttons\n• **Debugging**: Full debugging support with breakpoints\n• **Widget Inspector**: Visual widget tree inspection\n• **Performance Profiling**: Built-in performance analysis tools\n\n**Productivity Features:**\n• **Code Snippets**: Pre-built code snippets for common patterns\n• **Refactoring**: Safe code refactoring with preview\n• **Git Integration**: Built-in Git support with visual diff\n• **Terminal Integration**: Integrated terminal for Flutter commands\n• **Multi-cursor Editing**: Efficient multi-line editing\n\n**🔧 Troubleshooting Common Issues:**\n\n**Extension Issues:**\n• **Extension Not Working**: Restart VS Code after installation\n• **Flutter Commands Missing**: Check Flutter SDK path configuration\n• **IntelliSense Not Working**: Verify Dart SDK path in settings\n• **Hot Reload Not Working**: Check if Flutter app is running\n\n**Configuration Issues:**\n• **Wrong SDK Path**: Use Command Palette to change Flutter SDK path\n• **Permission Issues**: Run VS Code as Administrator if needed\n• **Extension Conflicts**: Disable conflicting extensions\n• **Settings Reset**: Reset VS Code settings if experiencing issues\n\n**💡 Pro Tips:**\n• **Keyboard Shortcuts**: Learn VS Code shortcuts for Flutter development\n• **Workspace Settings**: Configure project-specific settings\n• **Debugging**: Use VS Code debugger for complex debugging scenarios\n• **Extensions**: Regularly update extensions for latest features\n• **Themes**: Choose a theme that\'s easy on the eyes for long coding sessions\n\n**🎉 Verification Steps:**\n• **Flutter Doctor**: Run from Command Palette - should show green checkmarks\n• **Create Project**: Try creating a new Flutter project from VS Code\n• **Hot Reload**: Test hot reload functionality with a sample app\n• **Debugging**: Set breakpoints and test debugging features\n\n**What\'s Next:**\nWith VS Code configured, you have a powerful development environment. The next step is installing essential Flutter extensions and configuring your development workflow.',
              Icons.code,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Flutter Extensions Section
            _buildSectionCard(
              '🔌 Step 4: Essential Flutter Extensions',
              'Extensions are the secret sauce that transforms a good development environment into a great one. These carefully selected extensions will dramatically improve your Flutter development productivity and experience.\n\n**🎯 What You\'ll Accomplish:**\n• Install essential VS Code extensions for Flutter\n• Configure Android Studio plugins\n• Set up productivity tools and utilities\n• Optimize your development workflow\n\n**📋 Essential VS Code Extensions:**\n\n**Core Flutter Extensions:**\n• **Flutter (by Dart Code)**: Official Flutter extension with debugging, hot reload, and IntelliSense\n• **Dart (by Dart Code)**: Dart language support with syntax highlighting and code completion\n• **Flutter Widget Snippets**: Pre-built code snippets for common Flutter widgets and patterns\n\n**Productivity Extensions:**\n• **Bracket Pair Colorizer 2**: Colorizes matching brackets for better code readability\n• **Error Lens**: Shows errors and warnings directly inline with your code\n• **GitLens**: Enhanced Git capabilities with blame annotations and history\n• **Thunder Client**: Lightweight API testing tool built into VS Code\n• **Auto Rename Tag**: Automatically renames paired HTML/XML tags\n• **Path Intellisense**: Autocompletes filenames in import statements\n\n**Code Quality Extensions:**\n• **Dart Data Class Generator**: Automatically generates data classes with boilerplate code\n• **Flutter Tree**: Visual widget tree viewer for better debugging\n• **Pubspec Assist**: Helps manage dependencies in pubspec.yaml\n• **Awesome Flutter Snippets**: Additional code snippets for Flutter development\n\n**🎨 Android Studio Plugins:**\n\n**Essential Plugins:**\n• **Flutter Plugin**: Official Flutter plugin with full IDE integration\n• **Dart Plugin**: Dart language support with syntax highlighting\n• **Flutter Intl**: Internationalization support for multi-language apps\n• **Flutter Enhancement Suite**: Additional Flutter development tools\n\n**Productivity Plugins:**\n• **Key Promoter X**: Learn keyboard shortcuts through usage\n• **Rainbow Brackets**: Colorizes brackets for better code readability\n• **String Manipulation**: Tools for string operations and transformations\n• **Git Integration**: Enhanced Git support within Android Studio\n\n**🔧 Extension Configuration:**\n\n**VS Code Settings:**\n• **Auto-format on Save**: Enable automatic code formatting\n• **Error Lens Configuration**: Customize error display preferences\n• **GitLens Settings**: Configure Git blame and history display\n• **Snippet Customization**: Modify or create custom code snippets\n\n**Android Studio Settings:**\n• **Plugin Updates**: Enable automatic plugin updates\n• **Code Style**: Configure Dart and Flutter code formatting\n• **Live Templates**: Set up custom code templates\n• **Keymap Customization**: Customize keyboard shortcuts\n\n**💡 Pro Tips for Extension Usage:**\n\n**VS Code Tips:**\n• **Command Palette**: Use `Ctrl+Shift+P` to access extension commands\n• **Extension Management**: Regularly update extensions for latest features\n• **Workspace Extensions**: Install project-specific extensions\n• **Extension Sync**: Use VS Code settings sync for consistent setup across devices\n\n**Android Studio Tips:**\n• **Plugin Marketplace**: Browse and install plugins from the marketplace\n• **Plugin Configuration**: Customize plugin settings for your workflow\n• **Keyboard Shortcuts**: Learn shortcuts for installed plugins\n• **Plugin Conflicts**: Resolve conflicts between different plugins\n\n**🚀 Advanced Extension Setup:**\n\n**Custom Snippets:**\n• **Create Snippets**: Build custom code snippets for your specific needs\n• **Share Snippets**: Export and share snippets with your team\n• **Snippet Organization**: Organize snippets by category or project\n\n**Extension Combinations:**\n• **Flutter + GitLens**: Enhanced Git integration for Flutter projects\n• **Dart + Error Lens**: Better error visibility and debugging\n• **Flutter Tree + Widget Inspector**: Visual debugging and widget analysis\n\n**🎉 Verification Steps:**\n• **Extension Status**: Verify all extensions are installed and enabled\n• **Functionality Test**: Test key features of each extension\n• **Performance Check**: Ensure extensions don\'t slow down your IDE\n• **Workflow Integration**: Confirm extensions work well together\n\n**The Bottom Line:**\nThese extensions aren\'t just nice-to-have features - they\'re essential tools that will make you a more productive Flutter developer. Take time to learn and customize them to match your development style and workflow.',
              Icons.extension,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Flutter Doctor Section
            _buildSectionCard(
              '🩺 Step 5: Run Flutter Doctor',
              'Flutter Doctor is your diagnostic tool that ensures your development environment is properly configured. Think of it as a health check for your Flutter setup - it identifies issues and provides solutions to get everything working perfectly.\n\n**🎯 What You\'ll Accomplish:**\n• Run comprehensive environment diagnostics\n• Identify and fix configuration issues\n• Verify all components are properly installed\n• Ensure your setup is ready for development\n\n**🔍 What Flutter Doctor Checks:**\n\n**Core Components:**\n• **Flutter SDK**: Verifies Flutter installation and version\n• **Dart SDK**: Checks Dart installation and compatibility\n• **Flutter Channel**: Confirms you\'re on the correct Flutter channel\n• **Flutter Version**: Ensures you have the latest stable version\n\n**Platform-Specific Checks:**\n• **Android Toolchain**: Android Studio, SDK, emulator, and build tools\n• **iOS Toolchain**: Xcode, iOS simulator, and command line tools (macOS only)\n• **Web Development**: Chrome browser and web development tools\n• **Desktop Development**: Platform-specific desktop development tools\n\n**Development Tools:**\n• **VS Code**: Flutter and Dart extensions installation\n• **Android Studio**: Flutter and Dart plugins\n• **Connected Devices**: Physical devices and emulators\n• **Network Connectivity**: Internet access for package downloads\n\n**📋 How to Use Flutter Doctor:**\n\n**Basic Usage:**\n• **Run Command**: `flutter doctor`\n• **Review Output**: Check for red X marks (issues) and yellow warnings\n• **Fix Issues**: Address problems one by one\n• **Re-run**: Run `flutter doctor` again after fixes\n\n**Advanced Usage:**\n• **Verbose Output**: `flutter doctor -v` for detailed information\n• **Specific Checks**: `flutter doctor --android-licenses` for Android setup\n• **JSON Output**: `flutter doctor --machine` for programmatic access\n• **Help**: `flutter doctor --help` for all available options\n\n**🔧 Common Issues and Solutions:**\n\n**Android Issues:**\n• **License Problems**: Run `flutter doctor --android-licenses` and accept all\n• **SDK Missing**: Install Android SDK through Android Studio SDK Manager\n• **Emulator Issues**: Create new AVD in Android Studio AVD Manager\n• **Build Tools**: Install latest Android SDK Build-Tools\n• **Environment Variables**: Set ANDROID_HOME and add to PATH\n\n**iOS Issues (macOS only):**\n• **Xcode Missing**: Install Xcode from Mac App Store\n• **Command Line Tools**: Run `xcode-select --install`\n• **Simulator Issues**: Reset iOS Simulator or create new device\n• **CocoaPods**: Install CocoaPods with `sudo gem install cocoapods`\n• **iOS Deployment Target**: Update deployment target in Xcode\n\n**General Issues:**\n• **PATH Problems**: Ensure Flutter bin directory is in system PATH\n• **Permission Issues**: Run terminal as Administrator (Windows) or use sudo (macOS/Linux)\n• **Network Issues**: Check firewall and proxy settings\n• **Disk Space**: Ensure adequate free space for Flutter and dependencies\n• **Antivirus**: Whitelist Flutter directories in antivirus software\n\n**💡 Pro Tips for Flutter Doctor:**\n\n**Best Practices:**\n• **Run Regularly**: Check `flutter doctor` after system updates\n• **Fix Issues Promptly**: Address problems as they appear\n• **Keep Updated**: Regularly update Flutter and dependencies\n• **Document Issues**: Keep notes of solutions for future reference\n• **Team Consistency**: Ensure all team members have similar setups\n\n**Troubleshooting Strategy:**\n• **Start with Red Issues**: Fix critical problems first\n• **One at a Time**: Address issues individually\n• **Verify Fixes**: Re-run doctor after each fix\n• **Seek Help**: Use Flutter community resources for complex issues\n• **Clean Installation**: Consider fresh installation for persistent problems\n\n**🎉 Expected Output:**\n\n**Perfect Setup (All Green):**\n```\nDoctor summary (to see all details, run flutter doctor -v):\n[✓] Flutter (Channel stable, 3.x.x, on macOS, locale en-US)\n[✓] Android toolchain - develop for Android devices\n[✓] Xcode - develop for iOS and macOS\n[✓] Chrome - develop for the web\n[✓] Android Studio (version 2022.x)\n[✓] VS Code (version 1.x.x)\n[✓] Connected device (2 available)\n[✓] Network resources\n```\n\n**What Each Check Means:**\n• **Green Checkmark (✓)**: Component is properly installed and configured\n• **Red X (✗)**: Critical issue that needs to be fixed\n• **Yellow Warning (!)**: Non-critical issue or recommendation\n• **Gray Dash (-)**: Component not applicable to your platform\n\n**The Bottom Line:**\nFlutter Doctor is your first line of defense against development environment issues. A properly configured environment means fewer headaches, faster development, and better debugging experiences. Take time to fix all issues - it\'s an investment that pays dividends throughout your Flutter development journey.',
              Icons.medical_services,
              color,
              text,
            ),

            const SizedBox(height: 16),

            // Create First Project Section
            _buildSectionCard(
              '🚀 Step 6: Create Your First Flutter Project',
              'Congratulations! You\'ve successfully set up your Flutter development environment. Now it\'s time to create your first Flutter project and see the magic happen. This is where your Flutter journey truly begins.\n\n**🎯 What You\'ll Accomplish:**\n• Create your first Flutter project\n• Understand the project structure\n• Run your app on a device or emulator\n• Experience hot reload in action\n• Set up your development workflow\n\n**📋 Step-by-Step Project Creation:**\n\n**Step 1: Create Your First Project**\n• **Open Terminal**: Launch your terminal or command prompt\n• **Navigate**: Go to your desired project directory\n• **Create Project**: Run `flutter create my_first_app`\n• **Wait**: Let Flutter generate the project structure (this may take a few minutes)\n• **Success**: You\'ll see "All done!" when the project is created\n\n**Step 2: Explore Project Structure**\n• **Navigate to Project**: Run `cd my_first_app`\n• **List Files**: Run `ls` (macOS/Linux) or `dir` (Windows) to see the structure\n• **Key Directories**:\n  - `lib/`: Your main Dart code\n  - `android/`: Android-specific files\n  - `ios/`: iOS-specific files\n  - `test/`: Unit and widget tests\n  - `assets/`: Images, fonts, and other resources\n\n**Step 3: Run Your First App**\n• **Start Emulator**: Launch your Android emulator or connect a device\n• **Run App**: Execute `flutter run`\n• **Watch Magic**: Your app will compile and launch automatically\n• **First Launch**: The app will show the default Flutter counter app\n\n**Step 4: Experience Hot Reload**\n• **Open Code**: Edit `lib/main.dart` in your favorite editor\n• **Make Change**: Change the text "You have pushed the button this many times:"\n• **Save File**: Save your changes (Ctrl+S or Cmd+S)\n• **Hot Reload**: Press \'r\' in the terminal or click the reload button\n• **See Changes**: Watch your changes appear instantly!\n\n**🔧 Understanding Your Project:**\n\n**Core Files:**\n• **lib/main.dart**: Entry point of your Flutter application\n• **pubspec.yaml**: Project configuration and dependencies\n• **README.md**: Project documentation and setup instructions\n• **analysis_options.yaml**: Code analysis and linting rules\n\n**Platform Directories:**\n• **android/**: Android-specific code, resources, and configuration\n• **ios/**: iOS-specific code, resources, and configuration\n• **web/**: Web-specific code and configuration (if enabled)\n• **windows/**: Windows desktop code (if enabled)\n• **macos/**: macOS desktop code (if enabled)\n• **linux/**: Linux desktop code (if enabled)\n\n**Development Files:**\n• **test/**: Unit tests, widget tests, and integration tests\n• **assets/**: Images, fonts, and other static resources\n• **.gitignore**: Git ignore rules for version control\n• **.metadata**: Flutter project metadata\n\n**💡 Pro Tips for Your First Project:**\n\n**Development Workflow:**\n• **Use Hot Reload**: Make small changes and see them instantly\n• **Test on Multiple Devices**: Try your app on different screen sizes\n• **Use Debug Mode**: Take advantage of Flutter\'s debugging tools\n• **Version Control**: Initialize Git repository for your project\n\n**Code Organization:**\n• **Keep main.dart Simple**: Move complex code to separate files\n• **Use Meaningful Names**: Choose descriptive names for your project\n• **Follow Conventions**: Use Flutter\'s naming and structure conventions\n• **Document Your Code**: Add comments to explain complex logic\n\n**🎉 What You\'ve Accomplished:**\n\n**Technical Achievements:**\n• **Working Environment**: Fully functional Flutter development setup\n• **First App**: Created and ran your first Flutter application\n• **Hot Reload**: Experienced Flutter\'s most powerful development feature\n• **Project Structure**: Understood how Flutter projects are organized\n\n**Learning Milestones:**\n• **Environment Setup**: Mastered Flutter development environment configuration\n• **Project Creation**: Learned how to create new Flutter projects\n• **Development Workflow**: Established your Flutter development process\n• **Tool Familiarity**: Gained experience with Flutter command-line tools\n\n**🚀 Next Steps:**\n\n**Immediate Actions:**\n• **Experiment**: Try making more changes to your first app\n• **Explore**: Look through the generated code to understand the structure\n• **Test**: Try hot reload with different types of changes\n• **Document**: Take notes on what you\'ve learned\n\n**Learning Path:**\n• **Flutter Basics**: Learn about widgets, state management, and layouts\n• **UI Development**: Master Flutter\'s widget system and Material Design\n• **Navigation**: Understand how to move between screens\n• **State Management**: Learn how to manage app state effectively\n• **Platform Integration**: Explore platform-specific features and APIs\n\n**The Bottom Line:**\nYou\'ve successfully completed the most challenging part of Flutter development - setting up your environment. From here, the learning curve becomes much more manageable, and you can focus on building amazing applications. Your Flutter development journey has officially begun!',
              Icons.play_arrow,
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
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
