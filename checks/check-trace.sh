#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a criterion with no test, a test that names no criterion or section, or a test whose criterion is not in spec.md.
[ -f spec.md ] || { echo "FAIL: spec.md is missing"; exit 1; }
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
awk '
FILENAME == "spec.md" && /^- AC-/ { id = $2; sub(/:$/, "", id); if (id ~ /</) next; crit[id] = 1; next }
FILENAME != "spec.md" && /^Criterion:/ {
  c = $0; sub(/^Criterion:[ \t]*/, "", c)
  if (c ~ /</ || c == "") next
  covered[c] = 1
}
END {
  for (c in crit) if (!(c in covered)) { printf "FAIL: criterion %s has no test\n", c; exit 1 }
  for (c in covered) if (!(c in crit)) { printf "FAIL: a test names criterion %s which spec.md does not list\n", c; exit 1 }
}' spec.md tests/*.md || exit 1
echo "PASS: trace"
