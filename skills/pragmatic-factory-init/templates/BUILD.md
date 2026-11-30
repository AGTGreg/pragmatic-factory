# Build — <tool name>

**Owner:** <owner name>
**Started:** <YYYY-MM-DD>
**Spec:** `SPEC.md` <version/date>
**Demo:** `demo/index.html` <version/date>
**Build mode:** guided | one-go
**Budget / stop condition:** <time or tokens; stop on a blocker>

## Environment

- **Code location:** <repo/folder/internal platform>
- **Access:** <who, what permissions>
- **Development data:** <mock data; no real customer/employee data unless approved>
- **Production data:** <approved environment and source>
- **Hosting:** <platform/region>
- **Secrets:** <approved secret store>
- **Rollback:** <how>

## Slices

| # | Slice | Status | Demo shown | owner decision |
|---|---|---|---|---|
| 1 | Read-only list + detail | <built / in progress / not started> | <date/link> | <accept/revise/stop> |
| 2 | Add/edit a renewal, with audit | | | |
| 3 | Filters + search + badges | | | |
| 4 | CSV export for finance | | | |

## Check results

| Slice | Tests | Lint/type | Build | Security | Accessibility | Performance |
|---|---|---|---|---|---|---|
| 1 | <pass/fail/count> | | | | | |
| 2 | | | | | | |

## Final manual test

- **Tester:** <owner>
- **Date:**
- **Scenarios:** `ACCEPTANCE.md`
- **Result:** <pass/fail>
- **Known issues:**

## Notes and decisions

- <What changed from the spec and why.>
- <What was mocked and when it becomes real.>
- <Any blocker, with owner and date.>

## Stop-and-ask events

| Date | Event | Decision | Approver |
|---|---|---|---|
| <date> | <auth/role change, migration, new service> | <what was decided> | <owner/IT> |
