# Primitives Governance

## Scope
- Shared primitives are canonical types and enums used across app layers.
- Any cross-service payload shape belongs in `packages/contracts`.

## Primitive categories
- API envelope primitives (`ApiResponse`, `ApiError`, metadata).
- Parser primitives (stages, provenance, confidence, ingredient shape).
- Grocery primitives (canonical units, merge status, aggregation output).

## Change rules
- Additive optional fields are allowed in minor contract updates.
- Removing or renaming fields requires major version update.
- Expanding enum values requires compatibility review for all consumers.
- Shrinking enum values is a breaking change.

## Review requirements
- Contract changes require one backend reviewer.
- Contract changes require one frontend reviewer.
- Contract changes require migration notes if client behavior changes.

## Source of truth rules
- API docs must reference `packages/contracts` types.
- Database mapping code must transform to/from contract types explicitly.
- Frontend view models may differ, but conversion must be centralized.

## Enforcement
- PRs changing contracts must include updated tests.
- PRs changing contracts must include a changelog line.
- PRs changing contracts must include a compatibility statement.
