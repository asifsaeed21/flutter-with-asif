import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A utility class for handling back button navigation consistently
class BackButtonHandler {
  /// Handles back button press with proper navigation logic
  static void handleBackPress(BuildContext context, {String? fallbackRoute}) {
    final router = GoRouter.of(context);
    
    if (router.canPop()) {
      router.pop();
    } else {
      // Navigate to fallback route or home
      final route = fallbackRoute ?? '/home';
      router.go(route);
    }
  }

  /// Creates a consistent back button for AppBar
  static Widget createBackButton(BuildContext context, {String? fallbackRoute}) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () => handleBackPress(context, fallbackRoute: fallbackRoute),
    );
  }

  /// Wraps a screen with WillPopScope for system back button handling
  static Widget wrapWithBackHandler(
    BuildContext context, 
    Widget child, 
    {String? fallbackRoute}
  ) {
    return WillPopScope(
      onWillPop: () async {
        handleBackPress(context, fallbackRoute: fallbackRoute);
        return false; // Prevent default back behavior
      },
      child: child,
    );
  }
}

/// A reusable AppBar with consistent back button handling
class AppBackButtonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? fallbackRoute;
  final List<Widget>? actions;
  final Widget? leading;

  const AppBackButtonAppBar({
    super.key,
    required this.title,
    this.fallbackRoute,
    this.actions,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      leading: leading ?? BackButtonHandler.createBackButton(
        context, 
        fallbackRoute: fallbackRoute,
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
