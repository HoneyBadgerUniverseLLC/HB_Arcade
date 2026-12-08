#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
git ls-files -s | awk '$1 == "160000" {print $2, $4}' | while read -r pin path; do
    test -e "$path/.git" || { echo "Uninitialized: $path" >&2; exit 1; }
    test "$(git -C "$path" rev-parse HEAD)" = "$pin" || { echo "Pin mismatch: $path" >&2; exit 1; }
    printf '%s %s\n' "$path" "$pin"
done
