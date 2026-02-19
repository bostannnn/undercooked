# Agent Runbook

Use this workflow for every task to avoid document overload and phase drift.

## Step 1: Classify the task
- Determine phase from `docs/EXECUTION-PLAN.md`.
- Confirm active phase in `docs/status/current-phase.json`.
- Determine primary stack: parser, web, database, auth, cross-stack.

## Step 2: Read minimal context
- Always read `docs/START-HERE.md`.
- Read exactly 2-3 most relevant docs for the task.
- Do not load the full rules/specs set unless policy is changing.

## Step 3: Implement with local contracts
- Use `packages/contracts` as source of truth for payloads.
- Use `packages/design-tokens` for visual values.
- Use `packages/ui-primitives` blueprint for component boundaries.

## Step 4: Run governance checks
- Confirm phase gate is still valid in `docs/status/phase-gates.md`.
- Confirm work scope matches the locked phase in `docs/status/current-phase.json`.
- Run rules drift check and mark `rules-updated` or `rules-confirmed`.
- Ensure PR template fields are explicitly filled.

## Step 5: Update project state
- If a gate criterion is completed, check it in `docs/status/phase-gates.md`.
- If scope/policy changed, update relevant docs in same PR.

## Task-to-doc quick map
- Parsing logic: parser rules + normalization policy + contracts.
- API shape changes: contracts freeze + primitives governance.
- Theme and UI work: web rules + cuisine system rules + token governance.
- DB changes: DB RFC + DB rules + contracts SQL enums.

## Escalation rule
- If a task conflicts with docs, stop and propose one of: rule update, ADR, or scope change approval.
