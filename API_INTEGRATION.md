# API Integration Guide for TicketBox

This guide explains how the app communicates with the backend API.

## 🏗️ Architecture Overview

```
UI Layer (Screens)
    ↓ (uses)
State Layer (Providers/Riverpod)
    ↓ (calls)
Repository Layer
    ↓ (uses)
API Service Layer (Retrofit)
    ↓ (uses)
HTTP Client Layer (Dio)
    ↓
Backend API
```

## 📡 Network Layer Components

### 1. Dio Client (`lib/core/network/dio_client.dart`)

Handles HTTP communication with logging and interceptors.

**Features:**
- Automatic request/response logging
- Error handling and retry logic
- Timeout configuration
- Bearer token authentication

**Configuration:**
```dart
class DioClient {
  static const String baseUrl = 'https://api.example.com/v1';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
}
```

**Usage:**
```dart
final dio = DioClient().dio;
// or
final dio = ref.watch(dioProvider); // In Riverpod
```

### 2. API Service (`lib/core/network/auth_api_service.dart`)

Defines API endpoints using Retrofit for type-safe API calls.

**Available Endpoints:**
```dart
// Authentication
POST /auth/login
POST /auth/social-login
POST /auth/logout

// OTP
POST /auth/send-otp
POST /auth/verify-otp
POST /auth/resend-otp

// User
GET /user/profile
```

### 3. Repository Layer (`lib/core/repositories/auth_repository.dart`)

Acts as an intermediary between API service and state management.

**Responsibilities:**
- Error handling
- Data transformation
- Caching logic
- Business logic

## 🔐 Authentication Flow

### Email/Password Login

```
1. User enters email & password
   ↓
2. LoginScreen calls AuthNotifier.login(email, password)
   ↓
3. AuthNotifier calls AuthRepository.login()
   ↓
4. AuthRepository calls AuthApiService.login(LoginRequest)
   ↓
5. Dio makes POST request to /auth/login
   ↓
6. Server returns LoginResponse with token and user
   ↓
7. Token stored in AuthState and LocalStorage
   ↓
8. Token automatically used in future requests (Authorization header)
```

**Request:**
```dart
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "phone": "+94715567888",
    "profileImage": "https://...",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

### Social Login

```
1. User taps Google/Apple button
   ↓
2. Social SDK handles authentication
   ↓
3. Returns social provider token
   ↓
4. LoginScreen calls AuthNotifier.socialLogin(provider, token)
   ↓
5. Rest follows same flow as email login
```

**Request:**
```dart
POST /auth/social-login
Content-Type: application/json

{
  "provider": "google",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### OTP Verification

```
1. User navigates to OTP screen with phone number
   ↓
2. OtpNotifier.sendOtp(phone) is called
   ↓
3. Server sends OTP code via SMS
   ↓
4. User enters 6-digit code
   ↓
5. OtpNotifier.verifyOtp(otp) is called
   ↓
6. Server verifies code and returns token
   ↓
7. User logged in
```

**Send OTP Request:**
```dart
POST /auth/send-otp
Content-Type: application/json

{
  "phone": "+94715567888"
}
```

**Send OTP Response:**
```json
{
  "success": true,
  "message": "OTP sent successfully"
}
```

**Verify OTP Request:**
```dart
POST /auth/verify-otp
Content-Type: application/json

{
  "phone": "+94715567888",
  "otp": "123456"
}
```

**Verify OTP Response:**
```json
{
  "verified": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    ...
  }
}
```

## 🔄 Request/Response Models

### Login Models

```dart
// Request
class LoginRequest {
  final String email;
  final String password;
}

// Response
class LoginResponse {
  final String token;
  final User user;
}
```

### User Model

```dart
class User {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? profileImage;
  final DateTime? createdAt;
}
```

### OTP Models

```dart
// Send OTP Request
class SendOtpRequest {
  final String phone;
}

// Send OTP Response
class SendOtpResponse {
  final bool success;
  final String message;
}

// Verify OTP Request
class VerifyOtpRequest {
  final String phone;
  final String otp;
}

// Verify OTP Response
class VerifyOtpResponse {
  final bool verified;
  final String? token;
  final User? user;
}
```

## 🔑 Authentication Token Management

### Token Storage

```dart
// Save token after login
final token = response.token;
final localStorage = LocalStorageService();
await localStorage.saveAuthToken(token);

// Get token
String? token = localStorage.getAuthToken();

// Clear token on logout
await localStorage.clearAuthToken();
```

### Automatic Token Inclusion

Tokens are automatically included in all requests:

```dart
// In DioClient
void setAuthToken(String token) {
  dio.options.headers['Authorization'] = 'Bearer $token';
}

// Example request header:
// Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## ❌ Error Handling

### Error Response Format

```json
{
  "statusCode": 400,
  "message": "Invalid email or password",
  "errors": {
    "email": "Email not found",
    "password": "Password is incorrect"
  },
  "timestamp": "2024-01-15T10:30:00Z"
}
```

### Error Handling in Code

```dart
try {
  final response = await _authRepository.login(email, password);
  // Success handling
} on NetworkException catch (e) {
  // Network-related errors
  print('Network Error: ${e.message}');
} on AuthException catch (e) {
  // Auth-specific errors
  print('Auth Error: ${e.message}');
} catch (e) {
  // Generic errors
  print('Error: $e');
}
```

### Common HTTP Status Codes

| Code | Meaning | Action |
|------|---------|--------|
| 200 | OK | Request succeeded |
| 400 | Bad Request | Validate input |
| 401 | Unauthorized | Refresh/re-login |
| 403 | Forbidden | User lacks permission |
| 404 | Not Found | Resource doesn't exist |
| 422 | Validation Failed | Check field errors |
| 500 | Server Error | Retry or contact support |
| 503 | Service Unavailable | Server is down |

## 🔌 Adding New API Endpoints

### Step 1: Update Models

```dart
// lib/core/models/auth_models.dart

@JsonSerializable()
class BookEventRequest {
  final String eventId;
  final int quantity;

  BookEventRequest({
    required this.eventId,
    required this.quantity,
  });

  factory BookEventRequest.fromJson(Map<String, dynamic> json) =>
      _$BookEventRequestFromJson(json);
  Map<String, dynamic> toJson() => _$BookEventRequestToJson(this);
}
```

### Step 2: Add API Method

```dart
// lib/core/network/auth_api_service.dart

@RestApi()
abstract class AuthApiService {
  // ... existing methods
  
  @POST('/events/book')
  Future<BookingResponse> bookEvent(@Body() BookEventRequest request);
}
```

### Step 3: Add Repository Method

```dart
// lib/core/repositories/auth_repository.dart

Future<BookingResponse> bookEvent(BookEventRequest request) async {
  try {
    return await _apiService.bookEvent(request);
  } catch (e) {
    rethrow;
  }
}
```

### Step 4: Add State Management

```dart
// lib/features/booking/providers/booking_provider.dart

class BookingNotifier extends StateNotifier<BookingState> {
  final AuthRepository _authRepository;

  BookingNotifier(this._authRepository) : super(BookingState());

  Future<void> bookEvent(String eventId, int quantity) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final request = BookEventRequest(
        eventId: eventId,
        quantity: quantity,
      );
      final response = await _authRepository.bookEvent(request);
      state = state.copyWith(
        isLoading: false,
        booking: response.booking,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}
```

### Step 5: Regenerate Code

```bash
flutter pub run build_runner build
```

## 🚀 Testing API Integration

### Manual Testing

1. **Test Login**
   - Email: `test@example.com`
   - Password: `password123`
   - Expected: Token received and stored

2. **Test OTP**
   - Phone: `+94715567888`
   - OTP: `123456`
   - Expected: Verification successful

3. **Test Error Cases**
   - Wrong password
   - Invalid email
   - Network timeout
   - Server errors

### Using Postman

1. Create POST request to `https://api.example.com/v1/auth/login`
2. Add header: `Content-Type: application/json`
3. Add body:
   ```json
   {
     "email": "test@example.com",
     "password": "password123"
   }
   ```
4. Send and verify response

## 🔍 Debugging

### View API Logs

Enable verbose logging in `lib/core/network/dio_client.dart`:

```dart
// Already enabled by default
// Look for logs like:
// 📤 Request: POST /auth/login
// 📥 Response: 200 /auth/login
// ❌ Error: [Error message]
```

### Use Flutter DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

Then run app and inspect network requests.

### Check Local Storage

```dart
final storage = LocalStorageService();
final token = storage.getAuthToken();
print('Token: $token');
```

## 📋 Checklist for API Integration

- [ ] Update `baseUrl` in `DioClient`
- [ ] Define all request/response models
- [ ] Create API service methods using Retrofit
- [ ] Implement repository methods
- [ ] Create state management providers
- [ ] Handle errors appropriately
- [ ] Test with actual API
- [ ] Verify token persistence
- [ ] Test error scenarios
- [ ] Monitor API logs

## 📚 Related Documentation

- **README.md** - Project overview
- **DEVELOPMENT.md** - Development guidelines
- **SETUP.md** - Detailed setup instructions
- **QUICKSTART.md** - Quick start guide

## 🆘 Troubleshooting

### "Connection refused"
- Check API base URL is correct
- Verify API server is running
- Check firewall/network settings

### "401 Unauthorized"
- Token might be expired
- Try logging in again
- Check token is properly stored

### "JSON parsing error"
- Verify response format matches models
- Check JSON serialization is generated
- Run code generation: `flutter pub run build_runner build`

### "CORS errors"
- Configure server to allow client origin
- Check API server CORS settings

---

**Last Updated**: January 15, 2026

For more information, refer to the main documentation files.
