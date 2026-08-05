---
name: invoice
description: Raise an invoice on the timing the contract already fixed, log it against the engagement, and attach the one page of evidence that stops it being queried - use when a payment trigger falls due or a deposit has to go out with a contract.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# invoice

An invoice is a request for money that arrives in a building where nobody has met you.

The person who opens it did not sit in the discovery call, has never seen the baseline, and cannot tell your work from any other line on the ledger. They can only check whether the document is correct and whether anyone internally has said it is fine to pay. Most late payment in professional services is not a refusal. It is an invoice that could not be processed, sitting in a queue behind an invoice that could.

So this skill does two things. It gets the administrative facts right, which is unglamorous and is most of the battle. And it attaches the month's result to the invoice, which is the part almost nobody does.

**Attach the evidence.** An invoice that arrives with one page saying what moved gets queried less than one that arrives alone, because the person approving it has something to point at when their director asks what this is. It also does something for the practice: it puts the distance travelled in front of the buyer on the one day of the month they are definitely thinking about what you cost. `ETHOS.md` principle 1 is the whole argument, and this is the cheapest place in the system to apply it.

This skill never sets a price. The fee was agreed at stage 04 and it sits in `signed:`. All that happens here is that an agreed fee is split across dates the contract already named.

## Reads

`clients/<id>/brief.md`, and specifically the `## Terms` block, which is where `contract` put the payment timing. Also `legal_entity`, `billing_contact`, `po_required`, `invoice_route` and `sales_tax_position` from the `## Intake` block.

```bash
awk '/^## Terms/{f=1} /^## Expectations/{f=0} f' clients/<id>/brief.md
```

The `signed:` notes key for the fee and the option name. The `contract:` key for the countersigned file.

`clients/<id>/ledger.md` for the baseline measures and any re-cuts, which is where the evidence page comes from.

The payment terms line of section 5 of `PRACTICE.md`, and nothing else from section 5. This skill never sees a rate.

```bash
grep -i '^- \*\*Payment terms:\*\*' PRACTICE.md
```

## Preconditions

Stop at the first failure and name it.

1. The row is `type: client` and `signed:` names a fee. The single exception is the deposit invoice, which is raised alongside the contract while the row is still `prospect` at stage `04`, because the deposit and the contract go in the same email. `contract` says so and this skill agrees with it.
2. `legal_entity` is not `UNKNOWN`. An invoice addressed to the trading name when the group pays through a different registered entity is an invoice that will be returned, three weeks from now, with no explanation.
3. `clients/<id>/brief.md` has a payment schedule in `## Terms`. If it does not, the contract did not settle payment timing and you are about to invent a date. Go back to `contract`.
4. `po_required` is answered. If it is `yes` and you do not have the number, get the number before raising anything. A missing purchase order is the most common reason a correct invoice is never paid, and it is invisible from your side because nothing bounces.

## Step 1 - Take the timing from the contract, never from the calendar

The `## Terms` block holds three things this skill needs and they are all decisions somebody already made.

| From Terms | What it fixes here |
| --- | --- |
| `payment_schedule` | Which trigger fires today and what amount goes with it |
| the suspension line | The date this invoice becomes a `chase` problem, computed now, not later |
| `quiet_clause` | Whether fees continue during a pause, which changes whether this month's invoice goes out at all |

Then apply the gap. `payment_terms_standard` from intake is what their system actually does, and it is frequently not what the contract says. If they pay on 60 and the contract says 30, the due date on your document is 30 and the date you plan your own cash around is 60. Record both. Planning on the contract date when the organisation has never once paid on it is how a solo practice ends up surprised by something entirely predictable.

**Dates, not milestones.** If the contract set milestone triggers, raise the invoice on the date the milestone was scheduled for, not the date you decide it was met. A milestone invoice invites an argument about whether the milestone happened, held by someone who has never seen the work. `contract` clause 4 explains why and this skill does not relitigate it.

## Step 2 - The seven fields that determine whether you get paid

Everything else on an invoice is decoration. These seven are the ones that cause a rejection, and five of them are already on disk.

1. **Your invoice number.** Sequential across the whole practice, never reused, never skipped. Gaps in a sequence are a question at audit and you will not remember the answer.
2. **Their registered legal entity**, exactly as in `legal_entity`. Not the trading name, not the group.
3. **The purchase order number**, if `po_required` is `yes`. On the document, not in the covering email.
4. **The route**, from `invoice_route`. A portal submission that never happened is not an unpaid invoice, it is an unsubmitted one, and the difference matters enormously at rung 1 of `chase`.
5. **The billing contact**, from `billing_contact`. The buyer is not the billing contact and sending it to the buyer adds a week.
6. **The description**, which is the result, not the activity. "Margin Recovery, second of four scheduled payments" is unarguable. "Consultancy services, July" invites a query about what was done, which is a query about your work.
7. **The due date**, as a date. Not "30 days".

Get the next number like this rather than keeping a counter file:

```bash
grep -ho 'INV-[0-9]\{4\}' .state/engagements.md | sort -u | tail -1
```

The sales tax position comes from `sales_tax_position` and is copied as a fact. **What you are required to charge, register for or state is a question for your accountant and this repo is not one.** The same goes for statutory late payment interest, which exists in many jurisdictions and is not the same thing as the interest clause in your contract.

## Step 3 - The evidence page

One page. Four lines is usually enough and six is the limit. It goes with the invoice, not after it, and it is written for the person who approves the payment rather than the person who hired you.

| Line | What goes in it |
| --- | --- |
| What moved | One measure from `clients/<id>/ledger.md`, its current value, and its value at baseline |
| Where the number came from | The `source` field of that measure block, verbatim |
| What happened this period | Two sentences from the session record, decisions and owners, not activity |
| What is next | The one thing the next period produces |

**Never write a number that is not in the ledger with a source and a date.** If no re-cut exists yet, say what was set up and what it is built to move, and do not imply a result. An invented improvement on an invoice is the fastest way to destroy the only asset this system builds, and it will be checked, because finance functions check numbers for a living. `ETHOS.md` principle 1.

Early in an engagement there is often nothing to report and that is fine. Write the baseline itself: "Baseline recorded 12 August, confirmed by your Financial Controller. Three measures, definitions attached." That is evidence of a kind and it reads as competence rather than as a claim.

The session material this page wants is whatever `kickoff` and `session-note` left in `clients/<id>/sessions/`, and the measures are whatever `baseline` recorded and `measure` re-cut. Write from those and from nothing else.

## Step 4 - Raise it

### The Invoice Ninja path

[Invoice Ninja](https://github.com/invoiceninja/invoiceninja) handles invoices, quotes and time tracking. It is optional. See `INTEGRATIONS.md`.

1. Create the invoice as a **draft**, with the client, the entity, the purchase order number, the line description and the due date.
2. Attach the evidence page.
3. Stop. Report the draft reference and the URL.
4. The user opens it, reads it, and sends it.

**Never call the email or send endpoint, and never enable the tool's automatic payment reminders.** Those reminders transmit to a client on a schedule with nobody reading them, which is the exact failure `chase` exists to prevent. `ETHOS.md` principle 5, and `INTEGRATIONS.md` draws the same line for every tool in it.

The token lives in the user's shell environment. Reference the variable name. Never read its value, never echo it, never write it into any file in this repo.

### The manual path, which is fine

1. Write the invoice to `invoices/<id>-INV-<NNNN>.md` using the seven fields above.
2. Write the evidence page underneath it in the same file, under a `## Evidence` heading.
3. Export to PDF.
4. Email it to `billing_contact`, or submit it through `invoice_route`, with the buyer copied.
5. Record the submission date, which is the date that matters if the portal loses it.

A practice raising fewer than forty invoices a year does not need the integration. The seven fields and the evidence page are the whole method and a markdown file holds them perfectly well.

## Step 5 - Render the evidence page

The invoice itself goes through whatever the client's route expects. The evidence page is the part a person reads, and the person reading it approves payments for a living.

`brand/page.md` is the contract: copy `brand/page.html`, fill the slots from `brand/kit.json`, `kind` is `Evidence`. It renders one measure, its source and the two sentences of what happened, in the same identity as everything else they have had from you. Its PDF path is in the same file, which matters here because a portal that takes an attachment usually takes a PDF and nothing else.

Run `brand-kit` first if `brand/kit.json` does not exist. Skip the render entirely on the manual path if the client is paid by email and reads the body.

Four to six lines, written to `brand/language.md`. Its two greps run before the invoice moves.

## Update state

Write one `invoice:` line per invoice into the notes block for that `id`. The key repeats, in the same way `touch:` and `change:` repeat. Append, never rewrite.

```
invoice: INV-0114 - USD 11600 - raised 2026-08-01, due 2026-08-31 - draft (2026-08-01) - portal
```

States are `draft`, `sent`, `part-paid`, `paid`, `written-off`. The date in brackets is the date that state was reached. When the state changes, append a new line rather than editing the old one, so the file carries the history and `chase` can see how long each stage took.

On raising, also set on the pipeline row:

- `next_action`: `Send INV-<NNNN> to <billing contact>` while it is a draft, then `WAITING: payment of INV-<NNNN>` once it is sent
- `due`: the due date from the contract, so `next` rule 3 surfaces it the day it goes past

Nothing else on the row changes. **The `value` column is the fee signed and this skill never touches it.** `progress` weights the pipeline on that column, and an invoice is not a change in what was sold.

## Output format

```
Invoice: <id> - <organisation>

Number: INV-<NNNN>
Amount: <currency and amount>
Trigger: <which line of the payment schedule fired>
Raised: <YYYY-MM-DD>   Due: <YYYY-MM-DD>
Their system actually pays on: <n> days - plan for <YYYY-MM-DD>
Suspension date if unpaid: <YYYY-MM-DD> (<n> days past due, from the contract)

Entity: <registered name, company number>
To: <billing contact, title>
PO: <number | not required | MISSING>
Route: <portal name | email>

Evidence attached: <the measure named, or "baseline only", or NONE>
Source: <the source line from the ledger, or none>

File: invoices/<file>
Evidence page rendered: <invoices/<id>-INV-<NNNN>-evidence.html | .pdf | not rendered - email body>
Next: read it, then send it. Nothing has been sent.
```

## Rules

- Never set, derive, round or negotiate a fee. The fee is a fact in `signed:` and the schedule is a fact in `## Terms`.
- Never raise an invoice for an amount the contract does not name. If the work has grown, that is a change note, and `contract` prices it as a result.
- Never invoice for hours, days or sessions, even where the client asks for the breakdown. Stage 04 spent six skills removing that unit and an invoice line item hands it straight back.
- Never send. Draft it and stop, including when the user asks otherwise.
- Never enable an automatic reminder, a dunning sequence or a scheduled email in any invoicing tool.
- Never put a number on the evidence page that is not in `clients/<id>/ledger.md` with a source and a date.
- Never skip or reuse an invoice number.
- Never address an invoice to the trading name when `legal_entity` says otherwise.
- Never raise the next scheduled invoice while an earlier one is at rung 3 or beyond in `chase`. Two unpaid invoices is a different conversation from one, and it should be a deliberate one.
- Never read, echo, copy or write down an API token. Reference the variable name.
- Never give tax or late-payment interest advice. Name it as a question for their accountant and stop.

## Judgement the user has to make, not you

- Whether this month's engagement produced anything worth putting on the evidence page. A thin page is better than a padded one and worse than an honest "baseline recorded, first re-cut due in October".
- Whether to invoice at all during a quiet period. The contract says fees continue for one cycle. Whether to invoke that with a client whose sponsor is off sick is a relationship decision and only they can make it.
- Whether to chase the purchase order before raising, or raise and chase in parallel. Parallel is faster and occasionally annoys a procurement function that will then be slower for a year.
- Whether the description reads as a result to somebody who has never met them. Read it once as the approver, not as the practitioner.
- Whether to run an invoicing tool at all. Under forty invoices a year, almost certainly not.
