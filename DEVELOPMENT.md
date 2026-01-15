# Development Guidelines for TicketBox

This document provides guidelines for developing and extending the TicketBox application.

## Code Style & Best Practices

### Naming Conventions

- **Files**: Use snake_case (e.g., `splash_screen.dart`)
- **Classes**: Use PascalCase (e.g., `SplashScreen`)
- **Functions/Variables**: Use camelCase (e.g., `handleLogin()`)
- **Constants**: Use camelCase or SCREAMING_SNAKE_CASE (e.g., `kPrimaryColor`)
- **Private members**: Prefix with underscore (e.g., `_emailController`)

### Flutter Best Practices

1. **Widget Design**
   ```dart
   class MyWidget extends StatelessWidget {
     const MyWidget({Key? key}) : super(key: key);
     
     @override
     Widget build(BuildContext context) {
       return Scaffold(
         appBar: AppBar(),
         body: Center(),
       );
     }
   }
   ```

2. **Always Use const Constructors**
   ```dart
   // Good
   const SizedBox(height: 16)
   
   // Bad
   SizedBox(height: 16)
   ```

3. **Avoid Large Build Methods**
   Extract widgets into separate methods or classes:
   ```dart
   @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: _buildBody(),
     );
   }
   
   Widget _buildBody() {
     return Center(child: Text('Content'));
   }
   ```

4. **Use Proper State Management**
   Always use Riverpod for state that needs to persist or be shared.

## Adding New Features

### 1. Create Feature Module

Create a new folder under `lib/features/`:

```
lib/features/
├── auth/          (existing)
└── home/          (new feature)
    ├── providers/
    │   └── home_provider.dart
    ├── screens/
    │   └── home_screen.dart
    └── widgets/
        └── custom_widget.dart
```

### 2. Create Provider

```dart
// lib/features/home/providers/home_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeState {
  final bool isLoading;
  final String? error;
  
  HomeState({
    this.isLoading = false,
    this.error,
  });
  
  HomeState copyWith({
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier() : super(HomeState());
  
  void loadData() {
    // Implementation
  }
}

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier();
});
```

### 3. Create Screen

```dart
// lib/features/home/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/home_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeProvider);

    if (homeState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(child: Text('Home Screen')),
    );
  }
}
```

### 4. Add Route

Update `lib/config/router/app_router.dart`:

```dart
GoRoute(
  path: '/home',
  name: 'home',
  builder: (context, state) => const HomeScreen(),
),
```

## Adding API Endpoints

### 1. Update Models

Add new models to `lib/core/models/auth_models.dart`:

```dart
@JsonSerializable()
class TicketRequest {
  final String eventId;
  final int quantity;

  TicketRequest({
    required this.eventId,
    required this.quantity,
  });

  factory TicketRequest.fromJson(Map<String, dynamic> json) =>
      _$TicketRequestFromJson(json);
  Map<String, dynamic> toJson() => _$TicketRequestToJson(this);
}
```

### 2. Add API Methods

Update `lib/core/network/auth_api_service.dart`:

```dart
@RestApi()
abstract class AuthApiService {
  // ... existing methods

  @POST('/tickets/book')
  Future<BookingResponse> bookTicket(@Body() TicketRequest request);
}
```

### 3. Update Repository

Add methods to `lib/core/repositories/auth_repository.dart`:

```dart
Future<BookingResponse> bookTicket(TicketRequest request) async {
  try {
    return await _apiService.bookTicket(request);
  } catch (e) {
    rethrow;
  }
}
```

### 4. Regenerate Code

```bash
flutter pub run build_runner build
```

## Error Handling

### API Error Handling

```dart
Future<void> login(String email, String password) async {
  try {
    state = state.copyWith(isLoading: true, error: null);
    final response = await _authRepository.login(email, password);
    state = state.copyWith(
      isLoading: false,
      user: response.user,
      token: response.token,
      isAuthenticated: true,
    );
  } on DioException catch (e) {
    final errorMessage = _handleDioError(e);
    state = state.copyWith(
      isLoading: false,
      error: errorMessage,
    );
  } catch (e) {
    state = state.copyWith(
      isLoading: false,
      error: e.toString(),
    );
  }
}

String _handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.badResponse:
      return 'Invalid response from server';
    case DioExceptionType.connectionTimeout:
      return 'Connection timeout';
    case DioExceptionType.receiveTimeout:
      return 'Server response timeout';
    case DioExceptionType.sendTimeout:
      return 'Request timeout';
    case DioExceptionType.unknown:
      return error.message ?? 'Unknown error';
    default:
      return 'An error occurred';
  }
}
```

## Testing

### Unit Tests

Create tests in `test/` directory:

```dart
// test/features/auth/providers/auth_provider_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ticketbox/features/auth/providers/auth_provider.dart';

void main() {
  group('AuthProvider', () {
    test('Initial state is not authenticated', () {
      // Test implementation
    });

    test('Login updates state correctly', () async {
      // Test implementation
    });
  });
}
```

### Widget Tests

```dart
// test/features/auth/screens/login_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('Shows email and password fields', (tester) async {
      // Test implementation
    });
  });
}
```

## Performance Optimization

### 1. Image Optimization

```dart
// Use cached network image
import 'package:cached_network_image/cached_network_image.dart';

CachedNetworkImage(
  imageUrl: 'https://...',
  placeholder: (context, url) => const CircularProgressIndicator(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
)
```

### 2. List Optimization

```dart
// Use ListView.builder for large lists
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text(items[index].name),
    );
  },
)
```

### 3. State Management

Keep state focused and small:

```dart
// Bad - Too much state
class AppState {
  final User? user;
  final List<Ticket> tickets;
  final List<Event> events;
  final bool isLoading;
  // ... many more fields
}

// Good - Split into features
final userProvider = StateNotifierProvider(...);
final ticketsProvider = StateNotifierProvider(...);
final eventsProvider = StateNotifierProvider(...);
```

## Security Best Practices

### 1. Secure Token Storage

For storing sensitive data, use secure storage:

```dart
// Add to pubspec.yaml:
// flutter_secure_storage: ^9.0.0

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const storage = FlutterSecureStorage();

// Store token
await storage.write(key: 'auth_token', value: token);

// Retrieve token
String? token = await storage.read(key: 'auth_token');

// Delete token
await storage.delete(key: 'auth_token');
```

### 2. Input Validation

```dart
String? validateEmail(String? value) {
  if (value?.isEmpty ?? true) return 'Email is required';
  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
    return 'Enter a valid email';
  }
  return null;
}
```

### 3. API Security

- Always use HTTPS
- Validate SSL certificates
- Implement token refresh mechanism
- Use secure headers

## Documentation

### Dart Doc Comments

```dart
/// Logs in the user with email and password.
///
/// [email] - The user's email address
/// [password] - The user's password
///
/// Returns a [LoginResponse] on success.
/// Throws [DioException] on network error.
Future<LoginResponse> login(String email, String password) async {
  // Implementation
}
```

### Code Comments

```dart
// Only comment WHY, not WHAT
// ✓ Good
// We need to debounce search to avoid excessive API calls
debounce(() => searchUsers(query), duration: 500.ms);

// ✗ Bad
// Create a debounced search function
debounce(() => searchUsers(query), duration: 500.ms);
```

## Common Tasks

### Change Theme Colors

Edit `lib/config/theme/app_theme.dart`:

```dart
static const Color primaryColor = Color(0xFF1E88E5);
static const Color accentColor = Color(0xFF7C3AED);
```

### Add New Route

Edit `lib/config/router/app_router.dart`:

```dart
GoRoute(
  path: '/new-screen',
  name: 'new-screen',
  builder: (context, state) => const NewScreen(),
),
```

### Add Package

1. Update `pubspec.yaml`
2. Run `flutter pub get`
3. Import in your code
4. Regenerate code if needed

### Format Code

```bash
# Format all dart files
dart format lib/

# Format and fix issues
dart fix --apply
```

## Git Workflow

### Commit Message Format

```
feat: Add new feature
fix: Fix bug
docs: Update documentation
style: Code style changes
refactor: Refactor code
test: Add tests
chore: Maintenance tasks
```

### Branch Naming

```
feature/feature-name
bugfix/bug-name
docs/documentation-name
```

## Resources

- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Riverpod Guide](https://riverpod.dev)
- [Material Design](https://material.io/design)

## Questions?

For questions or clarifications, refer to:
1. Project README.md
2. SETUP.md
3. Code comments and documentation
4. Flutter and Dart official documentation
