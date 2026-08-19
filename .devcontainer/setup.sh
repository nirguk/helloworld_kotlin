#!/usr/bin/env bash
set -e

echo "[setup] Updating apt packages..."
apt-get update

echo "[setup] Installing Android SDK $ANDROID_COMPILE_SDK..."
sdkmanager "platforms;android-$ANDROID_COMPILE_SDK" "build-tools;$ANDROID_COMPILE_SDK.0.0"

echo "[setup] Installing Pi.dev agent..."
npm install -g --allow-scripts=@google/genai,protobufjs,koffi @earendil-works/pi-coding-agent

echo "[setup] Trusting project..."
mkdir -p ~/.pi/agent

if [ ! -f ~/.pi/agent/trust.json ]; then
  cat <<'EOF' >~/.pi/agent/trust.json
{
  "/workspaces/helloworld": true
}
EOF
fi



echo "[setup] Installing Pi.dev extensions..."
pi install npm:pi-web-access -l --approve

echo "[setup] Pi.dev environment ready."
