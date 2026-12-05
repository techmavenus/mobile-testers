#!/usr/bin/env bash
# Test-only setup of the Obseq app checkout on the runner (never committed to the app repo):
# every service mocked (sign-in codes are 123456, sample data, no real API or money),
# the mocks kept in the Release bundle, and a placeholder Firebase config so iOS launches.
# Run from the app folder.
set -euo pipefail
cat >> .env <<'ENV'
MOCK_AUTH=true
MOCK_ONBOARDING_API=true
MOCK_SAVINGS_API=true
MOCK_IDENTITY_API=true
MOCK_LATENCY_MS=400
ENV
# metro.config.js swaps the mocks for a stub in non-dev bundles; keep them for this build only.
grep -q '!context.dev &&' metro.config.js
sed -i.bak 's/!context.dev &&/false \&\&/' metro.config.js
# Fake Firebase values: FirebaseApp.configure() needs the file to exist; push stays off.
cat > ios/Obseq/GoogleService-Info.plist <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>API_KEY</key><string>AIzaSyA00000000000000000000000000000000</string>
<key>GCM_SENDER_ID</key><string>000000000000</string>
<key>BUNDLE_ID</key><string>xyz.obseq.savings</string>
<key>PROJECT_ID</key><string>obseq-testers-placeholder</string>
<key>GOOGLE_APP_ID</key><string>1:000000000000:ios:0000000000000000000000</string>
<key>IS_GCM_ENABLED</key><true/>
</dict></plist>
PLIST
