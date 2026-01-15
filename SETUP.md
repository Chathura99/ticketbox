# TicketBox Flutter Project - Setup Guide

This guide provides detailed instructions for setting up and running the TicketBox Flutter project.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Project Setup](#project-setup)
3. [Code Generation](#code-generation)
4. [Running the App](#running-the-app)
5. [Project Architecture](#project-architecture)
6. [Key Features](#key-features)
7. [API Configuration](#api-configuration)
8. [Debugging](#debugging)

## Prerequisites

### Required Software

- **Flutter SDK**: 3.10.0 or higher
- **Dart SDK**: 3.0.0 or higher (comes with Flutter)
- **Java Development Kit (JDK)**: 11 or higher (for Android)
- **Xcode**: 14.0 or higher (for iOS on macOS)

### Installation

#### Flutter

1. Download Flutter SDK from [flutter.dev](https://flutter.dev/docs/get-started/install)
2. Extract the archive to a suitable location
3. Add Flutter to your PATH:
   ```bash
   export PATH="$PATH:`<path-to-flutter-sdk>/bin`"
   ```
4. Run `flutter doctor` to verify installation

#### Verify Installation

```bash
flutter --version
dart --version
flutter doctor
```

## Project Setup

### Step 1: Navigate to Project Directory

```bash
cd /Users/chathuramanohara/Documents/Windows\ Drive/Learn\ Projects/ticketbox
```

### Step 2: Get Dependencies

```bash
flutter pub get
```

This will download all the required packages specified in `pubspec.yaml`.

### Step 3: Verify Project Structure

The project is organized as follows:

```
ticketbox/
├── lib/
│   ├── config/
│   │   ├── router/
│   │   │   └── app_router.dart
│   │   └── theme/
│   │       └── app_theme.dart
│   ├── core/
│   │   ├── models/
│   │   │   ├── auth_models.dart
│   │   │   └── auth_models.g.dart
│   │   ├── network/
│   │   │   ├── dio_client.dart
│   │   │   ├── auth_api_service.dart
│   │   │   └── auth_api_service.g.dart
│   │   └── repositories/
│   │       └── auth_repository.dart
│   ├── features/
│   │   └── auth/
│   │       ├── providers/
│   │       │   ├── auth_provider.dart
│   │       │   └── otp_provider.dart
│   │       └── screens/
│   │           ├── splash_screen.dart
│   │           ├── welcome_screen.dart
│   │           ├── login_screen.dart
│   │           └── otp_verification_screen.dart
│   └── main.dart
├── pubspec.yaml
├── pubspec.lock
├── README.md
├── SETUP.md (this file)
├── analysis_options.yaml
└── .gitignore
```

## Code Generation

### About Generated Files

This project uses code generation for:
- **JSON Serialization**: Converting JSON to/from Dart objects
- **API Service**: Type-safe REST API client with Retrofit

### Generated Files

The following files are auto-generated and should NOT be manually edited:

- `lib/core/models/auth_models.g.dart` - JSON serialization
- `lib/core/network/auth_api_service.g.dart` - Retrofit API service

### Running Code Generation

#### Option 1: Build Once

```bash
flutter pub run build_runner build
```

#### Option 2: Watch Mode (Recommended for Development)

```bash
flutter pub run build_runner watch
```

This command watches for changes and automatically regenerates code.

#### Option 3: Force Rebuild

If you encounter issues, force a clean rebuild:

```bash
flutter pub run build_runner clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### When to Regenerate

Run code generation whenever you:
- Add new models to `auth_models.dart`
- Modify existing model annotations
- Add new API endpoints to `auth_api_service.dart`
- Update JSON field names

## Running the App

### Prerequisites for Running

1. Code generation completed (see above)
2. Android Emulator/iOS Simulator running OR physical device connected
3. API base URL configured (see [API Configuration](#api-configuration))

### Check Connected Devices

```bash
flutter devices
```

### Run on Default Device

```bash
flutter run
```

### Run on Specific Device

```bash
flutter run -d <device-id>
```

### Run in Release Mode

```bash
flutter run --release
```

### Run in Profile Mode (Performance)

```bash
flutter run --profile
```

## Project Architecture

### 1. **Layers**

The project follows a clean architecture pattern:

```
Presentation Layer (UI)
        ↓
State Management Layer (Riverpod)
        ↓
Data Layer (Repositories)
        ↓
Network Layer (API & Networking)
```

### 2. **Folder Structure**

- **`lib/config/`**: App-level configuration
  - `router/` - Route definitions
  - `theme/` - Theme and styling

- **`lib/core/`**: Core application logic
  - `models/` - Data models and serialization
  - `network/` - HTTP client and API services
  - `repositories/` - Data access and business logic

- **`lib/features/`**: Feature modules
  - `auth/` - Authentication feature
    - `providers/` - State management
    - `screens/` - UI screens

### 3. **State Management (Riverpod)**

Providers are defined in `lib/features/auth/providers/`:

```dart
// Watching state
final authState = ref.watch(authProvider);

// Calling methods
ref.read(authProvider.notifier).login(email, password);
```

### 4. **Networking**

The networking layer uses:
- **Dio**: HTTP client with interceptors
- **Retrofit**: Type-safe API client
- **JSON Serializable**: Automatic JSON conversion

## Key Features

### Authentication Screens

1. **Splash Screen**
   - Initial app screen
   - Auto-navigates to welcome screen

2. **Welcome Screen**
   - App introduction
   - Get started button

3. **Login Screen**
   - Email/password input
   - Social login buttons (Google, Apple)
   - Forgot password link
   - Sign up navigation

4. **OTP Verification Screen**
   - 6-digit OTP input
   - Numeric keypad
   - Resend OTP with countdown
   - Verification status

### State Management

#### AuthProvider

Manages authentication state:

```dart
class AuthState {
  final bool isLoading;
  final User? user;
  final String? token;
  final String? error;
  final bool isAuthenticated;
}
```

Methods:
- `login(email, password)` - Email login
- `socialLogin(provider, token)` - Social login
- `logout()` - User logout

#### OtpProvider

Manages OTP verification state:

```dart
class OtpState {
  final bool isLoading;
  final String? phone;
  final bool otpSent;
  final bool isVerifying;
  final bool verified;
  final String? error;
  final int resendCountdown;
}
```

Methods:
- `sendOtp(phone)` - Send OTP
- `verifyOtp(otp)` - Verify OTP
- `resendOtp()` - Resend OTP

## API Configuration

### Update Base URL

Edit `lib/core/network/dio_client.dart`:

```dart
class DioClient {
  static const String baseUrl = 'https://your-api.com/v1';
  // ... rest of the code
}
```

### API Endpoints

The app expects these endpoints:

```
Authentication:
POST   /auth/login              - Login with email/password
POST   /auth/social-login       - Login with social provider
POST   /auth/send-otp           - Send OTP code
POST   /auth/verify-otp         - Verify OTP
POST   /auth/resend-otp         - Resend OTP
POST   /auth/logout             - User logout

User:
GET    /user/profile            - Get current user profile
```

### Request Models

```dart
// Login
LoginRequest {
  email: String,
  password: String
}

// Social Login
SocialLoginRequest {
  provider: String ('google', 'apple', etc.),
  token: String
}

// Send OTP
SendOtpRequest {
  phone: String
}

// Verify OTP
VerifyOtpRequest {
  phone: String,
  otp: String (6 digits)
}
```

### Response Models

```dart
// Login Response
LoginResponse {
  token: String,
  user: User
}

// User
User {
  id: String,
  email: String,
  firstName: String?,
  lastName: String?,
  phone: String?,
  profileImage: String?,
  createdAt: DateTime?
}

// OTP Response
SendOtpResponse {
  success: bool,
  message: String
}

VerifyOtpResponse {
  verified: bool,
  token: String?,
  user: User?
}
```

### Adding Authentication Token

After login, the token is automatically used in subsequent requests. To manually set the token:

```dart
final dioClient = DioClient();
dioClient.setAuthToken(token);

// To remove token
dioClient.removeAuthToken();
```

## Debugging

### Enable Verbose Logging

The app includes detailed HTTP logging. Logs appear in the console with:
- Request method and URL
- Request headers and body
- Response status and data
- Error details

### Flutter DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

Then run the app with:

```bash
flutter run
```

In VS Code, you can also use the built-in Debug panel.

### Common Issues

#### 1. Build Runner Fails

```bash
flutter pub run build_runner clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 2. Dependency Conflicts

```bash
flutter pub upgrade
flutter pub get
```

#### 3. Generated Files Not Updating

- Make sure code generation is complete
- Use `--delete-conflicting-outputs` flag
- Check file paths in `pubspec.yaml`

#### 4. API Connection Issues

- Verify base URL is correct
- Check internet connection
- Review error logs in console
- Test API endpoints with Postman

### Hot Reload vs Hot Restart

- **Hot Reload** (Ctrl+S / Cmd+S): Fast reload of code changes
- **Hot Restart** (Ctrl+Shift+F5): Full restart with state reset
- **Full Restart**: `flutter run` again

Use hot restart after:
- Changing providers
- Modifying models
- Changing routing

## Next Steps

1. **Configure API**: Update the base URL in `dio_client.dart`
2. **Implement Home Screen**: Add home screen after authentication
3. **Add More Features**: Extend with additional screens and functionality
4. **Testing**: Write unit and widget tests
5. **Release**: Build APK/IPA for distribution

## Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Riverpod Documentation](https://riverpod.dev)
- [Dio Documentation](https://pub.dev/packages/dio)
- [Retrofit Documentation](https://pub.dev/packages/retrofit)
- [Go Router Documentation](https://pub.dev/packages/go_router)

## Support & Troubleshooting

For detailed troubleshooting, check:
1. `flutter doctor` output
2. Console/Terminal error messages
3. Xcode/Android Studio build logs
4. Dart Analysis output

## License

MIT License - See LICENSE file for details
