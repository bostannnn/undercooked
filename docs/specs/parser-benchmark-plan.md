# Parser Benchmark Plan

## Purpose
Establish a repeatable truth set that measures parser quality and prevents silent regressions.

## Corpus design
- Initial size: 60 URLs.
- Growth target before launch: 100 URLs.
- Segment mix:
- 40% schema-rich modern sites.
- 40% mixed-quality markup sites.
- 20% hard-mode pages with noisy content or unusual formatting.

## Source diversity requirements
- Include at least 10 distinct domains.
- Include pages with metric and imperial units.
- Include pages with numeric, fractional, and textual quantities.
- Include pages with optional ingredient notes and grouped sections.

## Benchmark artifact format
- `fixtures/benchmarks/recipes.csv`: URL inventory and metadata.
- `fixtures/benchmarks/expected/<id>.json`: expected normalized fields.
- `fixtures/benchmarks/results/<run-id>.json`: run output and deltas.

## Scoring
- `parse_success_rate`: percentage with required core fields extracted.
- `field_accuracy_title`: exact match.
- `field_accuracy_ingredients`: line-level structured match.
- `field_accuracy_instructions`: step count and text similarity threshold.
- `normalization_success_rate`: percentage of ingredient lines normalized without manual review.

## Regression policy
- Any drop of 2% or more in a tracked metric fails CI benchmark gate.
- Any domain-specific catastrophic failure blocks release.
- New parser rules require benchmark comparison report.

## Ownership
- Parser maintainer curates corpus additions.
- Reviewer approves new expected outputs when behavior changes intentionally.
