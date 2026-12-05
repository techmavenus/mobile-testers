#!/usr/bin/env bash
# Test-only, iOS Simulator builds: the simulator has no passcode, so the real device key
# can't be made. deviceKey.ts uses a JS fake instead of the native module (the mocked API
# doesn't check signatures). NativeDeviceKey.ts stays: codegen needs its spec.
set -euo pipefail
F=src/stepUp/deviceKey.ts
grep -q "^import NativeDeviceKey from './NativeDeviceKey';" "$F"
sed -i.bak "s#^import NativeDeviceKey from './NativeDeviceKey';#const NativeDeviceKey = { createKey: async () => btoa('\\\\x04' + '\\\\x01'.repeat(64)), sign: async (_m: string, _p: string) => btoa('fake-signature'), deleteKey: async () => {} };#" "$F"
