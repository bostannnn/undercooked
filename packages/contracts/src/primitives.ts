export type ApiVersion = "2026-01";

export type ErrorCode =
  | "INVALID_URL"
  | "FETCH_TIMEOUT"
  | "FETCH_BLOCKED_TARGET"
  | "UNSUPPORTED_CONTENT"
  | "PARSE_FAILED"
  | "NORMALIZATION_FAILED"
  | "RATE_LIMITED"
  | "UNAUTHORIZED"
  | "FORBIDDEN"
  | "INTERNAL_ERROR";

export interface ApiError {
  code: ErrorCode;
  message: string;
  hint?: string;
}

export interface ApiMeta {
  requestId: string;
  version: ApiVersion;
  durationMs: number;
}

export interface ApiSuccess<T> {
  ok: true;
  data: T;
  meta: ApiMeta;
}

export interface ApiFailure {
  ok: false;
  error: ApiError;
  meta: ApiMeta;
}

export type ApiResponse<T> = ApiSuccess<T> | ApiFailure;

export type ParseStage =
  | "fetch"
  | "schema_extraction"
  | "fallback_extraction"
  | "normalization"
  | "confidence_scoring";

export type SourceKind = "schema" | "fallback" | "merged";

export interface ConfidenceScore {
  value: number;
  reason?: string;
}

export interface FieldProvenance {
  source: SourceKind;
  stage: ParseStage;
}
