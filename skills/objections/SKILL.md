---
name: objections
description: Derive the five objections this specific prospect will raise from their own debrief, and write the answer and the evidence each one needs - use before a proposal conversation, a fee discussion, or when the user asks how to handle pushback.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# objections

Five objections, derived from their situation, not selected from a list.

A generic objection sheet is worse than nothing. It produces rehearsed answers to questions nobody asked, and rehearsed answers are audible. What works is knowing the two things this particular buyer will say, because you can see where they come from in the debrief you already wrote.

The output is a page you read once before the conversation and do not take into it.

## Reads

The debrief at `briefs/<id>-debrief-<YYYY-MM-DD>.md`, the proposal at `proposals/<id>-proposal-<YYYY-MM-DD>.md`, and these notes keys: `stated_problem`, `real_problem`, `cost_of_inaction`, `budget`, `decision`, `screen_flags`, `proposal`.

Section 8 of `PRACTICE.md`, for the evidence. Nothing else from `PRACTICE.md`.

```bash
awk '/^## 8\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

## Preconditions

1. A `debrief:` key exists. Objections derived without one are the generic list, which is what this skill exists to avoid.
2. A `proposal:` key exists, or the user is about to have the fee conversation without a document.

## Step 1 - Derive, do not select

Every objection is generated from a specific fact already in state. Walk the table. Each row that matches produces a candidate.

| What state says | The objection it generates |
| --- | --- |
| `decision` names a blocker | "<Blocker title> will ask why we cannot do this internally" |
| `decision` shows the buyer is not the budget holder | "I need to take this to <role> first" |
| The debrief records a failed previous supplier | "How is this different from what we got last time?" |
| `cost_of_inaction` is `inferred`, not `stated` | "I am not sure the problem is as big as that number" |
| `budget` is `UNKNOWN` | "There is no line for this until <cycle>" |
| The proposal fee is more than one rung above their last comparable purchase | "That is a lot for <duration>" |
| The rung used is L2 or below | "How do I know it will work?" |
| The date driver is a board date rather than a consequence | "Can we start after <date>?" |
| `screen_flags` includes free work requested | "Could you do a short piece first so we can see how you work?" |
| `screen_flags` includes procurement early | "This has to go through our vendor process" |
| `real_problem` is `inferred` and untested | "That is not really the issue for us" |
| The scope puts the doing with their team | "We do not have the people to do our side of this" |
| Section 8 has no claim in their sector | "Have you done this in <sector> before?" |

**Exactly five.** Rank the candidates by probability multiplied by damage, where damage is how much of the deal the objection kills if it lands unanswered. A low-probability objection that ends the deal outranks a likely one that costs a paragraph.

If fewer than five rows match, the debrief is thin. Say so rather than padding from a generic list, and name what is missing.

## Step 2 - Find the objection behind the objection

Every objection has a stated form and an actual concern. Answering the stated form is why fee conversations go round in circles.

| What they say | What it usually is |
| --- | --- |
| "That is a lot of money" | "I cannot defend this number to the person I report to" |
| "We need to think about it" | "Someone who is not in this room has to agree and I have not asked them" |
| "Can you do it for less?" | "I want to know whether the first number was real" |
| "How do I know it will work?" | "If this fails, it is my judgement that failed" |
| "We could do this internally" | "I need a reason to spend externally that survives being repeated" |
| "The timing is not right" | Either a real date constraint, or a no that is being delivered politely |
| "Send me something and I will circulate it" | The decision has moved to a room you are not in |

Write both forms for each of the five. The answer addresses the second one.

## Step 3 - Write the answer

Forty words or fewer. Longer means you are arguing, and arguing loses fee conversations even when the argument is correct.

Three shapes cover almost everything.

**Move the comparison.** For anything about size of fee. The fee is only large next to the wrong thing.

> "It is a lot compared to four months. Compared to the 600k a quarter the current position costs, it is a rounding error. Which of those is the right comparison?"

**Point at the evidence, then at the baseline.** For anything about whether it will work. Name the claim, name its source, then remove the need for anyone to have an opinion.

> "Three comparable businesses, numbers their own finance teams signed off. And we record the baseline in week one, so in four months neither of us has to have a view about whether it moved."

**Name the real concern out loud.** For anything about authority, internal approval or defensibility. This is the highest-risk shape and the highest-yield one.

> "It sounds like the harder part is not whether this is worth doing, it is having something to hand the FD. Would it help if the proposal had a page written for them rather than for you?"

Every answer needs its evidence named. For each of the five, write which section 8 row it comes from, with the source and the date. **If there is no row, the answer is the baseline promise, and mark it a gap.** Those gaps are the real output of this skill: they are exactly what `value-audit` tells you to go and build.

## Step 4 - Decide what goes in the document

Answer the **top two** inside the proposal, as plain sentences, before they are said. Three, four and five stay with you.

Pre-empting all five reads as defensiveness, and it tells the buyer which parts of the offer you are worried about. Two reads as somebody who has done this before.

## The three answers that are never allowed

**A discount.** A fee that falls in response to pressure tells the client the first number was invented and that pressure works. Every subsequent conversation with this client, and with anyone they tell, starts there. If the fee must move, scope moves with it and you say which scope and what result is no longer included.

**More scope.** Extra calls, a longer report, more availability, a bonus workshop. This is the exact move `ETHOS.md` principle 2 exists to prevent, and `playbooks/metered.md` calls it the mechanism that keeps the hourly trap shut. The answer to a value objection is better proof, never more hours.

**A rate.** "It works out at about x a day" is the sentence that undoes the entire document. Whatever the objection, the unit does not become the hour in the answer.

## Output format

One page. Write it to `proposals/<prospect-id>-objections-<YYYY-MM-DD>.md`.

```markdown
# Objections - <Organisation> - <YYYY-MM-DD>

Derived from briefs/<debrief file>. Five, ranked by probability x damage.

## 1. "<what they will say, in their words>"

- Comes from: <the fact in state that generates it>
- Really about: <one line>
- Answer: <40 words or fewer>
- Evidence: <section 8 row, source, date> | GAP - no evidence, baseline promise only
- Where: in the proposal, pre-empted

## 2. "<...>"

<same five lines>

## 3, 4, 5

<same five lines, not pre-empted>

## Gaps

<Every objection with no evidence behind it. This list is the next quarter's
work and it belongs in value-audit's three moves.>

## The one thing not to say

<The specific discount, concession or extra deliverable this user will be
tempted to offer under pressure in this conversation. Name it now.>
```

## Update state

- `stage`: stays `04`
- `next_action`: unchanged, unless the gap list changes what happens next
- Notes: `objections: proposals/<id>-objections-<YYYY-MM-DD>.md (<YYYY-MM-DD>)`

If the gap list has three or more entries, add a second line: `evidence_gap: <n> objections with no section 8 backing (<date>)`. `value-audit` reads section 8 and will find the same hole from the other direction.

## Rules

- Exactly five. Not eight, not three.
- Never write an objection you cannot trace to a fact in state. Say the debrief is thin instead.
- Never write an answer over 40 words.
- Never answer a price objection with a price.
- Never answer a doubt objection with more deliverables.
- Never cite a claim that is not in section 8 with a source and a date. An invented reference destroys the only asset this system builds. `ETHOS.md` principle 1.
- Never take this page into the conversation. Read it the night before. A buyer can hear a document being consulted.
- Never rehearse the wording verbatim. The shapes are what you are learning, not the sentences.
- If the honest answer to an objection is "you are right", say that. It is the most persuasive thing in this file and it is available roughly once per conversation.

## Judgement the user has to make, not you

- Whether an objection is a real concern or a negotiating position. Same words, different answers, and only the person in the room can tell.
- Which two to pre-empt in the document.
- Whether to name the real concern out loud. It works when the relationship carries it and it is presumptuous when it does not.
- Whether "the timing is wrong" is a date or a polite no. Getting this wrong costs a quarter of pipeline either way.
