## Summary
- What changed?
- Why was it needed?

## Scope
- Affected layers: `web` / `parser` / `database` / `auth` / `contracts` / `tokens` / `ci`
- Breaking change: `yes` / `no`
- Current phase: `<0 | 1 | 2 | 3 | 4 | 5>`
- Current phase source: `docs/status/current-phase.json`
- Prior phase gate confirmed complete in `docs/status/phase-gates.md`: `<yes | n/a for phase 0>`
- Phase gate owner approval marker: `<required when changing docs/status/phase-gates.md or docs/status/current-phase.json>`

## Rules Drift Status (Required)
- Status: `<rules-updated | rules-confirmed>`
- Justification:
- If `rules-updated`, list updated files:

## Rule References (Required)
- Relevant rule docs reviewed:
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

## Contracts and Tokens
- Contracts changed: `<yes | no>`
- If yes, files in `packages/contracts`:
- Token/theme changed: `<yes | no>`
- If yes, files in `packages/design-tokens`:

## Data and Migrations
- Schema migration included: `<yes | no>`
- If yes, forward + rollback noted: `<yes | no>`

## Testing
- [ ] Lint passes
- [ ] Type checks pass
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] E2E smoke flow verified
- [ ] Contract tests updated (if needed)
- [ ] Visual checks run for impacted cuisine themes

## Security and Reliability
- [ ] Input validation/security implications reviewed
- [ ] Logging/metrics impact reviewed
- [ ] Timeouts/retries/rate-limits reviewed (if network path changed)

## Release Notes
- User-visible change summary:
- Rollback notes (if risky):

## ADR
- ADR required by policy: `<yes | no>`
- If yes, ADR path in `docs/adr/`:
