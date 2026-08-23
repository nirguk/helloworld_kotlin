#!/usr/bin/env bash

# Colors for menu styling
BLUE='\030[1;34m'
NC='\030[0m' # No Color

echo -e "${BLUE}=== Compose Multiplatform Launcher ===${NC}"

options=(
  "Build Project (./gradlew build)"
  "Run Desktop App (./gradlew :composeApp:run)"
  "Assemble Debug APK (./gradlew :composeApp:assembleDebug)"
  "Install Debug APK to Device (./gradlew :composeApp:installDebug)"
  "Launch Android App via ADB"
  "Clean Project (./gradlew clean)"
  "Run All Tests (./gradlew :composeApp:allTests)"
  "Run Desktop Tests (./gradlew :composeApp:desktopTest)"
  "Run Lint/Detekt (./gradlew detekt)"
  "Run All Checks (./gradlew check)"
  "Quit"
)

PS3="Select an action [1-${#options[@]}]: "

select opt in "${options[@]}"; do
  case $opt in
    "Build Project (./gradlew build)")
      ./gradlew build
      break
      ;;
    "Run Desktop App (./gradlew :composeApp:run)")
      ./gradlew :composeApp:run
      break
      ;;
    "Assemble Debug APK (./gradlew :composeApp:assembleDebug)")
      ./gradlew :composeApp:assembleDebug
      break
      ;;
    "Install Debug APK to Device (./gradlew :composeApp:installDebug)")
      ./gradlew :composeApp:installDebug
      break
      ;;
    "Launch Android App via ADB")
      adb shell am start -n com.example.helloworld/com.example.helloworld.MainActivity
      break
      ;;
    "Clean Project (./gradlew clean)")
      ./gradlew clean
      break
      ;;
    "Run All Tests (./gradlew :composeApp:allTests)")
      ./gradlew :composeApp:allTests
      break
      ;;
    "Run Desktop Tests (./gradlew :composeApp:desktopTest)")
      ./gradlew :composeApp:desktopTest
      break
      ;;
    "Run Lint/Detekt (./gradlew detekt)")
      ./gradlew detekt
      break
      ;;
    "Run All Checks (./gradlew check)")
      ./gradlew check
      break
      ;;
    "Quit")
      echo "Exiting..."
      exit 0
      ;;
    *)
      echo "Invalid option $REPLY. Please try again."
      ;;
  esac
done