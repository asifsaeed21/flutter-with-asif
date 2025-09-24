import 'package:flutter/material.dart';
import 'package:flutter_with_asif/presentataion/screens/screens.dart';

/// Screen registry to prevent tree shaking in release builds
class ScreenRegistry {
  static const List<Widget> _screens = [
    SplashScreen(),
    HomeScreen(),
    ChaptersScreen(),
    AboutScreen(),
    ProjectsScreen(),
    ResourcesScreen(),
    CommunityScreen(),
  ];

  /// Get all registered screens to prevent tree shaking
  static List<Widget> getAllScreens() => _screens;

  /// Get screen by type
  static T? getScreen<T extends Widget>() {
    for (final screen in _screens) {
      if (screen is T) {
        return screen;
      }
    }
    return null;
  }

  /// Check if screen is registered
  static bool isRegistered<T extends Widget>() {
    return getScreen<T>() != null;
  }
}
