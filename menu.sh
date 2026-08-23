#!/usr/bin/env bash

BLUE='\033[1;34m'
NC='\033[0m'

while true; do
  clear
  echo -e "${BLUE}══════════════ Compose Multiplatform Launcher ══════════════${NC}"
  echo ""
  echo "   BUILD & DEPLOY                    QUALITY & TESTING"
  echo "   ─────────────────────────         ─────────────────────────────"
  echo "   1) 📂 Build Project              6) 📋 Static Analysis [detekt]"
  echo "   2) 🖥️  Run Desktop App            7) 🔬 Desktop Tests [desktopTest]"
  echo "   3) 📱 Assemble Debug APK          8) 📱 Android Tests [testDebugUnitTest]"
  echo "   4) 📲 Install Debug APK           9) 🔍 All Module Tests [allTests]"
  echo "   5) 📱 Launch Android App         10) ✅ Full Verification [check]"
  echo ""
  echo "   CLEANUP & EXIT"
  echo "   ─────────────────────────"
  echo "  11) 🧹 Delete Build Artifacts [clean]"
  echo "  12) ❌ Quit"
  echo ""
  echo -n "  Select action [1-12]: "

  read -r choice

  case $choice in
    1)
      echo ""
      ./gradlew build
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    2)
      echo ""
      ./gradlew :composeApp:run
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    3)
      echo ""
      ./gradlew :composeApp:assembleDebug
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    4)
      echo ""
      ./gradlew :composeApp:installDebug
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    5)
      adb shell am start -n com.example.helloworld/com.example.helloworld.MainActivity
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    6)
      echo ""
      ./gradlew detekt
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    7)
      echo ""
      ./gradlew :composeApp:desktopTest
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    8)
      echo ""
      ./gradlew :composeApp:testDebugUnitTest
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    9)
      echo ""
      ./gradlew :composeApp:allTests
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    10)
      echo ""
      ./gradlew check
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    11)
      echo ""
      ./gradlew clean
      echo ""
      echo "Press Enter to return to menu..."
      read -r
      ;;
    12)
      echo "Exiting..."
      exit 0
      ;;
    *)
      echo "Invalid option. Press Enter to try again..."
      read -r
      ;;
  esac
done