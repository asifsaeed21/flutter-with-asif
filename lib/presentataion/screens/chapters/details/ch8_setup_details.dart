import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8SetupDetailsScreen extends StatelessWidget {
  const Ch8SetupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Setup & Initialization'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _card(text, color, 'Add Firebase to your Flutter app', [
            'Create project in Firebase Console and enable apps (Android, iOS, Web).',
            'Download google-services.json (Android) and GoogleService-Info.plist (iOS).',
            'Add FlutterFire CLI: dart pub global activate flutterfire_cli',
            'Run: flutterfire configure to generate firebase_options.dart',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Dependencies (pubspec.yaml)', [
            'firebase_core: initialize Firebase in main()',
            'firebase_auth: authentication providers',
            'cloud_firestore: NoSQL database for documents/collections',
            'firebase_storage: file uploads/downloads',
            'shared_preferences / flutter_secure_storage: local storage',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Initialize in main.dart', '''
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Platform setup notes', [
            'Android: add google-services plugin and classpath; minSdkVersion 21+',
            'iOS: enable capabilities (Keychain Sharing for Apple Sign-In).',
            'Web: add firebase config to index.html automatically by FlutterFire.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Android Gradle setup (build.gradle)', '''
// android/build.gradle
buildscript {
  dependencies {
    classpath 'com.google.gms:google-services:4.4.2'
  }
}

// android/app/build.gradle
plugins {
  id 'com.google.gms.google-services'
}
android {
  defaultConfig { minSdkVersion 21 }
}
'''),
          const SizedBox(height: 12),
          _example(text, color, 'FlutterFire CLI (multi-env)', '''
# Install once
dart pub global activate flutterfire_cli

# Configure default env
flutterfire configure --project=my-firebase-project

# Configure dev env
flutterfire configure --project=my-firebase-project-dev --out=lib/firebase_options_dev.dart

// main_dev.dart
await Firebase.initializeApp(options: DefaultFirebaseOptionsDev.currentPlatform);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Environment handling', [
            'Maintain separate Firebase projects for dev/staging/prod.',
            'Use multiple generated options files (e.g., firebase_options_dev.dart).',
            'Switch via flavors or --target main_dev.dart.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Run with flavors/targets', '''
# Example targets per env
flutter run --target lib/main_dev.dart
flutter build apk --target lib/main_prod.dart
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Emulator Suite setup', [
            'Install Firebase CLI: npm i -g firebase-tools and login.',
            'Run firebase init emulators and select Auth, Firestore, Storage.',
            'Start emulators: firebase emulators:start',
            'Point SDKs to emulator hosts before app usage.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Connect to emulators in Dart', '''
void useEmulatorsIfNeeded() {
  const useLocal = bool.fromEnvironment('USE_EMULATORS', defaultValue: true);
  if (useLocal) {
    FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
    FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
    FirebaseStorage.instance.useStorageEmulator('localhost', 9199);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  useEmulatorsIfNeeded();
  runApp(const MyApp());
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Troubleshooting', [
            'Android: clear build cache if plugin versions change: flutter clean; ./gradlew clean.',
            'iOS: run pod repo update and pod install in ios directory.',
            'Check google-services.json / GoogleService-Info.plist are in correct paths.',
            'Ensure firebase_options.dart is imported and used in initializeApp.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.settings_ethernet, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Project Setup & Initialization', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95))))
                ]),
              )),
        ]),
      ),
    );
  }

  Widget _example(TextTheme text, ColorScheme color, String title, String code) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.outline.withOpacity(0.3)),
            ),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


