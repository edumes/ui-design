#!/usr/bin/env bash
# Regenerates every example from its prompts, then retakes the screenshots.
# Spends real usage: 12 Claude Code runs, up to 4 at a time.
# Transcripts go to $LOGS (a new temp folder by default).
set -euo pipefail
cd "$(dirname "$0")"

d=01-refactor-dashboard f=02-audit-signup-form s=03-new-settings-page t=04-usability-test-plan
e=05-redesign-in-design-system
logs=${LOGS:-$(mktemp -d)}
mkdir -p "$logs"
run() { LOG="$logs/$1.jsonl" ./run.sh "${@:2}"; }
wait_all() { for pid in $(jobs -p); do wait "$pid"; done; }

# 1. The "before" screens come from stock Claude Code; the new page runs both ways.
run 01-before       without $d/prompts/1-generate.txt $d/before &
run 02-before       without $f/prompts/1-generate.txt $f/before &
run 03-without      without $s/prompts/1-generate.txt $s/without-skill &
run 03-with         with    $s/prompts/1-generate.txt $s/with-skill &
# The design system and the orders page come from separate runs, so the page
# was written without knowing the system, as an older screen would have been.
run 05-system       without $e/prompts/1-generate-system.txt $e/before &
wait_all
run 05-orders       without $e/prompts/2-generate-orders.txt "$logs/05-orders"
cp "$logs/05-orders/orders.html" $e/before/

# 2. Refactor the dashboard both ways; audit and fix the sign-up page.
run 01-without      without $d/prompts/2-refactor.txt $d/without-skill $d/before/index.html &
run 01-with         with    $d/prompts/2-refactor.txt $d/with-skill    $d/before/index.html &
run 02-with         with    $f/prompts/2-audit.txt    $f/with-skill    $f/before/index.html &
run 05-without      without $e/prompts/3-redesign.txt  $e/without-skill $e/before &
wait_all
run 05-with         with    $e/prompts/3-redesign.txt  $e/with-skill    $e/before &

# 3. Plan a usability test of the fixed sign-up page.
run 04-with         with    $t/prompts/1-plan.txt     $t/with-skill    $f/with-skill/after.html &
wait_all

./screenshot.sh $d/before/index.html        $d/screenshots/before.png
./screenshot.sh $d/without-skill/index.html $d/screenshots/without-skill.png
./screenshot.sh $d/with-skill/index.html    $d/screenshots/with-skill.png
./screenshot.sh $f/before/index.html        $f/screenshots/before.png
./screenshot.sh $f/with-skill/after.html    $f/screenshots/after.png
./screenshot.sh $s/without-skill/index.html $s/screenshots/without-skill.png
./screenshot.sh $s/with-skill/index.html    $s/screenshots/with-skill.png
mkdir -p $e/screenshots
./screenshot.sh $e/before/customers.html     $e/screenshots/system-customers.png
./screenshot.sh $e/before/orders.html        $e/screenshots/before.png
./screenshot.sh $e/without-skill/orders.html $e/screenshots/without-skill.png
./screenshot.sh $e/with-skill/orders.html    $e/screenshots/with-skill.png

echo "Transcripts: $logs"
