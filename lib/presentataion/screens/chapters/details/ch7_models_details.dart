import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7ModelsDetailsScreen extends StatelessWidget {
  const Ch7ModelsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Model Classes & fromJson/toJson'),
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
          _card(text, color, 'Immutable models', [
            'Use final fields; create with constructors.',
            'Provide copyWith for ergonomic updates.',
            'Override == and hashCode or use packages like equatable.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'User model', '''
class User {
  final int id;
  final String email;
  const User({required this.id, required this.email});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as int,
    email: json['email'] as String,
  );

  Map<String, dynamic> toJson() => {'id': id, 'email': email};
}
'''),
          const SizedBox(height: 12),
          _example(text, color, 'copyWith and equality', '''
class User {
  final int id;
  final String email;
  const User({required this.id, required this.email});
  User copyWith({int? id, String? email}) => User(id: id ?? this.id, email: email ?? this.email);
  @override
  bool operator ==(Object other) => other is User && other.id == id && other.email == email;
  @override
  int get hashCode => Object.hash(id, email);
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Alternative: freezed', [
            'Generates immutable classes, unions, copyWith, equality.',
            'Pairs well with json_serializable for fromJson/toJson.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.class_outlined, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Robust data models', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
            decoration: BoxDecoration(color: color.surfaceContainerHighest, borderRadius: BorderRadius.circular(8), border: Border.all(color: color.outline.withOpacity(0.3))),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


