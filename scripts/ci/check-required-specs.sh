#!/usr/bin/env bash
set -euo pipefail

required_files=(
  "docs/README.md"
  "docs/START-HERE.md"
  "docs/EXECUTION-PLAN.md"
  "docs/AGENT-RUNBOOK.md"
  "docs/status/phase-gates.md"
  "docs/status/current-phase.json"
  "docs/specs/v1-scope.md"
  "docs/specs/parser-benchmark-plan.md"
  "docs/specs/contracts-v1.md"
  "docs/specs/normalization-policy.md"
  "docs/specs/database-rls-rfc.md"
  "docs/setup/branch-protection-settings.md"
  ".github/CODEOWNERS"
)

missing=0

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Missing required spec: $file"
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  exit 1
fi

echo "Required baseline specs are present."
