import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8QueriesDetailsScreen extends StatelessWidget {
  const Ch8QueriesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Queries & Indexes'),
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
          _card(text, color, 'Query patterns', [
            'Simple where filters and orderBy with indexes.',
            'Compound queries require composite indexes.',
            'Pagination with startAfterDocument and limit.',
            'Cursors: startAt, endAt for prefix searches.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Compound query with index', '''
final users = FirebaseFirestore.instance.collection('users');
final q = await users
  .where('country', isEqualTo: 'PK')
  .orderBy('createdAt', descending: true)
  .limit(20)
  .get();
'''),
          const SizedBox(height: 12),
          _example(text, color, 'Pagination with cursor', '''
final first = await users.orderBy('createdAt').limit(10).get();
final lastDoc = first.docs.last;
final next = await users.orderBy('createdAt').startAfterDocument(lastDoc).limit(10).get();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Array & set membership', [
            'array-contains: checks element membership in an array field.',
            'array-contains-any: up to 10 values OR across array membership.',
            'in / not-in: match field against a list of values (max 10).',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Array and IN queries', '''
final posts = FirebaseFirestore.instance.collection('posts');
final tagged = await posts.where('tags', arrayContains: 'flutter').get();
final anyTag = await posts.where('tags', arrayContainsAny: ['firebase', 'dart']).get();
final multi = await posts.where('status', whereIn: ['draft', 'published']).get();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Map fields & nested queries', [
            'Query nested maps using dot notation (address.city).',
            'Index nested fields as needed for compound queries.',
            'Avoid highly dynamic keys in maps (hard to index).',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Dot notation for nested fields', '''
final q = await users.where('address.city', isEqualTo: 'Lahore').get();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Collection group queries', [
            'Query across all subcollections with the same name.',
            'Requires an index; powerful for global search use-cases.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Collection group', '''
final reviews = await FirebaseFirestore.instance
  .collectionGroup('reviews')
  .where('rating', isGreaterThanOrEqualTo: 4)
  .get();
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Performance & cost tips', [
            'Prefer selective indexes; too many indexes increase write costs.',
            'Avoid unbounded queries; always limit.',
            'Design fields that support common sort orders (createdAt).',
            'Use serverTimestamp for consistent ordering.',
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.search, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Queries, Indexes & Pagination', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


