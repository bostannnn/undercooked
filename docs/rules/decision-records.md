# Architecture Decision Record Rules

## When an ADR is required
- Introducing a new major dependency.
- Changing parser pipeline stages or contract shape.
- Changing database schema patterns or primary data model.
- Changing authentication model or authorization boundaries.
- Introducing a new frontend state-management approach.
- Introducing a rule-system change that alters how compliance is enforced.

## ADR format
- Title and status.
- Context and constraints.
- Decision.
- Alternatives considered.
- Consequences and migration impact.
- Rollback strategy.

## ADR workflow
- Create ADR in `docs/adr/` with incremental numbering.
- Link ADR in the implementing PR.
- Mark ADR as superseded when replaced by a newer decision.
- Update related rules in `docs/rules/` in the same PR when ADR changes policy.
