---
name: participation
description: Score whether a client is actually showing up, on attendance, action completion, responsiveness and data provided, band the score and read the band - use monthly through delivery and before any renewal conversation.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# participation

A note on the name, because it is deliberate.

In this product **engagement** means the commercial contract. The thing with a start date, a fee and a scope boundary. It is used that way in `.state/engagements.md`, in `clients/README.md` and in every skill in the repo, and the word cannot also mean "how enthusiastic the client seems" without one of the two meanings quietly corrupting the other. So this metric is called participation. It measures whether the client is turning up to the work they are paying for.

It exists for a hard commercial reason. A client who is not participating produces a weak result, and a weak result produces no case note, and no case note means the rung does not move and the next three proposals are capped by evidence you failed to collect. The failure shows up two quarters later as a pricing problem and gets diagnosed as one. It was not. It was a client who stopped sending the numbers in month two and nobody wrote it down.

It also feeds `risk` at stage 08, which inverts the Attend, Actions and Response dimensions rather than counting its own. Where no reading exists, `risk` counts from the session notes and says that is what it did.

## Reads

`clients/<id>/sessions/*.md` for every session in the window: who was present, what was agreed, what each side owed and by when.

`clients/<id>/brief.md` for the expectations `expectations` wrote: `response_window_theirs`, and whatever the page says about access, decisions and homework. That page is the standard. Without it you are scoring against your own hopes.

`clients/<id>/ledger.md` for whether the measures are still producible.

From `.state/engagements.md`: `expectations`, `expectation_break`, `access_requested`, `kickoff`, `renewal_risk`, and any previous `participation` reading.

Nothing from `PRACTICE.md`. This is a reading about one client's behaviour and no section of the practice file informs it.

## Preconditions

1. At least two sessions have happened and at least 30 days have elapsed. A single session is not a pattern and scoring it produces noise you will then act on.
2. `expectations` has run, or you can state from the brief what the client agreed to. Scoring somebody against a standard they were never given is unfair and, more to the point, useless, because there is no conversation you can have about the result.

## The window

State it every time. Either the last 30 days, or the last four sessions, whichever is the shorter span. Write it at the top of the reading.

An unstated window is how a score becomes an impression. It also makes two readings incomparable, and the trend is the part that matters.

## The four dimensions

Four, scored 0 to 3, total out of 12. Score what happened, from the session notes and the brief, not from how the relationship feels. If you cannot point at the evidence for a score, the score is wrong.

### 1. Attendance

Did the sessions happen, with the people who were supposed to be there.

| Score | What it looks like |
| --- | --- |
| 3 | Every scheduled session held, every named attendee present, on time |
| 2 | Every session held, someone named was missing at least once |
| 1 | A session moved more than once, or the sponsor missed one |
| 0 | A session cancelled and not rebooked, or the sponsor has not attended in the window |

**Counting rule, written down so the next reading uses the same one.** A session moved at their request more than 48 hours out is a reschedule, not an absence. Moved inside 24 hours, or not attended, is an absence. Somebody joining for the last twenty minutes was not there.

Write the rule into the file. `baseline` makes the same point about escalation counts: the rule matters more than the count, because the rule is what makes the second count comparable.

### 2. Action completion

Items they owed, from the session notes, done by the date they agreed.

| Score | What it looks like |
| --- | --- |
| 3 | All of them, on or before the date |
| 2 | Most, some late, none forgotten |
| 1 | About half, or one item has rolled twice |
| 0 | The same item has rolled three times, or nobody is tracking |

**The rolling item is the signal, not the count.** Four items late once is a busy month. One item that has rolled three times is a decision nobody wants to make, or an owner who has not agreed to own it, and it will still be there at the end. Name it separately from the score.

Only count items they agreed to. An item you assigned in a note they did not read is your problem.

### 3. Responsiveness

Against `response_window_theirs` from the brief, on decisions asked for. Not on all messages.

| Score | What it looks like |
| --- | --- |
| 3 | Decisions answered inside the agreed window |
| 2 | Inside the window, but only after a chase |
| 1 | Routinely outside the window |
| 0 | Decisions asked for in this window that are still unanswered |

Measure decisions, not chat. A client who replies to everything within the hour and does not answer the one question that unblocks the work is not responsive, and a client who is quiet all week and answers the decision on Friday is. Scoring inbound message latency measures how anxious somebody is, not whether the work can proceed.

If a decision has been outstanding long enough to have delayed the work, that is also an `expectation_break` and it gets recorded as one.

### 4. Data provided

Access and numbers the engagement needs, including the ones the closing re-cut needs.

| Score | What it looks like |
| --- | --- |
| 3 | Provided on request, in a usable form |
| 2 | Provided after a chase |
| 1 | Partial, stale, or in a form that needs rebuilding every time |
| 0 | Requested and not provided, or the re-cut is blocked on it |

**This is the dimension that decides whether stage 07 can run at all,** and it is the one people score kindly because nobody has needed the data yet. A client sitting at 0 or 1 here for two consecutive readings is a client with no closing evidence, which means no signed number, no case note, and no movement on the rung. The cost of that is not on this engagement. It is on the next three proposals.

Score it early and treat a 1 as urgent, months before the re-cut, because that is the only point at which it is fixable.

## Bands and what each one means

| Total | Band | Reading |
| --- | --- | --- |
| 10 to 12 | **Full** | The work is being done and the evidence will exist. This is also the moment to ask for the referral, because `referral-ask` is answered best by somebody currently experiencing the value. Otherwise do nothing. Do not add anything. |
| 7 to 9 | **Adequate** | Normal. One dimension is dragging. Name that one thing in the next session as a request with a date and an owner, not as a complaint about commitment. Specific requests get met. General ones get agreed with and forgotten. |
| 4 to 6 | **Thin** | The engagement is being consumed passively. This is the band where results quietly underperform and both parties are surprised at the end, and it is the band that is easiest to miss because nothing has gone wrong. Raise it with the sponsor as a question about priority: has something changed on your side. Ask it as a real question, because usually something has. |
| 0 to 3 | **Absent** | The commercial contract is alive and the work is not. Two causes and they need opposite responses. |

**At Absent, work out which of the two it is before doing anything.**

The sponsor has lost the internal argument. Somebody senior stopped backing this and the sponsor has not said so. Your move is to help them win it, with evidence, or to stop. Not to work harder in their absence.

The sponsor has left, changed role, or been reorganised away. Your move is to find the new owner now, while the contract still has months on it, rather than discovering at renewal that nobody in the building owns the relationship. This is also the case `baseline` was designed for: a confirmed baseline and a signed re-cut survive a change of buyer, and an unconfirmed one does not.

**The bands are a working scale.** Replace them with your own after three engagements, when you can see where your own clients actually cluster and what score preceded your last bad ending. Any number in this file is a starting convention, not a finding.

## The trend beats the level

A 7 that was an 11 last month is more urgent than a steady 6.

A steady 6 is a client who buys this way. It is priced in, the result will be what it will be, and you knew. A fall of four points in a month is an event: somebody left, a budget moved, a competing project landed, or the sponsor has decided this is not working and has not told you. Something happened between the two readings and you can still find out what.

This is why every reading is kept rather than overwritten. One score is an opinion. Four scores in a row is a diagnosis.

## What you do with a falling score, and what you must not

The instinct when a client goes quiet is to give more. An extra call, a check-in document, a summary nobody asked for, more availability.

`ETHOS.md` principle 2 is unambiguous about this and it applies with full force here: every extra hour you hand over confirms that the hour is the unit, and volume buries the signal. A falling participation score answered with more delivery is over-delivery wearing a diagnostic hat, and it makes the next fee conversation worse while doing nothing about the cause.

Do this instead.

- **Ask for one thing, with a name and a date.** The single item that unblocks the most. Not a list.
- **Make the cost visible, once, without pressure.** "We agreed the closing measures would be signed by your finance function. Without the September numbers there is nothing to sign in January." A fact, delivered early, not a warning delivered late.
- **Take something away.** If a fortnightly call is being half-attended, propose replacing it with a monthly one and a one-page note. Reducing load is the correct response to a client who is not participating, and it is the opposite of what feels right. `ETHOS.md` principle 3.
- **Go up, not sideways.** If the sponsor is absent, the conversation is with whoever sponsored the sponsor, and it is a conversation about priority, not about attendance.

## Never show the client the score

The score is a diagnostic for you. It is not a report card and it is never shown, sent, mentioned or hinted at.

Handing a client a numbered assessment of their own behaviour ends the relationship, and it deserves to. What you show them is the one item you need, with a name and a date on it, which is the useful half anyway.

The score also never appears in a case note, an external document, a proposal or anything the client could ever see.

## What it does to attribution

Pass the reading to `attribute`. It is evidence for the "their execution" bucket and it works in both directions.

A client in the Full band did the doing, and `attribute` should say so by name, because a claim that credits their operations manager is a claim their operations manager repeats when you are not in the room.

A client in the Thin or Absent band who nonetheless shows a good result is a warning, not a triumph. If their team did not execute, then either the movement is not the engagement or it is smaller than it looks, and the confounders deserve harder sizing before you claim any of it.

## Write it down

`clients/<id>/participation.md`, a running table, one row per reading, appended and never rewritten.

```markdown
# Participation - <id> - <Organisation>

Counting rules: a session moved more than 48 hours out is a reschedule, not an absence.
Responsiveness is measured on decisions asked for, against response_window_theirs of <n> working days.

| Reading | Window | Attend | Actions | Response | Data | Total | Band | The one thing |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-10-06 | 4 sessions to 2026-10-03 | 3 | 2 | 3 | 1 | 9 | Adequate | September line data, Group Operations Manager, by 2026-10-17 |
| 2026-11-03 | 30 days to 2026-11-03 | 2 | 1 | 2 | 1 | 6 | Thin | Same. Rolled twice. |
```

`The one thing` is the single item you are asking for before the next reading, with an owner and a date. One item, never a list, and if it is the same item as last time say so, because a repeated ask is the finding.

Then in `.state/engagements.md`:

- `stage`: unchanged. This skill never moves a stage.
- `next_action`: unchanged unless the band is Thin or Absent, in which case it becomes the one thing, or `Raise participation with <name, title>` at Absent
- Notes: `participation: <n>/12 - <band> (<YYYY-MM-DD>) - <the one thing> - trend <up|flat|down <n>>`

## Output format

```
Participation: <id> - <organisation>   <YYYY-MM-DD>

Window: <last 30 days | last 4 sessions> to <YYYY-MM-DD>

Attendance          <n>/3  - <one line of evidence>
Action completion   <n>/3  - <one line of evidence>
Responsiveness      <n>/3  - <one line of evidence>
Data provided       <n>/3  - <one line of evidence>
                    ----
Total               <n>/12  <band>

Trend: <first reading | <n> last month, <up|flat|down> <n>>
Rolling item: <none | "<the item>", rolled <n> times, owner <title>>

Reading
  <two or three sentences. The band's reading, made specific to this client with the evidence above.>

Closing evidence at risk: <no | yes - <which measure, and what is missing>>

The one thing
  <the single item, the owner by title, the date>

File: clients/<id>/participation.md - row appended
Next: <what you do before the next reading>

Not shown to the client. Ever.
```

## Rules

- Never show the score to the client, or any part of it.
- Never score without stating the window.
- Never score against a standard the client was never given. Run `expectations` first.
- Never change a counting rule between readings without recording the change and the date. A rule that moves makes every earlier reading worthless.
- Never score from feel. Every score points at a session note, a date or a request.
- Never respond to a falling score by adding calls, documents or availability. `ETHOS.md` principle 2.
- Never rewrite or delete a previous reading. The trend is the product.
- Never let a 0 or 1 on data provided sit for two readings. That is the closing evidence dying quietly.
- Never treat a good result from an absent client as a good result. Send it to `attribute` with a flag on it.
- Never put the score in a case note, a proposal, or anything the client could ever see.
- Never use this as a file of grievances. Four numbers, one item, one reading. If it is longer than that it has become a complaint.

## Judgement the user has to make, not you

- Whether a low score is the client's behaviour or your delivery. A client who stopped turning up after session three may have decided the sessions are not worth turning up to. That is a finding about you, and this file cannot tell the difference.
- Whether a 6 is a problem or simply how this client buys. Some good clients participate thinly and get a real result anyway because their team is competent and does not need you in the room.
- Whether to raise it with the sponsor's superior. It is the right move at Absent and it is a move that cannot be taken back, so it is subject to `ETHOS.md` principle 5 like any other one-way door.
- What "the one thing" is this month. The scoring points at the weakest dimension. Only you know which single ask this particular client will actually meet, and an ask they will not meet is worse than no ask.
- Whether the relationship can hold the honest conversation at all. If it cannot, that is the finding, and it belongs in the renewal decision rather than in this table.
