import type { ConfidenceScore, FieldProvenance } from "./primitives";

export interface ParseRequest {
  url: string;
  locale?: string;
  forceFallback?: boolean;
}

export interface ParsedIngredient {
  rawText: string;
  name: string;
  quantity: number | null;
  unit: string | null;
  preparation: string | null;
  optional: boolean;
  confidence: ConfidenceScore;
  provenance: FieldProvenance;
}

export interface ParsedTimes {
  prepMinutes: number | null;
  cookMinutes: number | null;
  totalMinutes: number | null;
}

export interface ParsedRecipe {
  title: string;
  description: string | null;
  sourceUrl: string;
  canonicalUrl: string;
  imageUrl: string | null;
  cuisine: string | null;
  servings: string | null;
  times: ParsedTimes;
  ingredients: ParsedIngredient[];
  instructions: string[];
  confidence: {
    overall: ConfidenceScore;
    title: ConfidenceScore;
    ingredients: ConfidenceScore;
    instructions: ConfidenceScore;
  };
}

export interface ParseResult {
  recipe: ParsedRecipe;
  warnings: string[];
}
