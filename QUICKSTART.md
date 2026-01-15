# TicketBox Flutter - Quick Start Guide

Get the TicketBox app running in minutes!

## 📋 Prerequisites

- Flutter SDK 3.10+ installed
- Dart SDK 3.0+ (included with Flutter)
- A code editor (VS Code, Android Studio, Xcode)
- Android Emulator / iOS Simulator or physical device

## 🚀 Quick Setup (5 minutes)

### Step 1: Navigate to Project
```bash
cd /Users/chathuramanohara/Documents/Windows\ Drive/Learn\ Projects/ticketbox
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Generate Code
```bash
flutter pub run build_runner build
```

### Step 4: Run App
```bash
flutter run
```

## 🎯 What You'll See

1. **Splash Screen** - TicketBox logo appears for 2 seconds
2. **Welcome Screen** - "Tickets? Sorted." with Get Started button
3. **Login Screen** - Email/password fields and social login buttons
4. **OTP Screen** - 6-digit code verification with numeric keypad

## 📱 Testing the Screens

### Login Screen
- **Email**: Any email format (e.g., test@example.com)
- **Password**: Any password (6+ characters)
- **Social Login**: Click Google/Apple (shows OTP screen)

### OTP Verification Screen
- **Phone**: +94 71 556 7888 (pre-filled)
- **OTP**: Use numpad to enter 6 digits
- **Resend**: Available after 30-second countdown

## 🔧 Project Structure

```
lib/
├── main.dart                    # App entry point
├── config/
│   ├── router/                  # Navigation routes
│   └── theme/                   # App styling
├── core/
│   ├── models/                  # Data models
│   ├── network/                 # API client & services
│   ├── repositories/            # Data layer
│   ├── storage/                 # Local storage
│   ├── utils/                   # Helper utilities
│   ├── constants/               # App constants & enums
│   ├── exceptions/              # Exception handling
│   └── widgets/                 # Reusable widgets
└── features/
    └── auth/
        ├── providers/           # State management (Riverpod)
        └── screens/             # UI screens
```

## 💾 Key Files

| File | Purpose |
|------|---------|
| `pubspec.yaml` | Dependencies and configuration |
| `lib/main.dart` | App initialization |
| `lib/config/router/app_router.dart` | Route definitions |
| `lib/config/theme/app_theme.dart` | Theme and colors |
| `lib/core/network/dio_client.dart` | HTTP client setup |
| `lib/core/network/auth_api_service.dart` | API endpoints |
| `lib/features/auth/providers/auth_provider.dart` | Auth state |

## 🌐 API Configuration

### Update API URL
Edit `lib/core/network/dio_client.dart`:
```dart
static const String baseUrl = 'https://your-api.com/v1';
```

### Example API Endpoints
```
POST   /auth/login              ← Email login
POST   /auth/social-login       ← Google/Apple login
POST   /auth/send-otp           ← Send OTP code
POST   /auth/verify-otp         ← Verify OTP
POST   /auth/resend-otp         ← Resend OTP
```

## 🎨 Customize

### Change Colors
Edit `lib/config/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF1E88E5);    // Blue
static const Color accentColor = Color(0xFF7C3AED);      // Purple
```

### Add Routes
Edit `lib/config/router/app_router.dart`:
```dart
GoRoute(
  path: '/new-screen',
  name: 'new-screen',
  builder: (context, state) => const NewScreen(),
),
```

## 🐛 Troubleshooting

### Build Runner Fails
```bash
flutter pub run build_runner clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Hot Reload Issues
Press `Ctrl+Shift+F5` (or `Cmd+Shift+F5`) to restart the app.

### Dependency Conflicts
```bash
flutter pub upgrade
flutter pub get
```

## 📚 Documentation

- **README.md** - Full project documentation
- **SETUP.md** - Detailed setup instructions
- **DEVELOPMENT.md** - Development guidelines & best practices

## 🎓 Next Steps

1. ✅ Run the app
2. 📋 Review the screen implementations
3. 🔄 Understand the state management (Riverpod)
4. 🌐 Configure your API base URL
5. 🚀 Add new screens and features

## 💡 Tips

- **Hot Reload**: Save file to see changes instantly (Ctrl+S)
- **Debug Console**: View logs and API requests in terminal
- **Flutter DevTools**: Excellent for debugging state and performance
- **VS Code Extension**: Install "Flutter" extension for better DX

## 🆘 Need Help?

1. Check `README.md` for detailed documentation
2. Review `DEVELOPMENT.md` for coding guidelines
3. Check Flutter/Dart official docs
4. Review code comments in source files

## 📦 Project Dependencies

### Key Packages
- **flutter_riverpod** - State management
- **go_router** - Navigation
- **dio** & **retrofit** - API communication
- **google_fonts** - Typography
- **json_serializable** - JSON conversion
- **shared_preferences** - Local storage

## 🔐 Security Notes

- API tokens are stored securely
- All HTTP requests use interceptors
- Input validation on all forms
- Error handling for network issues

---

**Happy coding! 🎉**

For more details, see the full documentation files.
