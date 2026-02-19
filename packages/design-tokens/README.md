# Undercooked Design Tokens

This package is the source of truth for visual primitives.

## Structure
- `tokens/core.json`: global scales and semantic token aliases.
- `tokens/themes/*.json`: cuisine-specific semantic overrides.
- `css/undercooked-tokens.css`: runtime CSS variable mapping.

## Rules
- Never hardcode brand or cuisine colors directly in components.
- Components must consume semantic tokens only.
- Cuisine theming is implemented through `data-theme` on the root element.

## Usage example
- Set `data-theme="japanese"` or `data-theme="italian"` on `<html>`.
- Use CSS variables such as `var(--color-bg-canvas)` in styles.
