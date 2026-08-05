---
name: risk
description: Score the six drift signals a client shows long before they say anything, band the score, and run the intervention that band calls for - use monthly on every live client and before any renewal, expansion or fee conversation.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# risk

A client does not leave in the meeting where they tell you. By then the decision is weeks old and you are being informed of it.

The decision is visible before it is spoken, because it changes behaviour first. Someone stops coming. Actions stop closing. The sponsor's replies get shorter and then get delegated. A meeting moves, then moves again. A person you have never met is in the room. The budget cycle arrives and nobody has raised next year.

**The working figure in this file is six weeks of visible drift before the conversation.** That is a planning assumption, not a measurement, and it is here so the monthly cadence has a reason. Record the gap on your own endings, three of them, and replace it with your number.

This skill is an instrument, not a conversation. It never goes near the client.

## Reads

The client's row and notes block in `.state/engagements.md`. These keys: `participation` (stage 07, if it exists), `renewal_risk`, `expectation_break`, `change`, `kickoff`, `baseline`, `renewal`, `access_requested`, plus `last_touch` from the row.

`clients/<id>/participation.md` if it exists. Stage 07's `participation` skill writes a running table there with four dimensions scored 0 to 3, and three of them are better versions of three signals below. Use it. See the mapping in the next section.

The last four session notes.

```bash
ls -1 clients/<id>/sessions/*.md | tail -4
```

`clients/<id>/brief.md` for `response_window_theirs`, `sponsor`, `working_team`, `decision_authority`, `blackout_periods`, `known_deadline`, and the `ends:` line in the header block.

`clients/<id>/ledger.md` for the `## Re-cuts` table, to know whether this account has evidence or only activity.

**Nothing from `PRACTICE.md`.** Deliberately. A drift score computed while looking at the fee finds the answer that protects the fee, and everyone can hear it afterwards.

## Preconditions

1. The row is `type: client`. A prospect going quiet is `follow-up`, and a past client going quiet is not a problem.
2. Two sessions are recorded, or the engagement is six weeks old. Before that there is no trend, only a first reading.
3. You are running it on a date rather than on a feeling. The entire value of this file is that it fires before you feel uneasy. A score you only take when worried is a record of your moods.

## Where the first three signals come from

Six signals, each scored 0 to 3, maximum 18. Every score names a file and a date. A signal you cannot evidence is `UNKNOWN` and it is reported as `UNKNOWN`, not as a zero.

Signals 1, 2 and 3 have a better source than your own counting, if stage 07 has run on this client.

**When `clients/<id>/participation.md` exists**, take the latest reading and invert it. Both scales run 0 to 3 and they run in opposite directions, so the conversion is exact:

**risk score = 3 minus the participation dimension score.**

| Risk signal | Participation dimension | Then |
| --- | --- | --- |
| 1 Participation is falling | Attend | Take the inversion as written |
| 2 Action completion is dropping | Actions | Take the inversion as written |
| 3 The sponsor is going quiet | Response | Take the inversion as the floor, then raise it by one if replies now come from below the sponsor. `participation` measures whether decisions get answered. This signal asks who is answering them, which is a different question. |
| - | Data | Does not map to a signal. It sets the `unprovable` flag: 0 or 1 on two consecutive readings means this account will have no closing evidence. |

Two readings of `participation.md` also give you the trend for free, and a fall of several points between readings is an event with a cause you can still find.

**When it does not exist**, count the three yourself from the last three session notes against the anchors below, and say in your output which source you used. This skill works without stage 07 and always will. What it never does is invent a number because the better source is missing.

Where both exist and disagree, `participation.md` wins on signals 1 and 2, because it states its counting window and its counting rules and your recollection does not.

## The six signals

### 1. Participation is falling

| Score | What you can see |
| --- | --- |
| 0 | Same people, all present, three sessions running |
| 1 | One regular has missed one session, or sent a deputy once with notice |
| 2 | A seat is consistently empty or consistently deputised across two sessions |
| 3 | The sponsor has missed two consecutive sessions, or the room is half the size it was |

### 2. Action completion is dropping

Count actions with named owners in the last three session notes, and how many closed by the following session. The count is the measure. Enthusiasm in the room is not.

| Score | What you can see |
| --- | --- |
| 0 | Most actions closed on time, two cycles running |
| 1 | One slipped cycle, closed late |
| 2 | Completion fell in two consecutive cycles, or one action has rolled three times |
| 3 | Nothing from the last session was done, or actions have stopped being written down at all |

Actions no longer being recorded is the worst reading on the sheet and the easiest to miss, because the sessions still feel productive.

### 3. The sponsor is going quiet

Measured against `response_window_theirs` in `clients/<id>/brief.md`, which has a number in it precisely so this is not a judgement about whether someone is being rude.

| Score | What you can see |
| --- | --- |
| 0 | Inside the agreed window |
| 1 | Outside the window once |
| 2 | Outside the window twice running, or replies now arrive from someone below the sponsor |
| 3 | Two written requests, no substantive reply, fifteen working days |

A 3 here is usually the contract's own definition of going quiet. Read clause 5 of your contract, in `clients/<id>/contract/`, before you do anything else, because the clause defines what happens next and it was written for this.

### 4. Meetings have moved

| Score | What you can see |
| --- | --- |
| 0 | No moves in the last two cycles, outside `blackout_periods` |
| 1 | One move, with a reason and a new date in the same message |
| 2 | Two moves, or one move with no replacement date offered |
| 3 | Two moves and the new date is beyond the next cycle, or a cancellation with nothing offered |

The move is not the signal. Who moved it and whether a date came with it is the signal. A sponsor who cancels and offers Thursday is busy. A sponsor who cancels and offers nothing has reallocated the slot.

### 5. A new person has appeared in the room

| Score | What you can see |
| --- | --- |
| 0 | Nobody new |
| 1 | A new working-team member, introduced in advance, with a reason |
| 2 | Someone senior attends unannounced, or an internal hire with an overlapping remit joins |
| 3 | Procurement, a replacement sponsor, or another supplier in your lane, unannounced |

A new person is not bad news by default. **Unannounced is what carries the signal.** The same observation can mean an expansion is coming or that you are being replaced, and only the room tells you which. `expand` reads this signal for the first reading and this skill assumes the second, which is the safer default and not always the right one.

### 6. The budget cycle is approaching with no conversation started

Read the `ends:` line in `clients/<id>/brief.md`, `known_deadline` from intake, and whether a `renewal:` key exists on the row.

| Score | What you can see |
| --- | --- |
| 0 | A `renewal:` key exists and the conversation is open |
| 1 | Term end is outside the renewal window, so no conversation is due yet |
| 2 | Inside the renewal window, no `renewal:` key |
| 3 | Inside the renewal window and their own budget decision date has already passed |

`renew` defines the window. A 3 here means the decision about you is being made in a meeting you are not in.

## Overrides

Applied after the sum, in this order.

- **Any single signal at 3 makes the band at least amber.** A total of 5 with one 3 in it is not a green account.
- **Signal 3 and signal 5 both at 3 makes the band red, whatever the total.** The sponsor has stopped replying and somebody else is in the room. That combination is what a replacement looks like from the outside.
- **The `unprovable` flag adds nothing to the score and changes the intervention.** It fires on any of three things: no `baseline:` key, an empty `## Re-cuts` table in `clients/<id>/ledger.md`, or a `Data` score of 0 or 1 on two consecutive readings in `clients/<id>/participation.md`. On an unprovable account your first move is evidence rather than a conversation, because you have nothing to hold the conversation with.

## The bands

| Score | Band | What it means | The intervention |
| --- | --- | --- | --- |
| 0 to 3 | green | Normal | Log the score. One line. Say nothing to the client. |
| 4 to 8 | amber | Something has changed and they have not told you | One named intervention this week, and it is not more contact |
| 9 to 13 | red | The decision is being made without you | A scheduled conversation with the sponsor inside five working days |
| 14 to 18 | gone | The decision has been made | Stop defending the term. Protect the evidence and the ending. |

**Amber, in detail.** The instinct is to be more present. Do the opposite. Amber is fixed by making the work visible, not by adding to it, and every extra hour you volunteer here teaches the client that the hour is the unit. `ETHOS.md` principle 2 and `playbooks/metered.md` both say what happens next.

The intervention is the half page from the end of `playbooks/metered.md`: what happened in the last month and what changed because of it, facts and dates, no ask, no invoice, no offer. Attach the one measure that has moved. Then re-score in two weeks. If the score has not fallen, treat it as red.

**Red, in detail.** A scheduled item in the diary, not five minutes bolted onto the end of a session. Re-cut the measures first if you can, because the conversation is much shorter with a number in it.

Two questions, in this order:

> "When we started, you said <the `renewal_risk` line, verbatim>. Is that still the thing that would make this not worth it?"

> "Who else needs to see this working, and what would they need to see?"

The first one is why `kickoff` recorded that line in week one. It is their objection in their own words from before anything went wrong, so it cannot be argued with and it does not sound like you fishing. The second one finds the person in signal 5.

Never open a red conversation with a discount, an extra session, a longer report, or a promise to be more available. All four confirm the unit you spent stage 04 getting away from.

**Gone, in detail.** A term you save by concession is a term you spend at a fee you can never raise, in an account that has already decided. Re-cut what you can while access is live, write the evidence pack, and run `end`. A clean ending with a provable result is worth more than four more months of an account that has stopped participating.

## Trend beats level

Keep the last three scores. The direction is the finding.

3 then 7 then 11 is a worse account than a flat 9, because the flat 9 is a client with a difficult year and the rising one is a client leaving. Record the score every month, including the zeroes, because a green run is what makes a rise readable.

## Update state

- `stage`: unchanged. This skill never moves a row.
- `type`: unchanged.
- `last_touch`: unchanged. Scoring is not contact.
- `next_action`: only on amber or worse. Set it to the named intervention with the date. Never a `HOLD:` prefix - a drifting client that disappears from `next` is the failure this file exists to prevent. **If `participation` has already set `next_action` to its one thing this month, leave it there.** That item is the intervention, it is more specific than anything this skill would write, and two skills fighting over one field is how a queue starts lying.
- `due`: amber, today plus 14. Red, today plus 5. Gone, today plus 2.
- Notes: `risk: <n>/18 <green|amber|red|gone> (<YYYY-MM-DD>) - <the highest-scoring signal, named>`

Append one `risk:` line per run, newest last, and never delete an older one. The trend lives in those lines and nowhere else. Add ` [unprovable]` to the line when that flag is set.

Nothing else changes. No column is added to the pipeline table.

## Output format

```
Risk: <id> - <organisation>   <YYYY-MM-DD>

Source for 1 to 3: <clients/<id>/participation.md, reading <YYYY-MM-DD> | counted from session notes>

1 Participation          <n>  <the evidence, one line>
2 Action completion      <n>  <n> of <n> closed, last two cycles
3 Sponsor quiet          <n>  <n> days against a <n> day window, replies from <role>
4 Meetings moved         <n>  <n> moves since <date>
5 New person             <n>  <who, announced or not>
6 Budget cycle           <n>  term ends <YYYY-MM-DD>, renewal key <present|absent>

Score: <n>/18   Band: <green|amber|red|gone>   <unprovable, if set>
Overrides fired: <which, or none>
Trend: <last three scores, oldest first>

Intervention: <the one action, with its date>
Evidence: <n> of 6 signals sourced to a file, <n> UNKNOWN

Next: <the intervention, or nothing this month>
```

## Rules

- Never show the score to the client. It is an instrument and it reads as a verdict.
- Never fix drift with more hours, more meetings, a longer report or a free extra. `ETHOS.md` principle 2.
- Never score from memory. Every signal names a file and a date, or it scores `UNKNOWN`.
- Never record `UNKNOWN` as zero. A signal you cannot see is not a signal that is fine.
- Never invent a participation figure when `clients/<id>/participation.md` does not exist. Count attendance from the session notes and say that is what you did.
- Never re-score signals 1 to 3 by hand when a participation reading exists. Invert it, and let the file with the stated counting window win.
- Never overwrite a `next_action` that `participation` set this month.
- Never skip a month because things feel fine. Fine is exactly what drift looks like from the inside.
- Never treat a new person as bad news by default, and never treat an unannounced one as neutral.
- Never let a green score excuse a missing re-cut. An account with no evidence is at risk in a way this scale does not measure.
- Never run this on a `prospect` or a `past` row.
- Never write the score, the band or any of the six signals into a document the client sees.

## Judgement the user has to make, not you

- Whether a moved meeting is drift or a genuinely brutal quarter. You were on the call. The file was not.
- Whether the new person is an expansion or a replacement. Same observation, opposite conclusions, and nothing on disk settles it.
- Whether to open a red conversation before or after the re-cut. Before is honest and early. After is stronger and later. There is a real cost either way and only you know which one this sponsor punishes.
- Whether an amber account is drifting or simply finishing. Some engagements should end on time, and near the end the signals of completion and the signals of drift look identical.
- Whether to act on something you can see clearly and cannot evidence at all. The score does not capture it. That does not make it wrong.
