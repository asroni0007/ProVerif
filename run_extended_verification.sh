#!/usr/bin/env sh
set -eu

MODEL="extended-analysis/Simulation_extended.pv"
RESULTS="extended-analysis/results_extended.txt"
VERSION_FILE="extended-analysis/PROVERIF_VERSION.txt"

if ! command -v proverif >/dev/null 2>&1; then
  echo "Error: proverif was not found in PATH." >&2
  exit 1
fi

proverif -help 2>&1 | head -n 1 > "$VERSION_FILE" || true

echo "Checking syntax: $MODEL"
proverif -parse-only "$MODEL"

echo "Running extended verification: $MODEL"
proverif "$MODEL" | tee "$RESULTS"

echo "Verification summary"
grep -E '^(Query|RESULT)' "$RESULTS" || true

