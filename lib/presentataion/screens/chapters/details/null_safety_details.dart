import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class NullSafetyDetailsScreen extends StatefulWidget {
  const NullSafetyDetailsScreen({super.key});

  @override
  State<NullSafetyDetailsScreen> createState() => _NullSafetyDetailsScreenState();
}

class _NullSafetyDetailsScreenState extends State<NullSafetyDetailsScreen> {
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
        title: const Text('Null Safety'),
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

            // What is Null Safety Section
            _buildWhatIsNullSafetyCard(color, text),
            const SizedBox(height: 20),

            // Nullable Types Section
            _buildNullableTypesCard(color, text),
            const SizedBox(height: 20),

            // Null-Aware Operators Section
            _buildNullAwareOperatorsCard(color, text),
            const SizedBox(height: 20),

            // Late Variables Section
            _buildLateVariablesCard(color, text),
            const SizedBox(height: 20),

            // Null Assertion Section
            _buildNullAssertionCard(color, text),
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
                child: Icon(Icons.security, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Null Safety in Dart',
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
            'Learn how Dart\'s null safety prevents null reference errors and makes your code more robust.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildWhatIsNullSafetyCard(ColorScheme color, TextTheme text) {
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
                    'What is Null Safety?',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Null safety is a feature that prevents null reference errors at compile time. It makes your code more robust by distinguishing between nullable and non-nullable types.',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 16),
            _buildBenefitCard(
              '🛡️',
              'Compile-time Safety',
              'Catches null errors before your app runs',
              color,
              text,
            ),
            _buildBenefitCard(
              '🚀',
              'Better Performance',
              'No runtime null checks needed',
              color,
              text,
            ),
            _buildBenefitCard(
              '🔍',
              'Clearer Code',
              'Explicit about what can be null',
              color,
              text,
            ),
            _buildBenefitCard(
              '🐛',
              'Fewer Bugs',
              'Prevents common null reference exceptions',
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildNullableTypesCard(ColorScheme color, TextTheme text) {
    const String nullableTypesCode = '''// Non-nullable types (cannot be null)
String name = 'John';        // Must have a value
int age = 25;               // Must have a value
bool isActive = true;       // Must have a value

// Nullable types (can be null)
String? email;              // Can be null
int? score;                 // Can be null
bool? isVerified;           // Can be null

// Initializing nullable variables
String? phone = null;       // Explicitly null
String? address = '123 Main St';  // Has a value

// Null checks
if (email != null) {
  print('Email: \$email');  // Safe to use email
} else {
  print('No email provided');
}

// Null-aware assignment
String displayName = name;  // Always safe (non-nullable)
String? displayEmail = email;  // Can be null

// Function parameters
void printUser(String name, String? email) {
  print('Name: \$name');
  if (email != null) {
    print('Email: \$email');
  }
}

// Using nullable types
void main() {
  printUser('Alice', 'alice@example.com');  // With email
  printUser('Bob', null);                   // Without email
  
  // Nullable variables
  String? nullableString;
  print(nullableString);  // null
  
  nullableString = 'Hello';
  print(nullableString);  // Hello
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
                  child: Icon(Icons.help_outline, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Nullable Types',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Nullable types are declared with a ? after the type name. They can hold either a value of that type or null.',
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
                        'Nullable Types Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(nullableTypesCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    nullableTypesCode,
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

  Widget _buildNullAwareOperatorsCard(ColorScheme color, TextTheme text) {
    const String nullAwareCode = '''// Null-aware operators
String? name;
String? email;

// Null-aware access operator (?.)
int? nameLength = name?.length;  // null if name is null
String? upperName = name?.toUpperCase();  // null if name is null

// Null-aware assignment operator (??=)
name ??= 'Default Name';  // Assign only if name is null
email ??= 'default@example.com';

// Null coalescing operator (??)
String displayName = name ?? 'Anonymous';  // Use name or 'Anonymous'
String displayEmail = email ?? 'No email provided';

// Null-aware cascade operator (?..)
String? result = name?..toUpperCase()..trim();

// Null-aware index operator (?[])
List<String>? list;
String? firstItem = list?[0];  // null if list is null

// Chaining null-aware operators
String? userEmail = getUser()?.email?.toLowerCase();

// Practical examples
class User {
  String? name;
  String? email;
  List<String>? hobbies;
  
  User({this.name, this.email, this.hobbies});
}

User? getUser() {
  // Simulate getting user from database
  return User(
    name: 'John Doe',
    email: 'john@example.com',
    hobbies: ['reading', 'coding', 'gaming']
  );
}

void main() {
  User? user = getUser();
  
  // Safe access to nullable properties
  String userName = user?.name ?? 'Unknown User';
  String userEmail = user?.email ?? 'No email';
  int hobbyCount = user?.hobbies?.length ?? 0;
  
  print('User: \$userName');
  print('Email: \$userEmail');
  print('Hobbies: \$hobbyCount');
  
  // Safe method calls
  user?.hobbies?.forEach((hobby) => print('Hobby: \$hobby'));
  
  // Null-aware assignment
  String? nickname;
  nickname ??= 'Buddy';  // Only assigns if nickname is null
  print('Nickname: \$nickname');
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
                  child: Icon(Icons.safety_check, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Null-Aware Operators',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildOperatorCard(
              '?.',
              'Null-aware access',
              'Safely access methods/properties on nullable objects',
              color,
              text,
            ),
            _buildOperatorCard(
              '??',
              'Null coalescing',
              'Provide default value when null',
              color,
              text,
            ),
            _buildOperatorCard(
              '??=',
              'Null-aware assignment',
              'Assign only if variable is null',
              color,
              text,
            ),
            _buildOperatorCard(
              '?..',
              'Null-aware cascade',
              'Apply cascade operations only if not null',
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
                        'Null-Aware Operator Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(nullAwareCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    nullAwareCode,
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

  Widget _buildLateVariablesCard(ColorScheme color, TextTheme text) {
    const String lateVariablesCode = '''// Late variables
late String lateString;
late int lateNumber;
late List<String> lateList;

// Late variables must be initialized before use
void initializeLateVariables() {
  lateString = 'Initialized later';
  lateNumber = 42;
  lateList = ['item1', 'item2'];
}

// Late variables in classes
class Database {
  late String connectionString;
  late bool isConnected;
  
  void connect(String url) {
    connectionString = url;
    isConnected = true;
    print('Connected to: \$connectionString');
  }
  
  void disconnect() {
    isConnected = false;
    print('Disconnected');
  }
}

// Late final variables
class Configuration {
  late final String apiKey;
  late final String baseUrl;
  
  void loadConfig() {
    apiKey = 'your-api-key-here';
    baseUrl = 'https://api.example.com';
  }
}

// Late variables with getters
class LazyInitialization {
  late String _expensiveValue;
  
  String get expensiveValue {
    if (!_expensiveValue.isNotEmpty) {
      _expensiveValue = _computeExpensiveValue();
    }
    return _expensiveValue;
  }
  
  String _computeExpensiveValue() {
    print('Computing expensive value...');
    return 'Computed Value';
  }
}

// Using late variables
void main() {
  // Initialize late variables
  initializeLateVariables();
  print(lateString);  // Initialized later
  print(lateNumber);  // 42
  print(lateList);    // [item1, item2]
  
  // Using late variables in classes
  Database db = Database();
  db.connect('postgresql://localhost:5432/mydb');
  
  // Using late final variables
  Configuration config = Configuration();
  config.loadConfig();
  print('API Key: \${config.apiKey}');
  print('Base URL: \${config.baseUrl}');
  
  // Using lazy initialization
  LazyInitialization lazy = LazyInitialization();
  print(lazy.expensiveValue);  // Computing expensive value... Computed Value
  print(lazy.expensiveValue);  // Computed Value (no computation)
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
                  child: Icon(Icons.schedule, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Late Variables',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Late variables are non-nullable variables that are initialized after declaration. They must be initialized before first use.',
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
                        'Late Variables Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(lateVariablesCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    lateVariablesCode,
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

  Widget _buildNullAssertionCard(ColorScheme color, TextTheme text) {
    const String nullAssertionCode = '''// Null assertion operator (!)
String? nullableString = 'Hello';
String nonNullableString = nullableString!;  // Force unwrap

// Use with caution - can throw runtime error
String? maybeNull = null;
// String forced = maybeNull!;  // This would throw an error

// Safe null assertion
String? getUserName() {
  // Simulate getting user name
  return 'John Doe';
}

String? getUserEmail() {
  // Simulate getting user email
  return null;
}

void processUser() {
  String? name = getUserName();
  String? email = getUserEmail();
  
  // Only use ! when you're certain the value is not null
  if (name != null) {
    String upperName = name!.toUpperCase();  // Safe to use !
    print('Name: \$upperName');
  }
  
  // Better approach: use null-aware operators
  String displayName = name?.toUpperCase() ?? 'Unknown';
  String displayEmail = email ?? 'No email';
  
  print('Display Name: \$displayName');
  print('Display Email: \$displayEmail');
}

// Null assertion in function parameters
void printLength(String? text) {
  if (text != null) {
    print('Length: \${text!.length}');  // Safe after null check
  }
}

// Null assertion with collections
List<String>? getItems() {
  return ['item1', 'item2', 'item3'];
}

void processItems() {
  List<String>? items = getItems();
  
  if (items != null && items.isNotEmpty) {
    // Safe to use ! after null and empty checks
    String firstItem = items!.first;
    print('First item: \$firstItem');
  }
}

// Best practice: avoid ! when possible
void betterApproach() {
  String? name = getUserName();
  String? email = getUserEmail();
  
  // Use null-aware operators instead of !
  String result = name?.toUpperCase() ?? 'Unknown';
  String emailResult = email?.toLowerCase() ?? 'No email';
  
  print('Result: \$result');
  print('Email: \$emailResult');
}

void main() {
  processUser();
  printLength('Hello World');
  processItems();
  betterApproach();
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
                  child: Icon(Icons.warning, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Null Assertion Operator',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'The null assertion operator (!) forces unwrapping of nullable types. Use with extreme caution as it can cause runtime errors.',
              style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.errorContainer.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.error.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, color: color.error, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Warning: Only use ! when you\'re absolutely certain the value is not null!',
                      style: text.bodyMedium?.copyWith(
                        color: color.error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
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
                        'Null Assertion Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(nullAssertionCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    nullAssertionCode,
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
              'Prefer null-aware operators over null checks',
              'Use ?. and ?? instead of if-null checks when possible',
              Icons.safety_check,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use late for variables initialized after declaration',
              'Late variables are non-nullable and must be initialized',
              Icons.schedule,
              color,
              text,
            ),
            _buildPracticeCard(
              'Avoid null assertion operator (!) when possible',
              'Use ! only when you\'re certain the value is not null',
              Icons.warning,
              color,
              text,
            ),
            _buildPracticeCard(
              'Provide meaningful default values',
              'Use ?? operator to provide sensible defaults',
              Icons.settings,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use nullable types for optional data',
              'Make it explicit when data might not be available',
              Icons.help_outline,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildBenefitCard(String emoji, String title, String description, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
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

  Widget _buildOperatorCard(String operator, String title, String description, ColorScheme color, TextTheme text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.primary,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              operator,
              style: text.labelSmall?.copyWith(
                color: color.onPrimary,
                fontWeight: FontWeight.w600,
                fontFamily: 'monospace',
              ),
            ),
          ),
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
