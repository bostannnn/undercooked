# Chronological Execution Plan

This is the canonical sequence for implementation.

## Hard rule
- No phase advancement without prior phase gate marked complete in `docs/status/phase-gates.md`.
- The authoritative phase value is `docs/status/current-phase.json`.
- Phase advancement should happen in a dedicated PR with owner approval marker.

## Phase 0: Foundation lock
- Goal: freeze scope, contracts, normalization policy, and DB/RLS direction.
- Inputs: `docs/specs/*`, `docs/rules/*`, token and contract packages.
- Exit criteria:
- V1 scope approved.
- Parser benchmark plan approved.
- Contracts V1 approved.
- Normalization policy approved.
- DB/RLS RFC approved.

## Phase 1: Parser engine
- Goal: working schema-first parser with fallback and confidence scoring.
- Exit criteria:
- `POST /parse` contract-aligned output.
- Golden corpus benchmark harness runs.
- Baseline parse metrics collected.

## Phase 2: Data persistence
- Goal: save parsed recipes and normalized ingredients safely.
- Exit criteria:
- Schema migrations created and reviewed.
- RLS baseline policies enabled.
- Save and read flows verified.

## Phase 3: Grocery aggregation
- Goal: merge ingredients across recipes into shopping list.
- Exit criteria:
- Canonical unit handling implemented.
- Incompatible units flagged for review.
- Traceability to source recipes verified.

## Phase 4: Web app core flows
- Goal: URL import, review-and-edit, save, grocery views.
- Exit criteria:
- Core user journeys pass end-to-end checks.
- Tokenized UI primitives used consistently.
- Cuisine theme switching works without layout regressions.

## Phase 5: Reliability and release hardening
- Goal: measurable production readiness.
- Exit criteria:
- CI quality gates stable.
- Parser regression monitoring defined.
- Rollback procedure tested.
