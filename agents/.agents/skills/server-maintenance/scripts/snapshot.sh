#!/usr/bin/env bash
set -u
set -o pipefail

run_check() {
    local label="$1"
    shift
    printf '\n%s\n' "$label"
    if ! command -v "$1" >/dev/null 2>&1; then
        printf 'Unavailable: %s\n' "$1"
        return
    fi
    local status=0
    timeout --signal=TERM --kill-after=2s 8s "$@" || status=$?
    if (( status != 0 )); then
        printf 'Check incomplete (exit %s): %s\n' "$status" "$label"
    fi
}

if ! command -v timeout >/dev/null 2>&1; then
    printf 'GNU timeout is required to bound diagnostics.\n' >&2
    exit 1
fi

run_check 'Timestamp (UTC)' date -u '+%Y-%m-%dT%H:%M:%SZ'
run_check 'Uptime and load' uptime
run_check 'Memory and swap' free -h

for resource in memory cpu io; do
    printf '\n%s pressure\n' "$resource"
    if [[ -r "/proc/pressure/$resource" ]]; then
        cat "/proc/pressure/$resource"
    else
        printf 'Unavailable: /proc/pressure/%s\n' "$resource"
    fi
done

run_check 'VM activity (first row is since boot; later rows are interval samples)' vmstat 1 3
printf '\nLargest resident processes (RSS in KiB; shared pages may be counted repeatedly)\n'
status=0
timeout --signal=TERM --kill-after=2s 8s \
    ps -eo pid,ppid,user,stat,comm,rss,pcpu,etimes --sort=-rss |
    awk 'NR <= 21 { print }' || status=$?
if (( status != 0 )); then
    printf 'Process check incomplete (exit %s).\n' "$status"
fi

run_check 'Filesystem space' df -h -l
run_check 'Filesystem inodes' df -i -l

if command -v docker >/dev/null 2>&1; then
    run_check 'Docker containers (no credentials or environment)' \
        docker ps -a --format '{{.ID}}\t{{.Names}}\t{{.Status}}'
    run_check 'Live Docker usage (overlaps host process memory)' \
        docker stats --no-stream --format '{{.ID}}\t{{.Name}}\t{{.MemUsage}}\t{{.CPUPerc}}'
fi
