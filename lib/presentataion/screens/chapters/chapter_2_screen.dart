import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Chapter2Screen extends StatefulWidget {
  const Chapter2Screen({super.key});

  @override
  State<Chapter2Screen> createState() => _Chapter2ScreenState();
}

class _Chapter2ScreenState extends State<Chapter2Screen> {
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
        title: const Text('Chapter 2: Dart Fundamentals'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/learning'),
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

            // What is Dart Section
            _buildWhatIsDartCard(color, text),
            const SizedBox(height: 20),

            // Variables and Data Types Section
            _buildVariablesCard(color, text),
            const SizedBox(height: 20),

            // Functions Section
            _buildFunctionsCard(color, text),
            const SizedBox(height: 20),

            // OOP Concepts Section
            _buildOOPCard(color, text),
            const SizedBox(height: 20),

            // Null Safety Section
            _buildNullSafetyCard(color, text),
            const SizedBox(height: 20),

            // DartPad Section
            _buildDartPadCard(color, text),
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
                child: Icon(Icons.code, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Master Dart Programming!',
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
            'Learn the fundamentals of Dart programming language before diving into Flutter development!',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildWhatIsDartCard(ColorScheme color, TextTheme text) {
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
                  child: Icon(Icons.info_outline, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'What is Dart?',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Dart is a client-optimized programming language developed by Google for building fast apps on any platform.',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 16),
            _buildFeatureRow(
              Icons.speed,
              'Fast Performance',
              'Compiled to native code for maximum speed',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.security,
              'Type Safe',
              'Strong typing system prevents runtime errors',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.extension,
              'Flexible',
              'Supports both OOP and functional programming',
              color,
              text,
            ),
            _buildFeatureRow(
              Icons.memory,
              'Memory Efficient',
              'Garbage collection and memory management',
              color,
              text,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/what-is-dart-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildVariablesCard(ColorScheme color, TextTheme text) {
    const String variablesCode = '''// Variable declarations
String name = 'Flutter';
int age = 25;
double height = 5.9;
bool isStudent = true;

// Type inference with var
var city = 'New York';  // String
var count = 42;         // int
var price = 19.99;      // double

// Final and const
final String email = 'user@example.com';
const double pi = 3.14159;

// Lists and Maps
List<String> fruits = ['apple', 'banana', 'orange'];
Map<String, int> scores = {'math': 95, 'science': 87};''';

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
                  child: Icon(Icons.storage, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Variables & Data Types',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildDataTypeCard(
              'String',
              'Text data: "Hello World"',
              Icons.text_fields,
              color,
              text,
            ),
            _buildDataTypeCard(
              'int',
              'Whole numbers: 42, -10, 0',
              Icons.numbers,
              color,
              text,
            ),
            _buildDataTypeCard(
              'double',
              'Decimal numbers: 3.14, -2.5',
              Icons.calculate,
              color,
              text,
            ),
            _buildDataTypeCard(
              'bool',
              'True or false values',
              Icons.toggle_on,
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
                        'Variable Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(variablesCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    variablesCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/variables-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildFunctionsCard(ColorScheme color, TextTheme text) {
    const String functionsCode = '''// Basic function
String greet(String name) {
  return 'Hello, \$name!';
}

// Arrow function
int add(int a, int b) => a + b;

// Optional parameters
String createUser(String name, [int? age, String? city]) {
  return 'Name: \$name, Age: \$age, City: \$city';
}

// Named parameters
void printInfo({required String name, int age = 0}) {
  print('Name: \$name, Age: \$age');
}

// Function as parameter
void processNumbers(List<int> numbers, int Function(int) operation) {
  for (int num in numbers) {
    print(operation(num));
  }
}''';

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
                  child: Icon(Icons.functions, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Functions',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildFunctionType(
              'Basic Functions',
              'Traditional function with return type',
              Icons.play_arrow,
              color,
              text,
            ),
            _buildFunctionType(
              'Arrow Functions',
              'Concise syntax for simple functions',
              Icons.arrow_forward,
              color,
              text,
            ),
            _buildFunctionType(
              'Optional Parameters',
              'Parameters that can be omitted',
              Icons.help_outline,
              color,
              text,
            ),
            _buildFunctionType(
              'Named Parameters',
              'Parameters with specific names',
              Icons.label,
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
                        'Function Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(functionsCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    functionsCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/functions-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildOOPCard(ColorScheme color, TextTheme text) {
    const String oopCode = '''// Class definition
class Person {
  String name;
  int age;
  
  // Constructor
  Person(this.name, this.age);
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0;
  
  // Method
  void introduce() {
    print('Hi, I\'m \$name and I\'m \$age years old');
  }
  
  // Getter
  String get info => '\$name (\$age)';
  
  // Setter
  set updateAge(int newAge) {
    if (newAge > 0) age = newAge;
  }
}

// Inheritance
class Student extends Person {
  String school;
  
  Student(String name, int age, this.school) : super(name, age);
  
  @override
  void introduce() {
    super.introduce();
    print('I study at \$school');
  }
}''';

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
                  child: Icon(Icons.account_tree, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Object-Oriented Programming',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildOOPConcept(
              'Classes & Objects',
              'Blueprint for creating objects',
              Icons.category,
              color,
              text,
            ),
            _buildOOPConcept(
              'Inheritance',
              'Creating new classes from existing ones',
              Icons.call_split,
              color,
              text,
            ),
            _buildOOPConcept(
              'Encapsulation',
              'Hiding internal implementation details',
              Icons.lock,
              color,
              text,
            ),
            _buildOOPConcept(
              'Polymorphism',
              'Same interface, different implementations',
              Icons.transform,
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
                        'OOP Example',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(oopCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    oopCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/oop-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildNullSafetyCard(ColorScheme color, TextTheme text) {
    const String nullSafetyCode = '''// Null safety examples
String? nullableString;  // Can be null
String nonNullableString = 'Hello';  // Cannot be null

// Null check
if (nullableString != null) {
  print(nullableString.length);  // Safe to use
}

// Null-aware operators
String result = nullableString ?? 'Default Value';
String upper = nullableString?.toUpperCase() ?? '';

// Late initialization
late String lateString;
lateString = 'Initialized later';

// Null assertion (use carefully!)
String forced = nullableString!;  // Throws if null

// Null-aware cascade
nullableString?..toUpperCase()..trim();

// Null-aware index
List<String>? list;
String? first = list?[0];''';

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
                  child: Icon(Icons.security, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Null Safety',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildNullSafetyFeature(
              'Nullable Types',
              'Types that can hold null values',
              Icons.help_outline,
              color,
              text,
            ),
            _buildNullSafetyFeature(
              'Null-Aware Operators',
              'Safe operations on potentially null values',
              Icons.safety_check,
              color,
              text,
            ),
            _buildNullSafetyFeature(
              'Late Variables',
              'Variables initialized after declaration',
              Icons.schedule,
              color,
              text,
            ),
            _buildNullSafetyFeature(
              'Null Assertion',
              'Force unwrap with ! operator',
              Icons.warning,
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
                        'Null Safety Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(nullSafetyCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    nullSafetyCode,
                    style: text.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: color.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/null-safety-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1000.ms, duration: 600.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildDartPadCard(ColorScheme color, TextTheme text) {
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
                  child: Icon(Icons.web, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'DartPad - Online Dart Editor',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildDartPadFeature(
              'Online IDE',
              'Write and run Dart code in your browser',
              Icons.code,
              color,
              text,
            ),
            _buildDartPadFeature(
              'Instant Results',
              'See output immediately without setup',
              Icons.flash_on,
              color,
              text,
            ),
            _buildDartPadFeature(
              'Flutter Support',
              'Test Flutter widgets and UI code',
              Icons.phone_android,
              color,
              text,
            ),
            _buildDartPadFeature(
              'Share Code',
              'Share your code snippets with others',
              Icons.share,
              color,
              text,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.primaryContainer.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.link, color: color.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Visit dartpad.dev to start coding!',
                      style: text.bodyMedium?.copyWith(color: color.primary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/chapter/2/dartpad-details'),
                icon: const Icon(Icons.visibility),
                label: const Text('Show Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.primary,
                  foregroundColor: color.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildFeatureRow(IconData icon, String title, String subtitle, ColorScheme color, TextTheme text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
                  subtitle,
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

  Widget _buildDataTypeCard(String type, String description, IconData icon, ColorScheme color, TextTheme text) {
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFunctionType(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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

  Widget _buildOOPConcept(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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

  Widget _buildNullSafetyFeature(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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

  Widget _buildDartPadFeature(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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
