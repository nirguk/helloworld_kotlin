# Hello World - Compose Multiplatform App

An initial template project built with **Kotlin** and **Compose Multiplatform**, designed to run natively on both **PC Windows Desktop** and **Android Phones** from a single shared codebase.

---

## ✨ Features

- **Splash Screen**: A beautifully animated loading splash screen on startup.
- **Swipe & Click Navigation**: Smooth horizontal pager navigation supporting touch swipe gestures (Android/Touch devices) and mouse dragging/click navigation (Desktop & Android).
- **Hello Page**: The initial welcome page with clean styling, descriptive text, and a direct action button.
- **World Page**: The target page featuring the single word **"World"** prominently and elegantly presented.
- **Cross-Platform**: Shared UI and logic across Android and Desktop (Windows, macOS, Linux).

---

## 📁 Project Structure

```text
├── composeApp/
│   ├── src/
│   │   ├── commonMain/kotlin/com/example/helloworld/App.kt       # Shared UI (Splash, Pager, Hello & World pages)
│   │   ├── androidMain/kotlin/com/example/helloworld/MainActivity.kt # Android entry point
│   │   ├── androidMain/AndroidManifest.xml                       # Android manifest
│   │   └── desktopMain/kotlin/com/example/helloworld/Main.kt       # PC Desktop entry point
├── gradle/
│   └── libs.versions.toml                                        # Version catalog (Kotlin, Compose, AGP)
├── build.gradle.kts
├── settings.gradle.kts
└── gradlew / gradlew.bat
```

---

## 🚀 How to Build & Run

### Prerequisites
- JDK 11 or JDK 17 / 21
- Android SDK (for Android builds)
- **DevContainer**: The provided `.devcontainer` configuration includes `libGL` and X11 libraries (`libgl1`, `libx11-6`, etc.) for Compose Desktop development.

### 1. Run on PC Windows Desktop
You can run the app directly on your desktop (Windows / macOS / Linux) using Gradle:
```bash
./gradlew :composeApp:run
```

### 2. Build Android App Bundle / APK
To build the Android APK or bundle:
```bash
./gradlew :composeApp:assembleDebug
```
The APK will be located at `composeApp/build/outputs/apk/debug/composeApp-debug.apk`.
