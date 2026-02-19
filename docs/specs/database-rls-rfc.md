# Database and RLS RFC (V1)

## Goal
Define a stable relational model and ownership policy before migrations start.

## Core tables
- `sources`
- `recipes`
- `recipe_versions`
- `ingredients`
- `recipe_ingredients`
- `grocery_lists`
- `grocery_items`

## Key model choices
- Keep source and parse provenance separate from user edits.
- Preserve raw ingredient text alongside normalized fields.
- Store confidence and provenance in structured columns or JSONB.
- Link grocery items to source recipes for auditability.

## Uniqueness and deduplication
- Source-level uniqueness on canonical URL and content hash.
- Recipe version uniqueness on recipe id and version number.
- Grocery dedupe uses canonical ingredient and compatible canonical unit.

## Ownership model
- User-owned recipes and grocery lists by default.
- Team/workspace ownership can be added later without schema rewrite.
- Owner id stored on top-level user content tables.

## RLS baseline
- Deny by default for all tables.
- Read and write allowed only for records owned by authenticated user.
- Service role can bypass for internal parser jobs only.
- Audit-sensitive tables keep immutable creator fields.

## Migration strategy
- Create schema with enums aligned to `packages/contracts/sql/primitives.sql`.
- Add indexes for expected read patterns before production load.
- Keep reversible migrations and tested rollback path.

## Open questions to finalize before migration
- Soft delete versus hard delete for recipes.
- Retention policy for old recipe versions.
- Whether grocery list snapshots are mutable or append-only.
