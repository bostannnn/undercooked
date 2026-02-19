# Global Engineering Rules

## Architecture and boundaries
- Keep parser concerns in backend service code, not in frontend route handlers.
- Keep domain logic in services, data access in repositories, and transport in API layer.
- Shared data contracts must live in one versioned schema source.
- Do not couple UI components directly to database models.

## Contracts and versioning
- Every externally consumed API response must have a versioned contract.
- Add fields in a backward-compatible way. Do not silently rename or remove fields.
- New required fields must ship behind a version bump.

## Naming and code style
- Use explicit names for functions and variables.
- Avoid abbreviations that hide meaning.
- Prefer pure functions for parsing and normalization logic.
- Avoid hidden side effects in utility methods.

## Error handling and observability
- Never swallow exceptions.
- Return actionable error messages with machine-readable codes.
- Log with structured fields: request id, source domain, stage, latency, outcome.
- Emit metrics for parse success, fallback usage, and normalization confidence.

## Performance and reliability
- Enforce request timeouts for external page fetches.
- Retry only idempotent operations with bounded retry count.
- Use queue-based processing for long parse jobs.
- Do not block request threads with heavyweight parsing if async flow is available.

## Security
- Validate all URL inputs before fetch.
- Deny internal network targets and local file protocols.
- Store secrets only in environment variables or secret manager.
- No secrets in logs or repository.

## Definition of done
- Unit tests added for changed logic.
- API contract updated if response changed.
- Metrics and logs updated for new behavior.
- Rule compliance checked in PR description.
- Rules drift check completed: confirm whether existing rules still fit the change.
- If a gap is found, update the relevant rule document in the same PR.
- If no rule change is needed, include a short "no rule update needed" note in the PR.
