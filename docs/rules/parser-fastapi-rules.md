# Parser and FastAPI Rules

## Pipeline stages (mandatory)
- Stage 1: fetch and canonicalize URL.
- Stage 2: extract recipe schema from `application/ld+json`.
- Stage 3: fallback extraction via heuristics only if schema fails.
- Stage 4: normalize ingredients and instructions.
- Stage 5: compute confidence scores per field.

## Output contract
- Parser output must include:
- `title`
- `ingredients[]` with `raw_text`, `name`, `quantity`, `unit`, `preparation`, `optional`
- `instructions[]`
- `times` (`prep`, `cook`, `total`)
- `servings`
- `source_url`
- `confidence` (`overall` and field-level)
- Contract fields and enums must align with `packages/contracts/src/parser.ts`.

## Extraction rules
- Prefer schema data when available.
- Keep raw extracted text for traceability.
- Fallback parser must never overwrite valid schema fields.
- Record extraction source for each field: `schema` or `fallback`.

## Normalization rules
- Convert textual numbers to numeric values when confidence is high.
- Standardize units to canonical short forms.
- Preserve non-convertible descriptors in metadata rather than dropping.
- If quantity is ambiguous, set quantity to `null` and lower confidence.

## API design rules
- `POST /parse` must be idempotent for the same normalized source URL and content hash.
- Return 422 for invalid or unsupported URLs.
- Return 504 for upstream fetch timeout.
- Always include error code and remediation hint in failures.
- Error envelope must align with `packages/contracts/src/primitives.ts`.

## Reliability and anti-abuse
- Apply per-IP and per-user rate limits.
- Enforce fetch timeout and max payload size.
- Block private and loopback address resolution.
- Use allow-list override only for trusted internal test domains.

## Testing requirements
- Golden dataset coverage for at least top recipe domains.
- Regression tests for normalization edge cases.
- Snapshot tests for parser contract shape.
- New parsing rule requires at least one failing test before fix.
