#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a specification section with no version, no requirement ids, no criteria, or a requirement id that requests.md does not list.
f=spec.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
[ -f requests.md ] || { echo "FAIL: requests.md is missing"; exit 1; }
awk -F'\t' 'FILENAME == "requests.md" { if ($1 ~ /^REQ-[0-9]+$/) known[$1] = 1; next }
function flush(   n, i, ids) {
  if (sec == "" || sec ~ /</ || bad) return
  if (ver !~ /^[0-9]+$/) { bad = 1; print "FAIL: " fn " [" sec "] has no whole-number version"; exit 1 }
  if (req == "") { bad = 1; print "FAIL: " fn " [" sec "] names no requirement ids"; exit 1 }
  if (ac == 0) { bad = 1; print "FAIL: " fn " [" sec "] has no acceptance criteria"; exit 1 }
  n = split(req, ids, /[ ,]+/)
  for (i = 1; i <= n; i++) if (ids[i] != "" && !(ids[i] in known)) { bad = 1; print "FAIL: " fn " [" sec "] names " ids[i] " which requests.md does not list"; exit 1 }
}
/^## / { flush(); sec = $0; sub(/^## /, "", sec); ver = ""; req = ""; ac = 0; next }
/^Version:/ { ver = $0; sub(/^Version:[ \t]*/, "", ver); next }
/^Requirements:/ { req = $0; sub(/^Requirements:[ \t]*/, "", req); next }
/^- AC-/ && !/</ { ac++ }
END { flush() }' requests.md "$f" || exit 1
echo "PASS: $f"
