import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8RulesDetailsScreen extends StatelessWidget {
  const Ch8RulesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security Rules & Modeling'),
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
          _card(text, color, 'Data modeling', [
            'Denormalize for reads; prefer flatter structures.',
            'Use server timestamps for ordering and conflict resolution.',
            'Consider document size limits and hot-spotting.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Basic Firestore rules', '''
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Validation & schema checks', [
            'Validate data types, sizes, and required fields in rules.',
            'Use request.time for createdAt/updatedAt invariants.',
            'Use resource.data for existing document during updates.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Schema validation example', '''
match /posts/{postId} {
  allow create: if request.auth != null &&
    request.resource.data.keys().hasOnly(['title','content','ownerId','createdAt','updatedAt']) &&
    request.resource.data.title is string && request.resource.data.title.size() <= 120 &&
    request.resource.data.content is string &&
    request.resource.data.ownerId == request.auth.uid &&
    request.resource.data.createdAt == request.time &&
    request.resource.data.updatedAt == request.time;

  allow update: if request.auth != null &&
    resource.data.ownerId == request.auth.uid &&
    request.resource.data.diff(resource.data).changedKeys().hasOnly(['title','content','updatedAt']) &&
    request.resource.data.updatedAt == request.time;

  allow delete: if resource.data.ownerId == request.auth.uid;
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Custom claims & roles', [
            'Set claims via Admin SDK (e.g., role=admin).',
            'Check request.auth.token.role in rules for RBAC.',
            'Avoid trusting client-set fields for roles.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Role-based rules', '''
function isAdmin() {
  return request.auth != null && request.auth.token.role == 'admin';
}
match /adminData/{doc} {
  allow read, write: if isAdmin();
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Indexes vs Rules', [
            'Rules do not filter data; they only allow/deny queries.',
            'Indexes enable queries; missing index errors include setup links.',
            'Always test queries with least privilege principle.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Testing with Emulator', [
            'Use firebase emulators:start with Firestore and Auth.',
            'Write unit tests: assert allow/deny combinations.',
            'Automate in CI to avoid regressions.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.rule, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Rules & Data Modeling', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


