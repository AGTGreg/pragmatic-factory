# Vendor Renewal Tracker — filled example

**Company:** Northwind Services (fictional, 400 people)
**Owner:** Maya Chen, owner, Procurement Operations
**Date:** 2026-11-30
**Status:** example — accepted at G3

---

## 1. Problem

### The problem

Northwind has 120 vendor contracts. Renewal dates, owners, and annual costs live in one spreadsheet maintained by procurement. Three renewals were missed last year. Finance cannot see committed spend without asking Maya. Legal asks for renewal dates and gets a stale export. When an owner leaves, their renewals go quiet.

### Evidence

- **How often:** about 10 renewals a month; 3 missed in the last 12 months.
- **What it costs:** one missed renewal auto-renewed at a higher rate (estimated €18,000); finance spends about 4 hours a month consolidating spend; legal spends about 2 hours a month answering date questions.
- **What goes wrong:** no shared view, no owner accountability, no “due soon” signal, no audit trail.
- **Source:** Maya’s spreadsheet, two finance interviews, one legal interview, the renewal that was missed.

### Today’s workaround

A shared spreadsheet with tabs per category. Owners update it inconsistently. Finance exports it monthly. Legal asks by email. There is no reminder and no history.

### Users

| Who | What they need | How they do it today |
|---|---|---|
| Procurement lead (Maya) | See what is due, who owns it, change the owner/date | Spreadsheet filter |
| Finance analyst | See annual cost by vendor/category | Ask Maya for an export |
| Legal counsel | See renewal dates and contract owners | Ask by email |

### Success

- **Observable outcome:** a procurement, finance, or legal user can answer “what is due in the next 90 days, and who owns it?” without asking Maya.
- **Measure:** zero missed renewals in the first quarter; time to answer under 2 minutes; finance stops asking for the monthly export.
- **Not a success metric:** number of features, number of logins, spreadsheet cells.

### Smallest useful slice

A read-only list of vendors with renewal date, owner, annual cost, and a “due in 90 days” filter; a detail view; the ability to change the owner and the renewal date. No import, no reminders, no PDFs.

### Build / buy / do not build

**Recommendation:** build a small internal tool.

**Why:** the three procurement suites evaluated were priced and scoped for a much larger vendor estate; the spreadsheet is failing at 120 vendors; a small tool on the company’s existing platform can cover the core workflow in weeks.

**Alternatives considered:** three procurement suites (too heavy/expensive), fixing the spreadsheet (no shared access or audit), an IT queue build (too slow for the renewal cycle).

### Directions considered

| Direction | What it is | Includes | Leaves out | Effort / risk | Recommended? |
|---|---|---|---|---|---|
| A | Fix the spreadsheet | Owner column, a “due in 90 days” view, a shared link | Shared access control, audit trail, an owner history | Low; still one editor, no history | no |
| B | Build a small renewal tracker | List, detail, owner/date edit, 90-day filter, three roles | Reminders, import, PDFs, e-signature, vendor scoring | Medium; hosting and support | yes |
| C | Maya’s own direction | — | — | — | not used |

### Chosen direction

- **Owner chose:** B.
- **Why:** finance and legal need read access, and the audit trail was the reason the spreadsheet failed.
- **Date:** 2026-11-24.
- **Recorded in:** `LOG.md`.

### Data and access

- **Data types:** vendor names, contract dates, annual cost (confidential), owner (employee name), notes.
- **Where it lives today:** a shared spreadsheet on the company drive.
- **Where it will live:** the company’s internal app platform, EU region.
- **Who can see it:** procurement (all), finance (all cost), legal (dates/owners, no cost), admin (all).
- **Who can change it:** procurement and admin; finance read-only; legal read-only.
- **Copies/exports:** a CSV export for finance, generated on demand; no other copies.
- **SSO / roles / audit / retention:** company SSO; three roles; audit trail on changes; retain for 7 years; delete via admin with a recorded reason.
- **IT/security approvals:** SSO app registration, internal hosting, data review. Lead time: 2 weeks.

### Open questions

| # | Question | Owner | Needed by | Status |
|---|---|---|---|---|
| Q1 | Can the tool read the spreadsheet export directly, or is manual entry required for v1? | IT | G1 | answered: manual entry for v1; CSV import in v2 |
| Q2 | Does finance need cost by category, or only by vendor? | Finance | G1 | answered: by vendor for v1 |
| Q3 | Are reminder emails in scope for v1? | Maya | G1 | answered: no, v2 |

---

## 2. Mission

### What this is

A small internal vendor renewal tracker. It shows the vendors, their renewal dates, owners, annual cost, and status, so procurement, finance, and legal can see what is due and who owns it.

### Who it is for

- Procurement: owns the renewals and keeps the data current.
- Finance: needs committed spend visibility.
- Legal: needs dates and owners, not cost.

This is not a procurement suite.

### What it must never become

1. A contract authoring or e-signature tool.
2. A vendor scoring or sourcing platform.
3. A document store for contract PDFs.
4. A purchasing or invoice system.
5. An automatic email sender that commits the company to a renewal.
6. A place to store personal data about vendor contacts beyond a name and work email.

### Hard constraints

- **Data:** vendor, contract, cost, owner; no contract PDFs, no personal data beyond work contact.
- **Access:** company SSO; procurement/edit, finance/read cost, legal/read dates and owners, admin.
- **Integrations:** the spreadsheet export only in v1; no automatic email.
- **Hosting:** company internal app platform, EU region.
- **Budget:** no new monthly vendor; incremental hosting under €50/month.
- **Irreversible actions:** deleting a vendor/contract, changing roles, or exporting cost always needs a human.

### What the factory does not own

- The vendor relationship and the contract terms.
- Who is allowed to approve a renewal.
- The retention policy for contracts.
- The finance categorization rules.

### Approved

- **G1:** approved by Maya Chen on 2026-11-24. See the log below.

---

## 3. Demo notes

### Core journey

A procurement lead opens the tracker, sees the renewals due in the next 90 days, opens one, and changes the owner.

### Screens

| Screen | What the user sees | What they do | What changes |
|---|---|---|---|
| Renewal list | Summary cards (overdue, 30 days, 90 days, annual spend), search, status/owner filters, table | Filter, search, open a row | Nothing |
| Renewal detail | Vendor, contract dates, annual cost, owner, status, notes | Change owner/date/status, add a note | The record and the audit trail |
| Add vendor | A short form | Add a vendor/contract | It appears in the list |

### What is mock

- 8 vendors with realistic names, dates, and costs.
- No backend; data lives in the page.
- No login; the demo assumes a signed-in procurement lead.
- What would need a backend: saving, roles, the spreadsheet import, the audit trail.

### Review script

1. “Find the next renewal that needs action.”
2. “Change the owner to yourself.”
3. “What would you do next?”

### Review notes and approval

| Who | Date | What they did | What confused them | What they asked for |
|---|---|---|---|---|
| Maya Chen (project owner) | 2026-11-27 | Reviewed v2 | Approved; wanted the 90-day view and “renewal date” | G2 approval |
| Procurement lead | 2026-11-25 | Completed in 40 s | Looked for a 90-day filter | A “due in 90 days” view |
| Finance analyst | 2026-11-25 | Completed | Could not tell if cost was annual or monthly | Label “annual cost” |
| Legal counsel | 2026-11-25 | Completed | “Contract end” vs “renewal date” | Use “renewal date” |

Other feedback — CSV export, inactive-owner filter, a note field, the audit trail — was logged for the spec or v2.

### Changes between rounds

- Added the “due in 90 days” filter after the procurement lead and finance analyst looked for it.
- Renamed “contract end” to “renewal date.”
- Added the “annual” label to cost.
- Hid inactive owners in the owner dropdown.

### Approved version

- **File:** `demo/index.html` (v2)
- **Date:** 2026-11-27
- **Approved by:** Maya Chen
- **G2 record:** see the log below.

### Not shown in the demo

- The real data connection.
- Permissions and SSO.
- Reminder emails.
- The audit trail.
- The CSV import/export.

---

## 4. Spec (condensed)

### Purpose and users

A small internal tracker for 120 vendor contracts. Procurement edits; finance reads cost; legal reads dates and owners.

### Vocabulary

| Word | Meaning | Avoid |
|---|---|---|
| Vendor | A company we buy from | supplier, account |
| Renewal | The date a contract needs action | expiry, end date |
| Owner | The person responsible for the renewal | manager, assignee |
| Annual cost | The yearly contract value | spend, amount |

### Flows and screens

**Renewal list.** Summary cards: overdue, due in 30 days, due in 90 days, annual spend. Search by vendor/owner. Filter by status and owner. Table columns: vendor, renewal date, owner, annual cost, status. Default sort: renewal date ascending. Empty state: “No renewals match these filters.”

**Renewal detail.** Vendor name, category, contract start/end, renewal date, annual cost, owner, status, notes. Editable: owner, renewal date, status, notes. Save updates the record and writes an audit row. Validation: renewal date required; owner required; cost non-negative.

**Add vendor.** Vendor name, category, contract start/end, renewal date, annual cost, owner, status, notes. Creates the vendor and the first contract. Validation as above. Duplicate vendor name warns but allows with confirmation.

### Acceptance criteria

1. A first-time user can filter the list to renewals due in the next 90 days and sees only those rows.
2. A user can change the owner of a renewal and see the new owner after reload.
3. A user can change the renewal date and see the status badge update.
4. A user without the finance role cannot see the annual cost.
5. Every change appears in the audit trail with who and when.
6. A user can add a vendor and see it in the list.
7. A user can search by vendor or owner.
8. An overdue renewal shows a red “Overdue” badge.
9. An inactive owner is not selectable for a new assignment.
10. The list loads in under 2 seconds with 500 vendors.
11. The CSV export contains the visible columns and respects the finance role.
12. The app works at 1280 px and 390 px without horizontal scroll.

### Data entities

| Entity | Fields | Rules | Sensitive? |
|---|---|---|---|
| Vendor | name, category, website | name required, unique | no |
| Contract | vendor, start, end, annual cost, owner | one active contract per vendor | cost confidential |
| Renewal | contract, due date, status, owner, notes | due date required; status planned/in progress/done | no |
| Audit | entity, entity id, field, old, new, actor, timestamp | append-only | actor = employee |

### Non-functional requirements

- **Identity/SSO:** company SSO; no local passwords.
- **Roles:** procurement (edit), finance (read + cost + export), legal (read dates/owners), admin.
- **Audit:** who changed what, when; append-only.
- **Hosting/region:** company internal app platform, EU.
- **Retention/deletion:** 7 years; deletion by admin with a reason.
- **Backup/restore:** daily; restore tested before launch.
- **Performance:** 500 vendors, list under 2 s.
- **Accessibility:** keyboard, contrast, labels, focus.
- **Browser/device:** desktop Chrome/Edge; mobile read-only.
- **Cost ceiling:** under €50/month incremental.

### IT/security requirements

- SSO app registration and role mapping.
- Internal hosting approval; EU region.
- Data review: vendor, cost, employee owner; no PDFs; no personal data beyond work contact.
- CSV export logged.
- Secrets in the platform secret store.
- Blockers: none after the 2026-11-26 review.

### Slices

1. Read-only list + detail with mock data.
2. Add/edit a renewal, with audit.
3. Filters + search + status badges.
4. CSV export for finance.

### Out of scope

Contract authoring, e-signature, vendor scoring, PDF storage, purchasing/invoices, automatic reminders (v2), automatic spreadsheet import (v2).

### Open questions

| # | Question | Owner | Needed by |
|---|---|---|---|
| Q1 | Should the CSV export include notes? | Finance | v1 build |
| Q2 | Who is the backup admin? | Maya | handover |

---

## 5. Acceptance (condensed)

### Scenarios

| # | Scenario | Result | Evidence |
|---|---|---|---|
| A1 | Find the next renewal | Pass | Screenshot |
| A2 | Change the owner | Pass | Audit row |
| A3 | Change the renewal date | Pass | Status badge |
| A4 | Finance sees cost; legal does not | Pass | Screenshots |
| A5 | Audit trail records a change | Pass | Audit row |
| A6 | Add a vendor | Pass | Screenshot |
| A7 | Search by vendor/owner | Pass | Screenshot |
| A8 | Overdue badge | Pass after fix | Screenshot |
| A9 | Inactive owner not selectable | Pass after fix | Screenshot |
| A10 | 500 vendors under 2 s | Pass | Timing |
| A11 | CSV export respects role | Pass | CSV |
| A12 | 1280 px and 390 px, no horizontal scroll | Pass | Screenshots |

### Checks

| Check | Result |
|---|---|
| Tests | Pass (42) |
| Lint/type | Pass |
| Build | Pass |
| Security scan | Pass (no high/critical) |
| Accessibility | Pass (keyboard, contrast, labels) |
| Performance | Pass (1.2 s at 500 vendors) |

### Data/security

- SSO works; roles correct; no cross-role leak.
- Audit records who changed what.
- EU hosting; no copies beyond the CSV export.
- Secrets in the platform store; no secrets in the repo.
- Retention/deletion policy applied.
- IT/security signed off 2026-11-29.

### Issues

| # | Severity | Finding | Owner | Decision |
|---|---|---|---|---|
| 1 | Medium | Inactive owners appeared in the dropdown | Agent | Fixed |
| 2 | Medium | Overdue badge did not show for past dates | Agent | Fixed |
| 3 | Low | CSV export includes hidden columns | Agent | Deferred to v2 |

### Sign-off

- **Owner:** Maya Chen, 2026-11-30
- **IT/security:** Northwind IT, 2026-11-29
- **G3:** approved.

---

## 6. Handover (condensed)

### What it does

A small internal tracker for vendor renewals: see what is due, who owns it, and the annual cost.

### Access

- **URL:** `https://vendors.internal.northwind.example` (example)
- **Sign-in:** company SSO
- **Access request:** procurement or finance role via IT
- **First step:** open the list, filter to “Due in 90 days.”

### Owner and support

- **Owner:** Maya Chen, Procurement Operations.
- **Backup:** Procurement ops lead.
- **Support:** Northwind IT service desk, `#procurement-tools` channel.
- **Bug report:** service desk ticket with what you did, what you expected, what happened, a screenshot, the vendor name.

### Runbook

- **Hosting:** internal app platform, EU.
- **Restart:** platform console → service → restart.
- **Rollback:** deploy previous version from the platform release list.
- **Backup/restore:** daily; restore tested 2026-11-28.

### Known limits

- No email reminders in v1.
- No automatic spreadsheet import; manual entry in v1.
- No contract PDF storage.
- Mobile is read-only.
- CSV export includes some hidden columns (low priority).

### Cost

- Under €50/month incremental hosting; no new vendor.
- Paid by Procurement Operations.

### Next steps

1. CSV import from the spreadsheet (v2).
2. Email reminders for 30/60/90 days (v2).
3. Department/category view for finance (v2).

---

## 7. Log

### Decisions

| Date | Decision | Why | Approver |
|---|---|---|---|
| 2026-11-24 | Build, not buy | The three suites were too heavy/expensive for 120 vendors | Maya |
| 2026-11-24 | Direction B: small tracker | Finance/legal need read access; audit trail | Maya |
| 2026-11-24 | No PDF storage | Contract PDFs live in the document management system | Maya |
| 2026-11-24 | No e-signature | Legal uses a separate tool | Maya |
| 2026-11-27 | Add the 90-day filter | Procurement lead and finance analyst looked for it | Maya |
| 2026-11-27 | Build mode: guided | Finance data; Maya wanted to see each slice | Maya |
| 2026-11-27 | Rename “contract end” to “renewal date” | Users’ word | Maya |
| 2026-11-30 | Accept v1 with two known limits | No reminders, no import; both v2 | Maya |

### Open questions

| # | Question | Owner | Status |
|---|---|---|---|
| Q1 | CSV export notes? | Finance | open |
| Q2 | Backup admin? | Maya | open |
| Q3 | Import format? | IT | v2 |

### Gates

- **G1:** approved by Maya Chen, 2026-11-24.
- **G2:** approved by Maya Chen, 2026-11-27; demo v2.
- **G3:** approved by Maya Chen, 2026-11-30; IT sign-off 2026-11-29.
