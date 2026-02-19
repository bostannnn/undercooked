# Contracts V1 Freeze

## Scope
This document freezes V1 semantics for parser and grocery APIs.

## Canonical contract references
- `packages/contracts/src/primitives.ts`
- `packages/contracts/src/parser.ts`
- `packages/contracts/src/grocery.ts`

## API envelope guarantees
- Every response uses `ApiResponse<T>`.
- Errors include stable `ErrorCode`.
- Metadata includes `requestId`, `version`, and `durationMs`.

## Parser contract rules
- `ParseRequest.url` is required.
- `ParseResult.recipe` is required on success.
- `ParsedIngredient.rawText` is always preserved.
- `quantity` and `unit` may be null when ambiguous.
- `confidence` is required at overall and key-field levels.
- `provenance` is required for each ingredient row.

## Grocery contract rules
- Units use `CanonicalUnit` values only.
- Merge results always emit `MergeStatus`.
- Incompatible units are flagged, not auto-forced.
- `sourceRecipeIds` is required for traceability.

## Backward-compatibility policy
- Additive optional fields are allowed in minor updates.
- Required fields cannot be added without version change.
- Field removals and enum removals are breaking.

## Acceptance checklist
- Frontend mapping code compiles against V1 types.
- Backend models align with V1 semantics.
- SQL enums align with V1 enum values.
