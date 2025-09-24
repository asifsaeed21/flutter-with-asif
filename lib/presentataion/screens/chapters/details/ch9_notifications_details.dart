import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9NotificationsDetailsScreen extends StatelessWidget {
  const Ch9NotificationsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications: Local & Push (FCM)'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.notifications_active_rounded, 'End-to-End Notifications Strategy'),
          const SizedBox(height: 20),
          _card(text, color, 'Local Notifications', [
            'Use flutter_local_notifications for scheduling, channels, and actions.',
            'Create channels on Android 8+ with importance levels and sound/vibration.',
            'Handle onDidReceiveNotificationResponse to navigate on tap.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Push Notifications (FCM)', [
            'Integrate firebase_messaging; request permissions on iOS.',
            'Handle foreground, background, and terminated states distinctly.',
            'Use topics for broadcast; use device tokens for direct messaging.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Payload Design & Deep Links', [
            'Use data payloads for navigation targets to avoid reliance on notification body.',
            'Validate and sanitize deep link parameters before navigating.',
            'Persist pending actions for when app resumes from terminated state.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'In-App Messaging & Badges', [
            'Show in-app toasts/banners for foreground messages.',
            'Manage app icon badges via platform-specific APIs.',
            'Allow users to opt in/out of categories and quiet hours.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Reliability & Observability', [
            'Implement exponential backoff for token refresh and topic subscriptions.',
            'Log notification receipts and open events (privacy-aware).',
            'Test with real devices; emulators often do not receive push reliably.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color, IconData icon, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _card(TextTheme text, ColorScheme color, String title, List<String> bullets) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle, color: color.primary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95)))),
                ]),
              )),
        ]),
      ),
    );
  }
}


