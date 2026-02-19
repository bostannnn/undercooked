# Rules Drift Protocol

## Purpose
- Ensure standards evolve with the codebase instead of becoming stale.

## Mandatory per-change workflow
1. Identify which rule documents apply to the code change.
2. Validate whether any rule is missing, unclear, or repeatedly bypassed.
3. Choose `rules-updated` when at least one rule file changed in the PR.
4. Choose `rules-confirmed` when no rule file changed, and include short justification.
5. If `rules-updated`, include a concise before/after note in PR description.

## Triggers that force a rule update
- New architecture pattern not covered by current rules.
- Repeated review comments about the same inconsistency.
- Frequent one-off exceptions that indicate rule gaps.
- New security, compliance, or reliability constraint.

## Ownership
- PR author performs the initial rules drift check.
- Reviewer confirms status accuracy before approval.
- Tech lead resolves disagreements on rule updates.
