#!/bin/sh
# picokoi-run.sh - run a command, then ping Picokoi: success on exit 0, /fail otherwise.
# usage: PICOKOI_PING_URL=https://ping.picokoi.com/<token> picokoi-run.sh <command> [args...]
# Exits with the command's own status; a failed ping never changes it.

[ $# -gt 0 ] || { echo "usage: PICOKOI_PING_URL=... $0 <command> [args...]" >&2; exit 2; }

"$@"
status=$?

if [ -n "$PICOKOI_PING_URL" ]; then
    url="$PICOKOI_PING_URL"
    [ "$status" -eq 0 ] || url="$url/fail"
    curl -fsS -m 10 --retry 5 --retry-connrefused -o /dev/null "$url" || echo "picokoi-run: ping failed" >&2
else
    echo "picokoi-run: PICOKOI_PING_URL is not set, no ping sent" >&2
fi

exit "$status"
