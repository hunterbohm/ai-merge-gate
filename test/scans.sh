#!/usr/bin/env bash
set -euo pipefail

test -s example/good/handler.js
for scan in error-leaks request-id; do
  bash "checks/scan-$scan.sh" example/good
  status=0
  output=$(bash "checks/scan-$scan.sh" example/bad 2>&1) || status=$?
  if [[ $status != 1 || $output != *"scan:$scan found"* ]]; then
    echo "Expected $scan to flag example/bad, got status $status and output $output" >&2
    exit 1
  fi
  echo "$scan rejected example/bad"
done
