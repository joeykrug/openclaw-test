#!/usr/bin/env bash
set -euo pipefail

expected='Test T12 rerun passed'
actual="$(cat PROOF.txt)"

if [[ "$actual" != "$expected" ]]; then
  printf 'Expected %q but got %q\n' "$expected" "$actual" >&2
  exit 1
fi
