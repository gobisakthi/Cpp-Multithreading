#!/usr/bin/env bash
# Upload universal debug APKs to public Cpp-Multithreading release (private source repos OK).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STAGING="$SCRIPT_DIR/staging"
TAG="personal-android-apks"
REPO="gobisakthi/Cpp-Multithreading"
PROJECTS_ROOT="${PROJECTS_ROOT:-$HOME/AndroidStudioProjects}"
export JAVA_HOME="${JAVA_HOME:-/Applications/Android Studio.app/Contents/jbr/Contents/Home}"

rm -rf "$STAGING"
mkdir -p "$STAGING"

declare -a UPLOAD_PATHS=()

build_if_missing() {
  local project="$1"
  local apk="$PROJECTS_ROOT/$project/app/build/outputs/apk/debug/app-universal-debug.apk"
  if [[ ! -f "$apk" ]]; then
    echo "Building $project..."
    (cd "$PROJECTS_ROOT/$project" && ./gradlew assembleDebug -q)
  fi
  if [[ ! -f "$apk" ]]; then
    echo "Missing APK: $apk" >&2
    exit 1
  fi
  echo "$apk"
}

copy_apk() {
  local src="$1"
  local dest_name="$2"
  cp "$src" "$STAGING/$dest_name"
  UPLOAD_PATHS+=("$STAGING/$dest_name")
}

copy_apk "$(build_if_missing MyInvestmentTracker)" my-savings-universal-debug.apk
copy_apk "$(build_if_missing KidsFeesTracker)" my-kids-fees-universal-debug.apk
copy_apk "$(build_if_missing MyBankDetails)" my-bank-details-universal-debug.apk
copy_apk "$(build_if_missing MyDepositDetails)" my-deposit-details-universal-debug.apk
copy_apk "$(build_if_missing MyCardDetails)" my-card-details-universal-debug.apk
copy_apk "$(build_if_missing MyIdDetails)" my-id-details-universal-debug.apk

if ! gh release view "$TAG" -R "$REPO" >/dev/null 2>&1; then
  gh release create "$TAG" -R "$REPO" \
    --title "Personal Android APKs" \
    --notes "Universal debug APKs for personal finance apps. See android-app-downloads/README.md."
fi

gh release upload "$TAG" -R "$REPO" --clobber "${UPLOAD_PATHS[@]}"

echo "Published:"
for f in "${UPLOAD_PATHS[@]}"; do basename "$f"; done
echo "Base URL: https://github.com/$REPO/releases/download/$TAG/"