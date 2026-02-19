# Ingredient Normalization Policy

## Objective
Convert raw ingredient text into stable, mergeable fields while preserving provenance and uncertainty.

## Normalized output fields
- `rawText`
- `name`
- `quantity`
- `unit`
- `preparation`
- `optional`
- `confidence`
- `provenance`

## Quantity parsing rules
- Parse whole numbers, fractions, mixed numbers, and textual numbers.
- Examples:
- `three eggs` -> `quantity=3`, `unit=count`, `name=egg`
- `1 1/2 cups flour` -> `quantity=1.5`, `unit=cup`, `name=flour`
- `a pinch of salt` -> `quantity=null`, `unit=null`, low confidence

## Unit canonicalization rules
- Normalize common variants:
- `tablespoon`, `tbsp.` -> `tbsp`
- `teaspoon`, `tsp.` -> `tsp`
- `grams`, `gram` -> `g`
- `milliliters`, `ml.` -> `ml`
- Preserve unknown units in notes and mark as manual review when needed.

## Ingredient naming rules
- Convert plurals to canonical singular when safe.
- Apply alias mapping for common equivalents:
- `scallions` -> `green onion`
- `confectioners sugar` -> `powdered sugar`
- Preserve source wording in `rawText`.

## Conversion boundaries
- Auto-convert only when mathematically and contextually safe.
- Do not convert volume to weight without explicit density mapping.
- Do not infer package counts from vague descriptors.

## Confidence policy
- High confidence when quantity, unit, and name are unambiguous.
- Medium confidence when one field is inferred.
- Low confidence when quantity or unit is missing or conflicting.

## Manual review triggers
- Ambiguous numeric phrases.
- Unrecognized or conflicting units.
- Ingredient lines that contain multiple ingredients.
- Decorative or narrative text detected as ingredient.
