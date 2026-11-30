# Acceptance — <tool name>

**Owner:** <owner name>
**Version tested:** <commit/build/date>
**Environment:** <staging/production>

## Scenarios

### A1 — Find the next renewal

- **Setup:** <signed in as procurement; 8 vendors seeded.>
- **Steps:** <open the tracker; filter to “next 90 days”.>
- **Expected:** <only the renewals due in 90 days, sorted by date.>
- **Evidence:** <screenshot / record IDs.>
- **Result:** <pass / fail.>

### A2 — Change the owner

- **Setup:** <one renewal assigned to Alex.>
- **Steps:** <open it; change owner to Sam; reload.>
- **Expected:** <Sam is the owner after reload; the audit shows the change.>
- **Evidence:** <screenshot / audit row.>
- **Result:** <pass / fail.>

### A3 — Finance-only cost

- **Setup:** <signed in as a procurement user without the finance role.>
- **Steps:** <open a renewal.>
- **Expected:** <annual cost is not visible.>
- **Evidence:** <screenshot.>
- **Result:** <pass / fail.>

<Add 8–12 scenarios total. Each one should be something a first-time user can do.>

## Technical checks

| Check | Command / method | Result | Evidence |
|---|---|---|---|
| Tests | <command> | <pass/fail> | <link/count> |
| Lint/type | <command> | <pass/fail> | <link> |
| Build | <command> | <pass/fail> | <link> |
| Security scan | <command/tool> | <pass/fail> | <link> |
| Accessibility | <tool/manual> | <pass/fail> | <notes> |
| Performance | <method> | <result> | <notes> |

## Data/security checks

- [ ] SSO works; no local passwords.
- [ ] Roles are correct; no cross-role data leak.
- [ ] Audit trail records who changed what.
- [ ] Data lives in the approved environment; copies/exports are known.
- [ ] Secrets are in the approved store, not the repo or chat.
- [ ] Retention/deletion matches policy.
- [ ] IT/security has signed off.

## Operational checks

- [ ] Runbook exists; a second person can follow it.
- [ ] Backup/restore works, or data is recoverable.
- [ ] Owner and support path are named.
- [ ] Cost is known and approved.
- [ ] Bug-report path exists.

## Issues

| # | Severity | Finding | Owner | Decision |
|---|---|---|---|---|
| 1 | <blocking/high/medium/low> | <what> | <agent/owner/IT> | <fix now / before launch / accept / defer> |

## Sign-off

- **Owner:** <name, date>
- **IT/security:** <name, date>
- **G3:** <approved / revise / stop> — see `LOG.md`.
