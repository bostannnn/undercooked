# Undercooked V1 Scope

## Product objective
Turn recipe blog URLs into structured recipes and deduplicated grocery list items with clear confidence signaling.

## Target users
- Home cooks who save recipes from the web.
- Users who need consolidated grocery lists from multiple recipes.

## In-scope (V1)
- URL import for public recipe pages.
- Recipe parsing with schema-first and fallback extraction.
- Ingredient normalization with confidence scoring.
- Manual correction step before save for low-confidence fields.
- Recipe persistence and retrieval.
- Grocery list generation from one or more saved recipes.
- Cuisine-aware theme selection in the web UI.
- PWA install support and mobile-friendly layout.

## Out-of-scope (V1 non-goals)
- Browser extension clipping.
- OCR from screenshots or PDFs.
- Voice input.
- Meal planning calendars.
- Real-time collaboration on grocery lists.
- Native iOS or Android apps.
- Multi-language parser support beyond English.

## Quality targets
- Parse success rate >= 85% on benchmark corpus.
- Ingredient normalization success >= 95% for parseable ingredient lines.
- p95 parse latency <= 4000 ms for normal content size.
- Low-confidence parse rate is measured and reviewable.

## Release readiness criteria
- Benchmark dataset and baseline score are checked in.
- Contract docs and schema docs are approved.
- CI governance checks are active on pull requests.
- Rollback procedure is documented for parser rule regressions.
