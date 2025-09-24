import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class VariablesDetailsScreen extends StatefulWidget {
  const VariablesDetailsScreen({super.key});

  @override
  State<VariablesDetailsScreen> createState() => _VariablesDetailsScreenState();
}

class _VariablesDetailsScreenState extends State<VariablesDetailsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code copied to clipboard!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Variables & Data Types'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            _buildHeaderCard(color, text),
            const SizedBox(height: 20),

            // Basic Data Types Section
            _buildBasicTypesCard(color, text),
            const SizedBox(height: 20),

            // Variable Declaration Section
            _buildDeclarationCard(color, text),
            const SizedBox(height: 20),

            // Type Inference Section
            _buildTypeInferenceCard(color, text),
            const SizedBox(height: 20),

            // Final and Const Section
            _buildFinalConstCard(color, text),
            const SizedBox(height: 20),

            // Collections Section
            _buildCollectionsCard(color, text),
            const SizedBox(height: 20),

            // Best Practices Section
            _buildBestPracticesCard(color, text),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(ColorScheme color, TextTheme text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.primary.withOpacity(0.92),
            color.primaryContainer.withOpacity(0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.onPrimary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.storage, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Variables & Data Types',
                  style: text.titleLarge?.copyWith(
                    color: color.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Learn how to declare variables and work with different data types in Dart.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildBasicTypesCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.secondaryContainer.withOpacity(0.8),
              color.tertiary.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.category, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Basic Data Types',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTypeCard(
              'String',
              'Text data',
              '"Hello World", \'Dart\', """Multi-line"""',
              Icons.text_fields,
              color,
              text,
            ),
            _buildTypeCard(
              'int',
              'Whole numbers',
              '42, -10, 0, 1000000',
              Icons.numbers,
              color,
              text,
            ),
            _buildTypeCard(
              'double',
              'Decimal numbers',
              '3.14, -2.5, 1.0, 0.001',
              Icons.calculate,
              color,
              text,
            ),
            _buildTypeCard(
              'bool',
              'Boolean values',
              'true, false',
              Icons.toggle_on,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildDeclarationCard(ColorScheme color, TextTheme text) {
    const String declarationCode = '''// Explicit type declaration
String name = 'Flutter';
int age = 25;
double height = 5.9;
bool isStudent = true;

// Multiple variables of same type
String firstName = 'John', lastName = 'Doe';

// Uninitialized variables (must be nullable)
String? email;  // Can be null
int? score;     // Can be null

// Initialize later
email = 'john@example.com';
score = 95;

// Using var (type inference)
var city = 'New York';  // Inferred as String
var count = 42;         // Inferred as int
var price = 19.99;      // Inferred as double''';

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.primaryContainer.withOpacity(0.8),
              color.secondary.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.edit, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Variable Declaration',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Dart provides several ways to declare variables:',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Declaration Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(declarationCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    declarationCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildTypeInferenceCard(ColorScheme color, TextTheme text) {
    const String inferenceCode = '''// Type inference with var
var name = 'Alice';        // String
var age = 30;              // int
var height = 5.6;          // double
var isActive = true;       // bool

// Once inferred, type cannot change
var count = 10;
// count = 'ten';  // Error! Cannot assign String to int

// Explicit type overrides inference
String message = 'Hello';  // Explicit String
var message2 = 'World';    // Inferred String

// Useful for complex types
var numbers = <int>[1, 2, 3];           // List<int>
var scores = <String, int>{};           // Map<String, int>
var functions = <String>[];             // List<String>

// Type inference in function returns
String getName() => 'John';  // Return type inferred
var getName2() => 'Jane';    // Return type inferred as String''';

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.75),
              color.secondaryContainer.withOpacity(0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.auto_awesome, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Type Inference',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Dart can automatically infer the type of a variable based on its initial value:',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Type Inference Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(inferenceCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    inferenceCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildFinalConstCard(ColorScheme color, TextTheme text) {
    const String finalConstCode = '''// final - runtime constant
final String name = 'John';
final int age = calculateAge();  // Can use function calls

// const - compile-time constant
const String appName = 'MyApp';
const double pi = 3.14159;
const List<String> colors = ['red', 'green', 'blue'];

// const objects
const Point origin = Point(0, 0);

// final vs const
final DateTime now = DateTime.now();  // OK - evaluated at runtime
// const DateTime now = DateTime.now();  // Error - not compile-time constant

// const constructors
class Point {
  final double x, y;
  const Point(this.x, this.y);
}

// Using const constructor
const Point p1 = Point(0, 0);
const Point p2 = Point(0, 0);
print(identical(p1, p2));  // true - same object

// final with const constructor
final Point p3 = const Point(1, 1);
final Point p4 = const Point(1, 1);
print(identical(p3, p4));  // true - same object''';

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.primary.withOpacity(0.25),
              color.primaryContainer.withOpacity(0.65),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.lock, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Final and Const',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildConstantCard(
              'final',
              'Runtime constant',
              'Value determined at runtime, cannot be reassigned',
              Icons.schedule,
              color,
              text,
            ),
            _buildConstantCard(
              'const',
              'Compile-time constant',
              'Value determined at compile time, cannot be reassigned',
              Icons.build,
              color,
              text,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Final vs Const Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(finalConstCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    finalConstCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildCollectionsCard(ColorScheme color, TextTheme text) {
    const String collectionsCode = '''// Lists (Arrays)
List<String> fruits = ['apple', 'banana', 'orange'];
List<int> numbers = [1, 2, 3, 4, 5];

// List operations
fruits.add('grape');
fruits.remove('banana');
print(fruits.length);  // 3
print(fruits[0]);      // apple

// Maps (Key-Value pairs)
Map<String, int> scores = {
  'math': 95,
  'science': 87,
  'english': 92,
};

// Map operations
scores['history'] = 88;
scores.remove('science');
print(scores['math']);  // 95

// Sets (Unique elements)
Set<String> uniqueNames = {'Alice', 'Bob', 'Alice'};
print(uniqueNames.length);  // 2 (Alice appears only once)

// Collection literals
var list = <int>[1, 2, 3];
var map = <String, String>{'key': 'value'};
var set = <String>{'a', 'b', 'c'};

// Spread operator
var allFruits = [...fruits, 'kiwi', 'mango'];
var combined = {...uniqueNames, 'Charlie'};''';

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.secondary.withOpacity(0.10),
              color.secondaryContainer.withOpacity(0.35),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.list, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Collections',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildCollectionCard(
              'List',
              'Ordered collection of items',
              '[1, 2, 3], ["a", "b", "c"]',
              Icons.format_list_numbered,
              color,
              text,
            ),
            _buildCollectionCard(
              'Map',
              'Key-value pairs',
              '{"name": "John", "age": 25}',
              Icons.map,
              color,
              text,
            ),
            _buildCollectionCard(
              'Set',
              'Unique elements',
              '{1, 2, 3}, {"a", "b", "c"}',
              Icons.category,
              color,
              text,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.outline.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Collection Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(collectionsCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    collectionsCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1000.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildBestPracticesCard(ColorScheme color, TextTheme text) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.tertiaryContainer.withOpacity(0.75),
              color.secondaryContainer.withOpacity(0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.tips_and_updates, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Best Practices',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildPracticeCard(
              'Use explicit types for public APIs',
              'Makes code more readable and maintainable',
              Icons.visibility,
              color,
              text,
            ),
            _buildPracticeCard(
              'Prefer final over var when possible',
              'Prevents accidental reassignment',
              Icons.lock,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use const for compile-time constants',
              'Better performance and memory usage',
              Icons.speed,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use meaningful variable names',
              'Makes code self-documenting',
              Icons.label,
              color,
              text,
            ),
            _buildPracticeCard(
              'Initialize variables when declaring',
              'Prevents null reference errors',
              Icons.check_circle,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildTypeCard(String type, String description, String examples, IconData icon, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: color.onSurface,
                  ),
                ),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  examples,
                  style: text.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: color.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConstantCard(String keyword, String type, String description, IconData icon, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      keyword,
                      style: text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      type,
                      style: text.bodySmall?.copyWith(
                        color: color.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionCard(String type, String description, String examples, IconData icon, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: color.onSurface,
                  ),
                ),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  examples,
                  style: text.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: color.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeCard(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: color.onSurface,
                  ),
                ),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
