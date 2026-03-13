import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

/// Advanced testing utilities and helpers
/// 
/// This provides comprehensive testing support with:
/// - Widget testing helpers
/// - Mock utilities
/// - Test data generators
/// - Assertion helpers
/// - Performance testing
/// - Integration testing support

/// Test wrapper for Riverpod applications
class TestApp extends StatelessWidget {
  final Widget child;
  final ProviderContainer? container;

  const TestApp({
    super.key,
    required this.child,
    this.container,
  });

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      parent: container,
      child: MaterialApp(
        home: Scaffold(body: child),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

/// Widget testing utilities
class WidgetTestHelper {
  /// Create test widget wrapper
  static Widget createTestWrapper(Widget child, {ProviderContainer? container}) {
    return TestApp(
      child: child,
      container: container,
    );
  }

  /// Find widget by type
  static T findWidgetByType<T extends Widget>(WidgetTester tester) {
    return tester.widget<T>(find.byType(T));
  }

  /// Find widget by key
  static T findWidgetByKey<T extends Widget>(WidgetTester tester, Key key) {
    return tester.widget<T>(find.byKey(key));
  }

  /// Find text widget
  static Text findTextWidget(WidgetTester tester, String text) {
    return tester.widget<Text>(find.text(text));
  }

  /// Find icon widget
  static Icon findIconWidget(WidgetTester tester, IconData icon) {
    return tester.widget<Icon>(find.byIcon(icon));
  }

  /// Wait for widget to appear
  static Future<void> waitForWidget<T extends Widget>(
    WidgetTester tester, {
    Duration timeout = const Duration(seconds: 10),
  }) {
    return tester.pumpUntil(
      find.byType(T),
      predicate: (widget) => widget != null,
      timeout: timeout,
    );
  }

  /// Wait for text to appear
  static Future<void> waitForText(
    WidgetTester tester,
    String text, {
    Duration timeout = const Duration(seconds: 10),
  }) {
    return tester.pumpUntil(
      find.text(text),
      predicate: (widget) => widget != null,
      timeout: timeout,
    );
  }

  /// Enter text in text field
  static Future<void> enterText(
    WidgetTester tester,
    String text, {
    Finder? finder,
    bool clearFirst = true,
  }) {
    final targetFinder = finder ?? find.byType(TextField);
    
    if (clearFirst) {
      await tester.tap(targetFinder);
      await tester.pump();
      await tester.enterText(targetFinder, '');
      await tester.pump();
    }
    
    await tester.enterText(targetFinder, text);
    await tester.pump();
  }

  /// Tap button
  static Future<void> tapButton(
    WidgetTester tester,
    String buttonText, {
    Finder? finder,
  }) {
    final targetFinder = finder ?? find.text(buttonText);
    return tester.tap(targetFinder);
  }

  /// Tap widget by key
  static Future<void> tapByKey(
    WidgetTester tester,
    Key key, {
    Finder? finder,
  }) {
    final targetFinder = finder ?? find.byKey(key);
    return tester.tap(targetFinder);
  }

  /// Scroll until visible
  static Future<void> scrollUntilVisible(
    WidgetTester tester,
    Finder finder, {
    double delta = 100.0,
    Duration timeout = const Duration(seconds: 10),
  }) {
    return tester.scrollUntilVisible(
      finder,
      delta: delta,
      scrollable: find.byType(Scrollable),
      timeout: timeout,
    );
  }

  /// Verify widget exists
  static bool verifyWidgetExists<T extends Widget>(WidgetTester tester) {
    return find.byType(T).evaluate().isNotEmpty;
  }

  /// Verify text exists
  static bool verifyTextExists(WidgetTester tester, String text) {
    return find.text(text).evaluate().isNotEmpty;
  }

  /// Verify widget doesn't exist
  static bool verifyWidgetNotExists<T extends Widget>(WidgetTester tester) {
    return find.byType(T).evaluate().isEmpty;
  }

  /// Get widget properties
  static Map<String, dynamic> getWidgetProperties(WidgetTester tester, Finder finder) {
    final widget = tester.widget(finder);
    
    return {
      'type': widget.runtimeType.toString(),
      'key': widget.key?.toString(),
      'visible': finder.evaluate().isNotEmpty,
    };
  }
}

/// Test data generators
class TestDataGenerator {
  static const String _chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  
  /// Generate random string
  static String generateRandomString({int length = 10}) {
    final random = DateTime.now().millisecondsSinceEpoch;
    final sb = StringBuffer();
    
    for (int i = 0; i < length; i++) {
      final index = (random + i) % _chars.length;
      sb.write(_chars[index]);
    }
    
    return sb.toString();
  }

  /// Generate random email
  static String generateRandomEmail({String? domain}) {
    final username = generateRandomString(length: 8);
    final finalDomain = domain ?? 'example.com';
    return '$username@$finalDomain';
  }

  /// Generate random phone number
  static String generateRandomPhoneNumber({String? countryCode}) {
    final random = DateTime.now().millisecondsSinceEpoch;
    final digits = StringBuffer();
    
    for (int i = 0; i < 10; i++) {
      digits.write((random + i) % 10);
    }
    
    final code = countryCode ?? '+1';
    return '$code ${digits.toString()}';
  }

  /// Generate random number
  static int generateRandomNumber({int min = 0, int max = 100}) {
    final random = DateTime.now().millisecondsSinceEpoch;
    return min + (random % (max - min));
  }

  /// Generate random boolean
  static bool generateRandomBoolean() {
    return DateTime.now().millisecondsSinceEpoch % 2 == 0;
  }

  /// Generate test user data
  static Map<String, dynamic> generateTestUser({
    String? id,
    String? name,
    String? email,
    String? phone,
  }) {
    return {
      'id': id ?? generateRandomString(length: 8),
      'name': name ?? 'Test User ${generateRandomString(length: 4)}',
      'email': email ?? generateRandomEmail(),
      'phone': phone ?? generateRandomPhoneNumber(),
      'createdAt': DateTime.now().toIso8601String(),
      'isActive': true,
    };
  }

  /// Generate test book data
  static Map<String, dynamic> generateTestBook({
    String? id,
    String? title,
    String? author,
    double? rating,
  }) {
    return {
      'id': id ?? generateRandomString(length: 8),
      'title': title ?? 'Test Book ${generateRandomString(length: 6)}',
      'author': author ?? 'Test Author ${generateRandomString(length: 4)}',
      'rating': rating ?? generateRandomNumber(min: 1, max: 5).toDouble(),
      'createdAt': DateTime.now().toIso8601String(),
      'likes': generateRandomNumber(min: 0, max: 1000),
    };
  }

  /// Generate list of test data
  static List<T> generateTestList<T>(
    T Function() generator, {
    int count = 10,
  }) {
    return List.generate(count, (index) => generator());
  }
}

/// Mock utilities
class MockHelper {
  /// Create mock response
  static Map<String, dynamic> createMockResponse({
    bool success = true,
    dynamic data,
    String? message,
    int? statusCode,
  }) {
    return {
      'success': success,
      'data': data,
      'message': message,
      'statusCode': statusCode ?? (success ? 200 : 400),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Create mock error response
  static Map<String, dynamic> createMockErrorResponse({
    String error = 'Test Error',
    String? code,
    int? statusCode,
  }) {
    return {
      'success': false,
      'error': error,
      'code': code,
      'statusCode': statusCode ?? 400,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Create mock paginated response
  static Map<String, dynamic> createMockPaginatedResponse({
    required List<dynamic> data,
    int page = 1,
    int limit = 10,
    int total = 100,
  }) {
    return {
      'success': true,
      'data': data,
      'pagination': {
        'page': page,
        'limit': limit,
        'total': total,
        'totalPages': (total / limit).ceil(),
        'hasNext': page * limit < total,
        'hasPrevious': page > 1,
      },
      'timestamp': DateTime.now().toIso8601String(),
    };
  }
}

/// Assertion helpers
class AssertionHelper {
  /// Assert widget is visible
  static void assertWidgetVisible<T extends Widget>(
    WidgetTester tester,
    String message,
  ) {
    expect(find.byType(T), findsOneWidget, reason: message);
  }

  /// Assert widget is not visible
  static void assertWidgetNotVisible<T extends Widget>(
    WidgetTester tester,
    String message,
  ) {
    expect(find.byType(T), findsNothing, reason: message);
  }

  /// Assert text is visible
  static void assertTextVisible(
    WidgetTester tester,
    String text,
    String message,
  ) {
    expect(find.text(text), findsOneWidget, reason: message);
  }

  /// Assert text is not visible
  static void assertTextNotVisible(
    WidgetTester tester,
    String text,
    String message,
  ) {
    expect(find.text(text), findsNothing, reason: message);
  }

  /// Assert widget has specific property
  static void assertWidgetHasProperty<T extends Widget>(
    WidgetTester tester,
    String propertyName,
    dynamic expectedValue,
    String message,
  ) {
    final widget = tester.widget<T>(find.byType(T));
    final properties = <String, dynamic>{};
    
    // Use reflection to get property (simplified)
    switch (propertyName) {
      case 'enabled':
        properties['enabled'] = (widget as dynamic).enabled ?? true;
        break;
      case 'text':
        properties['text'] = (widget as dynamic).data ?? '';
        break;
      // Add more properties as needed
    }
    
    expect(
      properties[propertyName],
      expectedValue,
      reason: message,
    );
  }

  /// Assert list has specific number of items
  static void assertListHasItemCount(
    WidgetTester tester,
    Type itemType,
    int expectedCount,
    String message,
  ) {
    expect(
      find.byType(itemType).evaluate().length,
      expectedCount,
      reason: message,
    );
  }
}

/// Performance testing utilities
class PerformanceTestHelper {
  /// Measure widget build time
  static Future<Duration> measureBuildTime(
    WidgetTester tester,
    Widget widget,
  ) async {
    final stopwatch = Stopwatch()..start();
    
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();
    
    stopwatch.stop();
    return stopwatch.elapsed;
  }

  /// Measure render time
  static Future<Duration> measureRenderTime(
    WidgetTester tester, {
    int iterations = 10,
  }) async {
    final durations = <Duration>[];
    
    for (int i = 0; i < iterations; i++) {
      final stopwatch = Stopwatch()..start();
      await tester.pump();
      stopwatch.stop();
      durations.add(stopwatch.elapsed);
    }
    
    // Calculate average
    final totalMs = durations.fold<int>(
      0,
      (sum, duration) => sum + duration.inMilliseconds,
    );
    
    return Duration(milliseconds: totalMs ~/ durations.length);
  }

  /// Measure memory usage
  static Future<Map<String, dynamic>> measureMemoryUsage(
    WidgetTester tester,
    Widget widget,
  ) async {
    // This would use platform-specific memory measurement
    // For now, return mock data
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();
    
    return {
      'memory_usage': 0.0,
      'widget_count': 0,
      'render_object_count': 0,
    };
  }
}

/// Integration testing utilities
class IntegrationTestHelper {
  /// Create test scenario
  static Future<void> runTestScenario(
    WidgetTester tester,
    List<Future<void> Function(WidgetTester)> steps,
  ) async {
    for (final step in steps) {
      await step(tester);
      await tester.pumpAndSettle();
    }
  }

  /// Setup test environment
  static Future<void> setupTestEnvironment(WidgetTester tester) async {
    // Setup common test environment
    tester.binding.window.physicalSizeTestValue = const Size(375, 667);
    tester.binding.window.devicePixelRatioTestValue = 2.0;
    tester.binding.window.platformDispatcher.platformConfigurationTestValue = 
        const TargetPlatformSize(width: 375, height: 667);
  }

  /// Cleanup test environment
  static Future<void> cleanupTestEnvironment(WidgetTester tester) async {
    await tester.pumpAndSettle();
  }

  /// Take screenshot
  static Future<void> takeScreenshot(
    WidgetTester tester,
    String filename,
  ) async {
    await tester.binding.takeScreenshot(filename);
  }
}

/// Mock classes for testing
@GenerateMocks([MockClient, MockRepository])
void main() {}

/// Mock HTTP client
class MockClient extends Mock implements HttpClient {
  // Mock implementation would go here
}

/// Mock repository
class MockRepository extends Mock implements Repository {
  // Mock implementation would go here
}

/// Abstract repository interface
abstract class Repository {
  // Repository interface would go here
}

/// Abstract HTTP client interface
abstract class HttpClient {
  // HTTP client interface would go here
}

/// Test configuration
class TestConfig {
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const Duration pumpDuration = Duration(milliseconds: 100);
  static const Duration settleDuration = Duration(seconds: 5);
  
  static const double testScreenWidth = 375.0;
  static const double testScreenHeight = 667.0;
  static const double testDevicePixelRatio = 2.0;
  
  static const String testBaseUrl = 'http://localhost:8080';
  static const String testApiKey = 'test-api-key';
  
  static const Map<String, String> testHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}

/// Test utilities for Riverpod
class RiverpodTestHelper {
  /// Create provider container for testing
  static ProviderContainer createProviderContainer({
    List<Override> overrides = const [],
  }) {
    return ProviderContainer(
      overrides: overrides,
    );
  }

  /// Read provider value
  static T readProvider<T>(
    ProviderContainer container,
    Provider<T> provider,
  ) {
    return container.read(provider);
  }

  /// Listen to provider changes
  static ProviderSubscription<T> listenToProvider<T>(
    ProviderContainer container,
    Provider<T> provider,
    void Function(T?, T?) listener, {
    bool fireImmediately = true,
  }) {
    return container.listen<T>(
      provider,
      listener,
      fireImmediately: fireImmediately,
    );
  }

  /// Update provider value
  static void updateProvider<T>(
    ProviderContainer container,
    Provider<T> provider,
    T value,
  ) {
    final notifier = container.read(provider.notifier);
    notifier.state = value;
  }
}

/// Custom matchers for testing
class CustomMatchers {
  /// Matcher for checking if widget has specific text
  static Matcher hasText(String text) {
    return predicate(
      (widget) {
        if (widget is Text) {
          return (widget as Text).data == text;
        }
        return false;
      },
      description: 'widget with text "$text"',
    );
  }

  /// Matcher for checking if widget is enabled
  static Matcher isEnabled() {
    return predicate(
      (widget) {
        // Check if widget has enabled property and it's true
        try {
          final dynamic widgetDynamic = widget;
          return widgetDynamic.enabled ?? true;
        } catch (e) {
          return true; // Default to enabled if property doesn't exist
        }
      },
      description: 'enabled widget',
    );
  }

  /// Matcher for checking if widget is disabled
  static Matcher isDisabled() {
    return predicate(
      (widget) {
        try {
          final dynamic widgetDynamic = widget;
          return widgetDynamic.enabled == false;
        } catch (e) {
          return false; // Default to not disabled if property doesn't exist
        }
      },
      description: 'disabled widget',
    );
  }
}

/// Test data fixtures
class TestDataFixtures {
  static const Map<String, dynamic> testUser = {
    'id': 'test-user-1',
    'name': 'Test User',
    'email': 'test@example.com',
    'phone': '+1234567890',
    'createdAt': '2023-01-01T00:00:00Z',
    'isActive': true,
  };

  static const Map<String, dynamic> testBook = {
    'id': 'test-book-1',
    'title': 'Test Book',
    'author': 'Test Author',
    'rating': 4.5,
    'createdAt': '2023-01-01T00:00:00Z',
    'likes': 100,
  };

  static const List<Map<String, dynamic>> testBooks = [
    testBook,
    {
      'id': 'test-book-2',
      'title': 'Another Test Book',
      'author': 'Another Test Author',
      'rating': 3.8,
      'createdAt': '2023-01-02T00:00:00Z',
      'likes': 75,
    },
    {
      'id': 'test-book-3',
      'title': 'Third Test Book',
      'author': 'Third Test Author',
      'rating': 4.2,
      'createdAt': '2023-01-03T00:00:00Z',
      'likes': 120,
    },
  ];

  static const Map<String, dynamic> mockApiResponse = {
    'success': true,
    'data': testUser,
    'message': 'Success',
    'statusCode': 200,
    'timestamp': '2023-01-01T00:00:00Z',
  };

  static const Map<String, dynamic> mockErrorResponse = {
    'success': false,
    'error': 'Test Error',
    'code': 'TEST_ERROR',
    'statusCode': 400,
    'timestamp': '2023-01-01T00:00:00Z',
  };
}
