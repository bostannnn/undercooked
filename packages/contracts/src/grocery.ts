import type { ConfidenceScore } from "./primitives";

export type CanonicalUnit =
  | "g"
  | "kg"
  | "ml"
  | "l"
  | "tsp"
  | "tbsp"
  | "cup"
  | "oz"
  | "lb"
  | "count";

export interface GroceryInputItem {
  recipeId: string;
  ingredientName: string;
  quantity: number | null;
  unit: CanonicalUnit | null;
  note?: string | null;
}

export type MergeStatus = "merged" | "incompatible_unit" | "manual_review";

export interface GroceryListItem {
  canonicalIngredient: string;
  displayName: string;
  totalQuantity: number | null;
  unit: CanonicalUnit | null;
  sourceRecipeIds: string[];
  status: MergeStatus;
  confidence: ConfidenceScore;
}

export interface GroceryListResult {
  items: GroceryListItem[];
  warnings: string[];
}
