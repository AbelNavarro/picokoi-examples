# Picokoi examples

Copy-paste recipes for [Picokoi](https://picokoi.com/?utm_source=github&utm_medium=readme&utm_campaign=picokoi-examples): heartbeat monitoring for cron jobs, timers, CI schedules and scripts, plus event notifications to Slack, Discord, Microsoft Teams, Telegram, email or a signed webhook.

A job pings its check's secret URL (`https://ping.picokoi.com/<token>`) after each run. Picokoi alerts when a ping reports failure (`/fail`) or when no ping arrives on schedule, because the job crashed, hung, was disabled or never started.

| Where the job runs | Recipe |
|---|---|
| cron | [`cron/crontab`](cron/crontab), wrapper [`cron/picokoi-run.sh`](cron/picokoi-run.sh) |
| systemd timer | [`systemd/backup.service`](systemd/backup.service) + [`systemd/backup.timer`](systemd/backup.timer) |
| Kubernetes CronJob | [`kubernetes/cronjob.yaml`](kubernetes/cronjob.yaml) |
| GitHub Actions schedule | [`github-actions/nightly.yml`](github-actions/nightly.yml) (uses [picokoi-ping-action](https://github.com/AbelNavarro/picokoi-ping-action)) |
| GitLab CI schedule | [`gitlab-ci/.gitlab-ci.yml`](gitlab-ci/.gitlab-ci.yml) |
| Ansible-managed cron | [`ansible/cron-with-ping.yml`](ansible/cron-with-ping.yml) |
| Python | [`python/job.py`](python/job.py) |
| Node.js | [`node/job.mjs`](node/job.mjs) |
| Go | [`go/main.go`](go/main.go) |
| Windows Task Scheduler | [`powershell/job.ps1`](powershell/job.ps1) |

Event notifications ("tell me when something happens"):

| What | Recipe |
|---|---|
| Any script | [`events/notify.sh`](events/notify.sh) |
| Deploy finished (GitHub Actions) | [`github-actions/deploy-event.yml`](github-actions/deploy-event.yml) |

## Get a ping URL

Sign in at [picokoi.com](https://picokoi.com/?utm_source=github&utm_medium=readme&utm_campaign=picokoi-examples) and create a check, or try it without an account:

```sh
curl -sS https://picokoi.com/v1/trial/checks -d '{"name":"nightly-backup","cron":"0 3 * * *"}'
```

The answer holds `ping_url` and a `claim_url`. Trial checks send no alerts until you open `claim_url` and sign in with Google or GitHub; the ping URL stays the same. Event sources work the same way: `POST https://picokoi.com/v1/trial/event-sources`.

AI agents can set this up for you through the [MCP server](https://picokoi.com/mcp) or the [agent skill](https://github.com/AbelNavarro/picokoi-agent-skills). Full docs: [picokoi.com/help](https://picokoi.com/help).

## Rules of thumb

- Ping and event URLs are secrets: anyone who has one can ping the check or send events. Keep them in environment variables or CI secrets, never in the repository. If one leaks, rotate it on the check's page.
- Ping after the work, not before, so a crash or hang shows up as a missing ping.
- Give the check a grace window that covers the job's run time and scheduler delays (GitHub may start scheduled workflows late).
- Use `curl -fsS -m 10 --retry 5 --retry-connrefused`: quiet, bounded, retried. A failed ping should never fail the job.

## License

[MIT](LICENSE)
