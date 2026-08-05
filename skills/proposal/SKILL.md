---
name: proposal
description: Write a proposal as three options that differ in result rather than hours, priced against the client's cost of inaction and capped at the evidence rung the practice can defend - use when the user needs to quote, price, or send a proposal after a discovery call.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# proposal

This is the skill where positioning turns into money. Everything upstream exists to make this document possible and everything downstream depends on what it says.

Two commitments, and the whole method is in them.

**Options, not a price.** A single number is a yes or no question, and a yes or no question is answered no most of the time. Three options replaces "should I buy this" with "which of these", which is a different conversation with a different base rate. Alan Weiss makes this argument at length in *Value-Based Fees* and calls it offering a choice of yeses.

**The fee level is capped by your evidence, not by your nerve.** Value pricing fails for most people who try it because they change the number without changing what the client can see. `playbooks/metered.md` is the argument. This skill enforces it as a gate.

Nothing sends. The document goes to `proposals/` and waits.

## Reads

Sections 4, 5 and 8 of `PRACTICE.md`.

```bash
awk '/^## 4\./{f=1} /^## 6\./{f=0} f' PRACTICE.md
awk '/^## 8\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

The debrief at `briefs/<id>-debrief-<YYYY-MM-DD>.md` and these notes keys, which `discovery-debrief` wrote for exactly this purpose: `stated_problem`, `real_problem`, `cost_of_inaction`, `budget`, `decision`, `screen_flags`.

The most recent `value-audit-<YYYY-MM-DD>.md` in the working directory, for the evidence ceiling.

```bash
ls -1 value-audit-*.md | tail -1
```

Do not read sections 2, 3, 7 or 10. Do not read section 11, ever.

## Preconditions

Stop at the first failure and say which.

1. A `debrief:` key exists in the prospect's notes. No debrief, no proposal. A proposal written from a phone call you half remember is a quote, and a quote gets compared on price.
2. `decision` names a person in the `signs` field. Not a team.
3. `cost_of_inaction` is not `UNKNOWN`, or the user has explicitly said to price without it and accepted the rung cap that follows.
4. Section 4 contains an offer this maps to. Section 8 exists, even if thin.
5. A `value-audit` output exists, or the user answers the four ceiling questions in step 1 directly.

## Step 1 - Find the rung

The rung is the ceiling. Everything else in this skill operates underneath it.

From `value-audit`, or by applying this table directly. First match wins, reading down.

| Condition | Rung | What you can sell | What the fee is anchored to |
| --- | --- | --- | --- |
| No engagement has a recorded baseline | L1 | Days or sessions | Your calendar |
| At least one baseline recorded, no sourced result | L2 | A defined piece of work with a defined output | The output |
| Baselines on most engagements, at least one sourced dated result | L3 | A period of coverage with a defined scope | The period |
| Baselines everywhere, sourced results on three or more, at least one signed off by the client's own finance or operations function | L4 | A result | Their cost of inaction |

This is the same ladder as `playbooks/metered.md` and `value-audit`. The three files must never disagree.

**The one-rung test.** You may quote one rung above your ceiling exactly once a quarter, deliberately, as a test, and you should expect to lose it. Never two rungs. Never twice in a quarter. A proposal two rungs above the evidence produces the question you cannot answer, and the answer you give under pressure is a discount, which resets your pricing for that client permanently.

Say on the output which rung was used and whether it was the test.

## Step 2 - Set the fee band

**At L4**, anchor on the cost of inaction from the debrief.

Working band, not a law: **option 2 usually lands between a tenth and a fifth of what a year of the problem costs them.** On a cost of inaction of USD 600k a quarter, that is USD 2.4m a year, and option 2 sits somewhere between USD 240k and USD 480k of value at stake, which is not the fee. The fee is what you charge for closing a defensible share of that gap.

Three things move the band, and they move it down more often than up:

| Factor | Moves the fee |
| --- | --- |
| The cost of inaction is `stated` rather than `inferred` | Up. Their number, not yours. |
| You can attribute most of the delta to your work | Up. If half the movement is the market, say so and price the half. |
| The result depends heavily on their team executing | Down. You are selling diagnosis and design, and they carry the doing. |
| Their own finance function would not recognise the number | Down, hard. It will not survive the internal conversation. |

**At L3 and below**, do not anchor on their cost of inaction. Price off section 5 and move one rung, the way `playbooks/metered.md` describes. Quoting a result-based fee on L2 evidence produces "what am I actually paying for", and you will not have an answer.

**Set your own band after three engagements.** Record what you quoted, what you got, and what the cost of inaction was. After three you have a real ratio for your market, and it beats any number written here.

## Step 3 - Build the three options

Options differ in **result**, never in hours. Three options with the same outcome at three effort levels is one option with a discount schedule attached, and the client will read it that way.

| | What it solves | Typical fee against option 2 |
| --- | --- | --- |
| **Option 1** | The stated problem, minimally. The thing they asked for. | 0.4x to 0.6x |
| **Option 2** | The real problem from the debrief. **This is the recommendation.** | 1.0x |
| **Option 3** | The real problem, plus removing the cause so it does not come back | 2.0x to 3.0x |

**The spread test.** If option 3 is less than twice option 1, you have written one option three times and the client will pick the cheapest, correctly. Widen it by changing what option 3 produces, never by inflating its price.

Option 3 exists to make option 2 the moderate choice. It also has to be real: something you would happily deliver at that fee. An option nobody could ever want is a trick, and buyers who have seen it before will read the whole document as a technique.

Each option carries exactly these seven lines. Same seven, same order, so they are comparable at a glance:

- **Result** - a change, with a direction and a rough size
- **What changes for them** - one line, in their words from the debrief
- **What I do**
- **What your team does** - hours a month, honestly
- **Baseline recorded in week one** - the three measures with their definitions
- **Evidence at the end** - the same three measures, same cut, and who signs them off
- **Fee and terms**

The baseline line is not administration. It is the reason the fee is defensible and it is what turns this engagement into evidence for the next one. Put it in the proposal where the client reads it, not in an onboarding pack.

## Step 4 - Write the document

Two pages. Not ten. `ETHOS.md` principle 3: their attention is the scarce resource and a forty-page proposal is a cost you are imposing on the person deciding whether to pay you.

Order, and the order is deliberate:

1. **Their situation, in their words.** The verbatim quote from the debrief. First line of the document. They should recognise themselves before they reach anything about you.
2. **The number.** What it is costing, per quarter, with the basis, and whose number it is. One short paragraph.
3. **The three options.** The seven lines each.
4. **Week one.** The baseline, the three measures, the definitions. Concrete.
5. **How we will both know it worked.** Same measures, same cut, named sign-off.
6. **Terms.** Payment schedule, start date, what happens if it stops.
7. **The one decision.** "Which of the three, and can we start on the 8th."

**Answer the top two objections here, inside the document.** `objections` derives the five. The two most likely go in section 3 or 5 as a plain sentence, before they are said out loud. Three, four and five stay in your pocket. Pre-empting all five reads as a document written by someone expecting a fight.

## What never appears

- An hourly rate. A day rate. A total hours figure. An estimated effort. A breakdown by activity. Any of these hands the client back the unit you spent the whole engagement trying to change, and `playbooks/metered.md` explains what happens next.
- A discount, a "normally", a struck-through number, or an expiring price.
- A methodology diagram, a phase timeline with your logo on it, a team page, or a list of tools.
- A percentage-of-upside arrangement. It sounds bold and it puts you in a two-year attribution argument with no leverage.
- The words "value-based", "partnership", "journey", "leverage", "bespoke solution", or "synergies".
- Any claim not in section 8 with a source and a date.

## Step 5 - Render it

A proposal that arrives as markdown reads as a draft. Render it as a set page and read it in that form before deciding anything about it.

`brand/page.md` is the contract: copy `brand/page.html`, fill the slots from `brand/kit.json`, `kind` is `Proposal`. Run `brand-kit` first if `brand/kit.json` does not exist. Keep the markdown alongside it, because that is what the notes key points at.

Every sentence in the document is written to `brand/language.md`. Run its two greps before this goes anywhere.

## Delegation

Hand it to the closer agent (`agents/closer.md`). Brief it with: the debrief file, the six notes keys, the rung from step 1, the fee band from step 2, the section 4 offer block, the section 5 pricing block, and the specific section 8 rows you are willing to cite with their sources. Nothing else.

The closer does not get the client roster, section 10, or the whole of `PRACTICE.md`. It reads the offer and rates slice only, and it says so in its own file.

## Update state

- `stage`: stays `04`
- `next_action`: `WAITING: decision on the proposal from <name>`
- `due`: today plus 7 days
- `last_touch`: the day the user sends it
- `value`: the **option 2** fee. Never the highest option. A pipeline weighted on option 3 is a fiction and `progress` will report it as one.
- Notes: `proposal: proposals/<id>-proposal-<YYYY-MM-DD>.md (<date>) - 3 options - rung L3 - USD 14000 to USD 62000`

Then run `objections` before the conversation, and `close-plan` the moment they show interest in any option.

## Output format

```
Proposal: <prospect-id> - <organisation>

Rung: <L0-L4> (<evidence ceiling from value-audit <date>>) <- test quote, if it is
Cost of inaction: <number> per <period> (<stated|inferred>)
Anchor: <what the fee is priced against>

Option 1  <name>  <fee>  - <result in six words>
Option 2  <name>  <fee>  - <result in six words>  <- recommended
Option 3  <name>  <fee>  - <result in six words>
Spread: option 3 is <n>x option 1

Baseline: <n> measures, definitions written
Claims cited: <n> from section 8, all sourced and dated
Pre-empted in the document: <the two objections>

File: proposals/<file> - <n> pages
Rendered: proposals/<id>-proposal-<YYYY-MM-DD>.html
Next: read it. Then run objections. Nothing has been sent.
```

## Rules

- Never quote above the rung, except the once-a-quarter test, declared as such.
- Never a single option. If the situation genuinely admits only one, you have not understood it well enough to price it.
- Never make the options differ by hours, sessions, calls, or length. They differ by result.
- Never put a rate in. Not in a footnote, not in the terms, not "based on approximately".
- Never quote a fee that is not a whole, confident number. USD 29,000, not USD 28,750.
- Never discount. If the fee has to come down, remove scope and say which scope. A fee that falls without scope moving tells the client the first number was invented.
- Never claim a result without a section 8 row behind it with a source and a date. `ETHOS.md` principle 1.
- Never add scope to justify a fee. That is the trap in `playbooks/metered.md` wearing a different hat. `ETHOS.md` principle 2.
- Never send. Write it, read it tomorrow, then decide.
- Two pages. If it runs to three, cut the method description, which is the part the client cares about least and you care about most.

## Judgement the user has to make, not you

- Which option to recommend. You can point at what the debrief says the real problem is. They know what this client will actually execute.
- Whether to spend the quarter's one test quote here.
- Whether the cost of inaction is defensible enough to anchor on in front of a finance director who will do the arithmetic.
- Whether to walk. A prospect who can only afford option 1 for a problem that needs option 2 is an engagement that will fail and then be described as a failure by both of you.
- The fee itself. This skill produces a defensible band and the reasoning behind it. The number is theirs.
