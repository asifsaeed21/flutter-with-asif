import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FunctionsDetailsScreen extends StatefulWidget {
  const FunctionsDetailsScreen({super.key});

  @override
  State<FunctionsDetailsScreen> createState() => _FunctionsDetailsScreenState();
}

class _FunctionsDetailsScreenState extends State<FunctionsDetailsScreen> {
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
        title: const Text('Functions'),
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

            // Basic Functions Section
            _buildBasicFunctionsCard(color, text),
            const SizedBox(height: 20),

            // Arrow Functions Section
            _buildArrowFunctionsCard(color, text),
            const SizedBox(height: 20),

            // Parameters Section
            _buildParametersCard(color, text),
            const SizedBox(height: 20),

            // Return Types Section
            _buildReturnTypesCard(color, text),
            const SizedBox(height: 20),

            // Higher-Order Functions Section
            _buildHigherOrderCard(color, text),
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
                child: Icon(Icons.functions, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Functions in Dart',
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
            'Learn how to create and use functions to organize your code and make it reusable.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildBasicFunctionsCard(ColorScheme color, TextTheme text) {
    const String basicFunctionsCode = '''// Basic function with return type
String greet(String name) {
  return 'Hello, \$name!';
}

// Function without return value
void printMessage(String message) {
  print(message);
}

// Function with multiple parameters
int add(int a, int b) {
  return a + b;
}

// Function with default return type (dynamic)
multiply(a, b) {
  return a * b;
}

// Using functions
void main() {
  String greeting = greet('Alice');
  printMessage(greeting);
  
  int sum = add(5, 3);
  print('Sum: \$sum');
  
  var product = multiply(4, 6);
  print('Product: \$product');
}''';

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
                  child: Icon(Icons.play_arrow, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Basic Functions',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Functions are blocks of code that perform specific tasks. They can take parameters and return values.',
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
                        'Basic Function Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(basicFunctionsCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    basicFunctionsCode,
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
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildArrowFunctionsCard(ColorScheme color, TextTheme text) {
    const String arrowFunctionsCode = '''// Arrow function syntax
String greet(String name) => 'Hello, \$name!';

// Multiple arrow functions
int add(int a, int b) => a + b;
double divide(double a, double b) => a / b;
bool isEven(int number) => number % 2 == 0;

// Arrow function with complex expression
String formatName(String firstName, String lastName) => 
    '\${firstName.toUpperCase()} \${lastName.toUpperCase()}';

// Arrow function returning a list
List<int> getEvenNumbers(List<int> numbers) => 
    numbers.where((n) => n % 2 == 0).toList();

// Using arrow functions
void main() {
  print(greet('Bob'));           // Hello, Bob!
  print(add(10, 20));           // 30
  print(isEven(7));             // false
  print(formatName('john', 'doe')); // JOHN DOE
  
  var numbers = [1, 2, 3, 4, 5, 6];
  var evens = getEvenNumbers(numbers);
  print(evens);                 // [2, 4, 6]
}''';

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
                  child: Icon(Icons.arrow_forward, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Arrow Functions',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Arrow functions provide a concise syntax for functions that contain a single expression.',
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
                        'Arrow Function Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(arrowFunctionsCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    arrowFunctionsCode,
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

  Widget _buildParametersCard(ColorScheme color, TextTheme text) {
    const String parametersCode = '''// Required parameters
String greet(String name, int age) {
  return 'Hello \$name, you are \$age years old';
}

// Optional positional parameters
String createUser(String name, [int? age, String? city]) {
  var result = 'Name: \$name';
  if (age != null) result += ', Age: \$age';
  if (city != null) result += ', City: \$city';
  return result;
}

// Named parameters
void printInfo({required String name, int age = 0, String? city}) {
  print('Name: \$name, Age: \$age, City: \$city');
}

// Mixed parameters
void complexFunction(String required, [int? optional], {String? named}) {
  print('Required: \$required');
  if (optional != null) print('Optional: \$optional');
  if (named != null) print('Named: \$named');
}

// Using different parameter types
void main() {
  // Required parameters
  print(greet('Alice', 25));
  
  // Optional positional
  print(createUser('Bob'));                    // Name: Bob
  print(createUser('Bob', 30));               // Name: Bob, Age: 30
  print(createUser('Bob', 30, 'New York'));   // Name: Bob, Age: 30, City: New York
  
  // Named parameters
  printInfo(name: 'Charlie');                 // Name: Charlie, Age: 0, City: null
  printInfo(name: 'Charlie', age: 35);        // Name: Charlie, Age: 35, City: null
  printInfo(name: 'Charlie', city: 'London'); // Name: Charlie, Age: 0, City: London
  
  // Mixed parameters
  complexFunction('test', 42, named: 'value');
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
                  child: Icon(Icons.settings, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Function Parameters',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildParameterType(
              'Required Parameters',
              'Must be provided when calling the function',
              Icons.check_circle,
              color,
              text,
            ),
            _buildParameterType(
              'Optional Positional',
              'Can be omitted, wrapped in square brackets',
              Icons.help_outline,
              color,
              text,
            ),
            _buildParameterType(
              'Named Parameters',
              'Specified by name, wrapped in curly braces',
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
                        'Parameter Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(parametersCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    parametersCode,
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

  Widget _buildReturnTypesCard(ColorScheme color, TextTheme text) {
    const String returnTypesCode = '''// Explicit return type
String getName() {
  return 'John Doe';
}

// No return value
void printHello() {
  print('Hello!');
}

// Multiple return types with union
String? findUser(String id) {
  if (id == '1') return 'Alice';
  if (id == '2') return 'Bob';
  return null;  // Not found
}

// Returning collections
List<String> getFruits() {
  return ['apple', 'banana', 'orange'];
}

// Returning maps
Map<String, int> getScores() {
  return {'math': 95, 'science': 87};
}

// Returning functions
Function getCalculator() {
  return (int a, int b) => a + b;
}

// Using return types
void main() {
  String name = getName();
  print(name);  // John Doe
  
  printHello();  // Hello!
  
  String? user = findUser('1');
  if (user != null) {
    print('Found user: \$user');
  }
  
  List<String> fruits = getFruits();
  print(fruits);  // [apple, banana, orange]
  
  Map<String, int> scores = getScores();
  print(scores['math']);  // 95
  
  Function calc = getCalculator();
  int result = calc(5, 3);
  print(result);  // 8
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
                  child: Icon(Icons.subdirectory_arrow_left, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Return Types',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildReturnType(
              'Explicit Return Type',
              'Specify what the function returns',
              Icons.type_specimen,
              color,
              text,
            ),
            _buildReturnType(
              'void',
              'Function doesn\'t return a value',
              Icons.block,
              color,
              text,
            ),
            _buildReturnType(
              'Nullable Types',
              'Can return null or a value',
              Icons.help_outline,
              color,
              text,
            ),
            _buildReturnType(
              'Collections',
              'Return lists, maps, sets, etc.',
              Icons.list,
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
                        'Return Type Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(returnTypesCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    returnTypesCode,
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

  Widget _buildHigherOrderCard(ColorScheme color, TextTheme text) {
    const String higherOrderCode = '''// Function as parameter
void processNumbers(List<int> numbers, int Function(int) operation) {
  for (int num in numbers) {
    int result = operation(num);
    print('Input: \$num, Output: \$result');
  }
}

// Function as return value
Function createMultiplier(int factor) {
  return (int number) => number * factor;
}

// Higher-order function with forEach
void printList(List<String> items) {
  items.forEach((item) => print('Item: \$item'));
}

// Using map function
List<String> toUpperCase(List<String> words) {
  return words.map((word) => word.toUpperCase()).toList();
}

// Using where function
List<int> getEvenNumbers(List<int> numbers) {
  return numbers.where((n) => n % 2 == 0).toList();
}

// Using reduce function
int sum(List<int> numbers) {
  return numbers.reduce((a, b) => a + b);
}

// Using functions
void main() {
  var numbers = [1, 2, 3, 4, 5];
  
  // Function as parameter
  processNumbers(numbers, (x) => x * 2);  // Double each number
  processNumbers(numbers, (x) => x + 1);  // Increment each number
  
  // Function as return value
  var doubleIt = createMultiplier(2);
  var tripleIt = createMultiplier(3);
  
  print(doubleIt(5));  // 10
  print(tripleIt(5));  // 15
  
  // Higher-order functions
  var words = ['hello', 'world', 'dart'];
  printList(words);
  
  var upperWords = toUpperCase(words);
  print(upperWords);  // [HELLO, WORLD, DART]
  
  var evens = getEvenNumbers(numbers);
  print(evens);  // [2, 4]
  
  var total = sum(numbers);
  print(total);  // 15
}''';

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
                  child: Icon(Icons.functions, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Higher-Order Functions',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Higher-order functions are functions that take other functions as parameters or return functions.',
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
                        'Higher-Order Function Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(higherOrderCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    higherOrderCode,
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
              'Use descriptive function names',
              'Function names should clearly describe what they do',
              Icons.label,
              color,
              text,
            ),
            _buildPracticeCard(
              'Keep functions small and focused',
              'Each function should have a single responsibility',
              Icons.center_focus_strong,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use arrow functions for simple expressions',
              'Arrow functions are more concise for single expressions',
              Icons.arrow_forward,
              color,
              text,
            ),
            _buildPracticeCard(
              'Specify return types explicitly',
              'Makes code more readable and catches errors early',
              Icons.type_specimen,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use named parameters for clarity',
              'Named parameters make function calls more readable',
              Icons.settings,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildParameterType(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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

  Widget _buildReturnType(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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
