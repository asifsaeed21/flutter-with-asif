import 'package:flutter/material.dart';

class YouTubeConstants {
  YouTubeConstants._();

  static const String personalStory = '''
I personally followed these videos step by step, working day and night to clear my Flutter concepts. Through dedication and hard work, I mastered these fundamentals and now I'm successfully working on client projects. These resources transformed my learning journey!
''';

  static const List<YouTubeVideo> videos = [
    YouTubeVideo(
      title: 'Introduction to Flutter',
      description: 'Learn what Flutter is, why it\'s powerful for mobile development, and how it compares to other frameworks. Perfect starting point for beginners.',
      url: 'https://youtu.be/eVm10iYZsiE?feature=shared',
      icon: Icons.play_circle_outline,
    ),
    YouTubeVideo(
      title: 'Flutter Roadmap',
      description: 'Complete learning path from beginner to advanced. Know exactly what to learn and in what order to become a Flutter expert.',
      url: 'https://youtu.be/nH1RGnWeOnw?feature=shared',
      icon: Icons.route_outlined,
    ),
    YouTubeVideo(
      title: 'How to Install Flutter',
      description: 'Step-by-step installation guide for Windows, Mac, and Linux. Set up Android Studio, VS Code, and Flutter SDK correctly.',
      url: 'https://youtu.be/uX6Jelibf18?feature=shared',
      icon: Icons.download_outlined,
    ),
    YouTubeVideo(
      title: 'Flutter Frontend – Full Playlist',
      description: 'Master Flutter UI development: widgets, layouts, styling, animations, and responsive design. Build beautiful user interfaces.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtxq8V9fuVmgsYKLNIKqSEV4&feature=shared',
      icon: Icons.playlist_play_outlined,
    ),
    YouTubeVideo(
      title: 'GitHub – Complete Playlist',
      description: 'Learn Git version control and GitHub collaboration. Essential skills for working in teams and managing code professionally.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtzLkETfU8esDVRpzDuXkgz_&feature=shared',
      icon: Icons.code_outlined,
    ),
    YouTubeVideo(
      title: 'Flutter REST API – Full Course',
      description: 'Connect your Flutter apps to backend services. Learn HTTP requests, JSON parsing, error handling, and API integration.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtzgITDreXNNkSWLKbd1wf51&feature=shared',
      icon: Icons.api_outlined,
    ),
    YouTubeVideo(
      title: 'Navigation & Routing – Deep Dive',
      description: 'Master Flutter navigation: routes, named routes, passing data, nested navigation, and advanced routing patterns.',
      url: 'https://youtu.be/Ctu1Tef9jIg?feature=shared',
      icon: Icons.navigation_outlined,
    ),
    YouTubeVideo(
      title: 'Google Maps in Flutter – Full Concepts',
      description: 'Integrate Google Maps in your Flutter apps. Learn markers, custom maps, location services, and null-safety implementation.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtyIDJK6rt3STCQOFPv7CPPg&feature=shared',
      icon: Icons.map_outlined,
    ),
    YouTubeVideo(
      title: 'Provider + MVVM – State Management',
      description: 'Learn Provider state management with MVVM architecture. Manage app state efficiently and build scalable applications.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtzn7tFLRV3eny7G74LnlMRt&feature=shared',
      icon: Icons.account_tree_outlined,
    ),
    YouTubeVideo(
      title: 'Firebase Backend – Full Playlist',
      description: 'Build complete backend with Firebase: Authentication, Firestore database, Cloud Functions, and real-time data sync.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtxS6Cx1XSjCfxOxHQ4_e0sL&feature=shared',
      icon: Icons.storage_outlined,
    ),
    YouTubeVideo(
      title: 'GetX – State Management',
      description: 'Alternative state management solution. Learn GetX for dependency injection, routing, and state management in Flutter.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtwnyq0HTRIadv-yxRuhKSYX&feature=shared',
      icon: Icons.tune_outlined,
    ),
    YouTubeVideo(
      title: 'BLoC – State Management',
      description: 'Advanced state management with BLoC pattern. Build complex applications with predictable state management and testing.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtw1HIhSkgL92ONy5wEsermo&feature=shared',
      icon: Icons.device_hub_outlined,
    ),
    YouTubeVideo(
      title: 'Stripe Payment Integration',
      description: 'Add secure payment processing to your Flutter apps. Learn Stripe integration for credit cards, digital wallets, and subscriptions.',
      url: 'https://youtu.be/-g46zHs3WkQ?feature=shared',
      icon: Icons.payments_outlined,
    ),
    YouTubeVideo(
      title: 'Multi-language (i18n) in Flutter',
      description: 'Make your Flutter apps support multiple languages. Learn internationalization, localization, and RTL language support.',
      url: 'https://youtu.be/UqKa5LoJpFA?feature=shared',
      icon: Icons.translate_outlined,
    ),
    YouTubeVideo(
      title: 'Firebase Notifications – Full Course',
      description: 'Implement push notifications in Flutter. Learn Firebase Cloud Messaging, local notifications, and notification handling.',
      url: 'https://youtube.com/playlist?list=PLFyjjoCMAPtzvnHnby5Yu9idvwqXI-ujn&feature=shared',
      icon: Icons.bolt_outlined,
    ),
  ];
}

class YouTubeVideo {
  final String title;
  final String description;
  final String url;
  final IconData icon;

  const YouTubeVideo({
    required this.title,
    required this.description,
    required this.url,
    required this.icon,
  });
}
