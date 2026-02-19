#!/usr/bin/env bash
set -euo pipefail

PR_BODY="${PR_BODY:-}"
BASE_SHA="${BASE_SHA:-}"
HEAD_SHA="${HEAD_SHA:-}"

extract_field_value() {
  local label="$1"
  local line=""
  line="$(grep -iE "^[[:space:]]*-[[:space:]]*${label}:" <<<"$PR_BODY" | head -n1 || true)"
  if [[ -z "$line" ]]; then
    echo ""
    return 0
  fi

  local value="${line#*:}"
  value="${value//\`/}"
  value="$(sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//' <<<"$value")"
  echo "$value"
}

phase_from_json_text() {
  sed -nE 's/.*"current_phase"[[:space:]]*:[[:space:]]*([0-5]).*/\1/p' | head -n1
}

phase_from_ref() {
  local ref="$1"
  git show "${ref}:docs/status/current-phase.json" 2>/dev/null | phase_from_json_text
}

phase_section_is_complete() {
  local file="$1"
  local phase="$2"

  awk -v phase="$phase" '
    BEGIN { in_section=0; saw_section=0; has_unchecked=0 }
    $0 ~ "^## Phase [0-9]+:" {
      if (in_section == 1) { exit }
      if ($0 ~ ("^## Phase " phase ":")) {
        in_section=1
        saw_section=1
      }
      next
    }
    in_section == 1 && $0 ~ /^- \[ \]/ { has_unchecked=1 }
    END {
      if (saw_section == 0) exit 2
      if (has_unchecked == 1) exit 1
      exit 0
    }
  ' "$file"
}

path_allowed_for_phase() {
  local path="$1"
  local phase="$2"

  if [[ "$phase" == "5" ]]; then
    return 0
  fi

  local common_prefixes=(
    ".github/"
    "docs/"
    "scripts/ci/"
    "packages/contracts/"
    "packages/design-tokens/"
    "packages/ui-primitives/"
  )

  local exact_allowed=(
    ".gitignore"
    "README.md"
    "package.json"
    "pnpm-workspace.yaml"
    "turbo.json"
    "tsconfig.json"
    "tsconfig.base.json"
  )

  local prefix
  for prefix in "${common_prefixes[@]}"; do
    if [[ "$path" == "$prefix"* ]]; then
      return 0
    fi
  done

  local exact
  for exact in "${exact_allowed[@]}"; do
    if [[ "$path" == "$exact" ]]; then
      return 0
    fi
  done

  if (( phase >= 1 )); then
    if [[ "$path" == "services/parser/"* || "$path" == "packages/parser/"* || "$path" == "fixtures/benchmarks/"* ]]; then
      return 0
    fi
  fi

  if (( phase >= 2 )); then
    if [[ "$path" == "db/"* || "$path" == "migrations/"* || "$path" == "infra/db/"* || "$path" == "supabase/"* ]]; then
      return 0
    fi
  fi

  if (( phase >= 3 )); then
    if [[ "$path" == "services/grocery/"* || "$path" == "packages/grocery/"* ]]; then
      return 0
    fi
  fi

  if (( phase >= 4 )); then
    if [[ "$path" == "apps/web/"* || "$path" == "packages/web/"* ]]; then
      return 0
    fi
  fi

  return 1
}

if [[ -z "$PR_BODY" ]]; then
  echo "PR body is empty. Fill the pull request template."
  exit 1
fi

if [[ -z "$BASE_SHA" || -z "$HEAD_SHA" ]]; then
  echo "BASE_SHA and HEAD_SHA are required."
  exit 1
fi

phase_from_pr="$(extract_field_value "Current phase")"
phase_from_pr="$(tr -d ' ' <<<"$phase_from_pr")"
if [[ ! "$phase_from_pr" =~ ^[0-5]$ ]]; then
  echo "Current phase must be one of: 0, 1, 2, 3, 4, 5."
  exit 1
fi

prior_gate_status="$(extract_field_value "Prior phase gate confirmed complete in docs/status/phase-gates.md")"
prior_gate_status="$(tr '[:upper:]' '[:lower:]' <<<"$prior_gate_status")"
if [[ "$phase_from_pr" == "0" ]]; then
  if [[ "$prior_gate_status" != "yes" && "$prior_gate_status" != "n/a for phase 0" && "$prior_gate_status" != "n/a" ]]; then
    echo "Phase 0 PRs must set prior phase gate field to yes or n/a."
    exit 1
  fi
else
  if [[ "$prior_gate_status" != "yes" ]]; then
    echo "Prior phase gate confirmation must be set to yes for phase $phase_from_pr."
    exit 1
  fi
fi

rules_status="$(extract_field_value "Status")"
rules_status="$(tr '[:upper:]' '[:lower:]' <<<"$rules_status")"
if [[ "$rules_status" != "rules-updated" && "$rules_status" != "rules-confirmed" ]]; then
  echo "Rules drift status missing. Use rules-updated or rules-confirmed."
  exit 1
fi

justification="$(extract_field_value "Justification")"
if [[ -z "$justification" ]]; then
  echo "Rules drift justification is missing."
  exit 1
fi

head_phase="$(phase_from_ref "$HEAD_SHA")"
if [[ -z "$head_phase" ]]; then
  head_phase="$(phase_from_json_text < docs/status/current-phase.json)"
fi
if [[ -z "$head_phase" ]]; then
  echo "Could not read current phase from docs/status/current-phase.json."
  exit 1
fi

base_phase="$(phase_from_ref "$BASE_SHA")"
if [[ -z "$base_phase" ]]; then
  base_phase="$head_phase"
fi

if [[ "$phase_from_pr" != "$head_phase" ]]; then
  echo "PR current phase ($phase_from_pr) must match docs/status/current-phase.json ($head_phase)."
  exit 1
fi

changed_files="$(git diff --name-only "$BASE_SHA" "$HEAD_SHA")"
changed_name_status="$(git diff --name-status "$BASE_SHA" "$HEAD_SHA")"

rules_files_changed=0
if grep -qE '^docs/rules/' <<<"$changed_files"; then
  rules_files_changed=1
fi

contracts_changed=0
if grep -qE '^packages/contracts/' <<<"$changed_files"; then
  contracts_changed=1
fi

tokens_changed=0
if grep -qE '^packages/design-tokens/' <<<"$changed_files"; then
  tokens_changed=1
fi

phase_gate_file_changed=0
if grep -qE '^docs/status/phase-gates\.md$' <<<"$changed_files"; then
  phase_gate_file_changed=1
fi

phase_lock_file_changed=0
if grep -qE '^docs/status/current-phase\.json$' <<<"$changed_files"; then
  phase_lock_file_changed=1
fi

if [[ "$rules_status" == "rules-updated" && "$rules_files_changed" -ne 1 ]]; then
  echo "Status is rules-updated but no files changed under docs/rules/."
  exit 1
fi

if [[ "$rules_status" == "rules-confirmed" && "$rules_files_changed" -eq 1 ]]; then
  echo "Status is rules-confirmed but docs/rules/ files changed."
  exit 1
fi

contracts_status="$(extract_field_value "Contracts changed")"
contracts_status="$(tr '[:upper:]' '[:lower:]' <<<"$contracts_status")"
if [[ "$contracts_changed" -eq 1 && "$contracts_status" != "yes" ]]; then
  echo "Contracts changed but PR body does not mark 'Contracts changed: yes'."
  exit 1
fi

token_status="$(extract_field_value "Token/theme changed")"
token_status="$(tr '[:upper:]' '[:lower:]' <<<"$token_status")"
if [[ "$tokens_changed" -eq 1 && "$token_status" != "yes" ]]; then
  echo "Design tokens changed but PR body does not mark 'Token/theme changed: yes'."
  exit 1
fi

protected_required_files=(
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
)

while IFS=$'\t' read -r status path rest; do
  if [[ "$status" == D* ]]; then
    protected=0
    for required_file in "${protected_required_files[@]}"; do
      if [[ "$path" == "$required_file" ]]; then
        protected=1
        break
      fi
    done
    if [[ "$protected" -eq 1 ]]; then
      echo "Deletion blocked for required file: $path"
      exit 1
    fi
  fi
done <<< "$changed_name_status"

if [[ "$phase_gate_file_changed" -eq 1 || "$phase_lock_file_changed" -eq 1 ]]; then
  owner_marker="$(extract_field_value "Phase gate owner approval marker")"
  if [[ -z "$owner_marker" || "$owner_marker" == "<required when changing docs/status/phase-gates.md or docs/status/current-phase.json>" ]]; then
    echo "Phase gate owner approval marker is required when changing phase files."
    exit 1
  fi
fi

if [[ "$phase_lock_file_changed" -eq 1 ]]; then
  if [[ -z "$base_phase" ]]; then
    echo "Cannot compute base phase for phase lock change."
    exit 1
  fi

  if (( head_phase != base_phase + 1 )); then
    echo "Phase lock must advance exactly by 1 (base: $base_phase, head: $head_phase)."
    exit 1
  fi

  if [[ "$phase_gate_file_changed" -ne 1 ]]; then
    echo "Changing current phase requires updating docs/status/phase-gates.md in the same PR."
    exit 1
  fi

  non_phase_changes="$(grep -vE '^docs/status/(phase-gates\.md|current-phase\.json)$' <<<"$changed_files" || true)"
  if [[ -n "$non_phase_changes" ]]; then
    echo "Phase advancement must be a dedicated PR with only phase status file changes."
    echo "$non_phase_changes"
    exit 1
  fi

  if ! phase_section_is_complete "docs/status/phase-gates.md" "$base_phase"; then
    echo "Cannot advance phase. Previous phase $base_phase has unchecked gate items."
    exit 1
  fi
fi

if [[ "$phase_lock_file_changed" -ne 1 ]]; then
  disallowed_paths=()
  while IFS= read -r path; do
    [[ -z "$path" ]] && continue
    if ! path_allowed_for_phase "$path" "$head_phase"; then
      disallowed_paths+=("$path")
    fi
  done <<< "$changed_files"

  if (( ${#disallowed_paths[@]} > 0 )); then
    echo "Changed files outside allowed scope for phase $head_phase:"
    printf '%s\n' "${disallowed_paths[@]}"
    exit 1
  fi
fi

echo "PR governance checks passed."
