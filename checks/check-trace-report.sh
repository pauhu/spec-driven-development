#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a trace report with no commit id, or with a blank count line.
[ -d trace ] || { echo "FAIL: trace/ is missing"; exit 1; }
for f in trace/*.md; do
  [ -e "$f" ] || continue
  case "$f" in trace/TEMPLATE.md) continue ;; esac
  c=$(sed -n 's/^Commit:[[:space:]]*//p' "$f" | sed -n 1p)
  [ -n "$c" ] || { echo "FAIL: $f has no commit id"; exit 1; }
  for k in "Criteria with no test" "Tests with no section" "Sections with no request"; do
    [ -n "$(sed -n "s/^$k:[[:space:]]*//p" "$f" | sed -n 1p)" ] || { echo "FAIL: $f has a blank $k line"; exit 1; }
  done
done
echo "PASS: trace/"
