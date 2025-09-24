import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter_with_asif/routes/app_router.dart';
import 'package:flutter_with_asif/themes/app_theme.dart';
import 'package:flutter_with_asif/core/screen_registry.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure all screens are referenced to prevent tree shaking
    final screens = ScreenRegistry.getAllScreens();
    
    // Additional safety check - ensure all screens can be instantiated
    assert(screens.isNotEmpty, 'All screens must be properly registered');
    
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
      builder: (context, child) {
        return _BackButtonHandler(
          child: child!,
        );
      },
    );
  }

  Future<bool> _showExitConfirmation(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
              SystemNavigator.pop(); // Exit the app
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    ) ?? false;
  }
}

class _BackButtonHandler extends StatefulWidget {
  final Widget child;

  const _BackButtonHandler({required this.child});

  @override
  State<_BackButtonHandler> createState() => _BackButtonHandlerState();
}

class _BackButtonHandlerState extends State<_BackButtonHandler> {
  @override
  void initState() {
    super.initState();
    // Register back button interceptor for Android
    if (Platform.isAndroid) {
      BackButtonInterceptor.add(_handleBackPress);
    }
  }

  @override
  void dispose() {
    // Remove back button interceptor
    if (Platform.isAndroid) {
      BackButtonInterceptor.remove(_handleBackPress);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await _handleBackPressAsync();
        return false; // Always prevent default behavior
      },
      child: widget.child,
    );
  }

  bool _handleBackPress(bool stopDefaultButtonEvent, RouteInfo info) {
    print('Back button pressed! (Interceptor) - Route: ${info.currentRoute(context)}');
    
    // Handle back button asynchronously
    _handleBackPressAsync();
    
    // Return true to prevent default back button behavior
    return true;
  }

  Future<void> _handleBackPressAsync() async {
    try {
      final router = GoRouter.of(context);
      final canPop = router.canPop();
      final currentLocation = router.routerDelegate.currentConfiguration.uri.toString();
      
      print('Can pop: $canPop, Current location: $currentLocation');
      
      if (canPop) {
        print('Popping to previous screen');
        router.pop();
      } else {
        // If we're on the home screen or splash screen, show exit confirmation
        if (currentLocation == '/' || currentLocation == '/home') {
          print('On home/splash screen, showing exit confirmation');
          final shouldExit = await _showExitConfirmation(context);
          if (shouldExit) {
            print('User confirmed exit, closing app');
            SystemNavigator.pop(); // Exit the app
          }
        } else {
          print('Navigating to home as fallback');
          // Navigate to home as fallback
          router.go('/home');
        }
      }
    } catch (e) {
      print('Error handling back press: $e');
      // Fallback: try to go to home
      try {
        GoRouter.of(context).go('/home');
      } catch (e2) {
        print('Error navigating to home: $e2');
        // Last resort: exit app
        SystemNavigator.pop();
      }
    }
  }

  Future<bool> _showExitConfirmation(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
              SystemNavigator.pop(); // Exit the app
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    ) ?? false;
  }
}

