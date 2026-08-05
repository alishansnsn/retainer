---
name: revenue
description: Report booked, delivered and collected as three separate numbers with the gaps between them made explicit, so the practice stops confusing a signature with cash - use for a month end, a quarter review, or any time the question is how much the practice actually made.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# revenue

Three numbers. Practitioners routinely say one and mean another, and the confusion is not carelessness. It is that a solo practice experiences all three as the same feeling of relief at different moments.

| Number | What it is | The feeling it produces |
| --- | --- | --- |
| **Booked** | Signed. A contract exists and somebody is contractually obliged to pay it. | The one that feels like success |
| **Delivered** | The portion of booked work that has actually happened. What you have earned. | Almost never computed |
| **Collected** | Cash that has cleared. | The one that pays for anything |

The gaps between them are where a solo practice fails. A practice can book a record quarter, deliver most of it, collect a third of it, and run out of money in the same month it announces its best year. Nothing has gone wrong except that one number was being watched.

This skill produces all three, on stated definitions, with both gaps named.

## Reads

`.state/engagements.md`, the pipeline table and the notes block. Same parse as `next` and `progress`.

```bash
awk -F'|' '
  /^## Pipeline/ {p=1; next}
  /^## / {p=0}
  p && /^\|/ && NF==11 && $2 !~ /^ *(id|-+) *$/ {
    for (i=2; i<=10; i++) gsub(/^ +| +$/, "", $i)
    print $2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8"\t"$9"\t"$10
  }' .state/engagements.md
```

Every `invoice:` notes line, which is where collected comes from.

```bash
grep -h '^invoice: ' .state/engagements.md
```

`clients/<id>/brief.md` for `starts` and `ends` on each client, which is what makes delivered computable.

`.state/quarter.md` for `target_revenue`, `committed_revenue`, `floor_revenue`, `starts` and `ends`.

Section 10 of `PRACTICE.md` for the target and floor as recorded there.

```bash
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

Nothing from sections 4 or 5. This skill counts money that has already been agreed. It never derives a fee.

## The three definitions, written down once

These are the definitions this skill uses. State them on every output, because a number without its definition is what caused the problem in the first place.

### Booked

The sum of the `value` column across `type: client` rows whose engagement overlaps the period, **allocated to the period** rather than counted whole.

Allocation matters. A USD 29,000 engagement running from 1 August to 7 November is not USD 29,000 of Q3 revenue. Split it by the share of the engagement term that falls inside the period, straight-line, using `starts` and `ends` from `clients/<id>/brief.md`.

Exclude `prospect`, `declined` and `past` rows. A proposal out for signature is not booked, however confident anyone is. `close-plan` is explicit about why and `forecast` is where that number belongs.

### Delivered

The portion of booked value whose work has actually happened, by **time elapsed against the engagement term**, not by hours worked and not by your sense of progress.

```
delivered for one client = value x (days from starts to today) / (days from starts to ends)
```

Capped at the full value once `ends` has passed. Zero before `starts`.

Time elapsed rather than hours is deliberate. Hours would make an engagement you over-ran on look more delivered than one you ran efficiently, which is exactly backwards, and it reintroduces the unit the whole system exists to remove. A client bought a result over a term. Time elapsed is the honest proxy for how much of that term they have had.

Where an engagement is suspended, delivered stops accruing on the suspension date. The `suspended:` notes key written by `chase` carries it.

### Collected

The sum of `invoice:` lines whose state is `paid`, dated inside the period. Nothing else counts. Not `sent`, not part-paid beyond the part that actually cleared, and not "they have promised it for Friday".

For a `part-paid` line, count the amount that cleared and leave the balance outstanding.

## The two gaps

### Booked minus delivered - work you owe

This is an obligation, not an asset. It is the value of work you have been paid for or promised for and have not yet done. It is the number that tells you how full the next quarter already is before you sell anything, and it is the number people quietly count as success.

If booked minus delivered is large and rising, the practice is selling faster than it delivers, and `capacity` is the file that says whether that is survivable.

### Delivered minus collected - money you have earned and are not holding

**This is the number that kills solo practices**, and it has a plainer name: you are funding your client's working capital, out of your own account, at zero per cent.

Report it as an amount and as days. Days is more useful:

```
days of unpaid delivered work = (delivered - collected) / (delivered per day this period)
```

Thirty days of delivered work unpaid is a normal professional services position. Ninety days is a solvency question dressed as an admin problem, and it is what `chase` exists to prevent.

Where collected exceeds delivered, the difference is **deposits held**, which is also not profit. It is work you owe, already paid for, and if the engagement ends early some of it goes back. Say so rather than reporting a positive gap as strength.

## Step 1 - Compute, in this order

1. Period boundaries from `.state/quarter.md`, or a month if the user asked for a month.
2. Booked, allocated, per client, then totalled.
3. Delivered, per client, capped and stopped for suspensions, then totalled.
4. Collected, from paid invoice lines dated in the period.
5. Both gaps, with delivered minus collected also expressed in days.
6. Outstanding by age: 0 to 30, 31 to 60, 61 to 90, over 90 days past due, with the invoice references.
7. Concentration: the largest client's share of collected. **Working figure: any single client above 40 per cent of collected revenue is a concentration risk**, because losing them is not a bad quarter, it is a different business. Replace the threshold with whatever your own reserves make true.

## Step 2 - Reconcile with what the state files claim

`committed_revenue` in `.state/quarter.md` is what `next` rule 1 fires on, and `progress` renders it against the target. This skill is where it gets checked.

**`committed_revenue` means booked, allocated to this quarter.** That is the definition the rest of the system runs on and this skill does not change it. What this skill does is show the two numbers behind it, so the user can see when committed is flattering.

If `committed_revenue` and the computed booked figure disagree, report both and say which rows account for the difference. Do not silently pick one. `next` behaves differently on the two sides of `floor_revenue` and a wrong committed figure sends the whole practice at the wrong problem.

Then say plainly which of the three numbers has cleared the floor. Booked clearing the floor and collected not clearing it is a common and dangerous position, because `next` rule 1 goes quiet while the bank account does not.

## Update state

Write the report to `revenue-<YYYY-MM-DD>.md` in the working directory, alongside `capacity-*.md` and `value-audit-*.md`. `forecast` reads the most recent one.

Propose, for the user to apply, a corrected `committed_revenue` in `.state/quarter.md` if it disagrees with booked. Propose. Do not apply.

This skill writes no notes keys. It reads the ones `invoice` and `chase` wrote and it does not add to them.

## Output format

```
Revenue - <period> - <YYYY-MM-DD>

Booked      USD <n>   signed and allocated to this period
Delivered   USD <n>   term elapsed against booked
Collected   USD <n>   cleared into the account

Work you owe        USD <n>   booked not yet delivered
Funding them        USD <n>   delivered not yet collected  = <n> days
Deposits held       USD <n>   collected ahead of delivery

Against target      collected <n>% / delivered <n>% / booked <n>% of USD <n>
Against floor       <which of the three have cleared USD <n>>
quarter.md says     committed USD <n>  <- agrees | DISAGREES by USD <n> (<ids>)

OUTSTANDING
  0-30    USD <n>   <refs>
  31-60   USD <n>   <refs>
  61-90   USD <n>   <refs>
  90+     USD <n>   <refs>   <- chase rung <n>

Largest client: <name> at <n>% of collected  <- concentration risk, if over 40%

Definitions: booked = signed, allocated by term. delivered = term elapsed.
collected = cleared. This report never uses one word for another.

File: revenue-<YYYY-MM-DD>.md
```

## Rules

- Never report a single number called revenue. Three numbers or none.
- Never use the word revenue on its own in any output. It is always booked, delivered or collected.
- Never count a proposal, a verbal yes, or a contract that is out for signature as booked. Countersignature only, per `.state/engagements.md`.
- Never count a `declined` or `prospect` row in any of the three.
- Never count an invoice as collected until the state on its `invoice:` line says `paid`.
- Never count a whole engagement into a single period. Allocate it by term.
- Never measure delivered by hours worked. Term elapsed, always.
- Never report deposits held as if they were profit. They are work you owe.
- Never round to the dollar. Round to the nearest hundred and say so.
- Never silently reconcile a disagreement with `.state/quarter.md`. Report both figures and the rows that explain the gap.
- Never write to `.state/` or `PRACTICE.md`. Propose the correction.
- Never infer a payment that is not recorded. If the user says something cleared, it goes on an `invoice:` line first and into this report second.

## Judgement the user has to make, not you

- Whether an engagement is genuinely straight-line. Most are close enough. A few are heavily front-loaded, and for those the term-elapsed delivered figure understates the work done and the user should say so rather than the model guessing.
- What the concentration threshold is for this practice. Forty per cent is a working figure. A practice with six months of reserves and a ten-year client relationship is in a different position from one without either.
- Whether a slow payer is a process problem or a signal. `chase` runs the ladder either way, and the answer changes whether the engagement is renewed.
- Whether to correct `committed_revenue` upward. Correcting it up quietens `next` rule 1, which is the rule that protects the floor, and it should only move on a countersignature.
- Whether to take on the funding position at all. Delivering ahead of payment is a decision, it has a cost, and most practices make it by accident.
