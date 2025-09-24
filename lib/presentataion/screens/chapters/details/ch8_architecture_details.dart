import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8ArchitectureDetailsScreen extends StatelessWidget {
  const Ch8ArchitectureDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Architecture & Repository Pattern'),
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
          _card(text, color, 'Layers', [
            'Presentation: widgets, state management (e.g., Riverpod/BLoC).',
            'Domain: entities, use-cases, validation.',
            'Data: repositories, data sources (Firestore, Auth, Storage).',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Repository interface', '''
abstract class UserRepository {
  Stream<User> watchUser(String id);
  Future<void> updateUser(User user);
}
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Firestore implementation', '''
class FirestoreUserRepository implements UserRepository {
  FirestoreUserRepository(this._db);
  final FirebaseFirestore _db;

  @override
  Stream<User> watchUser(String id) => _db.collection('users').doc(id)
      .withConverter<User>(
        fromFirestore: (snap, _) => User.fromJson({...?snap.data(), 'id': snap.id}),
        toFirestore: (user, _) => user.toJson(),
      ).snapshots().map((d) => d.data()!);

  @override
  Future<void> updateUser(User user) => _db.collection('users').doc(user.id).update(user.toJson());
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'DTOs & mappers', [
            'Isolate serialization logic to DTOs; keep domain clean.',
            'Map Firebase types (Timestamp) to domain (DateTime).',
            'Centralize defaults and nullability handling.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'DTO mapping', '''
class UserDto {
  UserDto({required this.id, required this.name, required this.createdAt});
  final String id; final String name; final DateTime createdAt;
  factory UserDto.fromFirestore(DocumentSnapshot<Map<String,dynamic>> d) {
    final data = d.data()!;
    return UserDto(
      id: d.id,
      name: data['name'] as String,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
  Map<String, dynamic> toFirestore() => {
    'name': name,
    'createdAt': Timestamp.fromDate(createdAt),
  };
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Error mapping', [
            'Translate FirebaseException to domain failures.',
            'Expose meaningful messages and retry hints.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Error mapper', '''
Failure mapFirebaseError(FirebaseException e) {
  switch (e.code) {
    case 'permission-denied':
      return const Failure.unauthorized();
    case 'unavailable':
      return const Failure.retryable();
    default:
      return Failure.unknown(e.message ?? 'Unknown error');
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Dependency injection', [
            'Use Riverpod/Provider/GetIt for wiring repositories/services.',
            'Swap implementations for emulator vs prod.',
            'Keep constructors simple; prefer factories where needed.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'GetIt setup', '''
final getIt = GetIt.instance;

void setupDI(FirebaseFirestore db) {
  getIt.registerLazySingleton<UserRepository>(() => FirestoreUserRepository(db));
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Testing strategies', [
            'Unit test domain/use-cases with mocked repositories.',
            'Widget test with fake repositories or emulator.',
            'Integration test: run against Emulator Suite in CI.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.architecture, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Architecture & Patterns', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


