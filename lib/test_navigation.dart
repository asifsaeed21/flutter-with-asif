import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Simple test widget to verify navigation is working
class NavigationTestWidget extends StatelessWidget {
  const NavigationTestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Test'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (GoRouter.of(context).canPop()) {
              GoRouter.of(context).pop();
            } else {
              GoRouter.of(context).go('/home');
            }
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Navigation Test Screen'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => GoRouter.of(context).go('/home'),
              child: const Text('Go to Home'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => GoRouter.of(context).go('/about'),
              child: const Text('Go to About'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => GoRouter.of(context).go('/projects'),
              child: const Text('Go to Projects'),
            ),
          ],
        ),
      ),
    );
  }
}
