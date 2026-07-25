#!/usr/bin/env bash
set -euo pipefail

aar_path=${1:-sdk/build/outputs/aar/sdk-release.aar}
expected_key='MCowBQYDK2VwAyEAIohLiu8A9lRHsKxWoDnPemlwc+O5lFMxnZNx5oPNuOY='
test -f "$aar_path" || { echo "Android AAR not found: $aar_path" >&2; exit 1; }

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT
unzip -p "$aar_path" classes.jar > "$work_dir/classes.jar"
unzip -q "$work_dir/classes.jar" -d "$work_dir/classes"
grep -RFaql --binary-files=text "$expected_key" "$work_dir/classes" || {
  echo 'Android AAR does not contain the canonical production Experiences root.' >&2
  exit 1
}
echo "Verified production Experiences root in $aar_path."
