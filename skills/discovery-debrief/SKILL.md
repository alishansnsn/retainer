---
name: discovery-debrief
description: Turn call notes into scope, budget, decision process and the real problem underneath the stated one, written to state so the proposal can read it - use straight after a discovery or exploratory call.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# discovery-debrief

Run this within two hours of hanging up. Not tomorrow.

What decays is not the summary. It is the wording. The exact sentence the buyer used about what worries them is the single most valuable thing produced in this whole stage, because the proposal gets written in their words and a paraphrase does not carry the same weight. Tomorrow you will have the gist and the gist is worthless.

This skill is the hinge of the Convert chain. `proposal`, `objections` and `close-plan` all read what it writes. If a field here is wrong, every skill downstream is confidently wrong.

## Reads

The prep brief at `briefs/<id>-prep-<YYYY-MM-DD>.md`, the prospect's row and notes, and the user's raw call notes.

Section 4 of `PRACTICE.md`, once, at step 5, to test the scope against what the practice actually sells.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
```

Do not read section 5. Pricing is `proposal`, and it is a separate decision made with a clear head. A debrief written while thinking about the fee will find a cost of inaction that justifies it.

## How to run it

Ask the user to talk through the call while you write. Do not hand them a form. People recall a conversation as a conversation and lose half of it filling in boxes.

Interrupt for exactly two things: the wording, and the numbers. "What were their actual words there?" and "did they say that figure or is that yours?"

## Output 1 - Their words, verbatim

Three to five quoted lines. Direct quotes only, marked as such. If the user cannot remember the words, write the paraphrase and mark it `paraphrase`, and the proposal will not be able to use it.

```
"We're busier than ever and making less money."
"The board asked me for a number in November and I don't have one."
"We had the big four in here two years ago and got a deck out of it."
```

These three lines are worth more than the rest of the debrief combined. The first becomes the opening of the proposal. The second is the date driver. The third tells you what your proposal must visibly not be.

## Output 2 - Stated problem against real problem

The stated problem is what they said in the first five minutes. The real problem is what the remaining eighty minutes were actually about.

**The test:** which of the two, if solved, makes the other stop mattering?

Patterns that come up constantly. These are prompts for thinking, not a lookup table, and the real answer comes from what they actually said.

| Stated | Often really |
| --- | --- |
| "Margin has fallen" | "I have to explain to the board why, and I cannot" |
| "The team is not delivering" | "I am the bottleneck and every decision routes through me" |
| "We need a strategy" | "Two of my directors want different things and I have to choose" |
| "Our processes are a mess" | "We grew past the way we used to work and nobody wants to say so" |
| "We need to improve retention" | "The number is going in the wrong direction ahead of a raise" |
| "We want to be more data driven" | "Somebody senior does not trust a number and everything has stopped" |

Write one line each. Mark the real problem `stated`, `inferred` or `UNKNOWN`.

- `stated` - they said it themselves, and you can quote it
- `inferred` - you worked it out from the shape of the conversation
- `UNKNOWN` - you do not know, and the proposal has to solve the stated problem only

An `inferred` real problem is usable and it is fragile. Test it early, in one line, before it goes into a proposal: "Reading it back, it sounded like the harder part is the November board paper rather than the margin itself. Is that fair?" One sentence, and their correction is worth another whole call.

## Output 3 - Cost of inaction

The anchor for everything `proposal` does. Four parts and all four are required.

- **The number**, with a currency and a period. Per quarter if you can get it.
- **Whose it is.** `stated` if they said it, `inferred` if you calculated it, `UNKNOWN` if neither.
- **The basis.** The arithmetic, in one line. "Four points of gross margin on USD 60m revenue."
- **How defensible it is.** Would their own finance function recognise this number.

**The honesty rule.** If the cost of inaction is `UNKNOWN` after the call, you did not run a discovery call. You had a conversation. Say that plainly to the user and offer the two real options:

1. Book a second, shorter call whose only job is that number.
2. Propose at the evidence rung you can defend without it, which is L2 at best, and accept a smaller fee.

Do not proceed to `proposal` with an invented figure. A cost of inaction you made up is the fastest way to lose a deal in the room, because the buyer knows their own numbers and you have just demonstrated you do not.

A `stated` number is worth several times an `inferred` one. It is theirs, they will repeat it internally when you are not there, and it cannot be argued with by anyone who was not in the room.

## Output 4 - Decision process

Four fields. `UNKNOWN` is allowed and it is a flag, not a blank.

- **Signs:** exact name and exact title. Not "the leadership team", not "the board". A person.
- **Blocks:** who can stop this, and what their objection will be about.
- **Process:** what happens internally between agreement and signature. Procurement, legal, a budget line that does not exist yet, an approval threshold, a committee that meets monthly.
- **Date driver:** what makes the timing what it is. A board date, a year end, a contract expiry, a person starting. If there is no date driver, say so, because a deal with no date driver slips forever and `close-plan` needs to know that now.

If **signs** is `UNKNOWN`, that is the highest-priority gap in the whole debrief. Nothing else matters as much. The next action is one question by email, not a proposal.

## Output 5 - Scope boundary

Three lists, and the second one is the one that protects you.

- **In:** what you will do.
- **Out, explicitly:** what you will not do, named. Implementation, hiring, negotiating with third parties, running the thing after it works. `ETHOS.md` principle 2 is enforced here, at the point where scope is cheapest to remove.
- **Theirs:** what the client's own people do, and roughly how many hours a month it costs them. Section 4 of `PRACTICE.md` has a client-effort line for every offer. If what they described needs three times that, the scope has already crept and it has not been priced yet.

Test the scope against section 4. If what they need is not an offer the practice sells, say so now. Two honest options: shape it into the nearest existing offer and say what is missing, or decline. Inventing a bespoke engagement in a proposal is how a practice ends up with six offers, none of them repeatable and none of them with a baseline.

## Output 6 - The baseline you would record in week one

Three measures, with their definitions. This is what makes the whole thing provable later, and it belongs in the proposal, not in an onboarding document nobody reads.

Write the definitions precisely enough that the same cut can be taken in five months. "Gross margin by product family, trailing twelve months, on the definition finance already uses for the monthly pack." Not "margin".

If you cannot name three measures after a discovery call, the result you are about to sell is not measurable, and everything in `playbooks/metered.md` says what happens next.

## Update state

Row:

- `stage`: stays `04`
- `next_action`: `Run proposal on <id>` or, if a gap below fired, the question that closes it
- `due`: today plus 3 days
- `last_touch`: the call date
- `value`: expected fee, revised. `-` if the cost of inaction is `UNKNOWN`.

Notes block, in exactly this shape, because `proposal` parses these keys:

```markdown
- debrief: briefs/<id>-debrief-<YYYY-MM-DD>.md (<YYYY-MM-DD>)
- stated_problem: <one line>
- real_problem: <one line> - <stated|inferred|UNKNOWN>
- cost_of_inaction: USD 600000 per quarter - stated - four points of gross margin on USD 60m revenue
- budget: USD 25000 to 40000 - inferred - <UNKNOWN if neither>
- decision: signs: <name, title> / blocks: <name, title> / process: <one line> / date driver: <one line>
```

The full brief goes to `briefs/<prospect-id>-debrief-<YYYY-MM-DD>.md`, holding all six outputs including the verbatim quotes and the baseline measures.

## Gaps that stop the chain

Any of these means `proposal` does not run yet. Say which, and give the one action that closes it.

| Gap | The one action |
| --- | --- |
| `signs` is `UNKNOWN` | One email: "who else needs to be comfortable before this can start?" |
| `cost_of_inaction` is `UNKNOWN` | A second 30-minute call whose only job is that number |
| No date driver anywhere | Ask what happens if this starts in six months instead. The answer tells you whether there is a deal. |
| Scope is not any offer in section 4 | Decide: shape it, or decline. Not a bespoke proposal. |
| No three measures for a baseline | Go back to them with one question about what they measure today |

## Output format

```
Debriefed: <prospect-id> - call <YYYY-MM-DD>

Stated: <one line>
Real: <one line> (<stated|inferred|UNKNOWN>)
Cost of inaction: <number> per <period> (<stated|inferred|UNKNOWN>) - <basis>
Budget: <number or band> (<stated|inferred|UNKNOWN>)
Signs: <name, title>
Blocks: <name, title> - <what their objection is about>
Date driver: <one line>
Scope: <offer name from section 4>, <n> things explicitly out
Baseline: <n> measures named

Quotes captured: <n> verbatim, <n> paraphrase
Gaps: <the ones that fired, or none>

File: briefs/<file>
Next: <run proposal on <id> | the one action that closes the gap>
```

## Rules

- Two hours. Past that the wording is gone and the debrief is a summary of a memory.
- Never write a quote the user is not sure of. Mark it `paraphrase` and lose the use of it.
- Never invent a cost of inaction. `UNKNOWN` is a real answer that changes what happens next.
- Never record a number as `stated` unless they said it. This distinction is what `proposal` prices on and what `objections` defends.
- Never write "the leadership team" in the `signs` field.
- Never let the scope list have an empty "out" section. If nothing is out, everything is in, and you have just agreed to that.
- Never soften what they said. If they said the last consultant was useless, that is what goes in the file, because your proposal has to be visibly a different object.
- Never run this skill and `proposal` in the same sitting. The gap is deliberate. A debrief written under the pressure of pricing finds convenient facts.

## Judgement the user has to make, not you

- What the real problem is. You can offer the pattern. They were in the room and they heard the tone.
- Whether an inferred cost of inaction is defensible enough to price on, or needs the second call.
- What goes in the explicitly-out list. This is the single most valuable list in the engagement and it is theirs.
- Whether the scope is close enough to an existing offer, or whether this is a decline with a good reason.
