#!/bin/sh
# Downloads FPL's public data as raw JSON into data/. Run by GitHub Actions (see .github/workflows/fetch.yml).
set -e
API=https://fantasy.premierleague.com/api
UA="Mozilla/5.0 (fpl-data feed for team 2086875)"
TEAM=2086875
mkdir -p data/live data/picks
get() { curl -sf -A "$UA" --retry 3 --retry-delay 5 "$1" -o "$2.tmp" && python3 -m json.tool "$2.tmp" > /dev/null && mv "$2.tmp" "$2"; }
get $API/bootstrap-static/ data/bootstrap-static.json
get $API/fixtures/ data/fixtures.json
get $API/entry/$TEAM/ data/entry.json
get $API/entry/$TEAM/history/ data/history.json
# current and previous gameweek: live points and Akin's picks
CUR=$(python3 -c "import json;e=json.load(open('data/bootstrap-static.json'))['events'];c=[x['id'] for x in e if x['is_current']];print(c[0] if c else 1)")
for GW in $(seq $((CUR>1 ? CUR-1 : 1)) $CUR); do
  get $API/event/$GW/live/ data/live/gw$GW.json || true
  get $API/entry/$TEAM/event/$GW/picks/ data/picks/gw$GW.json || true
done
date -u +"%Y-%m-%dT%H:%M:%SZ" > data/fetched_at.txt
echo "current GW $CUR"
