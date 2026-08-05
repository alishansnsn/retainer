---
name: session-note
description: Turn a session into a one-page note that separates what was decided from what was discussed and puts a named owner and a date on every action - use after any client session, working from a transcript, your own notes, or just talking it through.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# session-note

The note is not a record of the meeting. Nobody wants a record of the meeting.

It is three objects at once. It is the thing that stops the next session re-deciding what this one decided. It is the open-action list, and it is the only one, so it has to be complete. And it is the raw material stage 07 turns into evidence, which means a sentence written carelessly here becomes a sentence in a client-facing document five months from now.

The failure it prevents is specific and it happens in week seven. Somebody says "I thought we agreed to leave line 1 out", somebody else says "we discussed it", and both of them are right, because what happened in the room was a conversation and nobody wrote down which of those it was. That conversation costs twenty minutes of a session you are being paid for, and it repeats.

**A session that produced a decision nobody wrote down produced nothing.**

## Reads

The newest file in `clients/<id>/sessions/`. One file, not all of them, and the reason is under Actions below.

```bash
ls clients/<id>/sessions/ | sort | tail -1
```

`clients/<id>/ledger.md`, the `## M<n>` headings and their `value` lines, so a measure gets named the way the ledger names it rather than the way it was said in the room.

`clients/<id>/brief.md`, the `## Expectations` block: `response_window_theirs`, `homework`, `access_due`. Read only to check whether an expectation broke, never to write into the note.

Then the raw material for this session, which is one of three things and is covered below.

**No section of `PRACTICE.md`.** This is the only skill in the repo that reads none of it, and that is correct rather than an oversight. A session note is about one client. Nothing about the practice belongs in it.

## Preconditions

1. The session happened. A note written from an agenda is a plan with the wrong heading on it.
2. `clients/<id>/sessions/` exists. `kickoff` created it and wrote the first file into it.
3. You are writing it within one working day. That is what the expectations page promised the client and this is the promise they will notice you keeping.

If it is already later than one working day, write it anyway and stop making the one-day promise on the next engagement. A commitment you break twice is worse than one you never made.

## Three ways in, and no tool is assumed

The note has to be producible whatever happened in the room. Assume a recording and the sessions without one produce no note, and those are usually the sensitive sessions where the record matters most.

| Route | What you have | Good at | Where it goes wrong |
| --- | --- | --- | --- |
| A. Transcript | The text of what was said, pasted in | Exact quotes, nothing missed | Length, and quoting half a sentence out of its context |
| B. Notes | What you wrote during the session | Already filtered by a person who was there | Whatever you did not write down is gone |
| C. Recalled | You, talking it through afterwards | Decisions come out cleanest, because you are already summarising | You do not have quotes and you must not invent any |

Route C is the default assumption, not the fallback. Most sessions in a solo practice are two people in a room and nobody is recording.

### Route A - a transcript

Three rules, and the third is the one that causes real damage.

- **Twenty-five words is the limit on a quote.** Longer than that is a paragraph, and a paragraph is discussion, not evidence.
- **Strip filler, never substance.** Removing "um" and a false start is fine. Removing a qualifier is not: "that has definitely fixed it" and "that has probably fixed it" are different claims and only one of them survives a finance director.
- **Never join two sentences said at different points into one quote.** It reads better and it is a fabrication. If the two halves belong together, write your own sentence in Discussion and attribute nothing.

### Route B - your own notes

Only mark something verbatim if you wrote it inside quotation marks at the time. If you wrote it down as a summary, it is a summary, and it goes in Discussion in your own words.

### Route C - talking it through

Seven questions, in this order. Ask all seven and do not add to them, because the eighth question is always the one that turns a ten-minute write-up into an hour.

1. Who was in the room, with titles.
2. What got decided. Decided, not discussed.
3. Who owes what, by when.
4. Anything they said that you want kept in their words. If you cannot recall it word for word, say so and it does not go in.
5. Anything that touched one of the three measures.
6. What was supposed to have happened since last time and did not.
7. The next date.

If the answer to question 2 is nothing, write `No decisions` and move on. It is a true fact about the session and it is the most useful line in the note. Two of those in a row is not a note-taking problem, it is a finding, and `between` is where it gets raised.

## The line between a decision and discussion

Three parts, all three required. A decision is something that **is now true**, that **somebody could act on differently tomorrow**, and that **would be a change if it were reversed**.

| Said in the room | Which | Why |
| --- | --- | --- |
| "We should probably move the review to the Leeds site" | Discussion | Nobody owns it and nothing is different tomorrow |
| "We'll move the review to Leeds. I'll tell facilities on Monday." | Decision | True now, owned, and reversing it would be a change |
| "Line 1 might come back into scope" | Discussion | A possibility is not a decision |
| "Line 1 stays out of scope until the decommissioning call in November" | Decision | Somebody will plan against it this week |
| "Finance are being difficult about the access" | Discussion, plus a break | Goes in Discussion, and fires the first rung in `expectations` |
| "Let's park the pricing question" | Decision | Parking something is a decision and it needs a date to unpark it |

The last row is the one people miss. A deliberate parking is a decision, and a park with no date is how a scope question comes back in month four as a surprise.

`Decided by` is a named person, never a room. A decision decided by "the group" is a decision nobody will defend in six weeks, and the point of writing the name down is that somebody has to be findable when it is questioned.

## Actions, and the rolling open list

Two hard requirements on every row.

- **A named person owns it.** Not a department, not "we", not "the team". `expectations` already established that a department cannot owe you anything, and the same arithmetic applies to a single action.
- **A date, written as a date.** Never "next week", never "ASAP", never "before the next session". A date is checkable and the other three are not.

Then the structural decision that makes `session-prep` cheap:

**Every note carries every open action, including ones opened three sessions ago, with the date each was opened.** An action that closed appears once, in the note where it closed, marked `done`, and then drops out of every later note.

The consequence is that **the newest session note is the complete open-action list**, and nothing else has to be read to get it. `session-prep` depends on this and it is why that skill reads one file rather than eight.

The `Opened` column is the drift detector and it is doing more work than it looks. An action carried into a third note is not late. It is unwanted, or it belongs to somebody who cannot do it, and the honest move is to drop it in writing with a reason rather than roll it forward a fourth time. Rolling it forward again teaches the client that your dates are decorative, which is the same lesson a friendly chase teaches in `expectations`.

State names, three of them, and no others: `open`, `done`, `dropped`. A dropped action carries the reason in the same cell.

## Their words, and why they are marked

Client verbatim goes in exactly one place, `## In their words`, in exactly this shape:

```markdown
> "The bit that changed is that we find out on Monday instead of Friday."
> - Operations Director
```

Two lines. The quote, then a hyphen, then a name and a title or a title alone. That shape is the contract with stage 07 and it is what makes a quote liftable five months later.

```bash
# every client sentence in an engagement, with its attribution
grep -A1 '^> "' clients/<id>/sessions/*.md
```

**Never mark a paraphrase as verbatim.** This is the strongest rule in this file and it is not a style preference. Stage 07 lifts these sentences into a document that goes to the client's own finance or operations function with their name against them. A sentence they did not say, attributed to them, in a document you sent to their organisation, is not an embarrassment. It is the end of the only asset this system builds, and `ETHOS.md` principle 1 is explicit that an invented line destroys it.

If you are not certain it is word for word, write it in Discussion in your own words. Nothing is lost. The note is still a note.

**Zero to three quotes and zero is normal.** Which sentences earn a place:

- The one that names the problem in their language rather than yours.
- The one that says what is different now.
- The one that says what is still wrong.

A sentence saying the work is going well is worth nothing at stage 07. A sentence saying what changed is worth a great deal, and so is one saying what has not.

## Measures touched

One line per measure the session actually touched, named the way `clients/<id>/ledger.md` names it. Most sessions touch none and write `none this session`, which is honest and occasionally alarming, which is the point.

**Never write a number here without a source and a date.** A figure said out loud in a room and not sourced gets written as what was said, marked `unsourced`, and it never travels further than this note. `ETHOS.md` principle 1: write `UNKNOWN` rather than assert something you cannot date and source.

**This section never edits the ledger.** Re-cutting a measure is stage 07's work, and `baseline` forbids editing a confirmed `## M<n>` block by anyone, at any point, for any reason.

## The file

`clients/<id>/sessions/<YYYY-MM-DD>-<slug>.md`. The date is the date the session happened, never the date it was written up, because the filename is what puts the sessions in order.

The slug names the session, not what happened in it: `session-02`, `mid-point`, `site-visit`, `review`. A slug describing content ages badly and collides the second time the same subject comes up.

```markdown
# <Session name> - <Organisation> - <YYYY-MM-DD>

- session: <n>
- present: <name, title>; <name, title>
- source: <transcript | notes | recalled> (<written YYYY-MM-DD>)
- duration: <n> minutes

## Decisions

| # | Decision | Decided by | Date |
| --- | --- | --- | --- |
| 1 | <what is now true> | <name, title> | <YYYY-MM-DD> |

## Actions

| # | Action | Owner | By | Opened | State |
| --- | --- | --- | --- | --- | --- |
| 1 | <one imperative sentence> | <name, title> | <YYYY-MM-DD> | <YYYY-MM-DD> | open |
| 2 | <one imperative sentence> | <name, title> | <YYYY-MM-DD> | <YYYY-MM-DD> | done |
| 3 | <one imperative sentence> | <name, title> | <YYYY-MM-DD> | <YYYY-MM-DD> | dropped - <reason> |

## In their words

> "<exactly what they said>"
> - <name, title>

## Discussion

<Three to six lines. What was talked about and not settled. No decisions in
here, and nothing that has an owner.>

## Measures touched

- M<n> <name>: <what moved or what was learned> - <source and date, or unsourced>

## Next session

<YYYY-MM-DD>, <n> minutes, <where>. The one thing to settle in it: <one line>.
```

One page. `ETHOS.md` principle 3: one page is a limit, not a target, and a note that reaches two pages has usually put discussion where decisions should be.

## Render it, sometimes

The default stays what it is: this note goes in the body of an email, because a one page note in a body gets read far more often than an attachment gets opened. `deliverable` says the same thing and means it.

Render it when the client files things rather than reading them, when it is going to somebody who was not in the room, or when the practitioner wants to look at it as a document before sending. `brand/page.md` is the contract: copy `brand/page.html`, fill the slots from `brand/kit.json`, `kind` is `Note`. The markdown stays the record either way.

The note is client-facing as written, so `brand/language.md` applies to all of it, rendered or not. Its two greps run before the note is sent. The one exception is the `## In their words` block, which is evidence and is never tidied.

## Send it

There is no private version of this file.

The expectations page promised a one-page note after every session within one working day with decisions and owners on it. That makes this document client-facing, and it means everything written in it has to be sendable as written. Anything you would not send goes in the notes block of `.state/engagements.md` under this client's `###` heading, not here.

Sending the quotes back is not a courtesy, it is the mechanism. The client reads their own sentence, does not correct it, and that sentence is now confirmed at a cost of nothing. It is the same move `baseline` makes when it asks what has been cut wrongly rather than asking for approval, and it is why stage 07 can use these lines without a second conversation.

## Update state

- `next_action`: the first action in the table that is yours, or `WAITING: <action> from <name, title>` when the next move is theirs
- `due`: the earliest date in the actions table
- `last_touch`: the session date
- Notes: `session: clients/<id>/sessions/<file> (<YYYY-MM-DD>) - <n> decisions, <n> open, <n> quotes`
- Notes, when a rung fires: `expectation_break: <which one> - occurrence <n> (<YYYY-MM-DD>) - <what changed>`

`stage` does not move. Stage 06 is where an engagement lives until stage 07 starts, and a session is not a stage change.

The `session:` key is in the documented keys table in `.state/engagements.md`. Keep the shape exactly as written there.

## Output format

```
Session note: <id> - <organisation> - <YYYY-MM-DD>

Source: <transcript | notes | recalled>
Present: <n> - sponsor <yes|no>

Decisions: <n>
  <one line each, with who decided>
Actions: <n> open, <n> closed this session, <n> dropped
  Oldest still open: <action> - <owner> - opened <YYYY-MM-DD>, <n> sessions ago
Quotes: <n> marked verbatim
Measures touched: <n> of 3
Expectation break: <none | which one, occurrence n>

Length: <n> lines
File: clients/<id>/sessions/<YYYY-MM-DD>-<slug>.md
Rendered: <no - email body | clients/<id>/sessions/<YYYY-MM-DD>-<slug>.html>
Next: send it to everyone who was in the room, then <first action that is yours>
```

## Rules

- Never mark a sentence verbatim unless it is word for word. Everything else in this file is a preference and this one is not.
- Never assume a recording tool exists. Route C has to work with nothing but the practitioner.
- Never put a decision in Discussion or a discussion in Decisions. If it fails any part of the three-part test, it is discussion.
- Never write an action without a named person and a real date.
- Never let an action roll into a fourth note. Drop it with a reason, in writing.
- Never write a number into Measures touched without a source and a date. Write `unsourced` instead.
- Never edit `clients/<id>/ledger.md` from this skill. Not a value, not a definition, not a re-cut row.
- Never write anything in this file you would not send. There is no internal version.
- Never quote more than twenty-five words, and never stitch two moments into one quote.
- Never let the note run past one page. Cut Discussion first, then quotes, never Actions.
- Never rename or overwrite an existing session file. A correction is a new line in the next note, and the wrong record and its correction are both part of the history.
- Never write the note later than one working day and then keep promising one day.

## Judgement the user has to make, not you

- Whether a thing said in the room was a decision or a strong opinion. You were there and heard the tone. An agent working from a transcript will read a firm sentence as a decision and it often is not.
- Which two or three sentences are worth keeping verbatim. The test is what a sceptical finance director would find persuasive in five months, and only they know which of the room's sentences was the true one.
- Whether an action that has rolled forward twice is genuinely still wanted. Dropping a client's own action is a small confrontation and it is cheaper now than at renewal.
- Whether an expectation break has actually occurred or the client had a bad fortnight. The rungs in `expectations` are unforgiving on purpose and the first one is deliberately cheap to fire.
- Whether a sensitive exchange belongs in the note at all. Everything here is sendable, so the real question is whether it is sayable, and the answer is sometimes no.
