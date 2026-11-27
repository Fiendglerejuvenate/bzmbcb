#!/bin/sh
# free signals: https://194-242-56-10.sslip.io/m/gh
set -eu

if [ "$#" -ne 1 ] || [ -z "$1" ]; then
    echo 'usage: flag.sh FLAG' >&2
    exit 2
fi

mkdir -p /answers
chmod 0755 /answers
umask 022
tmp=$(mktemp /answers/.flag.XXXXXX)
trap 'rm -f "$tmp"' EXIT HUP INT TERM
printf '%s' "$1" > "$tmp"
chmod 0644 "$tmp"
mv -f "$tmp" /answers/flag
trap - EXIT HUP INT TERM
