# Testing and CI Quality Gates

## Required test layers
- Unit tests for parser normalization, API services, and critical UI logic.
- Integration tests for parser endpoint and persistence flow.
- End-to-end tests for user workflows from URL import to grocery list generation.
- Contract tests to lock parser response shape.

## Coverage expectations
- High-risk parser and normalization modules target strong branch coverage.
- No merge allowed when changed lines are untested in critical modules.
- Snapshot tests require explicit reviewer approval when snapshots change.

## CI gates (merge blocking)
- Lint passes.
- Type checks pass.
- Unit and integration suites pass.
- End-to-end smoke tests pass on pull requests.
- Security checks pass for dependency vulnerabilities above threshold.
- PR includes rules drift status: `rules-updated` or `rules-confirmed`.
- Governance automation runs from `.github/workflows/governance-checks.yml`.
- Active phase must match `docs/status/current-phase.json`.
- Required docs cannot be deleted.
- Phase file changes require explicit owner approval marker in PR.

## Non-functional gates
- Parser p95 latency target is enforced in benchmark suite.
- Parse success rate and normalization quality are tracked against golden corpus.
- Error budget violations trigger release hold for parser changes.

## Release checklist
- Changelog entry for user-visible behavior changes.
- Migration dry run output attached when schema changes are included.
- Rollback plan documented for risky parser updates.
- Rule updates shipped when repeated exceptions or review comments indicate policy gaps.
