# fpl-data

Raw Fantasy Premier League data for team 2086875, downloaded every 3 hours by GitHub Actions
(`.github/workflows/fetch.yml`, script `scripts/fetch.sh`). Read by the weekly FPL report so the model
gets exact data.

Files in `data/`: `bootstrap-static.json` (all players and gameweeks), `fixtures.json`, `entry.json`,
`history.json`, `live/gw{N}.json` (live points), `picks/gw{N}.json` (picks), `fetched_at.txt` (UTC time).
