---
name: capacity
description: Work out how many clients this practice can actually hold, from delivery hours, non-billable load and current utilisation, and show what taking one more would cost - use before accepting a new engagement, when setting open slots, or when the week stopped fitting.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# capacity

Every solo practice has a number of clients it can hold. Almost nobody knows what theirs is, so the answer to "can I take this one" is decided by whether the fee sounds good on the day.

This skill produces the number, from arithmetic the user can check, and then does the harder thing: it shows the case where taking one more client **reduces** total income rather than raising it.

**Hours are measured here and sold nowhere.** Ron Baker's argument against the timesheet is about pricing, and it is right: the hour is a terrible unit to sell because it measures your effort rather than the client's result. It is a perfectly good unit to plan with. Count hours in this file, use them to decide how many engagements fit, and never let the number appear in a proposal, an invoice or a conversation with a client.

Every benchmark below is a **working figure to replace with your own measurement.** They are starting points for a practice with no data, not findings about your practice.

## Reads

Section 6 of `PRACTICE.md` for time per client per month and the stated hard limit on concurrent clients. Section 10 for hours available, open slots and the revenue figures.

```bash
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

Two lines of section 5, and nothing else from section 5. They are the over-delivery check and they are the most important input here.

```bash
grep -i '^- \*\*Hours actually worked' PRACTICE.md
grep -i '^- \*\*Hours you billed' PRACTICE.md
```

`.state/engagements.md` for the current client count and any `load:` keys, and `.state/quarter.md` for `open_slots` and `selling_hours_per_week`.

Do not read section 5 whole. Do not read section 11.

## Step 1 - Annual hours, not weekly hours

A weekly figure flatters, because it silently assumes fifty-two of them.

```
A = W x (52 - L)          annual delivery hours
D = A / 12                delivery hours in an average month
```

`W` is delivery hours available per week, from section 10. `L` is the weeks a year you are not delivering: leave, public holidays, illness, and the ones nobody plans for.

**Working figure for `L`: 8 weeks.** Five weeks of leave, roughly a week of public holidays, and two weeks a year of the things that are nobody's fault. Practitioners routinely plan on 48 or 50 working weeks and then are surprised twice a year. Replace this with your own last two years.

At `W` of 30 and `L` of 8, `A` is 1,320 hours and `D` is 110 hours a month. That is a very different planning number from 30 x 4.33 = 130.

## Step 2 - Take the non-billable load off it

The number that matters is not delivery hours available. It is delivery hours available after everything that is not delivery has taken its share.

Four categories. Take each as hours a month.

| Category | What it covers | Where to get it |
| --- | --- | --- |
| Selling | Discovery, proposals, follow-up, referral work | `selling_hours_per_week` x 4.33. **Skip this if section 10's delivery hours are already net of selling**, which they are for most people, and do not count it twice. |
| Practice administration | Invoicing, chasing, bookkeeping, scheduling, filing, tool wrangling | Measure it. `time-audit` exists for this and it is the only category you can meaningfully shrink. |
| Own-practice work | Positioning, writing, keeping the network warm, `value-audit`, this file | Measure it. It looks optional and it is the thing that produces next year. |
| Unbilled overrun | The hours you worked on the last engagement beyond the hours you billed or implied | Section 5's last two lines, divided by the length of that engagement in months |

**Unbilled overrun is usually the largest of the four and the only one that is invisible.** The worked example in section 11 shows 210 hours worked against 140 implied on a 14-week engagement: 70 hours over roughly 3.2 months, or about 22 hours a month of delivery capacity that was already spent before this calculation started. If your two section 5 lines differ, that gap is real and it comes off the top.

```
N = selling + administration + own-practice + overrun
U = D - N                 usable delivery hours per month
```

If `U` comes out at or below zero, stop. The model has told you something true and the answer is not a capacity plan, it is that the practice is over-committed today.

## Step 3 - The ceiling

```
C = floor(U / H)          the ceiling, in concurrent clients
```

`H` is hours per client per month, from section 6. If clients differ, use the `load:` key per row and sum instead of multiplying.

Then reconcile against two other numbers that already exist:

- **The hard limit in section 6.** If the computed ceiling and the stated hard limit disagree, say which two lines disagree and stop short of picking one. The stated limit is often a considered judgement about the quality of attention the work needs, and arithmetic does not overrule it.
- **`open_slots` in `.state/quarter.md`.** If it is higher than `C` minus the active client count, it is wrong, and `next` rule 7 is currently telling the user to go and find prospects for slots that do not exist.

## Step 4 - Utilisation, honestly

```
utilisation = (sum of per-client load) / U
```

Not against `D`, and definitely not against `W x 4.33`. Utilisation against gross available hours is the number that makes an overloaded practice look comfortable.

| Utilisation of `U` | What it means |
| --- | --- |
| Under 60 per cent | Room. Selling is the constraint, not delivery. `next` rule 7 is the right answer. |
| 60 to 85 per cent | The working band. Enough slack to absorb a bad week without a client noticing. |
| 85 to 100 per cent | Full. A new engagement here comes out of the non-billable block, which means it comes out of selling or out of baselines. |
| Over 100 per cent | Already over. The overrun is being absorbed somewhere and step 2 says where. |

The bands are working figures. Measure your own by recording which months produced a slipped baseline or a missed re-cut, and find the utilisation those months ran at. That is your real ceiling and it will be lower than you would like.

## Step 5 - The trap, which is the reason this skill exists

The question is never "can I fit one more". It is "does one more leave me better off". Three tests, and they get progressively less obvious.

### Test 1 - the hours test

If `(clients + 1) x H > U`, each client's delivery falls to `U / (clients + 1)`.

Report the shortfall per client in hours a month, as a number. At `U` of 96 and `H` of 30, three clients fit with six hours spare. A fourth takes every client to 24 hours, a fifth of their delivery removed, and nobody agreed to that.

### Test 2 - the renewal test

Over two years, holding at `N` clients earns `N x F x (1 + r)`, where `F` is the average fee and `r` the renewal rate. Taking one more earns `(N + 1) x F x (1 + r')` where `r'` is the renewal rate under the heavier load.

The two are equal when:

```
r' = N x (1 + r) / (N + 1) - 1
```

At three clients on an 80 per cent renewal rate, `r'` is 0.35. Renewal would have to collapse from 80 per cent to below 35 per cent before the fourth client loses money on fees alone.

**So on pure fee arithmetic the extra client usually pays**, and it is worth saying that plainly rather than pretending otherwise. If this were the whole picture, the answer would almost always be to take the work. It is not the whole picture, and test 3 is why.

### Test 3 - the evidence test, and this is the one that bites

Overload does not first show up as a missed call or an angry client. It shows up in the work that has no external deadline, and in this system that is exactly one thing: the baseline and the re-cut.

`next` rule 8 and the `<- no baseline` mark in `progress` exist because the baseline is what slips. And `proposal` caps the fee at the rung the evidence supports: baselines everywhere, sourced results on three or more engagements, and one signed off by the client's own finance function, is what L4 requires. Lose two baselines in an overloaded quarter and the practice does not fall from L4 to L4 with a footnote. It falls a rung.

**A rung is not one client's renewal. It is the fee level of every proposal written for the next two years.** That cost does not appear in test 2 because test 2 holds `F` constant, and the whole point is that `F` is what moves.

So the real test is: **will the extra client cost me a baseline or a re-cut?** If utilisation is already above 85 per cent, the honest answer is usually yes, and the arithmetic then runs the other way by a wide margin.

Two smaller traps sit alongside it, both worth naming:

- **Over-delivery under load.** When time is short and a client seems unsure, the instinct is to give more. That raises the hours denominator and holds the fee flat, so the effective rate falls and the client learns that pressure produces volume. `ETHOS.md` principle 2.
- **Selling stops first.** Selling is the block with no client waiting on it, so it is what gets eaten. The practice fills, then empties three months later with nothing in the pipeline, and the cycle repeats. This is the most common shape of a solo practice's bad year.

## Update state

Write one `load:` line per active client, so the next run measures rather than estimates:

```
load: 34 delivery hours per month - measured 2026-08-31 - measured
```

The last field is `measured` or `estimated`. Be honest about which. An estimated load that came from section 6 and was never checked is the input that makes every number above wrong.

Write the report to `capacity-<YYYY-MM-DD>.md` in the working directory, alongside the `value-audit-*.md` files, so `forecast` and the next run can find the most recent one.

Then propose, for the user to apply:

- `open_slots` in `.state/quarter.md` and in section 10 of `PRACTICE.md`, set to `C` minus the active client count, floored at zero
- The hard limit line in section 6, if the arithmetic and the stated limit have drifted apart

Propose. Do not apply. `ETHOS.md` principle 5.

## Output format

```
Capacity - <YYYY-MM-DD>

Delivery hours   W <n>/week, L <n> weeks off  ->  D <n> hours/month
Non-billable     selling <n>  admin <n>  own-practice <n>  overrun <n>  =  N <n>
Usable           U <n> hours/month

Per client       H <n> hours/month (<measured|estimated>)
Ceiling          C <n> concurrent clients
Section 6 says   <n>  <- agrees | DISAGREES
Active now       <n>   Utilisation <n>% of U

Slots            <n> open  (quarter.md says <n>)  <- agrees | DISAGREES

One more client would:
  Hours          every client drops to <n> hours/month, a loss of <n>
  Fees           break-even renewal rate <n>%, current <n>%  -> <pays | does not pay>
  Evidence       <n> baselines or re-cuts at risk  -> <rung held | rung at risk>

Verdict: <take it | take it only if <what changes> | do not take it>
File: capacity-<YYYY-MM-DD>.md
```

## Rules

- Never plan on 52 weeks, and never plan on weekly hours without turning them into annual ones first.
- Never compute utilisation against gross available hours. Against `U` or not at all.
- Never leave unbilled overrun out of the non-billable block because the last engagement was unusual. It is always unusual and it is always there.
- Never let an hours figure produced here reach a client, a proposal, an invoice or a contract. It is a planning number and it stays in this file.
- Never present a computed ceiling as overruling the practitioner's stated hard limit. Report that they disagree and let the user decide.
- Never treat a client's `load:` as measured when nobody measured it.
- Never recommend adding a client when utilisation is above 85 per cent without saying which baseline or re-cut is the one that will slip.
- Never suggest solving a capacity problem with more availability, longer days or a weekend. That is over-delivery with a scheduling label on it.
- Never write to `PRACTICE.md` or `.state/quarter.md`. Propose the change and report it.
- Never present a working figure as a finding. Say which numbers came from measurement and which are placeholders.

## Judgement the user has to make, not you

- Whether the stated hard limit in section 6 or the arithmetic is right. The stated limit usually encodes something true about the quality of attention the work needs, and the arithmetic cannot see it.
- What `L` really is. Two years of honest history beats any figure written here, and most people's first answer is two weeks too low.
- Whether a particular engagement is worth going over the ceiling for. Sometimes it is: a client who unlocks a sector, or a result that finishes the evidence needed for the next rung. Going over deliberately for a stated reason with an end date is a decision. Going over because the fee sounded good is not.
- Which client the extra hours would actually come out of. They come out of somebody and the model cannot tell you who.
- Whether to hold a slot open. An empty slot with the right client in it three weeks later beats a full one now, and it does not feel that way in a thin quarter.
