# Spec — <tool name>

**Status:** draft | approved
**Built from:** approved demo <version/date>; `PROBLEM.md`; `MISSION.md`
**Owner:** <owner name>

## 1. Purpose and users

<One paragraph. Who the tool is for and what they need.>

## 2. Vocabulary

One user-facing word per concept. Use these words everywhere.

| Word | Meaning | Avoid |
|---|---|---|
| Vendor | <a company we buy from> | supplier, account |
| Renewal | <the date a contract needs action> | expiry, end date |
| Owner | <the person responsible for the renewal> | manager, assignee |

## 3. Flows and screens

### <Screen 1 — Renewal list>

- **Sees:** <the table, columns, default sort, the 90-day summary.>
- **Does:** <search, filter by owner/status, open a row.>
- **Changes:** <nothing on this screen.>
- **Error/empty:** <what shows when there are no renewals.>
- **Out of scope:** <bulk edit, export.>

### <Screen 2 — Renewal detail>

- **Sees:** <vendor, contract, renewal date, owner, annual cost, status, notes.>
- **Does:** <change owner, change renewal date, add a note.>
- **Changes:** <the record and the audit trail.>
- **Error:** <invalid date, missing owner.>

## 4. Acceptance criteria

1. <A first-time user can filter the list to renewals due in the next 90 days and sees only those rows.>
2. <A user can change the owner of a renewal and see the new owner after reload.>
3. <A user without the finance role cannot see the annual cost.>
4. <Every change appears in the audit trail with who and when.>

## 5. Data entities

| Entity | Fields | Rules | Sensitive? |
|---|---|---|---|
| Vendor | name, category, website | name required, unique | no |
| Contract | vendor, start, end, annual cost, owner | one active contract per vendor | cost = confidential |
| Renewal | contract, due date, status, owner, notes | due date required; status one of planned/in progress/done | no |

## 6. Non-functional requirements

- **Identity/SSO:** <company SSO; no local passwords.>
- **Roles:** <procurement (edit), finance (view cost), admin.>
- **Audit:** <who changed what, when.>
- **Hosting/region:** <approved environment; EU if required.>
- **Retention/deletion:** <how long; who can delete.>
- **Backup/restore:** <frequency; tested? >
- **Performance:** <e.g., list loads under 2 s for 500 vendors.>
- **Accessibility:** <keyboard, contrast, labels, focus.>
- **Browser/device:** <desktop Chrome/Edge; mobile optional.>
- **Cost ceiling:** <monthly, who pays.>

## 7. IT/security requirements

- <Data flow and approvals.>
- <Integrations and permissions.>
- <Secrets and where they live.>
- <Blockers: what must be answered before build.>

## 8. Slices

1. <List + detail, read-only, mock data.>
2. <Add/edit a renewal, with audit.>
3. <Filter to 90 days, owner filter.>
4. <Import from the spreadsheet (if approved).>

## 9. Out of scope

- <Contract authoring.>
- <E-signature.>
- <Vendor scoring.>
- <Storing PDFs.>

## 10. Open questions

| # | Question | Owner | Needed by |
|---|---|---|---|
| Q1 | <Can the tool read the contract spreadsheet?> | <IT> | <date> |
