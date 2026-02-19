# Web, Next.js, and Tailwind Rules

## Application structure
- Use App Router with server components by default.
- Use client components only when stateful interactivity is required.
- Keep API calls in typed service modules, not directly in page files.
- Use route-level loading and error boundaries.

## Component design
- Build reusable components with stable prop APIs.
- Keep presentation and data-fetching logic separated.
- Enforce accessibility on interactive elements (labels, keyboard, focus state).
- Prefer composition patterns over deeply configurable mega-components.

## State and data flow
- URL state is the source of truth for filters and shareable views.
- Keep ephemeral UI state local to components.
- Use optimistic updates only where rollback is well-defined.
- Do not duplicate backend-derived entities across multiple client stores.

## Styling rules
- Use design tokens for color, spacing, typography, radius, shadow, motion.
- Tailwind classes must map to tokenized values rather than arbitrary values.
- No inline styles except dynamic values impossible with utility classes.
- Avoid global CSS except reset, typography base, and token definitions.
- Use `packages/design-tokens` as source of truth for token values.
- Build shared UI foundations from `packages/ui-primitives` before page-specific components.

## Performance rules
- Use image optimization and responsive image sizes.
- Prefer streaming and partial rendering for slower data paths.
- Set cache behavior explicitly for every data request.
- Keep bundle size monitored and reject large unreviewed increases.

## Accessibility and UX
- Minimum contrast must pass WCAG AA.
- Every form field must have explicit label and error message mapping.
- Focus order must be logical on desktop and mobile.
- Tap targets must be mobile-friendly.

## Testing requirements
- Unit tests for non-trivial components and hooks.
- End-to-end tests for core flows: parse, save, add to grocery list.
- Visual regression checks for themed components.
