# HelloWorld - Compose Multiplatform App Template

[![CI](https://github.com/your-org/your-repo/actions/workflows/ci.yml/badge.svg)](https://github.com/your-org/your-repo/actions/workflows/ci.yml)
[![Detekt](https://github.com/your-org/your-repo/actions/workflows/ci.yml/badge.svg?label=detekt)](https://github.com/your-org/your-repo/actions/workflows/ci.yml)

An initial template project built with **Kotlin** and **Compose Multiplatform**, designed to run natively on both **PC Windows Desktop** and **Android Phones** from a single shared codebase.

---

## ✨ Features

- **Splash Screen**: A loading splash screen on startup 
- **Swipe & Click Navigation**: Smooth horizontal pager navigation supporting touch swipe gestures (Android/Touch devices) and mouse dragging/click navigation (Desktop & Android).
- **Hello Page**: The initial welcome page with clean styling, descriptive text, and a direct action button.
- **World Page**: The target page featuring the single word **"World"** prominently and elegantly presented.
- **Cross-Platform**: Shared UI and logic across Android and Desktop (Windows, macOS, Linux).

## 🛠️ Dependencies & Tooling

- **IDE**: Visual Studio Code with the **Kotlin** extension (fwcd.kotlin) and **Dev Container** support.
- **Development Environment**: **DevContainer** (`.devcontainer`) provides a consistent Ubuntu-based environment with pre-installed Android SDK, Java, and Node.js.
- **External Harness**: Integrated with **pi.dev** as the project harness for automated testing and deployment workflows.

## 📁 Project Structure

```text
├── composeApp/
│   ├── src/
│   │   ├── commonMain/kotlin/com/example/helloworld/App.kt       # Shared UI (Splash, Pager, Hello & World pages)
│   │   ├── commonTest/                                        # Shared unit tests
│   │   ├── androidMain/
│   │   │   ├── kotlin/com/example/helloworld/MainActivity.kt   # Android entry point
│   │   │   ├── AndroidManifest.xml                            # Android manifest
│   │   │   └── res/values/                                    # Android resources
│   │   ├── desktopMain/
│   │   │   ├── kotlin/com/example/helloworld/Main.kt           # PC Desktop entry point
│   │   │   └── desktopTest/                                   # Desktop-specific tests
│   │   └── config/
│   │       └── detekt/                                        # Detekt configuration
├── .github/
│   ├── workflows/ci.yml                                       # GitHub Actions CI pipeline
│   └── dependabot.yml                                         # Dependabot dependency updates
├── gradle/
│   └── libs.versions.toml                                     # Version catalog (Kotlin, Compose, AGP)
├── build.gradle.kts
├── settings.gradle.kts
├── gradlew / gradlew.bat
├── menu.sh
└── README.md
```

## 🚀 How to Build & Run

### Prerequisites
- JDK 11 or JDK 17 / 21
- Android SDK (for Android builds)
- **DevContainer**: The provided `.devcontainer` configuration includes `libGL` and X11 libraries (`libgl1`, `libx11-6`, etc.) for Compose Desktop development.
### DevContainer Setup
Use the included `.devcontainer` configuration to spin up a reproducible Ubuntu environment with Android SDK, Java, and Node.js pre-installed. The container mounts local Gradle and Maven caches for fast rebuilds. This is facilitated by vscode's "Dev Containers" extension

### Quick Launcher (menu.sh)
To simplify Gradle interactions, use the provided **menu.sh** script. It provides an interactive menu to run common commands without memorizing Gradle tasks:
```bash
./menu.sh
```
Options include: Build Project, Run Desktop App, Assemble Debug APK, Install Debug APK to Device, Launch Android App via ADB, Clean Project, Run All Tests, Run Desktop Tests, Run Lint/Detekt, Run All Checks, and Quit.

## 🧪 Testing

Run all shared and platform-specific tests:
```bash
./gradlew :composeApp:allTests
```

Run desktop-specific tests only:
```bash
./gradlew :composeApp:desktopTest
```

## 🔍 Linting

This project uses [Detekt](https://detekt.dev/) for static code analysis. Run the linter with:
```bash
./gradlew detekt
```

## 🚀 CI

This project uses GitHub Actions for continuous integration. The CI workflow (`.github/workflows/ci.yml`) runs on every push and pull request to `main` and performs:
- Full build including Android (`./gradlew build`)
- Detekt linting (`./gradlew detekt`)

## 📊 Code Quality

[![Detekt](https://github.com/your-org/your-repo/actions/workflows/ci.yml/badge.svg?label=detekt)](https://github.com/your-org/your-repo/actions/workflows/ci.yml)