---
name: icp-define
description: Define who the practice serves and who it refuses, derived from scoring past clients rather than guessing - use when the user asks about their ideal client, target market, niche, positioning, who to say no to, or wants to write or revise their ICP.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# icp-define

Two outputs: who you serve, and who you decline. The second one is the one that makes money, and it is the one people skip.

Both come from the user's own client history, not from an opinion about the market. Opinions describe who they wish they served. The history describes who actually paid, stayed and referred.

## Reads

Sections 1, 4, 7 and 8 of `PRACTICE.md`. Writes sections 2 and 3.

```bash
awk '/^## 1\./{f=1} /^## 2\./{f=0} f' PRACTICE.md
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 7\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

If section 7 is empty or contains `[[FILL:`, stop and run `init` block 2 first. This skill cannot work without a client history.

## Step 0 - Check you have enough data

Count the clients in section 7 from the last three years.

- **4 or more:** run the full method below.
- **1 to 3:** run the method anyway, and label the output `HYPOTHESIS` at the top of sections 2 and 3. Say plainly that three clients is a pattern of three, and set a review date 90 days out.
- **0:** stop. Do not write an ICP from nothing. Say so, and point at the alternative: interview five people who look like the buyer they think they want, then come back. That is real work and it takes weeks.

## Step 1 - Score every past client

Ask the user to score each client in section 7 on six axes, 1 to 5. Give them the anchors. Do not score on their behalf and do not average away a disagreement.

| Axis | 1 | 5 |
| --- | --- | --- |
| **Fee** | Below your floor | Your best fee ever |
| **Decision speed** | Months, multiple committees | Decided in one conversation |
| **Result** | Nothing you can point at | A number you could show a sceptic |
| **Load** | Constant demands, scope crept | Did their part, stayed out of the way |
| **Referral** | None, and would not give one | Referred you unprompted |
| **Again** | Would decline at any fee | Would clear the calendar |

Total out of 30. Build the table.

| Client | Fee | Speed | Result | Load | Referral | Again | Total |
| --- | --- | --- | --- | --- | --- | --- | --- |

Sort descending. The `Again` score is the tiebreaker, because it is the only axis that includes everything the other five missed.

## Step 2 - Find what the top third had in common

Take the top third of the table, minimum two clients. For each, establish these attributes from section 7, section 8 and the user's memory:

- Ownership structure - owner-managed, PE-backed, listed, partnership, family
- Size - revenue, headcount, or assets
- Sub-sector, as narrow as it goes
- Who signed, exact job title
- Who could have blocked it, exact job title
- What was happening in the month before they called
- What they had already tried that failed
- How they found the user

Now look for attributes that appear in the top group and are absent from the bottom group. Those are the ICP. An attribute shared by everyone, good and bad, is not a filter, it is background.

State each finding with its count: "4 of 5 were owner-managed. 0 of 4 in the bottom group were." A pattern with a count is arguable. A pattern without one is a hunch.

## Step 3 - Find the trigger

Look only at the "what was happening in the month before they called" column, top group.

The common trigger is the most useful single output of this skill. It is what `signal-watch` looks for and what `outreach` writes about. Size and sector tell you where to look. The trigger tells you when to move.

State it as an event with a direction: "margin fell for two consecutive quarters while volume held", "a new operations director arrived from outside the sector", "they lost a major account and the board asked why".

If the top group has no shared trigger, say so. Then the practice sells on reputation and referral, and `signal-watch` will be low yield. That is a real finding and it changes which stage to invest in.

## Step 4 - Derive the anti-ICP

Take the bottom third. For each, two questions:

1. What went wrong?
2. **What was visible before you signed that should have told you?**

Only the second answer becomes a filter. A filter you can only apply in hindsight is a regret, not a filter.

Write each as a testable condition, observable before signature.

Good filter:

> Decline where the buyer is not the budget holder. Three of our four worst engagements had a sponsor who had to go and ask. Every one of them stalled at month two.

Bad filter:

> Decline clients who are not committed.

Then two numbers:

- The fee below which the answer is always no.
- The work that is declined at any fee.

Both are the user's call. State the trade-off honestly: a floor costs real revenue in a slow quarter, and its value is that it stops the slow quarter turning into a slow year.

## Step 5 - Write it

Edit section 2 and section 3 of `PRACTICE.md`. Only those sections.

Section 2 rules:

- Every field filled or marked `UNKNOWN`.
- Buyer and blocker roles as exact job titles. `icp-find` and `enrich` search on these strings, so "senior leadership" is useless and "Group Operations Director" is usable.
- The trigger field states an event, not a demographic.
- The cost-of-inaction field carries a number and the basis for it. `UNKNOWN` if the user cannot defend one.
- Set `Last updated:`.

Section 3 rules:

- Three to five hard filters, each with its reason and the pre-signature tell.
- The fee floor as a number with a currency.
- Set `Last updated:`.

## Output to the user

```
ICP written to section 2, anti-ICP to section 3.

Pattern: <the shared attributes, with counts>
Trigger: <the event>
Refusing: <the filters, one line each>
Floor: <number>

Confidence: <n> clients scored, <n> in the top group. <HYPOTHESIS if under 4.>
Next: run icp-find.
```

## Rules

- Never write an ICP that is wider than the evidence. The instinct under revenue pressure is to widen it, and a wide ICP produces outreach nobody replies to.
- Never invent a client attribute. Ask.
- Never soften a filter because it excludes a prospect the user currently wants.
- Never use "small and medium businesses", "growth-stage", "ambitious" or "forward-thinking". None of them are filters.
- If the top and bottom groups share every attribute, say the differentiator is not structural, it is situational, and the trigger in step 3 carries the whole ICP.

## Judgement the user has to make, not you

- The scores in step 1. Their memory of the engagement is the data.
- The fee floor. Only they know what a slow quarter feels like.
- Whether to hold a filter that excludes work they can currently see. This is the whole cost of an anti-ICP and it cannot be delegated.
