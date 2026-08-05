---
name: measure
description: Re-cut an engagement's baseline measures on identical definitions and get the client's own finance or operations function to sign the number - use at the mid-point and at the end of any engagement with a recorded baseline.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# measure

This is the second half of the only mechanism in the product that changes what you can charge.

`baseline` recorded where the engagement started, with six definition parts on each measure, an `as_of` date, a named confirmer and an attribution position written before there was a result to defend. That file has been sitting there doing nothing for months. This skill is what it was for.

`playbooks/metered.md`, "Make the distance visible", step 2: *same definitions, same source, same method. Then get somebody in the client's own organisation to confirm the number.* Both halves of that sentence are load-bearing and practitioners do the first one and skip the second. A figure you calculated is your opinion. A figure the client's financial controller signed is an object that exists whether or not you are in the room, and it is the only kind that survives a change of buyer.

The loop this closes: baseline at kickoff, re-cut here, one rung up the ladder in `value-audit`, a higher fee on the next proposal. Four skills and a quarter of patience. There is no other route up.

## Reads

`clients/<id>/ledger.md` in full. The header block, every `## M<n>` block with its six definition parts, the `## Attribution` block, and the `## Re-cuts` table.

```bash
cat clients/<id>/ledger.md
```

`clients/<id>/brief.md`, four fields: `measure_source`, `data_owner`, `definitions_owner`, `sign_off_function`.

`clients/<id>/sessions/*.md`, for the verbatim material and the renewal risk answer captured at kickoff. You need the sessions only if the ledger has a `kind: state` measure.

Section 7 of `PRACTICE.md`, to find this client's row and its `Baseline recorded?` value.

```bash
awk '/^## 7\./{f=1} /^## 8\./{f=0} f' PRACTICE.md
```

Do not read section 5. A re-cut run while thinking about the fee it unlocks finds the cut that flatters the movement, and everybody in the sign-off meeting can hear it. This is the same rule `baseline` applies for the same reason, at the other end of the engagement.

## Preconditions

Stop at the first failure and say which.

1. `clients/<id>/ledger.md` exists and has at least one `## M<n>` block with all six definition parts. No baseline, no re-cut. There is nothing to compare against and the answer is not to invent a starting point now.
2. Enough time has passed for the measure's `period` to be re-cuttable. A measure defined over a trailing twelve months cannot be re-cut four weeks later and mean anything.
3. The `## Re-cuts` table exists with its header row. If it has been deleted, restore the two header lines from the `baseline` skill before writing anything.
4. Somebody at the client can produce numbers. If `participation` last scored 0 on data provided, run `participation` first and fix that, because a re-cut that dies half way through burns the sign-off route you will need at the end.

## When to run it

Twice, not once.

**At the mid-point.** A short-window re-cut on one or two measures. It tells you whether the engagement is working while there is still time to change it, and more usefully it is a rehearsal of the sign-off route. The first time you discover that the financial controller needs three weeks and a formal request should not be the week before the renewal meeting.

**At the end.** All measures, full window, full sign-off. This is the one that becomes evidence.

A third run at the first quarterly review of a follow-on engagement is worth it if the offer is a retention offer, because holding a gain is a claim in its own right and almost nobody makes it.

## Step 1 - Reproduce the definition before you ask for the number

Definition first, again, in that order, for the same reason as week one.

Take each `## M<n>` block and rebuild the request from its six parts. You are not asking for the current figure. You are asking for this figure:

> "Same cut as the baseline: chilled ready meals only, grouped by product family, excluding the private-label line for the discounter. From the accounting system's monthly management pack, page 4. Trailing twelve months, this time to 2027-01-31. Nothing excluded except the two shutdown months we excluded last time."

Read the `exclusions` field out loud when you ask. It is the part nobody remembers and the part that breaks the comparison. Five months on, the person running the report does not know two months were left out, so they include them, and you end up comparing two different things and calling it a result.

**The stranger test, again.** Hand your request to somebody who has never seen the business. If they could send it to the client and get the right number back, the request is finished.

**Never edit a `## M<n>` block.** Not to correct a typo, not to clarify a cut, not because the current business is organised differently. The block is the contract. If it is wrong, that is a finding, and it goes in the re-cut row.

## Step 2 - Ask the confounder question before you show anybody the movement

One question to the data owner, at the moment they hand you the number, before you have said anything about direction:

> "What else changed in this period that would move this number?"

Write the answer down verbatim.

The order matters more than the question. Ask after they know the number moved and you get a rationalisation shaped by whether the movement looks good for them. Ask before and you get a list. That list is the most valuable material `attribute` will have, because it was produced by somebody inside the business who did not yet know what it was for.

Cross it against the `confounders` line in the `## Attribution` block. Confounders that appear in both lists are strong. Confounders that appear only now are weaker, and `attribute` marks them as such, because a confounder named after the fact by somebody who knows the answer is a different kind of evidence from one named in week one by somebody who did not.

## Step 3 - Check the window actually covers the work

The most common silent error in a re-cut, and it produces an understatement rather than an overstatement, so nobody catches it.

If the baseline `period` was a trailing twelve months and the engagement ran for four, then eight of the twelve months in your re-cut are pre-engagement months. The measure is diluted by two thirds and the movement you report is a third of the movement you produced.

Record the overlap explicitly for every measure with a rolling window:

```
window overlap: 4 of 12 months
```

Then do one of three things, and say which:

| Situation | Do this |
| --- | --- |
| The full window is available and the engagement covers most of it | Re-cut on the full window. Nothing to adjust. |
| The engagement covers part of the window | Re-cut on the full window for comparability **and** run a same-length window covering the engagement only, on identical definitions. Two rows. Both honest. |
| The engagement is much shorter than the window | Re-cut the full window, note the overlap, and say plainly in the case note that the measure understates the movement. Do not adjust the number to compensate. |

Never shorten the window to make the movement bigger without also reporting the original. A window you chose after seeing the data is the definition of the thing this whole file exists to prevent.

## Step 4 - The three cases that actually happen

### The definition can no longer be measured the same way

The system was replaced. The report was retired. The product families were reorganised and the grouping in the `cut` no longer exists. A policy change altered what counts.

Do not quietly re-cut on the nearest equivalent and write `yes` in the identical column. That single move destroys the evidentiary value of everything upstream of it, and it is undetectable six months later.

Three routes, in this order.

**1. Reconstruct.** Ask the data owner whether the old grouping can be rebuilt in the new system. The answer is yes more often than people expect, because migrations usually carry the old codes. If it can be rebuilt, do that, and write the identical column `yes` with both systems named in the source column.

**2. Bridge.** If it cannot be rebuilt, get both cuts for one overlapping period. Run the new cut and the old cut on the same span, and the difference between them is the definitional component. Now the movement splits into the part that is real and the part that is a change of definition, and you can report both. This is the only honest way to compare across a definition break.

```
Cut identical? bridged - product families regrouped Nov 2026, both cuts run on Q3, new cut reads 0.6 points higher
```

**3. Retire the measure.** If neither works, the measure is dead. Write the row with `not measurable` in the value column and the reason in the identical column. Then say so in the case note and in the output.

Two measures honestly re-cut are worth more than three where one has been fudged, and it is not close. The fudged one is the one the sceptic finds.

`measure` never creates a measure. If the engagement needs a replacement going forward, that is `baseline` adding a `## M4` block with its own six parts and a note in `exclusions` saying which measure it supersedes.

### The measure moved for reasons unrelated to the work

This happens and it is not a problem. Pretending otherwise is the problem.

Your job here is to record it, not to resolve it. Resolution is `attribute`. What `measure` owes the next skill:

- The verbatim answer to the confounder question from step 2.
- Whether the movement is inside the normal variation of the series. Ask for the same measure for the four periods before the baseline. If the measure has swung two points a quarter for two years, a two point movement is not a result and you need to know that before you write it up rather than after somebody else points it out.
- Whether anything happened to the measure at a single point rather than across the period. A number that stepped in one month and was flat either side usually has a single cause, and it is usually not you. A number that moved gradually across the engagement is harder to explain any other way.

Ask for the series, not just the endpoints. It costs the data owner nothing extra and it is the difference between a claim that survives a finance director and one that does not.

### The data owner has left

`baseline` recorded `owner` as a title rather than a name for exactly this. Now use it.

1. **Go to the title.** The successor, or whoever the function has handed it to. Send them the full six-part definition, not a summary. They have no context and the definition is the context.
2. **A named system report is portable.** If `source` names a system and a named report, anybody with access can run it. This is the whole reason the field had to name both.
3. **A number that lived in one person's spreadsheet may be gone.** Work through, in order: the shared drive, the leaver's mailbox if the client still has it, and the people who received the report every month. Recipients keep copies for years after authors stop caring. This is the highest-yield route and almost nobody tries it.
4. **You may ask a leaver about method. You may not ask a leaver for data.** The data belongs to their former employer. A polite question about how they cut it is legitimate and often solves the whole problem. A request for the file is not, and the client will hear about it.
5. **If it cannot be reproduced, retire it** and write the reason as `data owner left, source not reproducible`. Then carry the lesson forward: a source that lives in one person's file is not a source, and `baseline` on the next engagement should refuse it.

## Step 5 - Get the client's own function to sign it

The step that moves the rung. `playbooks/metered.md` is explicit that L4 requires at least one result signed off by the client's own finance or operations function, and it is the condition `value-audit` and `proposal` both test.

**Who.** `sign_off_function` from `clients/<id>/brief.md`. If it was never filled in, the person in their organisation whose job is to be sceptical about numbers. Not the sponsor. The sponsor wants this to have worked, which is exactly why their signature is worth less.

**What you send.** One page. The six definition parts, the baseline value with its `as_of`, the re-cut value with its `as_of`, the window overlap, and the source. No commentary on what it means, no framing, no thank-you paragraph about the partnership. The number and how it was produced.

**How to ask.** The same wording `baseline` used, for the same reason:

> "This is the same cut as the baseline you confirmed in September. Have I cut anything the wrong way?"

Not "please approve". An approval request is a liability question and it goes to legal or it sits. A request to check your work is answered the same day by somebody who quite enjoys checking your work. You get the same object, faster.

**If there is no reply.** Chase once after five working days. Then ask the sponsor to nudge, naming the person. Then stop and record it as unsigned. Never soften the number or the definition to make it easier to sign. A number weakened to get a signature is worth less than an unsigned strong one, and you will know that when the sceptic reads it.

**Record what you actually got.** Four states, and they are not interchangeable:

| State | Write in the confirmed column | Worth |
| --- | --- | --- |
| Their finance or operations function replied in writing | `<title> (<YYYY-MM-DD>)` | This is the L4 condition |
| The sponsor replied in writing | `<title> (<YYYY-MM-DD>)` | Real, and it leaves with them |
| Verbal only | `verbal - <title> (<YYYY-MM-DD>)` | Say so every time it is used |
| No reply | `no` | Still record the row |

Only a written reply counts as signed. A nod in a meeting is a memory, and `ETHOS.md` principle 1 is about the difference.

## Step 6 - Write the rows

Append to the `## Re-cuts` table in `clients/<id>/ledger.md`. One row per measure per re-cut. Never rewrite an existing row. Never reorder the table. Never add a seventh column.

The header `baseline` leaves is this, and it does not change:

```markdown
## Re-cuts

| Date | Measure | Value | Cut identical? | Source | Confirmed by |
| --- | --- | --- | --- | --- | --- |
```

What goes in each column:

| Column | Contents | Rules |
| --- | --- | --- |
| `Date` | The re-cut's `as_of`, the date the value describes | `YYYY-MM-DD`. Not the day you ran it. `baseline` compares against `as_of`, so this column has to be the same kind of date. |
| `Measure` | `M<n> - <name>` | Copied character for character from the `## M<n>` heading. This is the join key. |
| `Value` | The figure, in the same unit and shape as the baseline `value` line | Or `not measurable`. A state measure carries a count and a pointer, same as its baseline. |
| `Cut identical?` | `yes`, `bridged - <what differed and its size>`, or `no - <what differed>` | Exactly these three forms. `yes` means all six definition parts were reproduced. Nothing else means `yes`. |
| `Source` | The system and named report the figure came from | Repeat the baseline `source` verbatim when unchanged. Name both systems when bridged. |
| `Confirmed by` | `<title> (<YYYY-MM-DD>)`, `verbal - <title> (<YYYY-MM-DD>)`, `pending, sent <YYYY-MM-DD>`, or `no` | Title, never a personal name. |

Written out:

```markdown
## Re-cuts

| Date | Measure | Value | Cut identical? | Source | Confirmed by |
| --- | --- | --- | --- | --- | --- |
| 2027-01-31 | M1 - Gross margin by product family | 25.5% | yes | Kestrel, monthly management pack, page 4 | Financial Controller (2027-02-06) |
| 2027-01-31 | M2 - Average changeover time | 44 minutes (median of 3 timed instances: 39, 44, 52) | yes | line time study run 2027-01-27 to 2027-01-29 | Group Operations Manager (2027-02-03) |
| 2027-01-31 | M3 - What the team says happens today | 4 verbatim sentences, see 2027-01-31 note | yes | recorded in person, 2027-01-31 | no |
```

Three formatting rules that keep the table parseable:

- **No pipe characters inside a cell.** If a cut description needs a separator, use a comma.
- **One line per row.** No wrapping, no line breaks inside a cell.
- **Rows are appended in date order** and never sorted, edited or removed afterwards. A re-cut you later decide was wrong gets a new row with `no - <why the earlier row was wrong>`, and both stay. The history is the point.

The window overlap and the verbatim confounder answers do not fit the six columns and must not be forced into them. They go in the notes key and into the case note, which is what `case` is for.

## Update state

In `.state/engagements.md`, for this row:

- `stage`: `07`
- `next_action`: `Run attribute on <id>`, or `WAITING: sign-off on the re-cut from <title>` if the signature is outstanding
- `due`: today plus 5 days if waiting on the sign-off
- `last_touch`: the day the sign-off request went out
- Notes: `recut: clients/<id>/ledger.md (<YYYY-MM-DD run date>) - <n> of <n> measures, as of <YYYY-MM-DD> - identical <n>, bridged <n>, not measurable <n> - signed <yes by <title> | verbal | no>`
- Notes: `window_overlap: M<n> <n> of <n> months` for every measure with a rolling window that the engagement does not fully cover
- Notes: `confounders_observed: <the verbatim answers to the step 2 question, one line each, each tagged (in week-one list) or (new)>`

In section 7 of `PRACTICE.md`: if this client's `Baseline recorded?` says `partial` because a measure was outstanding, and the re-cut has now produced that measure with a full definition and a confirmation, set it to `yes`. If it still says `partial` for any other reason, leave it. `value-audit` treats `partial` as not recorded and that is deliberate.

Nothing goes into section 8 yet. Section 8 holds claims, and you do not have a claim until `attribute` has run. A movement is not a claim.

## Output format

```
Re-cut: <id> - <organisation>

Run: <YYYY-MM-DD>   As of: <YYYY-MM-DD>   Baseline as of: <YYYY-MM-DD>
Elapsed: <n> months

M1  <name>
    <baseline value>  ->  <re-cut value>   (<direction and size>)
    Cut identical: <yes | bridged - ... | no - ...>
    Window overlap: <n> of <n> months
    Signed: <title> (<date>) | verbal | pending, sent <date> | no

M2  <same block>
M3  <same block>

Definitions reproduced: <n> of <n> on all six parts
Signed by the client's own finance or operations function: <yes - <title> | no>
Not measurable: <n> - <which and why>

Confounders named by the client before they saw the movement: <n>
  <one line each, tagged (in week-one list) or (new)>

Series checked: <yes - the movement is <inside | outside> normal variation | no - only endpoints available>

File: clients/<id>/ledger.md - <n> rows appended to ## Re-cuts
PRACTICE.md section 7: <unchanged | Baseline recorded? partial -> yes>
Next: run attribute on <id>. There is no claim until it has.
```

## Rules

- Never re-cut on a definition you have not reproduced part for part. Six parts or the row is not `yes`.
- Never edit a `## M<n>` block. Ever. For any reason.
- Never rewrite, reorder or delete a row in `## Re-cuts`. Append only.
- Never add a column to the table.
- Never write `yes` in the identical column when you substituted the nearest available number. Write `no` and what differed.
- Never choose the window after seeing the data.
- Never show the movement to the data owner before asking what else changed.
- Never ask a departed employee for their former employer's data. Method questions only.
- Never soften a number or a definition to make a signature easier to obtain.
- Never mark a figure signed on a verbal confirmation. Get it in a reply or write `verbal`.
- Never write a claim into section 8 from this skill. That is `case`, after `attribute`.
- Never let the re-cut become a data project. If a measure now takes a month of work to produce, it was the wrong measure and the finding is that `baseline` should not accept its like again.
- Never skip the mid-point run because the end run is coming. The mid-point run is what makes the end run land on time.

## Judgement the user has to make, not you

- Whether a reconstructed cut is genuinely the same cut, when the client's data owner says it is close enough. They are being helpful. Close enough is the thing this file exists to refuse, and only you know how much of the case rests on that measure.
- Whether to bridge or retire a broken measure. Bridging costs the client's time and produces a number with a footnote. Retiring costs you a third of the evidence. Neither is free.
- Whether to press for the finance sign-off or accept the sponsor's. Pressing costs goodwill at the exact moment you want a renewal conversation. Not pressing costs you the L4 condition and, on current evidence, the fee on the next three proposals.
- Whether a movement inside normal variation is worth reporting at all. Reporting it invites the challenge. Not reporting it and having the client find it later is worse.
- Whether the mid-point re-cut is worth its disruption on a short engagement. On anything under three months it usually is not, and the rehearsal value has to be bought some other way.
