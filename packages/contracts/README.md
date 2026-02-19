# Undercooked Contracts

Typed primitives used across web, parser service, and database mapping code.

## Goals
- One canonical shape for API responses and parser payloads.
- Explicit enums for parse stages, confidence, and grocery aggregation outcomes.
- Stable contracts that are easy to version.

## Files
- `src/primitives.ts`: shared primitive types and envelopes.
- `src/parser.ts`: parser-specific request and response contracts.
- `src/grocery.ts`: grocery list aggregation contracts.
