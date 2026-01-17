package com.example.contextual_life_flow_butler_flutter

import android.Manifest
import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.provider.Settings
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject
import java.util.Calendar
import java.util.concurrent.TimeUnit

/**
 * MainActivity with Platform Channel for real device automation.
 */
class MainActivity : FlutterActivity() {
    
    companion object {
        private const val CHANNEL = "com.lifeflow.butler/automation"
        private const val NOTIFICATION_CHANNEL_ID = "lifeflow_butler_channel"
        private const val NOTIFICATION_ID = 1001
        private const val NOTIFICATION_PERMISSION_REQUEST = 1002
        const val TAG = "LifeFlowButler"
        
        // Server URL for logging (configurable)
        var serverUrl: String = "http://10.0.2.2:8080" // Default for emulator
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        createNotificationChannel()
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                // Permission checks
                "checkDndPermission" -> {
                    result.success(checkDndPermission())
                }
                "requestDndPermission" -> {
                    requestDndPermission()
                    result.success(true)
                }
                "checkNotificationPermission" -> {
                    result.success(checkNotificationPermission())
                }
                "requestNotificationPermission" -> {
                    requestNotificationPermission()
                    result.success(true)
                }
                "checkAllPermissions" -> {
                    result.success(mapOf(
                        "dnd" to checkDndPermission(),
                        "notification" to checkNotificationPermission()
                    ))
                }
                
                // Configure server URL
                "setServerUrl" -> {
                    val url = call.argument<String>("url")
                    if (url != null) {
                        serverUrl = url
                        // Store in SharedPreferences for RoutineReceiver
                        getSharedPreferences("lifeflow", Context.MODE_PRIVATE)
                            .edit()
                            .putString("server_url", url)
                            .apply()
                    }
                    result.success(true)
                }
                
                // Automation actions
                "activateWorkMode" -> {
                    val routineName = call.argument<String>("routineName") ?: "Routine"
                    val automationResult = activateWorkMode(routineName)
                    result.success(automationResult)
                }
                "activateSilentMode" -> {
                    result.success(setSilentMode())
                }
                "activateVibration" -> {
                    vibrate()
                    result.success(true)
                }
                "showNotification" -> {
                    val title = call.argument<String>("title") ?: "LifeFlow Butler"
                    val body = call.argument<String>("body") ?: "Routine activated"
                    showNotification(title, body)
                    result.success(true)
                }
                
                // Scheduling
                "scheduleRoutine" -> {
                    val routineName = call.argument<String>("routineName") ?: "Routine"
                    val hour = call.argument<Int>("hour") ?: 8
                    val minute = call.argument<Int>("minute") ?: 0
                    val routineId = call.argument<Int>("routineId") ?: 1
                    val ownerId = call.argument<Int>("ownerId") ?: 0
                    val scheduled = scheduleRoutine(routineId, routineName, hour, minute, ownerId)
                    result.success(scheduled)
                }
                "cancelScheduledRoutine" -> {
                    val routineId = call.argument<Int>("routineId") ?: 1
                    cancelScheduledRoutine(routineId)
                    result.success(true)
                }
                
                // Device info
                "getDeviceInfo" -> {
                    result.success(mapOf(
                        "manufacturer" to Build.MANUFACTURER,
                        "model" to Build.MODEL,
                        "sdkVersion" to Build.VERSION.SDK_INT
                    ))
                }
                else -> result.notImplemented()
            }
        }
    }

    // ==================== PERMISSION HANDLING ====================

    private fun checkDndPermission(): Boolean {
        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        return notificationManager.isNotificationPolicyAccessGranted
    }

    private fun requestDndPermission() {
        val intent = Intent(Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS)
        intent.flags = Intent.FLAG_ACTIVITY_NEW_TASK
        startActivity(intent)
    }

    private fun checkNotificationPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.POST_NOTIFICATIONS
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            true
        }
    }

    private fun requestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                NOTIFICATION_PERMISSION_REQUEST
            )
        }
    }

    // ==================== AUTOMATION ACTIONS ====================

    private fun activateWorkMode(routineName: String): Map<String, Any> {
        val results = mutableMapOf<String, Any>()
        
        val silentSuccess = setSilentMode()
        results["silentMode"] = silentSuccess
        
        vibrate()
        results["vibration"] = true
        
        showNotification(
            title = "✓ $routineName Activated",
            body = "Your phone is now in silent mode with vibration enabled."
        )
        results["notification"] = true
        
        results["success"] = silentSuccess
        results["message"] = if (silentSuccess) {
            "Routine activated successfully"
        } else {
            "Do Not Disturb permission required"
        }
        
        return results
    }

    private fun setSilentMode(): Boolean {
        try {
            val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            
            if (!notificationManager.isNotificationPolicyAccessGranted) {
                return false
            }
            
            val audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager
            audioManager.ringerMode = AudioManager.RINGER_MODE_VIBRATE
            
            return true
        } catch (e: Exception) {
            Log.e(TAG, "Error setting silent mode", e)
            return false
        }
    }

    private fun vibrate() {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val vibratorManager = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
                val vibrator = vibratorManager.defaultVibrator
                vibrator.vibrate(VibrationEffect.createOneShot(400, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                @Suppress("DEPRECATION")
                val vibrator = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    vibrator.vibrate(VibrationEffect.createOneShot(400, VibrationEffect.DEFAULT_AMPLITUDE))
                } else {
                    @Suppress("DEPRECATION")
                    vibrator.vibrate(400)
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error vibrating", e)
        }
    }

    private fun showNotification(title: String, body: String) {
        try {
            val notification = NotificationCompat.Builder(this, NOTIFICATION_CHANNEL_ID)
                .setSmallIcon(android.R.drawable.ic_lock_silent_mode)
                .setContentTitle(title)
                .setContentText(body)
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setAutoCancel(true)
                .build()
            
            if (checkNotificationPermission()) {
                NotificationManagerCompat.from(this).notify(NOTIFICATION_ID, notification)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error showing notification", e)
        }
    }

    // ==================== TIME-BASED SCHEDULING ====================

    private fun scheduleRoutine(routineId: Int, routineName: String, hour: Int, minute: Int, ownerId: Int): Boolean {
        try {
            val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            
            val intent = Intent(this, RoutineReceiver::class.java).apply {
                action = "com.lifeflow.TRIGGER_ROUTINE"
                putExtra("routineId", routineId)
                putExtra("routineName", routineName)
                putExtra("ownerId", ownerId)
            }
            
            val pendingIntent = PendingIntent.getBroadcast(
                this,
                routineId,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            
            val calendar = Calendar.getInstance().apply {
                set(Calendar.HOUR_OF_DAY, hour)
                set(Calendar.MINUTE, minute)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
                
                if (before(Calendar.getInstance())) {
                    add(Calendar.DAY_OF_MONTH, 1)
                }
            }
            
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                if (alarmManager.canScheduleExactAlarms()) {
                    alarmManager.setExactAndAllowWhileIdle(
                        AlarmManager.RTC_WAKEUP,
                        calendar.timeInMillis,
                        pendingIntent
                    )
                } else {
                    alarmManager.setAndAllowWhileIdle(
                        AlarmManager.RTC_WAKEUP,
                        calendar.timeInMillis,
                        pendingIntent
                    )
                }
            } else {
                alarmManager.setExactAndAllowWhileIdle(
                    AlarmManager.RTC_WAKEUP,
                    calendar.timeInMillis,
                    pendingIntent
                )
            }
            
            Log.i(TAG, "Scheduled routine '$routineName' for $hour:$minute")
            return true
        } catch (e: Exception) {
            Log.e(TAG, "Error scheduling routine", e)
            return false
        }
    }

    private fun cancelScheduledRoutine(routineId: Int) {
        try {
            val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            
            val intent = Intent(this, RoutineReceiver::class.java).apply {
                action = "com.lifeflow.TRIGGER_ROUTINE"
            }
            
            val pendingIntent = PendingIntent.getBroadcast(
                this,
                routineId,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            
            alarmManager.cancel(pendingIntent)
        } catch (e: Exception) {
            Log.e(TAG, "Error canceling routine", e)
        }
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                NOTIFICATION_CHANNEL_ID,
                "LifeFlow Butler",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Routine activation notifications"
            }
            
            val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }
}

/**
 * BroadcastReceiver for scheduled routine triggers.
 * Executes automation actions when alarm fires AND logs to Serverpod.
 */
class RoutineReceiver : BroadcastReceiver() {
    
    private val client = OkHttpClient.Builder()
        .connectTimeout(10, TimeUnit.SECONDS)
        .writeTimeout(10, TimeUnit.SECONDS)
        .readTimeout(10, TimeUnit.SECONDS)
        .build()
    
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == "com.lifeflow.TRIGGER_ROUTINE") {
            val routineId = intent.getIntExtra("routineId", 0)
            val routineName = intent.getStringExtra("routineName") ?: "Scheduled Routine"
            val ownerId = intent.getIntExtra("ownerId", 0)
            
            Log.i(MainActivity.TAG, "Received scheduled trigger for '$routineName'")
            
            // Execute automation
            val success = executeAutomation(context, routineName)
            
            // Log to Serverpod in background
            Thread {
                logToServerpod(context, routineId, routineName, ownerId, success)
            }.start()
        }
    }
    
    private fun executeAutomation(context: Context, routineName: String): Boolean {
        var success = false
        
        // 1. Set silent mode
        try {
            val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            if (notificationManager.isNotificationPolicyAccessGranted) {
                val audioManager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
                audioManager.ringerMode = AudioManager.RINGER_MODE_VIBRATE
                success = true
            }
        } catch (e: Exception) {
            Log.e(MainActivity.TAG, "Error setting silent mode", e)
        }
        
        // 2. Vibrate
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val vibratorManager = context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
                val vibrator = vibratorManager.defaultVibrator
                vibrator.vibrate(VibrationEffect.createOneShot(400, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                @Suppress("DEPRECATION")
                val vibrator = context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    vibrator.vibrate(VibrationEffect.createOneShot(400, VibrationEffect.DEFAULT_AMPLITUDE))
                } else {
                    @Suppress("DEPRECATION")
                    vibrator.vibrate(400)
                }
            }
        } catch (e: Exception) {
            Log.e(MainActivity.TAG, "Error vibrating", e)
        }
        
        // 3. Show notification
        try {
            // Ensure notification channel exists
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val channel = NotificationChannel(
                    "lifeflow_butler_channel",
                    "LifeFlow Butler",
                    NotificationManager.IMPORTANCE_HIGH
                )
                val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                nm.createNotificationChannel(channel)
            }
            
            val notification = NotificationCompat.Builder(context, "lifeflow_butler_channel")
                .setSmallIcon(android.R.drawable.ic_lock_silent_mode)
                .setContentTitle("✓ $routineName Activated")
                .setContentText("Your phone has been silenced automatically.")
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setAutoCancel(true)
                .build()
            
            NotificationManagerCompat.from(context).notify(1002, notification)
        } catch (e: Exception) {
            Log.e(MainActivity.TAG, "Error showing notification", e)
        }
        
        return success
    }
    
    private fun logToServerpod(context: Context, routineId: Int, routineName: String, ownerId: Int, success: Boolean) {
        try {
            val prefs = context.getSharedPreferences("lifeflow", Context.MODE_PRIVATE)
            val serverUrl = prefs.getString("server_url", "http://10.0.2.2:8080") ?: "http://10.0.2.2:8080"
            
            val json = JSONObject().apply {
                put("workflowId", routineId)
                put("routineName", routineName)
                put("status", if (success) "success" else "warning")
                put("output", if (success) {
                    "Scheduled routine \"$routineName\" executed successfully."
                } else {
                    "Scheduled routine \"$routineName\" ran with warnings (DND permission may be missing)."
                })
            }
            
            val body = json.toString().toRequestBody("application/json".toMediaType())
            
            val request = Request.Builder()
                .url("$serverUrl/execution/logScheduledExecution")
                .post(body)
                .build()
            
            val response = client.newCall(request).execute()
            
            if (response.isSuccessful) {
                Log.i(MainActivity.TAG, "Logged scheduled execution to Serverpod")
            } else {
                Log.w(MainActivity.TAG, "Failed to log to Serverpod: ${response.code}")
            }
            
            response.close()
        } catch (e: Exception) {
            Log.e(MainActivity.TAG, "Error logging to Serverpod", e)
        }
    }
}
