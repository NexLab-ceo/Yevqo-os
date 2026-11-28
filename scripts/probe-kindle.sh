#!/bin/sh
# Yevqo OS read-only Kindle device probe.
# Prints diagnostics only: no mounts, writes, installs or network calls.
set -u
section() { printf '\n===== %s =====\n' "$1"; }
show_file() {
    if [ -r "$1" ]; then
        printf '\n--- %s ---\n' "$1"
        cat "$1" 2>/dev/null || true
    else
        printf '\n--- %s: unavailable ---\n' "$1"
    fi
}
section "Yevqo probe"
printf 'timestamp: '; date 2>/dev/null || printf 'unknown\n'
printf 'uid: '; id 2>/dev/null || true
section "Kernel and architecture"
uname -a 2>/dev/null || true
show_file /proc/cpuinfo
show_file /proc/version
section "Memory"
show_file /proc/meminfo
section "Firmware identifiers"
for f in /etc/prettyname /etc/version.txt /etc/issue /etc/amazon-version /var/local/system/version.txt; do show_file "$f"; done
section "Storage and mounts"
df -h 2>/dev/null || df 2>/dev/null || true
show_file /proc/mounts
show_file /proc/partitions
section "Display and input nodes"
for p in /dev/fb* /dev/input/event* /dev/tty*; do
    if [ -e "$p" ]; then ls -l "$p" 2>/dev/null || printf '%s exists\n' "$p"; fi
done
show_file /proc/bus/input/devices
section "Available commands"
for c in sh bash ash busybox gcc cc clang make cmake python python2 python3 perl ruby lua sqlite3 fbset evtest lsusb; do
    if command -v "$c" >/dev/null 2>&1; then printf '%-12s %s\n' "$c" "$(command -v "$c")"; fi
done
section "Process and init information"
ps 2>/dev/null || true
for p in /sbin/init /etc/inittab /etc/rc.d /etc/init.d /etc/upstart; do
    if [ -e "$p" ]; then ls -ld "$p" 2>/dev/null || true; fi
done
section "Environment"
printf 'PATH=%s\n' "${PATH:-}"
printf 'HOME=%s\n' "${HOME:-}"
printf '\nProbe complete. Redact device identifiers before sharing.\n'
