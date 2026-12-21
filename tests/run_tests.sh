#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CLI="$ROOT_DIR/bin/oss-safe-release"

TMP_OK=$(mktemp -d)
TMP_BAD=$(mktemp -d)
cleanup() { rm -rf "$TMP_OK" "$TMP_BAD"; }
trap cleanup EXIT

echo "==> Test 1: Clean synthetic repo passes audit"
printf 'MIT License\n' > "$TMP_OK/LICENSE"
printf '# Demo\n' > "$TMP_OK/README.md"
"$CLI" audit "$TMP_OK"

echo "==> Test 2: Hardcoded home path is caught (and redacted)"
printf 'MIT License\n' > "$TMP_BAD/LICENSE"
printf 'path = "%s%s/secret"\n' "/Users/" "exampleuser" > "$TMP_BAD/config.txt"
OUT=$("$CLI" audit "$TMP_BAD" 2>&1 || true)
echo "$OUT"
[[ "$OUT" == *"[FAIL] Hardcoded macOS/Linux user home path"* ]] || { echo "FAIL: expected home path detection"; exit 1; }
[[ "$OUT" != *"exampleuser"* ]] || { echo "FAIL: matched value must be redacted"; exit 1; }

echo "==> Test 3: Symlink is caught"
rm -f "$TMP_BAD/config.txt"
ln -s /tmp "$TMP_BAD/escape_link"
if "$CLI" audit "$TMP_BAD" >/dev/null 2>&1; then
  echo "FAIL: symlink should fail audit"
  exit 1
fi
echo "PASS: Symlink blocked."

echo "==> Test 4: Checklist generation"
CHK=$("$CLI" checklist "$TMP_OK")
[[ "$CHK" == *"Pre-Release Checklist"* ]] || { echo "FAIL: checklist output invalid"; exit 1; }
echo "PASS: Checklist generated."

echo "ALL OSS-SAFE-RELEASE TESTS PASSED."
