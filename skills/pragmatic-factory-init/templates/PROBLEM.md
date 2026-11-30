# Problem — <tool name>

**Owner:** <owner name>
**Last updated:** <YYYY-MM-DD>

## The problem

<In the owner’s words. What happens today, how often, and why it matters.>

## Evidence

- **How often:** <e.g., 3 missed renewals last year.>
- **What it costs:** <time, money, risk, customer impact.>
- **What goes wrong:** <the specific failure: missed date, duplicate entry, no visibility, manual work.>
- **Source:** <spreadsheet, interview, incident, report.>

## Today’s workaround

<What people do now: spreadsheet, email, a shared drive, a tool that almost fits. Where it breaks.>

## Users

| Who | What they need | How they do it today |
|---|---|---|
| <Procurement lead> | <See renewals due in 90 days> | <Manual spreadsheet filter> |
| <Finance> | <See annual cost by vendor> | <Ask procurement> |

## Success

- **Observable outcome:** <what a user can do after the tool exists that they cannot do today.>
- **Measure:** <e.g., zero missed renewals in the first quarter; time to answer “what is due?” under 2 minutes.>
- **Not a success metric:** <e.g., number of features, number of logins.>

## Smallest useful slice

<The smallest end-to-end version that is useful on its own. One user group, one workflow, one outcome.>

## Build / buy / do not build

**Recommendation:** <build | buy | do not build | fix the spreadsheet>

**Why:** <the main reason.>

**Alternatives considered:** <SaaS, internal tool, spreadsheet, IT platform, vendor.>

## Directions considered

<At most two concrete directions. Include a non-build direction when it is credible.>

| Direction | What it is | Includes | Leaves out | Effort / risk | Recommended? |
|---|---|---|---|---|---|
| A | <fix the spreadsheet> | <owner column, 90-day view> | <shared audit trail> | <low effort; no shared access> | no |
| B | <build a small tracker> | <list, detail, owner/date edit, 90-day filter> | <PDFs, e-signature, vendor scoring> | <medium; hosting, support> | yes |
| C | <owner's own direction> | <...> | <...> | <...> | <owner wrote it> |

## Chosen direction

- **Owner chose:** <A / B / own>
- **Why:** <the owner's reason, or the recommendation the owner accepted>
- **Date:** <YYYY-MM-DD>
- **Recorded in:** `LOG.md`

## Data and access

- **Data types:** <customer, employee, financial, contract, personal, confidential.>
- **Where it lives today:** <spreadsheet, drive, SaaS, database.>
- **Where it will live:** <approved environment.>
- **Who can see it:** <roles/groups.>
- **Who can change it:** <roles/groups.>
- **Copies/exports:** <none, or where and for how long.>
- **SSO / roles / audit / retention:** <required? answered by whom?>
- **IT/security approvals:** <needed? owner? lead time?>

## Open questions

| # | Question | Owner | Needed by | Status |
|---|---|---|---|---|
| Q1 | <e.g., can the tool read the contract spreadsheet?> | <IT> | <date> | open |

## Approved

- **G1:** approved by <name> on <date>: problem, directions, and scope. See `LOG.md`.
