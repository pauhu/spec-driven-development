#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a request with a bad id, a repeated id, a blank requester, or a date not as YYYY-MM-DD.
f=requests.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ || /</ { next }
{
  if ($1 !~ /^REQ-[0-9]+$/) { printf "FAIL: line %d has no request id like REQ-7\n", NR; exit 1 }
  if ($1 in seen) { printf "FAIL: request %s is listed twice\n", $1; exit 1 }
  seen[$1] = 1
  if ($3 == "") { printf "FAIL: request %s has no requester\n", $1; exit 1 }
  if ($4 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { printf "FAIL: request %s has no date as YYYY-MM-DD\n", $1; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
