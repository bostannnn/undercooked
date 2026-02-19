# Phase Gates Checklist

Update this file as work progresses. This is the single phase status source.

## Phase 0: Foundation lock
- [ ] V1 scope approved (`docs/specs/v1-scope.md`)
- [ ] Parser benchmark plan approved (`docs/specs/parser-benchmark-plan.md`)
- [ ] Contracts V1 approved (`docs/specs/contracts-v1.md`)
- [ ] Normalization policy approved (`docs/specs/normalization-policy.md`)
- [ ] DB and RLS RFC approved (`docs/specs/database-rls-rfc.md`)
- [ ] Approval recorded by owner

## Phase 1: Parser engine
- [ ] `/parse` endpoint implemented and contract-aligned
- [ ] Schema extraction working
- [ ] Fallback extraction working
- [ ] Confidence scoring present
- [ ] Benchmark baseline report attached

## Phase 2: Data persistence
- [ ] Schema migrations implemented
- [ ] RLS baseline policies enabled
- [ ] Save parsed recipe flow verified
- [ ] Read recipe flow verified

## Phase 3: Grocery aggregation
- [ ] Canonical unit merge implemented
- [ ] Incompatible units flagged
- [ ] Grocery traceability to source recipes verified

## Phase 4: Web core flows
- [ ] URL import flow complete
- [ ] Parse review and edit flow complete
- [ ] Save flow complete
- [ ] Grocery list view complete
- [ ] Cuisine theming integrated with tokens

## Phase 5: Hardening and release
- [ ] CI quality gates stable
- [ ] Parser regression monitoring defined
- [ ] Rollback procedure documented and tested
- [ ] Release readiness sign-off complete

## Owner Approval Markers
- Phase advancement PRs must include an explicit owner marker in the PR template.
