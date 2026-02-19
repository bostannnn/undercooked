# Branch Protection Settings

Configure these settings on the default branch in GitHub.

## Required pull request settings
- Require a pull request before merging.
- Require approvals: at least 1.
- Dismiss stale pull request approvals when new commits are pushed.
- Require review from Code Owners.

## Required status checks
- Require status checks to pass before merging.
- Required check: `Governance Checks / pr-governance`.
- Require branches to be up to date before merging.

## Additional protections
- Restrict who can push to matching branches.
- Do not allow force pushes.
- Do not allow deletions.
- Require conversation resolution before merging.
