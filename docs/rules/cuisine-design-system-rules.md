# Cuisine Design System Rules

## Core principle
- Maintain one shared component system and one UX flow.
- Apply cuisine identity through tokens and themed assets, not separate codebases.

## Theme architecture
- Each cuisine theme must define tokens for:
- color palette
- typography
- spacing density
- border radius and shape language
- motion behavior
- decorative texture and pattern usage

## Theme behavior
- Theme can be selected by recipe cuisine or user override.
- User accessibility settings take precedence over cuisine theme.
- Unknown cuisine falls back to default neutral theme.
- Theme switching must not trigger layout shift.

## Visual consistency rules
- Keep interaction patterns identical across themes.
- Keep component hierarchy and spacing system consistent.
- Do not change information architecture per cuisine.
- Avoid stereotypical visuals that reduce readability or trust.

## Accessibility constraints
- Every theme must pass contrast checks for text and controls.
- Font choices must preserve readability on small mobile screens.
- Motion must respect reduced-motion preferences.
- Color must not be sole signal for status or importance.

## Design QA requirements
- Visual regression coverage for each supported cuisine theme.
- Manual check on desktop and mobile viewports before release.
- New theme must include token file, preview examples, and accessibility report.
