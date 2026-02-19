# Design Token Governance

## Token model
- `scales`: raw numeric scales (spacing, radius, type size, motion, shadow).
- `semantic`: intent-based aliases consumed by components.
- `themes`: cuisine-specific semantic overrides.

## Naming convention
- Use lowercase kebab-case in token keys.
- Prefix CSS variables with `--color-*` for color tokens.
- Prefix CSS variables with `--font-*` for typography tokens.
- Prefix CSS variables with `--space-*` for spacing tokens.
- Prefix CSS variables with `--radius-*` for shape tokens.
- Prefix CSS variables with `--duration-*` for motion duration tokens.
- Prefix CSS variables with `--ease-*` for easing tokens.

## Allowed component usage
- Components must reference semantic tokens only.
- Components may use scale tokens for layout sizing.
- Components must not reference theme file names directly.

## Versioning policy
- Additive token changes: minor version bump.
- Token value adjustment with visual impact: minor version bump plus visual QA.
- Token rename/removal: major version bump and migration notes.

## Theme onboarding checklist
- Add theme override JSON in `packages/design-tokens/tokens/themes`.
- Add runtime CSS variables in `packages/design-tokens/css/undercooked-tokens.css`.
- Validate text and control contrast.
- Add visual snapshot coverage.

## Deprecation policy
- Keep deprecated tokens for at least one release cycle.
- Mark deprecated tokens in release notes and migration doc.
- Remove only after all known references are migrated.
