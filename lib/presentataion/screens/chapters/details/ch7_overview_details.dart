import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch7OverviewDetailsScreen extends StatelessWidget {
  const Ch7OverviewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('APIs Overview & REST Basics'),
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
          _card(text, color, 'What is an API?', [
            'Application Programming Interface: a contract between client and server.',
            'Defines endpoints (paths), methods (GET/POST/PUT/PATCH/DELETE) and payloads.',
            'REST is resource-oriented and stateless; alternatives include GraphQL and gRPC.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'REST constraints (high level)', [
            'Client-Server: separate concerns to improve portability and scalability.',
            'Stateless: each request contains all information to process it.',
            'Cacheable: responses must define cacheability to improve performance.',
            'Uniform Interface: standardized resource identification and manipulation.',
            'Layered System: clients cannot tell if they are connected to end server.',
            'Code-on-Demand (optional): servers can extend client functionality.'
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'HTTP methods & semantics', [
            'GET: retrieve representation. Safe and idempotent.',
            'POST: create or trigger processing. Not idempotent by default.',
            'PUT/PATCH: update whole/partial resource. Usually idempotent.',
            'DELETE: remove resource. Idempotent on success.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Status codes', [
            '2xx success: 200 OK, 201 Created, 204 No Content.',
            '4xx client errors: 400 Bad Request, 401 Unauthorized, 404 Not Found.',
            '5xx server errors: 500 Internal Server Error, 503 Service Unavailable.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Headers & payloads', [
            'Common headers: Authorization, Content-Type, Accept, Cache-Control.',
            'JSON is the most common payload format in Flutter apps.',
            'Use UTF-8, snake_case or camelCase agreed upon with backend.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Resource design tips', [
            'Use nouns for resources: /users, /orders, /orders/{id}/items.',
            'Use query parameters for filtering, sorting, pagination.',
            'Avoid verbs in paths; actions belong to POST endpoints or subresources.',
            'Support partial responses/expansions when needed for performance.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Typical REST resource paths', '''
GET    /api/users            // list
GET    /api/users/{id}       // details
POST   /api/users            // create
PUT    /api/users/{id}       // replace
PATCH  /api/users/{id}       // partial update
DELETE /api/users/{id}       // delete
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Best practices', [
            'Use nouns for resources and predictable pluralization.',
            'Include API versioning in path or header (e.g., /v1).',
            'Return useful error bodies with machine-readable codes.',
            'Document with OpenAPI/Swagger and keep Postman in sync.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Problem details for HTTP APIs (RFC 7807 example)', '''
HTTP/1.1 400 Bad Request
Content-Type: application/problem+json

{
  "type": "https://example.com/probs/invalid-params",
  "title": "Your request parameters didn't validate.",
  "status": 400,
  "errors": [{"field": "email", "message": "must be a valid email"}]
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
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.public, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Understand RESTful APIs', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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


