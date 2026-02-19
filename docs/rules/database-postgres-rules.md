# Database and PostgreSQL Rules

## Schema design
- Use normalized schema for recipes, ingredients, and grocery items.
- Keep source provenance fields on parsed entities.
- Store both raw ingredient text and normalized ingredient fields.
- Use explicit foreign keys with clear cascade behavior.
- Keep enum values aligned with `packages/contracts/sql/primitives.sql`.

## Migration policy
- Every schema change must include forward and rollback migration path.
- Avoid destructive drops in the same release as data backfill.
- Large data migrations must run in batches.
- Add indexes concurrently where supported to reduce lock impact.

## Data integrity
- Enforce uniqueness on canonical URL plus source content hash where relevant.
- Use check constraints for valid ranges and enum-like states.
- Use not-null only when guaranteed by parser contract.
- Prefer server-side timestamps and timezone-aware columns.

## Query and performance
- Avoid `SELECT *` in production query paths.
- Use targeted indexes for common filters and joins.
- Review query plans for slow endpoints before release.
- Prevent N+1 query patterns with join or batched lookup strategies.

## Auditability and operations
- Track `created_at`, `updated_at`, and actor when user-initiated changes occur.
- Keep soft-delete strategy explicit and consistent if used.
- Backup policy and restore drill must be documented before production launch.
- Production data fixes must be scripted and reviewed.
