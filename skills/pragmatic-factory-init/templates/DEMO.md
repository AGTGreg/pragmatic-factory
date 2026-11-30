# Demo — <tool name>

**Owner:** <owner name>
**Last updated:** <YYYY-MM-DD>
**Demo file:** `demo/index.html`

## Core journey

<One sentence: what the demo must prove a user can do. Example: “A procurement lead opens the tracker, sees the renewals due in the next 90 days, opens one, and changes the owner.”>

## Screens

| Screen | What the user sees | What they do | What changes |
|---|---|---|---|
| <List> | <A table of vendors> | <Filter to 90 days> | <The list updates> |
| <Detail> | <One vendor and its renewal> | <Change owner> | <The owner updates> |
| <Add> | <A short form> | <Add a vendor> | <It appears in the list> |

## What is mock

- <Mock data: 8 vendors, realistic names and dates.>
- <No backend; the data is in the page.>
- <No login; the demo assumes a signed-in procurement lead.>
- <What would need a backend: saving, permissions, the real spreadsheet import.>

## Review script

1. <Ask the user to find the next renewal.>
2. <Ask them to change the owner.>
3. <Ask them what they would do next.>

## Review notes and approval

| Who | Date | What they did | What confused them | What they asked for |
|---|---|---|---|---|
| <Project owner> | <date> | Reviewed <version> | <approved / changes> | <G2 approval> |
| <Optional reviewer> | <date> | <completed / stalled at X> | <“I expected…”> | <a filter> |

## Changes between rounds

- <Round 1: added the “due in 90 days” filter after the owner and a reviewer looked for it.>
- <Round 2: renamed “contract end” to “renewal date” because the owner and reviewers used that word.>

## Approved version

- **File:** `demo/index.html`
- **Version/date:** <v1, date>
- **Approved by:** <owner name>
- **G2 record:** see `LOG.md`.

## Not shown in the demo

- The real data connection.
- Permissions and SSO.
- The reminder/email behavior.
- The audit trail.

<These are requirements for the spec, not promises the demo makes.>
