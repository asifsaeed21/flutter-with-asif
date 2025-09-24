import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8StorageDetailsScreen extends StatelessWidget {
  const Ch8StorageDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Storage & Media'),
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
          _card(text, color, 'Basics', [
            'Reference by path, upload bytes or files.',
            'Get download URLs and cache with HTTP headers.',
            'Use rules to restrict access based on auth.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Upload and get URL', '''
final ref = FirebaseStorage.instance.ref('avatars/}.jpg');
await ref.putFile(file);
final url = await ref.getDownloadURL();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Upload types & progress', [
            'putData (bytes) for memory buffers; putFile for files/paths.',
            'Listen to TaskSnapshot events for progress and pause/resume.',
            'Handle network errors and cancellations gracefully.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Progress listener', '''
final task = FirebaseStorage.instance.ref('videos/intro.mp4').putFile(file);
task.snapshotEvents.listen((TaskSnapshot s) {
  final pct = 100 * (s.bytesTransferred / (s.totalBytes == 0 ? 1 : s.totalBytes));
  // update progress UI with pct
});
final result = await task.whenComplete(() {});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Metadata & caching', [
            'Set Content-Type and Cache-Control for efficient delivery.',
            'Store custom metadata for indexing in Firestore.',
            'Regenerate thumbnails on upload via Cloud Functions.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Set metadata', '''
final ref = FirebaseStorage.instance.ref('images/p1.jpg');
await ref.putFile(
  file,
  SettableMetadata(
    contentType: 'image/jpeg',
    cacheControl: 'public, max-age=3600',
    customMetadata: {'width': '1080', 'height': '720'},
  ),
);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Security rules', [
            'Allow only owners to write to their own paths.',
            'Validate content-type/size where possible.',
            'Use signed URLs for temporary public access.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Storage rules snippet', '''
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /avatars/{userId}/{fileName} {
      allow read: if true; // or restrict
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Emulator & testing', [
            'Use Storage emulator on localhost:9199.',
            'Seed test files via Admin SDK in CI.',
            'Verify rules with emulator tests.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.cloud_upload, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Cloud Storage', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


