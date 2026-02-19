# Undercooked Engineering Rules

This folder defines the baseline engineering rules for Undercooked.

Primary entrypoint: `docs/START-HERE.md`.

## Why this exists
- Prevent tech debt and inconsistent implementation choices.
- Keep parser quality measurable and reliable.
- Keep UI quality consistent while allowing cuisine-specific visual identity.

## How to use these rules
- Every pull request must reference the relevant rule documents.
- If code intentionally breaks a rule, document the reason and an expiry date.
- If a rule is frequently bypassed, update the rule or architecture.
- Every pull request must run a rules drift check.
- Every pull request must state `rules-updated` when rule docs were changed.
- Every pull request must state `rules-confirmed` when no rule docs changed, with short justification.

## Rule precedence
1. Security and data integrity rules.
2. Parser correctness and normalized-data rules.
3. API and schema compatibility rules.
4. UI and styling rules.
5. Convenience and speed.

## Required documents
- `docs/rules/global-engineering-rules.md`
- `docs/rules/parser-fastapi-rules.md`
- `docs/rules/web-nextjs-tailwind-rules.md`
- `docs/rules/database-postgres-rules.md`
- `docs/rules/auth-supabase-rules.md`
- `docs/rules/testing-ci-quality-gates.md`
- `docs/rules/cuisine-design-system-rules.md`
- `docs/rules/design-token-governance.md`
- `docs/rules/primitives-governance.md`
- `docs/rules/rules-drift-protocol.md`

## Change policy
- Rule changes require a PR with examples of "before vs after."
- Breaking rule changes require migration notes.
- Review cadence is bi-weekly for early-stage development.
- Rule updates should be submitted in the same PR as code changes whenever possible.
