import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8RealtimeDetailsScreen extends StatelessWidget {
  const Ch8RealtimeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Realtime Streams & Offline'),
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
          _card(text, color, 'Realtime listeners', [
            'Stream API: snapshots() to listen for live changes.',
            'Metadata: doc.metadata.isFromCache for offline detection.',
            'Latency compensation: local changes reflected instantly.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Listen to a collection', '''
FirebaseFirestore.instance.collection('messages')
  .orderBy('createdAt', descending: true)
  .limit(50)
  .snapshots()
  .listen((query) {
    // update UI
  });
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Document change events', [
            'Use QuerySnapshot.docChanges to animate inserts/updates/deletes.',
            'Distinguish added, modified, removed for list diffs.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'docChanges handling', '''
FirebaseFirestore.instance.collection('messages').snapshots().listen((s) {
  for (final change in s.docChanges) {
    switch (change.type) {
      case DocumentChangeType.added:
        // insert item at change.newIndex
        break;
      case DocumentChangeType.modified:
        // update item at change.newIndex
        break;
      case DocumentChangeType.removed:
        // remove item at change.oldIndex
        break;
    }
  }
});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Offline persistence', [
            'Enabled by default on mobile; enable explicitly on web.',
            'Use cacheSizeBytes and settings to tune memory footprint.',
            'Handle conflicts and merges with server timestamps.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Settings example', '''
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true, // web
  cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Presence & connectivity', [
            'Use RTDB /.info/connected for presence or Firestore with Cloud Functions.',
            'Mark user online on sign-in; set lastSeen on disconnect.',
            'Avoid hot documents; shard presence for large rooms.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Presence with Realtime Database', '''
final rtdb = FirebaseDatabase.instance;
final statusRef = rtdb.ref('status/');
rtdb.ref('.info/connected').onValue.listen((event) {
  final connected = event.snapshot.value == true;
  if (connected) {
    statusRef.onDisconnect().set({'state': 'offline', 'lastSeen': ServerValue.timestamp});
    statusRef.set({'state': 'online', 'lastSeen': ServerValue.timestamp});
  }
});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Write strategies', [
            'Use transactions for counters; batches for multi-doc atomic writes.',
            'Debounce frequent writes; coalesce changes client-side.',
            'Use backoff/retries for transient failures.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Snapshot metadata', [
            'QuerySnapshot.metadata.isFromCache indicates cache vs server.',
            'hasPendingWrites to show syncing indicators in UI.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Metadata usage', '''
FirebaseFirestore.instance.collection('tasks').snapshots().listen((s) {
  final syncing = s.metadata.hasPendingWrites;
  final offline = s.metadata.isFromCache;
  // Show banners/spinners accordingly
});
'''),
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.sync, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Realtime & Offline', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


