import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local storage service for caching data
class LocalStorageService {

  factory LocalStorageService() => _instance;

  LocalStorageService._();
  static const String _authTokenKey = 'auth_token';
  static const String _userKey = 'user';
  static const String _phoneKey = 'phone_number';
  static const String _firstLaunchKey = 'first_launch';

  late final SharedPreferences _prefs;
  
  static final LocalStorageService _instance = LocalStorageService._();

  /// Initialize the service
  static Future<LocalStorageService> init() async {
    _instance._prefs = await SharedPreferences.getInstance();
    return _instance;
  }

  /// ============ Auth Token ============
  
  /// Save authentication token
  Future<bool> saveAuthToken(String token) async {
    try {
      return await _prefs.setString(_authTokenKey, token);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving auth token: $e');
      }
      return false;
    }
  }

  /// Get authentication token
  String? getAuthToken() {
    try {
      return _prefs.getString(_authTokenKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting auth token: $e');
      }
      return null;
    }
  }

  /// Clear authentication token
  Future<bool> clearAuthToken() async {
    try {
      return await _prefs.remove(_authTokenKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing auth token: $e');
      }
      return false;
    }
  }

  /// Check if token exists
  bool hasAuthToken() {
    try {
      return _prefs.containsKey(_authTokenKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error checking auth token: $e');
      }
      return false;
    }
  }

  /// ============ User Data ============
  
  /// Save user data
  Future<bool> saveUserData(Map<String, dynamic> userData) async {
    try {
      final jsonString = jsonEncode(userData);
      return await _prefs.setString(_userKey, jsonString);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving user data: $e');
      }
      return false;
    }
  }

  /// Get user data
  Map<String, dynamic>? getUserData() {
    try {
      final jsonString = _prefs.getString(_userKey);
      if (jsonString == null) {
        return null;
      }
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting user data: $e');
      }
      return null;
    }
  }

  /// Clear user data
  Future<bool> clearUserData() async {
    try {
      return await _prefs.remove(_userKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing user data: $e');
      }
      return false;
    }
  }

  /// ============ Phone Number ============
  
  /// Save phone number
  Future<bool> savePhoneNumber(String phone) async {
    try {
      return await _prefs.setString(_phoneKey, phone);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving phone number: $e');
      }
      return false;
    }
  }

  /// Get phone number
  String? getPhoneNumber() {
    try {
      return _prefs.getString(_phoneKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting phone number: $e');
      }
      return null;
    }
  }

  /// Clear phone number
  Future<bool> clearPhoneNumber() async {
    try {
      return await _prefs.remove(_phoneKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing phone number: $e');
      }
      return false;
    }
  }

  /// ============ App Preferences ============
  
  /// Mark first launch as done
  Future<bool> markFirstLaunchDone() async {
    try {
      return await _prefs.setBool(_firstLaunchKey, true);
    } catch (e) {
      if (kDebugMode) {
        print('Error marking first launch: $e');
      }
      return false;
    }
  }

  /// Check if this is first launch
  bool isFirstLaunch() {
    try {
      return _prefs.getBool(_firstLaunchKey) ?? true;
    } catch (e) {
      if (kDebugMode) {
        print('Error checking first launch: $e');
      }
      return true;
    }
  }

  /// ============ Generic Methods ============
  
  /// Save string value
  Future<bool> saveString(String key, String value) async {
    try {
      return await _prefs.setString(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving string: $e');
      }
      return false;
    }
  }

  /// Get string value
  String? getString(String key) {
    try {
      return _prefs.getString(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting string: $e');
      }
      return null;
    }
  }

  /// Save integer value
  Future<bool> saveInt(String key, int value) async {
    try {
      return await _prefs.setInt(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving int: $e');
      }
      return false;
    }
  }

  /// Get integer value
  int? getInt(String key) {
    try {
      return _prefs.getInt(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting int: $e');
      }
      return null;
    }
  }

  /// Save boolean value
  // ignore: avoid_positional_boolean_parameters
  Future<bool> saveBool(String key, bool value) async {
    try {
      return await _prefs.setBool(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving bool: $e');
      }
      return false;
    }
  }

  /// Get boolean value
  bool? getBool(String key) {
    try {
      return _prefs.getBool(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting bool: $e');
      }
      return null;
    }
  }

  /// Save double value
  Future<bool> saveDouble(String key, double value) async {
    try {
      return await _prefs.setDouble(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving double: $e');
      }
      return false;
    }
  }

  /// Get double value
  double? getDouble(String key) {
    try {
      return _prefs.getDouble(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting double: $e');
      }
      return null;
    }
  }

  /// Save list of strings
  Future<bool> saveStringList(String key, List<String> value) async {
    try {
      return await _prefs.setStringList(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving string list: $e');
      }
      return false;
    }
  }

  /// Get list of strings
  List<String>? getStringList(String key) {
    try {
      return _prefs.getStringList(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting string list: $e');
      }
      return null;
    }
  }

  /// Remove a key
  Future<bool> remove(String key) async {
    try {
      return await _prefs.remove(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error removing key: $e');
      }
      return false;
    }
  }

  /// Clear all data
  Future<bool> clear() async {
    try {
      return await _prefs.clear();
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing all data: $e');
      }
      return false;
    }
  }

  /// Check if key exists
  bool hasKey(String key) {
    try {
      return _prefs.containsKey(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error checking key: $e');
      }
      return false;
    }
  }

  /// Get all keys
  Set<String> getAllKeys() {
    try {
      return _prefs.getKeys();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting all keys: $e');
      }
      return {};
    }
  }
}

/// Riverpod provider for LocalStorageService
// Note: This requires riverpod to be imported
// final localStorageProvider = Provider((ref) => LocalStorageService());
