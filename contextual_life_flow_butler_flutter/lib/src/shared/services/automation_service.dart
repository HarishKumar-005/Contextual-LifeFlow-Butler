import 'package:flutter/services.dart';

/// Service for calling native Android automation via Platform Channel.
///
/// This is the bridge between Flutter and Kotlin for REAL device automation:
/// - Silent mode (DND)
/// - Vibration
/// - System notifications
/// - Time-based scheduling with AlarmManager
class AutomationService {
  static const _channel = MethodChannel('com.lifeflow.butler/automation');

  // ==================== PERMISSION CHECKS ====================

  /// Check if app has Do Not Disturb permission.
  static Future<bool> checkDndPermission() async {
    try {
      final result = await _channel.invokeMethod<bool>('checkDndPermission');
      return result ?? false;
    } on PlatformException catch (e) {
      print('Error checking DND permission: ${e.message}');
      return false;
    }
  }

  /// Check if app has notification permission.
  static Future<bool> checkNotificationPermission() async {
    try {
      final result =
          await _channel.invokeMethod<bool>('checkNotificationPermission');
      return result ?? false;
    } on PlatformException catch (e) {
      print('Error checking notification permission: ${e.message}');
      return false;
    }
  }

  /// Check all permissions at once.
  static Future<PermissionStatus> checkAllPermissions() async {
    try {
      final result = await _channel
          .invokeMethod<Map<dynamic, dynamic>>('checkAllPermissions');
      return PermissionStatus(
        dnd: result?['dnd'] as bool? ?? false,
        notification: result?['notification'] as bool? ?? false,
      );
    } on PlatformException catch (e) {
      print('Error checking permissions: ${e.message}');
      return PermissionStatus(dnd: false, notification: false);
    }
  }

  /// Open Android settings to request DND permission.
  static Future<void> requestDndPermission() async {
    try {
      await _channel.invokeMethod('requestDndPermission');
    } on PlatformException catch (e) {
      print('Error requesting DND permission: ${e.message}');
    }
  }

  /// Request notification permission (Android 13+).
  static Future<void> requestNotificationPermission() async {
    try {
      await _channel.invokeMethod('requestNotificationPermission');
    } on PlatformException catch (e) {
      print('Error requesting notification permission: ${e.message}');
    }
  }

  // ==================== AUTOMATION ACTIONS ====================

  /// Activate "Work Mode" - the main automation routine.
  static Future<AutomationResult> activateWorkMode(String routineName) async {
    try {
      final result = await _channel.invokeMethod<Map<dynamic, dynamic>>(
        'activateWorkMode',
        {'routineName': routineName},
      );

      if (result == null) {
        return AutomationResult(
          success: false,
          message: 'No response from native code',
        );
      }

      return AutomationResult(
        success: result['success'] as bool? ?? false,
        message: result['message'] as String? ?? 'Unknown result',
        silentMode: result['silentMode'] as bool? ?? false,
        vibration: result['vibration'] as bool? ?? false,
        notification: result['notification'] as bool? ?? false,
      );
    } on PlatformException catch (e) {
      return AutomationResult(
        success: false,
        message: e.message ?? 'Platform error',
      );
    } catch (e) {
      return AutomationResult(
        success: false,
        message: 'Error: $e',
      );
    }
  }

  /// Set phone to silent mode (vibrate only).
  static Future<bool> activateSilentMode() async {
    try {
      final result = await _channel.invokeMethod<bool>('activateSilentMode');
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Trigger device vibration.
  static Future<bool> activateVibration() async {
    try {
      final result = await _channel.invokeMethod<bool>('activateVibration');
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Show a system notification.
  static Future<bool> showNotification(String title, String body) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'showNotification',
        {'title': title, 'body': body},
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  // ==================== TIME-BASED SCHEDULING ====================

  /// Schedule a routine to run at a specific time.
  static Future<bool> scheduleRoutine({
    required int routineId,
    required String routineName,
    required int hour,
    required int minute,
  }) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'scheduleRoutine',
        {
          'routineId': routineId,
          'routineName': routineName,
          'hour': hour,
          'minute': minute,
        },
      );
      return result ?? false;
    } on PlatformException catch (e) {
      print('Error scheduling routine: ${e.message}');
      return false;
    }
  }

  /// Cancel a scheduled routine.
  static Future<bool> cancelScheduledRoutine(int routineId) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'cancelScheduledRoutine',
        {'routineId': routineId},
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Get device info for debugging.
  static Future<Map<String, dynamic>?> getDeviceInfo() async {
    try {
      final result =
          await _channel.invokeMethod<Map<dynamic, dynamic>>('getDeviceInfo');
      return result?.cast<String, dynamic>();
    } on PlatformException {
      return null;
    }
  }
}

/// Result of an automation action.
class AutomationResult {
  final bool success;
  final String message;
  final bool silentMode;
  final bool vibration;
  final bool notification;

  AutomationResult({
    required this.success,
    required this.message,
    this.silentMode = false,
    this.vibration = false,
    this.notification = false,
  });
}

/// Status of all required permissions.
class PermissionStatus {
  final bool dnd;
  final bool notification;

  PermissionStatus({required this.dnd, required this.notification});

  bool get allGranted => dnd && notification;
}
