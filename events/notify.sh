#!/bin/sh
# Send a Picokoi event (https://picokoi.com) to your Slack, Discord, Teams,
# Telegram, email or webhook, without giving the script any chat credentials.
# PICOKOI_EVENT_URL is an event source's secret URL: https://ping.picokoi.com/e/pke_<token>
#
#   notify.sh "Backup restored" "db-prod from 03:00 snapshot" success

title=${1:?usage: notify.sh TITLE [MESSAGE] [info|success|warning|error]}
message=${2:-}
level=${3:-info}

# Plain-text body: the body becomes the message, the header the title.
printf '%s' "$message" | curl -fsS -m 10 --retry 5 --retry-connrefused -o /dev/null \
    -H "X-Picokoi-Title: $title" \
    -H "Content-Type: text/plain" \
    --data-binary @- \
    "$PICOKOI_EVENT_URL?level=$level"
