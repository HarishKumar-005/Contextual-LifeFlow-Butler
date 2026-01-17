# Contextual LifeFlow Butler

**Your phone, adapting automatically to your life.**

Contextual LifeFlow Butler is an intelligent automation system that adapts your Android device's behavior based on life situations you define. When you enter "Work Mode," your phone silences itself. When "Focus Time" begins, interruptions stop. No manual toggles. No forgotten settings. Just seamless, context-aware automation.

---

## The Problem

Modern life demands focus, yet our phones constantly interrupt us:

- **Meetings disrupted** by forgotten ringtones
- **Deep work sessions** broken by notification sounds
- **Important moments** interrupted by vibrating devices
- **Mental overhead** of manually managing phone settings

Existing solutions fall short:

- **Do Not Disturb schedules** are rigid and don't adapt to real life
- **Focus modes** require manual activation
- **Automation apps** (IFTTT, Tasker) are complex and unreliable on modern Android

We need automation that understands *life situations*, not just *clock times*.

---

## The Solution

Contextual LifeFlow Butler lets you define **life situations** — meaningful contexts like "Arriving at Work," "Morning Focus," or "Night Routine" — and automatically adapts your phone when those situations occur.

**How it works:**

1. You describe a life situation (e.g., "Work Mode")
2. You set when it should activate (time-based or manual)
3. When triggered, your phone automatically:
   - Switches to silent/vibrate mode
   - Confirms with a gentle vibration
   - Shows a notification so you know it worked
4. You never think about it again

This is **real Android system automation**, not a simulation.

---

## Key Features

### Real System Automation
Uses native Android APIs (`AudioManager`, `Vibrator`, `NotificationManager`) to perform actual device changes. This is not a mock or preview — your phone genuinely enters silent mode.

### Time-Based Triggers
Schedule automations using Android's `AlarmManager`. Triggers fire reliably even when the app is closed, ensuring your phone adapts on time, every time.

### Manual Activation
Instantly activate any automation from within the app for immediate control.

### Human-Readable History
Every execution is logged with context:
- What happened (Silent, Vibrate, Notify)
- When it happened
- How it was triggered (Scheduled or Manual)
- A human-readable summary of the event

### Secure Authentication
User accounts powered by Serverpod's authentication system. Your automations are private and synced across sessions.

### Works in Background
Once scheduled, automations execute via `BroadcastReceiver` even if the app is not running. Logs sync when you reopen the app.

---

## Architecture Overview

Contextual LifeFlow Butler uses a three-layer architecture designed for reliability, security, and maintainability.

```
┌─────────────────────────────────────────────────────────────┐
│                      FLUTTER LAYER                          │
│   UI, state management (Riverpod), navigation (GoRouter)   │
│   Communicates via MethodChannel to native code            │
└────────────────────────────┬────────────────────────────────┘
                             │ Platform Channel
┌────────────────────────────▼────────────────────────────────┐
│                  ANDROID NATIVE (KOTLIN)                    │
│   AudioManager → silent mode                                │
│   Vibrator → confirmation vibration                         │
│   NotificationManager → status notifications                │
│   AlarmManager → scheduled triggers                         │
│   BroadcastReceiver → background execution                  │
└────────────────────────────┬────────────────────────────────┘
                             │ HTTP/WebSocket
┌────────────────────────────▼────────────────────────────────┐
│                   SERVERPOD BACKEND                         │
│   Authentication (email-based)                              │
│   Workflow persistence (PostgreSQL)                         │
│   Execution logging                                         │
│   Real-time sync                                            │
└─────────────────────────────────────────────────────────────┘
```

### Why This Architecture?

- **Flutter** provides a beautiful, responsive UI with hot reload for rapid development
- **Native Kotlin** is required for system-level Android APIs that Flutter cannot access directly
- **Serverpod** offers a type-safe, Dart-native backend with built-in auth, eliminating the need for separate API schemas

This separation ensures that:
- UI logic never touches system APIs directly
- Automation works even when Flutter is not running
- All data is persisted and auditable

---

## How Automation Actually Works

This is **not a simulation**. Here is the exact execution flow:

### Creating an Automation

1. User opens the app and taps "New Automation"
2. User selects a life situation (e.g., "Work Mode")
3. User sets a trigger (e.g., "Every day at 9:00 AM")
4. User optionally adds context ("So my phone doesn't interrupt meetings")
5. The automation is saved to Serverpod's PostgreSQL database
6. An `AlarmManager` alarm is scheduled on the device

### When the Trigger Fires

1. Android's `AlarmManager` fires at the scheduled time
2. Our `BroadcastReceiver` (`RoutineReceiver`) receives the intent
3. Native Kotlin code executes:
   - `AudioManager.setRingerMode(RINGER_MODE_VIBRATE)` — phone goes silent
   - `Vibrator.vibrate(400ms)` — confirmation vibration
   - `NotificationManager.notify()` — shows confirmation notification
4. `OkHttpClient` POSTs the execution result to Serverpod
5. The log is persisted in the database

### When User Opens the App Later

1. Flutter app calls `getRecentLogs()` from Serverpod
2. Logs are merged with any local entries
3. Activity History displays the complete execution record

**Every log entry represents a real execution.**

---

## Permissions & Transparency

Contextual LifeFlow Butler requires two Android permissions. Here's why:

### Do Not Disturb Access
- **What it does:** Allows the app to change your phone's ringer mode
- **Why we need it:** To enable silent/vibrate mode automatically
- **How to grant:** The app guides you to Android's system settings

### Notification Permission (Android 13+)
- **What it does:** Allows the app to show notifications
- **Why we need it:** To confirm when an automation activates
- **How to grant:** Standard Android permission prompt

### Our Commitment

- We **do not** run background services that drain your battery
- We **do not** collect personal data beyond what you explicitly create
- We **do not** access location, contacts, or any other sensitive data
- All automation logic is transparent and auditable in the source code

---

## Example: Work Mode

Let's walk through a complete scenario:

### Setup (Once)
1. Open the app, sign in
2. Tap "New Automation"
3. Select "Arriving at work" → name it "Work Mode"
4. Set trigger: "Every day at 9:00 AM"
5. Add context: "So my phone doesn't interrupt meetings"
6. Tap "Create Automation"

### Daily Execution (Automatic)
- At 9:00 AM, your phone vibrates gently
- A notification appears: "Work Mode Activated"
- Your phone is now in vibrate-only mode
- You didn't touch anything — it just worked

### Verification (Anytime)
- Open the app, go to "History"
- See: "Your phone entered Work Mode automatically at 9:00 AM. Silent mode was enabled, device vibrated to confirm, and a notification was shown."

This is the experience we've built.

---

## Tech Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| Frontend | Flutter 3.x | Cross-platform UI |
| State | Riverpod | Reactive state management |
| Navigation | GoRouter | Declarative routing |
| Backend | Serverpod 3.x | Type-safe Dart backend |
| Database | PostgreSQL | Persistent storage |
| Auth | Serverpod Auth | Email-based authentication |
| Native | Kotlin | Android system APIs |
| Scheduling | AlarmManager | Reliable time triggers |
| Audio | AudioManager | Ringer mode control |
| Vibration | Vibrator/VibratorManager | Haptic feedback |
| Notifications | NotificationManager | User alerts |
| HTTP (Native) | OkHttp | Background API calls |

---

## Setup & Run Instructions

### Prerequisites

- Flutter SDK 3.19+
- Dart SDK 3.3+
- Android Studio with Kotlin support
- Docker Desktop (for PostgreSQL)
- Serverpod CLI (`dart pub global activate serverpod_cli`)

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/contextual-lifeflow-butler.git
cd contextual-lifeflow-butler
```

### 2. Start the Database

```bash
cd contextual_life_flow_butler_server
docker-compose up -d
```

This starts PostgreSQL on port 5432.

### 3. Generate Serverpod Code

```bash
cd contextual_life_flow_butler_server
serverpod generate
```

### 4. Apply Database Migrations

```bash
cd contextual_life_flow_butler_server
dart bin/main.dart --role maintenance --apply-migrations
```

### 5. Start the Backend

```bash
cd contextual_life_flow_butler_server
dart bin/main.dart --mode development
```

The server runs on `localhost:8080`.

### 6. Run the Flutter App

```bash
cd contextual_life_flow_butler_flutter
flutter pub get
flutter run
```

### 7. Grant Permissions

On the Android device/emulator:
1. Follow the in-app permission flow
2. Grant "Notification" permission when prompted
3. Enable "Do Not Disturb Access" in system settings (app guides you there)

---

## Testing Checklist

Use this checklist to verify the app works correctly:

| Test | Expected Result |
|------|-----------------|
| Create a manual automation | Automation appears in list |
| Tap "Activate Now" | Phone vibrates, notification appears, phone enters silent mode |
| Create a time-based automation | Confirmation shows "Every day at [time]" |
| Wait for scheduled time | Phone vibrates and silences automatically |
| Close app, wait for trigger | Automation still fires |
| Reopen app after trigger | Execution appears in History |
| Deny DND permission | Warning shown, "FIX" button works |
| Press back on Dashboard | App does not exit unexpectedly |

---

## Hackathon Alignment

This project was built for the **"Build your Flutter Butler with Serverpod"** hackathon. Here's how it aligns:

### Flutter Butler Concept
A "butler" anticipates your needs and handles things automatically. Contextual LifeFlow Butler embodies this by:
- Anticipating phone state changes based on life situations
- Handling the tedious task of managing ringer settings
- Staying invisible until needed

### Serverpod Usage
Serverpod is central to our architecture:
- **Authentication:** Secure email-based user accounts
- **Persistence:** Workflows stored in PostgreSQL via Serverpod models
- **Execution Logging:** Every automation run is recorded server-side
- **Type Safety:** Endpoints and models are fully typed in Dart

### Innovation
- Combines Flutter, native Android, and Serverpod in a cohesive system
- Solves a real, everyday problem (phone interruptions)
- Demonstrates production-grade architecture, not just a proof-of-concept

### Impact
- Improves focus and productivity
- Reduces social friction from forgotten phone settings
- Works reliably in the background without user intervention

---

## Future Improvements

### Location-Based Triggers
Detect arrival at work, home, or gym using geofencing. Enable automations based on where you are, not just when.

### Calendar Integration
Sync with Google Calendar or Outlook. Automatically activate "Meeting Mode" when calendar events begin.

### Multiple Action Types
Expand beyond silent mode:
- Adjust screen brightness
- Toggle Bluetooth/Wi-Fi
- Send auto-reply messages

### iOS Support
While iOS restricts system-level automation, we could explore Shortcuts integration and Focus Mode APIs for partial support.

---

## Closing Statement

Contextual LifeFlow Butler represents a simple but powerful idea: your phone should adapt to your life, not the other way around.

We built this with real Android APIs, a proper backend, and a user experience designed for actual humans. There are no fake logs, no simulated outcomes, no "imagine this worked" moments.

When you create "Work Mode" and set it for 9 AM, your phone will genuinely silence itself at 9 AM. That's the promise, and that's what the code delivers.

We hope this project demonstrates not just technical capability, but thoughtful product design — automation that respects your attention, your privacy, and your time.

---

## License

MIT License. See [LICENSE](LICENSE) for details.

---

## Acknowledgments

- [Serverpod](https://serverpod.dev) for the excellent Dart backend framework
- The Flutter team for making cross-platform development a joy
- The Android documentation team for clear API references
