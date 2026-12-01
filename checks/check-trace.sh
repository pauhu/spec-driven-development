#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Prints SKIP on the empty templates. Fails with tests but no acceptance criteria, with criteria but no tests, a criterion with no test, a test that names no criterion or section, or a test whose criterion is not in spec.md.
[ -f spec.md ] || { echo "FAIL: spec.md is missing"; exit 1; }
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
set -- tests/*.md
[ "$1" = "tests/*.md" ] && [ ! -e "$1" ] && [ ! -L "$1" ] && set --
out=$(awk '
FILENAME == "spec.md" && /^- AC-/ { id = $2; sub(/:$/, "", id); if (id ~ /</) next; crit[id] = 1; nc++; next }
FILENAME != "spec.md" && /^Criterion:/ {
  c = $0; sub(/^Criterion:[ \t]*/, "", c)
  if (c ~ /</ || c == "") next
  covered[c] = 1; nt++
}
END {
  if (nc == 0 && nt == 0) print "SKIP: no acceptance criteria or tests yet"
  else {
  if (nc == 0) { print "FAIL: spec.md has no acceptance criteria"; exit 1 }
  if (nt == 0) { print "FAIL: no test names an acceptance criterion (no tests)"; exit 1 }
  for (c in crit) if (!(c in covered)) { printf "FAIL: criterion %s has no test\n", c; exit 1 }
  for (c in covered) if (!(c in crit)) { printf "FAIL: a test names criterion %s which spec.md does not list\n", c; exit 1 }
  }
}' spec.md "$@")
rc=$?
if [ "$rc" != 0 ]; then
  case "$out" in FAIL:*) echo "$out" ;; *) echo "FAIL: could not read spec.md or tests/" ;; esac
  exit 1
fi
[ -n "$out" ] && echo "$out"
case "$out" in SKIP:*) exit 0 ;; "") ;; *) echo "FAIL: unexpected output"; exit 1 ;; esac
echo "PASS: trace"
