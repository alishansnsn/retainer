---
name: value-audit
description: Diagnose how much of the user's value is invisible to clients and what unit they are priced on - use when the user asks why clients push back on price, wants to raise rates, mentions the billable hour or day rate, feels underpaid, or asks for a value audit.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# value-audit

The flagship diagnostic. It answers two questions with numbers instead of opinions:

1. How much of what you do can your clients actually see?
2. What unit are you being priced on, and what unit could you defend today?

The reasoning behind it is in `playbooks/metered.md`. Read that before or after. Do not paraphrase it inside the audit, and do not lecture the user mid-run. Produce the numbers, then point at the playbook.

## Reads

Sections 4, 5, 6, 7 and 8 of `PRACTICE.md`. Nothing else.

```bash
awk '/^## 4\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

If any of those sections still contains `[[FILL:`, stop and say which. This audit produces garbage from guessed inputs.

## Step 1 - Build the work inventory

Ask the user to list everything they did for clients in the last 90 days. Push for 20 to 40 items. Prompt with categories if the list stalls:

- Calls, workshops, site visits
- Documents, models, decks, plans written
- Decisions you made or unblocked
- Problems you spotted before anyone else did
- Options you ruled out
- Introductions you made
- Things you fixed quietly
- Preparation and thinking done outside contact time
- Messages answered between sessions

Record each item as one line: what it was, for which client, roughly when.

Two rules. Include work that took ten minutes and mattered. Include work nobody asked for. Those two categories are where the invisible value hides, and they are the ones people leave off the list.

## Step 2 - Apply the visibility test

For every item, one question:

> Could this client name this piece of work, date it roughly, and say what changed because of it, without you prompting them?

All three parts have to hold.

- Yes to all three: **visible**
- No to any one: **invisible**

Judgement calls:

- A deliverable they received and read is visible. A deliverable they received and did not read is invisible.
- A call they attended is visible as a call. What you concluded during it is usually invisible.
- Anything done between sessions is invisible by default unless it was written down and sent.
- A problem you prevented is invisible almost always. Prevention leaves no trace, which is why it never gets paid for.

Mark each item. Where the user argues an item is visible, ask what the client would say it was. If they cannot answer in the client's voice, it is invisible.

## Step 3 - Calculate the four numbers

**A. Invisibility ratio**

```
invisible items / total items
```

| Band | Ratio | Reading |
| --- | --- | --- |
| Low | under 30% | Your value is mostly on the surface. Pricing problems here are positioning, not visibility. |
| Moderate | 30% to 60% | Normal for a solo practice. Also the band where a rate rise fails, because half the case is unstated. |
| High | over 60% | Your clients are paying for the tenth of the iceberg they can see. This is the whole problem. |

**B. Current unit level**

From section 5, the unit they quote in.

| Level | Unit | What the client believes they are buying |
| --- | --- | --- |
| L0 | Hour | Your time |
| L1 | Day or session | Your time, in bigger blocks |
| L2 | Deliverable or project | A thing |
| L3 | Month or retainer with defined scope | Access and coverage |
| L4 | Result | A change in their business |

**C. Over-delivery gap**

From section 5, hours worked against hours billed or implied on the last engagement.

```
(hours worked - hours priced) / hours priced
```

| Band | Gap | Reading |
| --- | --- | --- |
| Contained | under 10% | Normal variance. |
| Drift | 10% to 30% | You are subsidising the engagement and calling it service. |
| Trap | over 30% | Every extra hour has taught this client that your hour is worth less than you quoted. |

**D. Evidence coverage**

From sections 7 and 8.

```
clients with at least one dated, sourced claim / total clients in the last 3 years
```

Rows in section 8 with no source or no date do not count. Neither do results the user believes in but cannot show.

## Step 4 - Find the ceiling

The highest unit level the evidence supports today. Apply in order and take the first match.

| Condition | Ceiling |
| --- | --- |
| No engagement has a recorded baseline | L1 |
| At least one baseline recorded, no sourced result | L2 |
| Baselines on most engagements, at least one sourced and dated result | L3 |
| Baselines on most engagements, sourced results on three or more, at least one signed off by the client's own finance or operations function | L4 |

Then:

```
gap = ceiling - current level
```

- `gap` of 1 or more: you are being paid below what you can already prove. This is a pricing conversation, available now, no new work required.
- `gap` of 0: you are priced at your evidence ceiling. Raising the unit requires new evidence, and step 5 says which piece.
- Negative `gap`: you are priced above your evidence. Renewal is at risk. Fix the evidence before anyone asks.

## Step 5 - The competence check

Ask one question:

> In the last year, has any part of your delivery got faster? Automation, better tools, or simply knowing the work better?

If yes, and the current unit is L0 or L1, do the arithmetic in front of them.

```
old:  hours x rate = fee
new:  (hours x speedup) x rate = smaller fee
```

Put the two numbers side by side. Under an input-based unit, getting better at your job reduces your income. This is not a motivational point, it is a subtraction, and it is the single most persuasive thing in the audit. Let the numbers say it and add nothing.

## Output format

One page. No preamble.

```markdown
# Value audit - <practice name> - <YYYY-MM-DD>

## The numbers

- Work items reviewed: <n> across <n> clients
- Invisibility ratio: <n>% (<band>)
- Current unit: <L0-L4>, <unit name>
- Evidence ceiling: <L0-L4>
- Gap: <n>
- Over-delivery gap: <n>% (<band>)
- Evidence coverage: <n> of <n> clients

## What your clients can see

<Two sentences. The visible items, grouped. Plain language.>

## What they cannot

<Three to five sentences. The invisible items that mattered most, named specifically, with the client and the month. This is the section the user will re-read. Make each one concrete enough that they wince.>

## What you are actually being priced on

<Two sentences. The unit, why that unit, and what it means for the next negotiation.>

## The competence arithmetic

<Only if step 5 applied. Two lines of arithmetic, no commentary.>

## Three moves

1. **This week:** <one action, under two hours>
2. **This month:** <one action>
3. **This quarter:** <one action that changes the unit>

## The single biggest constraint

<One sentence. Not a list.>
```

Write it to `value-audit-<YYYY-MM-DD>.md` in the working directory.

## Choosing the three moves

Take the worst-scoring number and read the row.

| Worst number | This week | This month | This quarter |
| --- | --- | --- | --- |
| Invisibility over 60% | Send one client a half-page note listing what you did last month and what changed. Nothing else in it, no ask. | Add a week-one baseline to your live engagements, even mid-flight. Record what you can still recover. | Rewrite section 4 so the offer is stated as a change, and quote the next proposal in that language. |
| Over-delivery gap over 30% | Write down the hours you gave away last month and what you got for them. | Cut one recurring commitment nobody asked for. Tell the client you are replacing it with a one-page monthly note. | Requote at the same fee with scope reduced to what produces the result. |
| Evidence coverage under 50% | Pick your best past engagement and write down the one number you could still recover. | Ask one current client to confirm one figure in writing. Their number, their words, their sign-off. | Get one result signed off by a client's finance or operations function. |
| Gap of 1 or more | Nothing. You are underpriced against evidence you already have. | Requote your next proposal one unit level up, using the evidence in section 8 as the reason. | Raise the standing rate and tell existing clients at renewal, with the evidence attached. |
| Negative gap | Identify which claim you cannot substantiate. | Rebuild the evidence for it or stop making the claim. | Recover a baseline on every live engagement. |

Pick from one row. Three moves from three different rows is a to-do list, and to-do lists do not get done.

## Rules

- Never soften a number. If the invisibility ratio is 78 per cent, say 78 per cent.
- Never suggest more calls, longer documents, or extra deliverables. `ETHOS.md` principle 2.
- Never invent an item for the inventory. Only what the user reports.
- Never estimate hours the user did not give you.
- One page. If the draft runs to two, cut the "what they cannot see" section to the three worst items.

## Judgement the user has to make, not you

- Whether an item is genuinely invisible, when they disagree with the test. Ask for the client's words and accept their answer.
- Whether to raise a rate on an existing client or only on new ones.
- Which recurring commitment to cut. You can name the candidates. They know which one is load-bearing in the relationship.
