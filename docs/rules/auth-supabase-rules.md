# Auth and Supabase Rules

## Authentication
- Use Supabase Auth as single source of identity.
- Verify auth token server-side for all protected endpoints.
- Do not trust client-submitted user identifiers.
- Use short-lived access tokens and secure refresh flows.

## Authorization
- Enforce row-level security on user-owned and team-owned tables.
- Default policy is deny-all, then add explicit allow rules.
- Every new table must include RLS policy before write paths are enabled.
- Service-role credentials are server-only and never exposed to clients.

## Session and account handling
- Support secure logout across devices when feasible.
- Require re-auth for sensitive actions.
- Keep audit log entries for permission changes.
- Avoid account enumeration through auth error messages.

## Security hygiene
- Restrict OAuth redirect URLs per environment.
- Rotate keys and secrets on a defined schedule.
- Enforce HTTPS in all deployed environments.
- Prevent sensitive auth data in logs and analytics payloads.
