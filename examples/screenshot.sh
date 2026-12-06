#!/usr/bin/env bash
# Full-page screenshot of a local HTML file at a 1440px wide viewport.
# A second pass sizes the viewport to the page, so 100vh sidebars reach the bottom.
# Usage: screenshot.sh <html-file> <png-file>
set -euo pipefail

html="file://$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
shot() { npx -y playwright@1.65.2 screenshot --channel=chrome "$@" "$html" "$out"; }

out=$2
shot --full-page --viewport-size="1440,900"
height=$(file "$out" | sed -E 's/.* x ([0-9]+).*/\1/')
shot --viewport-size="1440,$height"
