#!/bin/sh
# The one local check for this repository: run it before every push and release.
# The shared Obsidian plugin check runs npm ci, the build (which type-checks),
# the tests, the lint and the bundle and privacy scans.
set -eu
exec "$(dirname "$0")/check-obsidian.sh" "$@"
