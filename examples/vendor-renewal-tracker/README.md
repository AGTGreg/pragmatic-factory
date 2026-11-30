# Example — Vendor Renewal Tracker

This is a filled example of the Pragmatic Factory. It shows what the artifacts look like when a non-technical owner uses the kit on a real internal-software problem.

## The owner and the problem

**Maya Chen** works in procurement operations at Northwind Services, a 400-person company. She owns the vendor renewal process. Today it lives in a spreadsheet with 120 vendors: contract dates, owners, annual cost, and a notes column. Three renewals were missed last year. Finance cannot see committed spend without asking Maya. Legal keeps asking for renewal dates. When an owner leaves, their renewals go quiet.

Maya does not write code. She has a coding agent through work, with IT approval, and access to the company's SSO and internal hosting platform.

## What the factory produced

| Artifact | File |
|---|---|
| Problem and mission | [`EXAMPLE.md`](EXAMPLE.md) sections 1–2 |
| Demo notes | [`EXAMPLE.md`](EXAMPLE.md) section 3 |
| Spec | [`EXAMPLE.md`](EXAMPLE.md) section 4 |
| Acceptance | [`EXAMPLE.md`](EXAMPLE.md) section 5 |
| Build log | Condensed into [`EXAMPLE.md`](EXAMPLE.md) section 4 and the handover |
| Handover | [`EXAMPLE.md`](EXAMPLE.md) section 6 |
| User guide | Condensed into [`EXAMPLE.md`](EXAMPLE.md) section 6 |
| Log and gates | [`EXAMPLE.md`](EXAMPLE.md) section 7 |
| Clickable demo | [`demo/index.html`](demo/index.html) |

## The three gates

**G1 — Problem and scope.** Maya approved: the problem is missed renewals and no shared visibility; the users are procurement, finance, and legal; the smallest slice is a list, a detail view, and editing the owner/date; non-goals are contract authoring, e-signature, vendor scoring, and storing PDFs; build rather than buy because the three procurement suites were too heavy for a 120-vendor estate. IT confirmed SSO and read-only access to the spreadsheet export.

**G2 — Demo.** Maya, the project owner, approved v2 after a short review with a procurement lead and a finance analyst. They asked for a “due in 90 days” view; the demo had a date column but no filter. They also called the date “renewal date,” not “contract end.” The demo was revised; Maya approved v2. The approved demo became the acceptance contract.

**G3 — Release acceptance.** Maya accepted after twelve scenarios; two first-time users also completed the core scenarios as a check. All passed after two fixes: the owner dropdown did not show inactive users; the “overdue” badge did not appear for a date in the past. IT signed off SSO, roles, and audit. Maya accepted with two known limits: no email reminders in v1, and no automatic spreadsheet import.

**Build mode.** Maya chose **guided** because the tool touches finance data; one-go would be reasonable for a simpler tool.

## What the demo shows

A table of vendors with renewal dates, owners, annual cost, and a status badge. A summary of renewals due in 30 days, 90 days, and overdue. Search and filters. A detail panel where the owner and renewal date can be changed. An “Add vendor” form. All data is mock; refreshing resets it.

## What is deliberately not in the example

- Contract authoring, e-signature, vendor scoring, PDF storage.
- Email reminders (a v2 candidate).
- Automatic spreadsheet import (a v2 candidate; the first version can start with a CSV import or manual entry).
- A full procurement suite. This is a small internal tracker, not a replacement for procurement.

## How to reuse it

1. Open `demo/index.html` in a browser.
2. Read `EXAMPLE.md` to see the filled artifacts.
3. Replace Northwind and the vendor data with your own; keep the structure.
4. Run the `pragmatic-factory-frame` skill with your owner before copying any of the content. The example is a model, not a template to paste.
