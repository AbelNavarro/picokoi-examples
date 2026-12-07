"""Run a job and ping Picokoi (https://picokoi.com): success, or /fail with the error.

PICOKOI_PING_URL=https://ping.picokoi.com/<token> python3 job.py
Standard library only.
"""
import os
import sys
import urllib.request


def ping(suffix: str = "") -> None:
    url = os.environ.get("PICOKOI_PING_URL")
    if not url:
        return
    try:
        urllib.request.urlopen(url + suffix, timeout=10).close()
    except OSError as err:  # never let monitoring break the job
        print(f"picokoi ping failed: {err.__class__.__name__}", file=sys.stderr)


def main() -> None:
    print("replace with your job")


if __name__ == "__main__":
    try:
        main()
    except Exception:
        ping("/fail")
        raise
    ping()
