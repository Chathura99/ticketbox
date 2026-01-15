/// App constants
class AppConstants {
  // Prevent instantiation
  AppConstants._();

  // API Configuration
  static const String apiBaseUrl = 'https://api.example.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration apiConnectTimeout = Duration(seconds: 30);
  static const Duration apiReceiveTimeout = Duration(seconds: 30);
  static const Duration apiSendTimeout = Duration(seconds: 30);

  // App Configuration
  static const String appName = 'TicketBox';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Feature Flags
  static const bool enableLogging = true;
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;
  static const int otpLength = 6;

  // Duration Constants
  static const Duration otpResendDuration = Duration(seconds: 30);
  static const Duration debounceDelay = Duration(milliseconds: 500);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration snackbarDuration = Duration(seconds: 2);
  static const Duration errorSnackbarDuration = Duration(seconds: 3);

  // Pagination
  static const int pageSize = 20;
  static const int initialPage = 1;

  // Cache Configuration
  static const int cacheMaxAge = 3600; // 1 hour in seconds
  static const int maxCacheSize = 100;

  // Error Messages
  static const String genericErrorMessage = 'An error occurred. Please try again.';
  static const String networkErrorMessage = 'No internet connection. Please check your connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String validationErrorMessage = 'Please check your input and try again.';

  // Success Messages
  static const String loginSuccessMessage = 'Login successful!';
  static const String logoutSuccessMessage = 'Logged out successfully.';
  static const String otpVerifiedMessage = 'OTP verified successfully!';
  static const String updateSuccessMessage = 'Updated successfully.';

  // Regular Expressions
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final RegExp phoneRegex = RegExp(r'^[0-9+\-() ]+$');

  static final RegExp urlRegex = RegExp(
    r'^https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)$',
  );

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String phoneNumberKey = 'phone_number';
  static const String firstLaunchKey = 'first_launch';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';

  // Social Login Providers
  static const String googleProvider = 'google';
  static const String appleProvider = 'apple';
  static const String facebookProvider = 'facebook';
}

/// Authentication status enum
enum AuthStatus {
  initial,
  authenticating,
  authenticated,
  unauthenticated,
  error,
}

/// User role enum
enum UserRole {
  user,
  admin,
  vendor,
  moderator,
}

/// Ticket status enum
enum TicketStatus {
  available,
  pending,
  confirmed,
  used,
  expired,
  cancelled,
}

/// Event category enum
enum EventCategory {
  music,
  sports,
  theater,
  cinema,
  conference,
  workshop,
  other,
}

/// Payment status enum
enum PaymentStatus {
  pending,
  processing,
  completed,
  failed,
  refunded,
  cancelled,
}

/// Order status enum
enum OrderStatus {
  pending,
  confirmed,
  processing,
  completed,
  cancelled,
  failed,
}

/// Notification type enum
enum NotificationType {
  info,
  success,
  warning,
  error,
  booking,
  payment,
  promotion,
}

/// Sort order enum
enum SortOrder {
  ascending,
  descending,
}

/// Filter type enum
enum FilterType {
  category,
  priceRange,
  date,
  rating,
  status,
}

extension AuthStatusExtension on AuthStatus {
  bool get isAuthenticated => this == AuthStatus.authenticated;
  bool get isAuthenticating => this == AuthStatus.authenticating;
  bool get isUnauthenticated => this == AuthStatus.unauthenticated;
  bool get isError => this == AuthStatus.error;
}

extension TicketStatusExtension on TicketStatus {
  String get displayName {
    switch (this) {
      case TicketStatus.available:
        return 'Available';
      case TicketStatus.pending:
        return 'Pending';
      case TicketStatus.confirmed:
        return 'Confirmed';
      case TicketStatus.used:
        return 'Used';
      case TicketStatus.expired:
        return 'Expired';
      case TicketStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get isActive => this == TicketStatus.available || this == TicketStatus.confirmed;
}

extension EventCategoryExtension on EventCategory {
  String get displayName {
    switch (this) {
      case EventCategory.music:
        return 'Music';
      case EventCategory.sports:
        return 'Sports';
      case EventCategory.theater:
        return 'Theater';
      case EventCategory.cinema:
        return 'Cinema';
      case EventCategory.conference:
        return 'Conference';
      case EventCategory.workshop:
        return 'Workshop';
      case EventCategory.other:
        return 'Other';
    }
  }

  String get icon {
    switch (this) {
      case EventCategory.music:
        return '🎵';
      case EventCategory.sports:
        return '⚽';
      case EventCategory.theater:
        return '🎭';
      case EventCategory.cinema:
        return '🎬';
      case EventCategory.conference:
        return '📊';
      case EventCategory.workshop:
        return '🛠️';
      case EventCategory.other:
        return '📌';
    }
  }
}

extension PaymentStatusExtension on PaymentStatus {
  String get displayName {
    switch (this) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.processing:
        return 'Processing';
      case PaymentStatus.completed:
        return 'Completed';
      case PaymentStatus.failed:
        return 'Failed';
      case PaymentStatus.refunded:
        return 'Refunded';
      case PaymentStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get isComplete =>
      this == PaymentStatus.completed || this == PaymentStatus.refunded;
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.completed:
        return 'Completed';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.failed:
        return 'Failed';
    }
  }

  bool get isActive =>
      this != OrderStatus.cancelled && this != OrderStatus.failed;
}
