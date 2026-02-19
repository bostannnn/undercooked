# UI Primitives Blueprint

This package defines the first component primitives to build before feature pages.

## Required primitives (phase 1)
- `Text`: typography wrapper mapped to semantic font and size tokens.
- `Stack`: vertical spacing layout primitive using `--space-*`.
- `Inline`: horizontal layout primitive with wrapping and gap tokens.
- `Surface`: container primitive using background, border, radius, shadow tokens.
- `Button`: action primitive with variants tied to semantic color tokens.
- `Input`: text input primitive with accessible label and error slots.
- `Chip`: compact label/toggle primitive.
- `SectionHeader`: heading plus subtitle plus optional action slot.

## Primitive rules
- No primitive may hardcode cuisine-specific values.
- All visual values must resolve through semantic tokens.
- Every primitive supports `className` extension for composition.
- Interactive primitives must include visible focus state.

## Variant strategy
- Variants are semantic (`primary`, `secondary`, `danger`, `ghost`).
- Sizes are fixed (`sm`, `md`, `lg`) with token-based dimensions.
- Tone and state are separate concerns (do not overload `variant`).

## Accessibility minimum
- Keyboard reachable.
- Accessible name for controls.
- Error message association for inputs.
- Hit target at least `44px` for touch interactions.
