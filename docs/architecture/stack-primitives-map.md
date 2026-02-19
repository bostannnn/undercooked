# Stack Primitives Map

## Next.js (web)
- Consume CSS variables from `packages/design-tokens/css/undercooked-tokens.css`.
- Set theme using `<html data-theme="neutral|italian|japanese|mexican|indian">`.
- Consume API contracts from `packages/contracts/src/primitives.ts`.
- Consume parser contracts from `packages/contracts/src/parser.ts`.
- Consume grocery contracts from `packages/contracts/src/grocery.ts`.

## FastAPI (parser service)
- Mirror contract models in Pydantic using fields and enums from `packages/contracts`.
- Normalize stage names to `ParseStage` values.
- Emit API errors with `ErrorCode` equivalents.
- Keep parser output fields aligned with `ParseResult`.

## PostgreSQL
- Keep canonical unit values aligned with `CanonicalUnit`.
- Keep merge status values aligned with `MergeStatus`.
- Store field provenance and confidence in structured columns or JSONB.
- Enforce uniqueness constraints on source identity keys.

## Supabase Auth
- Auth context determines ownership boundaries in recipes and grocery lists.
- API layer maps auth identity to RLS-compatible owner fields.

## CI and releases
- Contract changes run compatibility checks for frontend and backend builds.
- Token changes run visual snapshots across cuisine themes.
- Breaking primitive changes require ADR and migration plan.
