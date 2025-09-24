import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8FirestoreCrudDetailsScreen extends StatelessWidget {
  const Ch8FirestoreCrudDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Firestore CRUD'),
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
          _card(text, color, 'Collections & Documents', [
            'Hierarchical: /users/{userId}/tasks/{taskId}.',
            'Use typed converters for safety.',
            'Avoid deeply nested subcollections when unnecessary.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Create/Read/Update/Delete', '''
final users = FirebaseFirestore.instance.collection('users');
// Create
final doc = await users.add({'name': 'Alice', 'age': 30});
// Read
final snap = await users.doc(doc.id).get();
// Update
await users.doc(doc.id).update({'age': 31});
// Delete
await users.doc(doc.id).delete();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Typed models with converters', [
            'Map Firestore data to Dart classes using withConverter.',
            'Avoid dynamic maps across the app.',
            'Keeps serialization centralized and type-safe.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'withConverter<T>()', '''
class UserProfile {
  UserProfile({required this.id, required this.name, required this.age});
  final String id;
  final String name;
  final int age;
  factory UserProfile.fromJson(String id, Map<String, dynamic> json) =>
      UserProfile(id: id, name: json['name'] as String, age: json['age'] as int);
  Map<String, dynamic> toJson() => {'name': name, 'age': age};
}

final users = FirebaseFirestore.instance
  .collection('users')
  .withConverter<UserProfile>(
    fromFirestore: (snap, _) => UserProfile.fromJson(snap.id, snap.data()!),
    toFirestore: (user, _) => user.toJson(),
  );

final created = await users.add(UserProfile(id: '', name: 'Alice', age: 30));
final loaded = await users.doc(created.id).get();
final user = loaded.data(); // UserProfile?
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Merges, arrays, and special fields', [
            'Use set(data, SetOptions(merge: true)) for partial upserts.',
            'Array operations: FieldValue.arrayUnion / arrayRemove.',
            'Server timestamps: FieldValue.serverTimestamp for createdAt/updatedAt.',
            'Numeric increments: FieldValue.increment(1).',
            'GeoPoint, Timestamp types are supported.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Merge & array operations', '''
final ref = FirebaseFirestore.instance.collection('posts').doc('p1');
await ref.set({
  'title': 'Hello',
  'tags': ['flutter'],
  'createdAt': FieldValue.serverTimestamp(),
}, SetOptions(merge: true));

await ref.update({
  'tags': FieldValue.arrayUnion(['firebase']),
  'likes': FieldValue.increment(1),
  'updatedAt': FieldValue.serverTimestamp(),
});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Batch writes & transactions', [
            'Batch: multiple writes committed atomically without read locks.',
            'Transaction: read-then-write with automatic retries on contention.',
            'Use transaction for counters and conditional updates.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Batched writes', '''
final batch = FirebaseFirestore.instance.batch();
final usersCol = FirebaseFirestore.instance.collection('users');
final ref1 = usersCol.doc();
final ref2 = usersCol.doc();
batch.set(ref1, {'name': 'Bob'});
batch.update(ref2, {'active': true});
await batch.commit();
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Transactions', '''
await FirebaseFirestore.instance.runTransaction((txn) async {
  final docRef = FirebaseFirestore.instance.collection('counters').doc('main');
  final docSnap = await txn.get(docRef);
  final count = (docSnap.data()?['value'] ?? 0) as int;
  txn.update(docRef, {'value': count + 1});
});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Offline & sync notes', [
            'Mobile SDK caches data and supports offline by default.',
            'Use snapshots() for realtime updates with local latency compensation.',
            'Conflicts resolved last-write-wins; design ids to avoid hot spots.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Error handling patterns', [
            'Catch FirebaseException and branch on code (permission-denied, not-found).',
            'Use timeouts/retries for transient failures (unavailable).',
            'Centralize error mapping in repository layer.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Catching FirebaseException', '''
try {
  await FirebaseFirestore.instance.collection('secure').doc('x').get();
} on FirebaseException catch (e) {
  if (e.code == 'permission-denied') {
    // show message or redirect to login
  }
}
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.storage, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('CRUD Operations', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


