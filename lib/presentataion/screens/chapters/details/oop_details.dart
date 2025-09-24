import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OOPDetailsScreen extends StatefulWidget {
  const OOPDetailsScreen({super.key});

  @override
  State<OOPDetailsScreen> createState() => _OOPDetailsScreenState();
}

class _OOPDetailsScreenState extends State<OOPDetailsScreen> {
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
        title: const Text('Object-Oriented Programming'),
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

            // Classes and Objects Section
            _buildClassesObjectsCard(color, text),
            const SizedBox(height: 20),

            // Inheritance Section
            _buildInheritanceCard(color, text),
            const SizedBox(height: 20),

            // Encapsulation Section
            _buildEncapsulationCard(color, text),
            const SizedBox(height: 20),

            // Polymorphism Section
            _buildPolymorphismCard(color, text),
            const SizedBox(height: 20),

            // Constructors Section
            _buildConstructorsCard(color, text),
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
                child: Icon(Icons.account_tree, color: color.onPrimary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Object-Oriented Programming',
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
            'Learn how to organize code using classes, objects, and the four pillars of OOP.',
            style: text.bodyMedium?.copyWith(
              color: color.onPrimary.withOpacity(0.95),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildClassesObjectsCard(ColorScheme color, TextTheme text) {
    const String classesCode = '''// Class definition
class Person {
  // Instance variables (properties)
  String name;
  int age;
  String? email;
  
  // Constructor
  Person(this.name, this.age, [this.email]);
  
  // Instance methods
  void introduce() {
    print('Hi, I\'m \$name and I\'m \$age years old');
  }
  
  void celebrateBirthday() {
    age++;
    print('Happy birthday! Now I\'m \$age');
  }
  
  // Getter
  String get info => '\$name (\$age)';
  
  // Setter
  set updateEmail(String newEmail) {
    if (newEmail.contains('@')) {
      email = newEmail;
    } else {
      print('Invalid email format');
    }
  }
}

// Using the class
void main() {
  // Creating objects (instances)
  Person person1 = Person('Alice', 25, 'alice@example.com');
  Person person2 = Person('Bob', 30);
  
  // Using methods
  person1.introduce();  // Hi, I'm Alice and I'm 25 years old
  person2.celebrateBirthday();  // Happy birthday! Now I'm 31
  
  // Using getter
  print(person1.info);  // Alice (25)
  
  // Using setter
  person1.updateEmail = 'alice.new@example.com';
  print(person1.email);  // alice.new@example.com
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
                  child: Icon(Icons.category, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Classes and Objects',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'A class is a blueprint for creating objects. Objects are instances of classes that contain data (properties) and behavior (methods).',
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
                        'Class and Object Example',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(classesCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    classesCode,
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

  Widget _buildInheritanceCard(ColorScheme color, TextTheme text) {
    const String inheritanceCode = '''// Base class (Parent)
class Animal {
  String name;
  int age;
  
  Animal(this.name, this.age);
  
  void makeSound() {
    print('Some generic animal sound');
  }
  
  void eat() {
    print('\$name is eating');
  }
}

// Derived class (Child)
class Dog extends Animal {
  String breed;
  
  // Constructor with super call
  Dog(String name, int age, this.breed) : super(name, age);
  
  // Override parent method
  @override
  void makeSound() {
    print('\$name barks: Woof! Woof!');
  }
  
  // New method specific to Dog
  void wagTail() {
    print('\$name is wagging tail');
  }
}

// Another derived class
class Cat extends Animal {
  bool isIndoor;
  
  Cat(String name, int age, this.isIndoor) : super(name, age);
  
  @override
  void makeSound() {
    print('\$name meows: Meow! Meow!');
  }
  
  void purr() {
    print('\$name is purring');
  }
}

// Using inheritance
void main() {
  Dog dog = Dog('Buddy', 3, 'Golden Retriever');
  Cat cat = Cat('Whiskers', 2, true);
  
  // Using inherited methods
  dog.eat();  // Buddy is eating
  cat.eat();  // Whiskers is eating
  
  // Using overridden methods
  dog.makeSound();  // Buddy barks: Woof! Woof!
  cat.makeSound();  // Whiskers meows: Meow! Meow!
  
  // Using specific methods
  dog.wagTail();  // Buddy is wagging tail
  cat.purr();     // Whiskers is purring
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
                  child: Icon(Icons.call_split, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Inheritance',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Inheritance allows a class to inherit properties and methods from another class. The child class can override or extend the parent\'s functionality.',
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
                        'Inheritance Example',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(inheritanceCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    inheritanceCode,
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

  Widget _buildEncapsulationCard(ColorScheme color, TextTheme text) {
    const String encapsulationCode = '''// Encapsulation example
class BankAccount {
  // Private fields (encapsulated data)
  double _balance;
  String _accountNumber;
  
  // Public constructor
  BankAccount(this._accountNumber, this._balance);
  
  // Public getter for balance (read-only access)
  double get balance => _balance;
  
  // Public getter for account number (read-only access)
  String get accountNumber => _accountNumber;
  
  // Public method to deposit money
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('Deposited \$\{amount.toStringAsFixed(2)}. New balance: \$\{_balance.toStringAsFixed(2)}');
    } else {
      print('Invalid deposit amount');
    }
  }
  
  // Public method to withdraw money
  bool withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print('Withdrew \$\{amount.toStringAsFixed(2)}. New balance: \$\{_balance.toStringAsFixed(2)}');
      return true;
    } else {
      print('Invalid withdrawal amount or insufficient funds');
      return false;
    }
  }
  
  // Private helper method (internal implementation)
  void _logTransaction(String type, double amount) {
    print('Transaction: \$type \$\{amount.toStringAsFixed(2)} at \${DateTime.now()}');
  }
}

// Using encapsulation
void main() {
  BankAccount account = BankAccount('123456789', 1000.0);
  
  // Can access public methods and getters
  print('Account: \${account.accountNumber}');
  print('Balance: \$\{account.balance}');
  
  account.deposit(500.0);   // Deposited \$500.00. New balance: \$1500.00
  account.withdraw(200.0);  // Withdrew \$200.00. New balance: \$1300.00
  
  // Cannot access private fields directly
  // account._balance = 10000;  // Error! _balance is private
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
              color.secondaryContainer.withOpacity(0.7),],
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
                    'Encapsulation',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Encapsulation hides the internal implementation details of a class and provides controlled access through public methods.',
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
                        'Encapsulation Example',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(encapsulationCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    encapsulationCode,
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

  Widget _buildPolymorphismCard(ColorScheme color, TextTheme text) {
    const String polymorphismCode = '''// Abstract base class
abstract class Shape {
  String name;
  
  Shape(this.name);
  
  // Abstract method (must be implemented by subclasses)
  double calculateArea();
  
  // Concrete method (can be used by all subclasses)
  void displayInfo() {
    print('Shape: \$name, Area: \${calculateArea().toStringAsFixed(2)}');
  }
}

// Concrete implementations
class Circle extends Shape {
  double radius;
  
  Circle(String name, this.radius) : super(name);
  
  @override
  double calculateArea() {
    return 3.14159 * radius * radius;
  }
}

class Rectangle extends Shape {
  double width, height;
  
  Rectangle(String name, this.width, this.height) : super(name);
  
  @override
  double calculateArea() {
    return width * height;
  }
}

class Triangle extends Shape {
  double base, height;
  
  Triangle(String name, this.base, this.height) : super(name);
  
  @override
  double calculateArea() {
    return 0.5 * base * height;
  }
}

// Polymorphism in action
void main() {
  // List of different shapes
  List<Shape> shapes = [
    Circle('Circle 1', 5.0),
    Rectangle('Rectangle 1', 4.0, 6.0),
    Triangle('Triangle 1', 3.0, 4.0),
    Circle('Circle 2', 3.0),
  ];
  
  // Same interface, different implementations
  for (Shape shape in shapes) {
    shape.displayInfo();  // Each shape calculates area differently
  }
  
  // Total area calculation
  double totalArea = 0;
  for (Shape shape in shapes) {
    totalArea += shape.calculateArea();
  }
  print('Total area: \${totalArea.toStringAsFixed(2)}');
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
                  child: Icon(Icons.transform, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Polymorphism',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Polymorphism allows objects of different types to be treated as objects of a common base type, with each type providing its own implementation.',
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
                        'Polymorphism Example',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(polymorphismCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    polymorphismCode,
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

  Widget _buildConstructorsCard(ColorScheme color, TextTheme text) {
    const String constructorsCode = '''class Person {
  String name;
  int age;
  String? email;
  
  // Default constructor
  Person(this.name, this.age, [this.email]);
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0, email = null;
  
  // Named constructor with parameters
  Person.student(String name, int age) : name = name, age = age, email = null;
  
  // Constructor with validation
  Person.validated(String name, int age, String email) 
      : name = name,
        age = age > 0 ? age : 0,
        email = email.contains('@') ? email : null {
    if (age <= 0) {
      print('Warning: Invalid age provided');
    }
    if (!email.contains('@')) {
      print('Warning: Invalid email format');
    }
  }
  
  // Factory constructor
  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      json['name'] ?? 'Unknown',
      json['age'] ?? 0,
      json['email'],
    );
  }
  
  // Redirecting constructor
  Person.redirect(String name) : this(name, 0);
  
  void displayInfo() {
    print('Name: \$name, Age: \$age, Email: \$email');
  }
}

// Using different constructors
void main() {
  // Default constructor
  Person person1 = Person('Alice', 25, 'alice@example.com');
  
  // Named constructors
  Person guest = Person.guest();
  Person student = Person.student('Bob', 20);
  Person validated = Person.validated('Charlie', -5, 'invalid-email');
  
  // Factory constructor
  Person fromJson = Person.fromJson({
    'name': 'David',
    'age': 30,
    'email': 'david@example.com'
  });
  
  // Redirecting constructor
  Person redirected = Person.redirect('Eve');
  
  // Display information
  person1.displayInfo();    // Name: Alice, Age: 25, Email: alice@example.com
  guest.displayInfo();      // Name: Guest, Age: 0, Email: null
  student.displayInfo();    // Name: Bob, Age: 20, Email: null
  validated.displayInfo();  // Name: Charlie, Age: 0, Email: null
  fromJson.displayInfo();   // Name: David, Age: 30, Email: david@example.com
  redirected.displayInfo(); // Name: Eve, Age: 0, Email: null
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
                  child: Icon(Icons.build, color: color.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Constructors',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildConstructorType(
              'Default Constructor',
              'Standard constructor with parameters',
              Icons.play_arrow,
              color,
              text,
            ),
            _buildConstructorType(
              'Named Constructor',
              'Constructor with a specific name',
              Icons.label,
              color,
              text,
            ),
            _buildConstructorType(
              'Factory Constructor',
              'Constructor that can return different types',
              Icons.factory,
              color,
              text,
            ),
            _buildConstructorType(
              'Redirecting Constructor',
              'Constructor that redirects to another constructor',
              Icons.arrow_forward,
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
                        'Constructor Examples',
                        style: text.labelMedium?.copyWith(
                          color: color.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _copyToClipboard(constructorsCode),
                        icon: Icon(Icons.copy, color: color.primary, size: 20),
                        tooltip: 'Copy code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    constructorsCode,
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
              'Use meaningful class and method names',
              'Names should clearly describe their purpose',
              Icons.label,
              color,
              text,
            ),
            _buildPracticeCard(
              'Keep classes focused and cohesive',
              'Each class should have a single responsibility',
              Icons.center_focus_strong,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use encapsulation to protect data',
              'Make fields private and provide controlled access',
              Icons.security,
              color,
              text,
            ),
            _buildPracticeCard(
              'Prefer composition over inheritance',
              'Use "has-a" relationships instead of "is-a" when possible',
              Icons.account_tree,
              color,
              text,
            ),
            _buildPracticeCard(
              'Use abstract classes for common behavior',
              'Define common interfaces and shared functionality',
              Icons.category,
              color,
              text,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 1200.ms, duration: 600.ms).slideX(begin: 0.2, end: 0);
  }

  Widget _buildConstructorType(String title, String description, IconData icon, ColorScheme color, TextTheme text) {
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
