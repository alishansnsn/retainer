---
name: baseline
description: Record where an engagement starts before anything changes, with the definitions written down, the attribution position decided and the client's confirmation on it - use in week one, and mid-flight for any client that never had one.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# baseline

This is the two hours the whole system is built around.

`ETHOS.md` principle 1: no baseline means no case for value, so no baseline means no premium. `playbooks/metered.md` puts the arithmetic on it. With no baseline recorded on any engagement you can defend rung L1, days and sessions, and that is the ceiling on what you can charge for the rest of your career, no matter how good the work is. One baseline gets you to L2. Baselines on most engagements plus one sourced result gets you to L3.

Nothing else in this repo moves that number. This skill is the whole mechanism.

The reason almost nobody does it is that it produces nothing the client can see on the day. It is the highest-return two hours in professional services and it feels exactly like administration.

## Reads

The three measures and their definitions from the proposal, and from the debrief's output 6.

`clients/<id>/brief.md`, four fields: `measure_source`, `data_owner`, `definitions_owner`, `sign_off_function`.

Section 4 of `PRACTICE.md` for the offer's own baseline line, and section 7 to flip `Baseline recorded?` when this is done.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 7\./{f=1} /^## 8\./{f=0} f' PRACTICE.md
```

Do not read section 5 or section 8. A baseline recorded while thinking about the fee finds a starting position that flatters the result, and that is the one failure this file cannot survive.

## Preconditions

1. The row is `type: client`. A baseline on an unsigned prospect is unpaid work.
2. `data_owner` is named and available. Everything else can be worked around. This cannot.
3. The three measures exist. If they do not, `discovery-debrief` output 6 was skipped and there is a gap upstream to close first.

Running mid-flight on an existing client with no baseline overrides precondition 3. See the mid-flight section at the end, which is written for exactly that case.

## Step 1 - Three measures, not seven

Three is the number and it is not a suggestion.

Every measure has to be re-cut in five months, on identical definitions, possibly by somebody who was not in the room and possibly by somebody who does not work there any more. Each extra measure is another definition to preserve and another opportunity for the two cuts to disagree. Seven measures produces a spreadsheet nobody re-cuts. Three produces evidence.

If you already have three and a fourth is genuinely important, replace one. Do not add.

Choose the three like this, one from each row:

| Take one that | Why | Test |
| --- | --- | --- |
| Their finance or operations function already produces | It is theirs, it is uncontested, and nobody has to build anything | Somebody could send you last month's version today |
| Is closest to the result you actually sold | Without it the engagement can succeed and be unprovable | It appears in the `Result` line of the signed option |
| Is closest to what the buyer personally complains about | This is the one they will quote at renewal, and it is often not a finance number | You heard them say it in discovery, in their own words |

The third row is the one practitioners drop, because it is the softest. It is also the one the buyer repeats internally when you are not in the room, which is the only kind of evidence that survives a change of buyer.

## Step 2 - Write the definition before the number

Definition first. Deliberately, in that order, and it matters.

A number written first gets a definition retrofitted to it, and a retrofitted definition is the one that turns out in month five to have quietly included a product line nobody mentioned. Write what you are going to measure, agree it, then go and get the number.

**Six parts. All six are required. A measure missing any of them is not recorded.**

| Part | The question it answers | Bad | Good |
| --- | --- | --- | --- |
| `name` | What is it called, in their words | Margin | Gross margin by product family |
| `cut` | Exactly what filter and grouping | By product | Chilled ready meals only, grouped by product family, excluding the private-label line for the discounter |
| `source` | Which named system, which named report | Finance | Kestrel, monthly management pack, page 4 |
| `period` | Over what span, ending when | Last year | Trailing twelve months to 2026-06-30 |
| `owner` | Who ran the report, by title | The team | Financial Controller |
| `exclusions` | What was left out on purpose, and why | - | Two months of the pandemic shutdown, because volume was not comparable |

**The stranger test.** Hand the definition to somebody who has never seen the business and ask whether they could produce the same number. If they would have to ask you a question first, the definition is not finished. Fix the part they would have asked about.

`exclusions` is the field people skip and it is the one that breaks the re-cut. Five months later nobody remembers that two months were left out, so the re-cut includes them, and the comparison is between two different things. Write it down even when the answer is "nothing".

Where finance and operations cut the same measure differently, `definitions_owner` from intake decides and their choice is recorded as part of the `cut`. That is not a technicality. It is the argument you would otherwise have at the end, held now, when neither side knows which answer helps them.

## Step 3 - If the work has no numbers, record a state

Plenty of good work does not have numbers behind it, especially coaching and advisory. A state is not a lesser baseline. It is a different unit, and it is recorded to the same standard: dated, owned, defined, confirmed.

Four kinds, and each has a recording method that makes it re-cuttable.

**What the team does today when a decision is needed.**

Do not describe it. Trace one real decision from the last fortnight, end to end, and write the path. Who raised it, who it went to, how many people touched it, how long it sat, who finally decided. Name the steps and the roles. In five months you trace another real decision the same way and put the two paths side by side. A path is comparable. A description of a culture is not.

**How long a process takes.**

Time three instances, not one. One instance is an anecdote and it will be argued with. Record all three, record the median, and record which three you used and why. Month-end close, quote turnaround, onboarding a new customer, whatever the engagement is about.

**How many escalations reach the founder in a week.**

Count for one full week, from their own inbox or calendar rather than from their impression. Two weeks is better. And **write down the counting rule** - what counts as an escalation, what does not, and where you counted it. The rule matters more than the count, because the rule is what makes the second count comparable.

**What the client says, in their own words.**

Three to five verbatim sentences from named roles, dated. The sponsor, one of the working team, and the sceptic. Verbatim, marked as verbatim, not paraphrased.

This is the most under-rated measure in this file. In five months you ask the same three people the same question and put the two sets of sentences side by side. It survives every argument about attribution because it is not derived from anything, so nobody can re-derive it differently. And it is the material a case note is actually built from, because a sentence a client said is worth more than a percentage you calculated.

Ask it as one question, the same question every time: *"What happens today when <the thing the engagement is about>?"*

## Step 4 - Date it, then get them to confirm it

A baseline you recorded is your record. A baseline they confirmed is theirs, and theirs is the one that survives a change of buyer, a sceptical finance director, and eleven months of the end state feeling normal.

**How to ask.** Send the one page. Six lines plus the three measures. Then one question, and the wording is doing real work:

> "This is what I have written down as the starting position. Have I cut anything the wrong way?"

Not "please approve this". An approval request goes to legal in some organisations and sits for three weeks in most. A request for a correction gets answered the same day, because you have asked somebody to check your work rather than to accept liability for yours. You get the same object and you get it on Tuesday.

**Who confirms it.** The `sign_off_function` from intake if you can get it, the sponsor if you cannot. Record which one, because they are not the same object. A baseline confirmed by the client's own finance function is what `playbooks/metered.md` says takes you to rung L4. A baseline confirmed by the person who hired you is worth a great deal less the day that person leaves.

**If they will not confirm.** Record it anyway and mark `confirmed: no`. Then say so every single time the baseline is used, including in the closing evidence pack. An unconfirmed baseline is worth far more than none and materially less than one they signed, and pretending otherwise is the kind of small dishonesty that destroys the only asset this system builds.

**Date it twice.** `recorded` is the day you wrote it down. `as_of` is the date the measures actually describe. They are often different, and at the end the re-cut is compared against `as_of`, not against `recorded`.

## Step 5 - Decide the attribution position now

Somebody will ask what would have happened anyway. Usually a finance director, usually in the meeting where the renewal is decided.

**Write the answer now, before there is a result to defend.** This is the whole point of doing it in week one. After the result exists, every attribution judgement is contaminated by how much you want the number to be yours, and everyone in the room can hear it. A position written down when you did not yet know whether the engagement would work is credible in a way that no post-hoc analysis will ever be.

Three parts, all three recorded in the ledger.

**`counterfactual`** - what happens with no engagement at all. One line, honest, with the trend behind it.

> Gross margin has fallen roughly half a point a quarter for six quarters with no intervention, so the do-nothing case is another point down by March.

**`confounders`** - everything else in motion that could produce the same movement. Named now, dated now, before any of them has helped you. A new system going live, a commodity price falling, a competitor exiting the category, a senior hire who was already in the process. Two to five of them, and the list is written by you, not by them.

**`claim_ceiling`** - the share of the movement you will claim, decided before you have seen the movement.

> Of any margin recovery in the two named families, we will claim the portion attributable to yield and changeover, and not the portion attributable to the March price increase already agreed with the retailer.

`playbooks/metered.md` puts it plainly: a practitioner who says roughly two of those three points were ours and the third was the market is more credible than one claiming all three, and considerably more credible than one who has never thought about the question. The ceiling written in week one is what lets you say that sentence in month five and be believed.

**And the trap, which arrives at exactly this moment.** A client who likes the attribution conversation will sometimes suggest tying your fee to the upside. Decline it. `playbooks/metered.md` is explicit: it sounds bold, and it puts you in a two-year argument about attribution with no leverage and, ironically, it makes the baseline a negotiating position rather than a record.

## Step 6 - Write it to the client record

`clients/<id>/ledger.md`. This is the file stage 07 parses, so the shape is fixed.

```markdown
# Baseline - <id> - <Organisation>

- recorded: 2026-09-04
- as_of: 2026-08-31
- recorded_by: <title>
- confirmed: yes - Financial Controller (2026-09-08)
- measures: 3
- kind: mixed

## M1 - Gross margin by product family

- value: 22.4%
- kind: number
- cut: Chilled ready meals only, grouped by product family, excluding the discounter private-label line
- source: Kestrel, monthly management pack, page 4
- period: trailing twelve months to 2026-06-30
- owner: Financial Controller
- exclusions: none

## M2 - Average changeover time

- value: 71 minutes (median of 3 timed instances: 64, 71, 83)
- kind: number
- cut: Lines 2 and 3 only, product-to-product changeovers, excluding start of shift
- source: line time study run 2026-08-26 to 2026-08-28
- period: point in time, three instances
- owner: Group Operations Manager
- exclusions: line 1, which is being decommissioned

## M3 - What the team says happens today

- value: 4 verbatim sentences, see below
- kind: state
- cut: one question asked of 4 named roles: "what happens today when a line runs under yield?"
- source: recorded in person, 2026-08-31
- period: point in time
- owner: <title>
- exclusions: none
- verbatim:
  - "We find out at the end of the week when the report comes round." - Operations Director
  - "Nobody tells me until it has happened twice." - Managing Director
  - "I raise it and then I do not hear back." - Line Manager, Line 2
  - "Honestly we have always run like that." - Shift Supervisor

## Attribution

- counterfactual: margin has fallen about half a point a quarter for six quarters with no intervention
- confounders: new retailer price agreed from March 2027; commodity dairy price falling since May 2026; a new production planner starting October 2026, recruited before this engagement
- claim_ceiling: the portion attributable to yield and changeover only, not the portion attributable to the March price increase

## Re-cuts

| Date | Measure | Value | Cut identical? | Source | Confirmed by |
| --- | --- | --- | --- | --- | --- |
```

Rules for the file:

- **The `## Re-cuts` table starts empty and is never removed.** Stage 07 appends one row per measure per re-cut. An empty table with a header is what tells the next stage the format it must write.
- **A `## M<n>` block is never edited after `confirmed`.** If a definition turns out to be wrong, add `## M4` with the corrected definition and record in its `exclusions` why M1 was superseded. Rewriting a confirmed definition is how a comparison silently becomes meaningless.
- **`kind` on each measure is `number` or `state`.** The header `kind` is `number`, `state` or `mixed`. Stage 07 reads it to decide how to re-cut.
- `value` on a state measure is a count and a pointer, with the material underneath it in the same block.

## Mid-flight baselines

A baseline recorded in month three is worth less than one from week one and considerably more than none. `next` rule 8 exists to send you here.

What is recoverable and what is gone:

| Where it lives | Recoverable? | Cut it as of |
| --- | --- | --- |
| A finance or ERP system | Yes, fully | The engagement start date |
| A ticket, CRM or service desk system | Yes, usually | The engagement start date |
| Calendars and sent mail | Yes, with effort. Escalation counts and meeting loads are both recoverable this way. | The engagement start date |
| A time study or an observation | No. It had to be done then. | Today, marked honestly |
| What people said and felt | No. Their memory has already moved. | Today, marked honestly |

**Never backdate a state.** If you ask people in month three what things were like before you started, you get a description of the present with the word "before" in front of it, and you will not be able to tell. Record it as of today, mark `as_of` as today, and say plainly in the file that this measure has no true before state. Then the closing comparison is honest about which measures cover the whole engagement and which do not.

Set `as_of` per measure where they differ, and set the header `as_of` to the earliest.

## Update state

- `stage`: `06`. The baseline is the exit test for stage 05 and this is where it fires.
- `next_action`: the first delivery action, or `WAITING: baseline confirmation from <name, title>` if the confirmation is outstanding
- `due`: today plus 5 days if waiting on confirmation
- `last_touch`: the day the confirmation request went out
- Notes: `baseline: clients/<id>/ledger.md (<YYYY-MM-DD>) - <n> measures, as of <YYYY-MM-DD> - confirmed <yes by <role> | no>`
- Notes: `attribution: <the claim_ceiling line, condensed to one line>`

Then set `Baseline recorded?` to `yes` in that client's row in section 7 of `PRACTICE.md`. That is the field `next` rule 8 fires on, and it is also the field `value-audit` and `proposal` count to work out the practice's evidence rung. Flipping it is what raises the ceiling on every future proposal, which is the actual reason this skill exists.

Write `partial` rather than `yes` if any measure is outstanding or unconfirmed. `value-audit` treats `partial` as not recorded, deliberately.

## Output format

```
Baseline: <id> - <organisation>

Recorded: <YYYY-MM-DD>   As of: <YYYY-MM-DD>
Kind: <number | state | mixed>

M1  <name>  <value>   <number|state>  - definition complete: <yes|missing: exclusions>
M2  <name>  <value>   <number|state>  - definition complete: <yes|...>
M3  <name>  <value>   <number|state>  - definition complete: <yes|...>

Stranger test: <n> of 3 pass
Sources named: <n> of 3 name a system and a report
Confirmed: <yes, by <name, title> (<date>) | pending, sent <date> | no - and why>

Attribution
  Counterfactual: <one line>
  Confounders: <n> named
  Claim ceiling: <one line>

Mid-flight: <no | yes - <n> measures cut as of today rather than the start date>

File: clients/<id>/ledger.md
PRACTICE.md section 7: Baseline recorded? -> <yes | partial>
Next: <send the confirmation request | run the first delivery action>
```

## Rules

- Three measures. Not seven. A fourth replaces one.
- Never record a number without all six definition parts. A number with no definition is not evidence, it is a memory.
- Never write the number before the definition.
- Never leave `exclusions` blank. Write `none` if the answer is none.
- Never edit a `## M<n>` block after it is confirmed. Add a new measure and say why.
- Never backdate a state baseline. Record it as of today and say so.
- Never ask for approval when you mean confirmation. Ask what you have cut wrongly.
- Never mark `confirmed: yes` on a verbal confirmation you cannot point at. Get it in a reply.
- Never decide the attribution position after the result exists.
- Never agree a percentage of the upside. `playbooks/metered.md`, and it costs you the baseline as a record.
- Never let a baseline session become a data project. Two hours. If a measure needs a month of work to produce, it is the wrong measure and you should replace it with one that does not.
- Never skip this because the engagement is short. A six-week engagement with a baseline produces evidence. A six-month one without produces a good feeling.

## Judgement the user has to make, not you

- Which three measures. The table narrows it. Only they know which number this client's finance function will accept without an argument, and that matters more than which number is theoretically best.
- Whether a measure the client is reluctant to produce is worth pressing for. Reluctance often means the number is embarrassing, which usually means it is the right measure and occasionally means the relationship is not ready.
- The claim ceiling. This is a judgement about your own contribution made before you have made it, and nobody else can make it for you. Set it too low and you give away the case. Set it too high and you lose credibility at exactly the moment you need it.
- Whether to proceed on an unconfirmed baseline or push for the sign-off. Pushing costs goodwill in week one. Not pushing costs the strongest version of the evidence at the end.
- On a mid-flight baseline, whether a partially recoverable measure is worth recording at all. A half-recovered number that gets challenged at the end can be worse than an honest gap.
