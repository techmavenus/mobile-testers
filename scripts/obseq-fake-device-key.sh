#!/usr/bin/env bash
# Test-only, iOS Simulator builds: the simulator has no passcode, so the real device key
# can't be made. Swap the native module for a fake (the mocked API doesn't check signatures).
set -euo pipefail
cat > src/stepUp/NativeDeviceKey.ts <<'TS'
const fake = {
  createKey: async () => btoa('\x04' + '\x01'.repeat(64)),
  sign: async () => btoa('fake-signature'),
  deleteKey: async () => {},
};
export default fake;
TS
