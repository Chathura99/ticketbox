# TicketBox - Flutter Ticket Booking App

A Flutter application for booking and managing tickets with social login and OTP verification. Built with Riverpod for state management and Retrofit for API communication.

## Features

- **Authentication Screens**
  - Welcome screen with app introduction
  - Email/Password login
  - Social login (Google, Apple)
  - OTP verification with resend functionality
  
- **State Management**
  - Riverpod for reactive state management
  - AuthProvider for authentication state
  - OtpProvider for OTP verification flow

- **Networking**
  - Dio HTTP client with interceptors
  - Retrofit for API service definition
  - Built-in request/response logging
  - Error handling and timeout management

- **UI/UX**
  - Material Design 3
  - Custom theme with light and dark modes
  - Responsive design
  - Smooth animations and transitions

## Project Structure

```
lib/
├── config/
│   ├── router/
│   │   └── app_router.dart          # GoRouter configuration
│   └── theme/
│       └── app_theme.dart            # App theming and styling
├── core/
│   ├── models/
│   │   └── auth_models.dart         # API request/response models
│   ├── network/
│   │   ├── dio_client.dart          # Dio HTTP client setup
│   │   └── auth_api_service.dart    # Retrofit API service
│   └── repositories/
│       └── auth_repository.dart     # Data repository layer
├── features/
│   └── auth/
│       ├── providers/
│       │   ├── auth_provider.dart   # Authentication state management
│       │   └── otp_provider.dart    # OTP state management
│       └── screens/
│           ├── splash_screen.dart
│           ├── welcome_screen.dart
│           ├── login_screen.dart
│           └── otp_verification_screen.dart
└── main.dart                         # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK (3.0.0 or higher)
- IDE (VS Code, Android Studio, or Xcode)

### Installation

1. **Clone or extract the project**
   ```bash
   cd ticketbox
   ```

2. **Get Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (JSON serialization and Retrofit)**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Key Dependencies

### State Management
- `flutter_riverpod: ^2.4.0` - Reactive state management
- `riverpod_generator: ^2.3.0` - Code generation support

### Networking
- `dio: ^5.3.0` - HTTP client
- `retrofit: ^4.1.0` - Type-safe REST client
- `logger: ^2.1.0` - Logging utility

### Navigation
- `go_router: ^10.2.0` - Declarative routing

### UI
- `google_fonts: ^6.1.0` - Google Fonts support
- `cupertino_icons: ^1.0.2` - iOS style icons

### Serialization
- `json_serializable: ^6.7.0` - JSON serialization
- `json_annotation: ^4.8.1` - JSON annotations

### Utilities
- `intl: ^0.18.1` - Internationalization
- `connectivity_plus: ^5.0.1` - Network connectivity

## API Integration

### Update API Base URL

Edit `lib/core/network/dio_client.dart`:

```dart
static const String baseUrl = 'https://your-api.com/v1';
```

### API Endpoints Used

The app expects the following API endpoints:

```
POST   /auth/login              - Email/password login
POST   /auth/social-login       - Social provider login
POST   /auth/send-otp           - Send OTP to phone
POST   /auth/verify-otp         - Verify OTP
POST   /auth/resend-otp         - Resend OTP
GET    /user/profile            - Get user profile
POST   /auth/logout             - Logout user
```

### Request/Response Models

All models are defined in `lib/core/models/auth_models.dart` and include:
- `LoginRequest` / `LoginResponse`
- `VerifyOtpRequest` / `VerifyOtpResponse`
- `SendOtpRequest` / `SendOtpResponse`
- `SocialLoginRequest`
- `User`

## Authentication Flow

### Email/Password Login
1. User enters email and password
2. `AuthNotifier.login()` is called
3. API sends login request
4. Token and user data are stored in state
5. Navigation to home screen

### Social Login
1. User taps social provider button
2. Social provider SDK authentication
3. `AuthNotifier.socialLogin()` is called with provider token
4. Same as above

### OTP Verification
1. User navigates to OTP screen
2. `OtpNotifier.sendOtp()` sends code to phone
3. User enters 6-digit code
4. `OtpNotifier.verifyOtp()` verifies the code
5. Success updates state and allows navigation

## State Management

### Using Auth State

```dart
final authState = ref.watch(authProvider);

if (authState.isLoading) {
  // Show loading indicator
}

if (authState.isAuthenticated) {
  // User is logged in
  final user = authState.user;
}

if (authState.error != null) {
  // Show error message
}
```

### Triggering Authentication

```dart
// Login
ref.read(authProvider.notifier).login(email, password);

// Social login
ref.read(authProvider.notifier).socialLogin('google', token);

// Logout
ref.read(authProvider.notifier).logout();
```

## Customization

### Theme Colors

Edit `lib/config/theme/app_theme.dart`:

```dart
static const Color primaryColor = Color(0xFF1E88E5);
static const Color accentColor = Color(0xFF7C3AED);
static const Color errorColor = Color(0xFFD32F2F);
```

### Fonts

Update `pubspec.yaml` fonts section and import from `google_fonts`:

```dart
import 'package:google_fonts/google_fonts.dart';
```

### Navigation Routes

Add new routes in `lib/config/router/app_router.dart`:

```dart
GoRoute(
  path: '/new-screen',
  name: 'new-screen',
  builder: (context, state) => const NewScreen(),
),
```

## Development Workflow

### Code Generation

When modifying models or API service definitions:

```bash
# Watch mode for continuous generation
flutter pub run build_runner watch

# Single build
flutter pub run build_runner build
```

### Debugging

The app includes logging via the Logger package. Enable detailed logging in `dio_client.dart`.

## Build & Release

### Android

```bash
flutter build apk
flutter build appbundle
```

### iOS

```bash
flutter build ios
flutter build ipa
```

## Future Enhancements

- [ ] Home screen with ticket listing
- [ ] Ticket booking flow
- [ ] Payment integration
- [ ] User profile management
- [ ] Ticket booking history
- [ ] Push notifications
- [ ] Offline support with local caching
- [ ] Multi-language support

## Troubleshooting

### Build Runner Issues

```bash
# Clean and regenerate
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Dependency Conflicts

```bash
# Get latest compatible versions
flutter pub upgrade
```

### Hot Reload Issues

```bash
# Stop and restart the app
flutter run
```

## Contributing

1. Create feature branches
2. Follow Dart/Flutter style guide
3. Test thoroughly
4. Submit pull requests

## License

This project is licensed under the MIT License.

## Support

For issues or questions, please contact the development team.
