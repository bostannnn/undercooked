-- Canonical enums aligned with packages/contracts/src/*

create type parse_stage as enum (
  'fetch',
  'schema_extraction',
  'fallback_extraction',
  'normalization',
  'confidence_scoring'
);

create type source_kind as enum (
  'schema',
  'fallback',
  'merged'
);

create type merge_status as enum (
  'merged',
  'incompatible_unit',
  'manual_review'
);

create type canonical_unit as enum (
  'g',
  'kg',
  'ml',
  'l',
  'tsp',
  'tbsp',
  'cup',
  'oz',
  'lb',
  'count'
);
