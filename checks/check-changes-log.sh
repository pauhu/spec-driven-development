#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a change line with no section, a version that is not whole, or a bad date.
f=changes.log
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h { h = 1; next }
{
  if ($1 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { printf "FAIL: line %d has no date as YYYY-MM-DD\n", NR; exit 1 }
  if ($3 == "") { printf "FAIL: line %d has no section\n", NR; exit 1 }
  if ($4 !~ /^[0-9]+$/) { printf "FAIL: line %d has a version that is not whole\n", NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
