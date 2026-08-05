---
name: session-prep
description: Build a one-page brief readable in three minutes before a client session, from the last session note, the open actions and the client's measures - use in the hour before any session with an existing client.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# session-prep

You walk into session four and spend the first eleven minutes reconstructing session three.

The reconstruction happens out loud, on the client's time, in front of the people who owe you homework, and it communicates one thing clearly: this engagement is not on your mind between sessions. Nothing else you do in the ninety minutes undoes that impression, because they formed it before you got to the agenda.

Fifteen minutes removes it entirely.

The second failure is more expensive and it looks like diligence. It is preparing *content*: re-reading the proposal, re-reading the discovery brief, building something to show. **Prep is not rehearsal.** If you are preparing what you will say, you are building a presentation, and `kickoff` already explains why there are no decks in this system. Prep is recall of state. What changed, who is late, what will be measured, and the one thing this session has to produce.

## Reads

All of it is the client record. Four files and one table.

The newest file in `clients/<id>/sessions/`, in full. By construction it carries every open action in the engagement, so one file is the whole open list.

```bash
ls clients/<id>/sessions/ | sort | tail -1
```

Every decision ever made, across every note. Cheap, and it is what stops a session re-deciding something settled in month two.

```bash
awk '/^## Decisions/{f=1;next} /^## /{f=0} f && /^\| [0-9]/ {print FILENAME": "$0}' \
  clients/<id>/sessions/*.md
```

When each measure was last touched.

```bash
awk '/^## Measures touched/{f=1;next} /^## /{f=0} f && /^- M/ {print FILENAME": "$0}' \
  clients/<id>/sessions/*.md
```

`clients/<id>/ledger.md`, the `## M<n>` headings, their `value` lines and the `## Re-cuts` table. Read only. Nothing in stage 06 writes to that file.

`clients/<id>/brief.md`: the header `starts:` and `ends:` lines, and the whole `## Expectations` block.

The client's row and notes block in `.state/engagements.md`, four keys: `renewal_risk`, `expectation_break`, `session`, `between`.

**No section of `PRACTICE.md`.** The delivery layer works from the client record. A question that needs the practice's cadence or capacity rather than this client's dates is a question for the Managing Partner, and it is not a question a session brief should be answering fifteen minutes before a call.

## Preconditions

1. There is at least one prior session note. If there is not, this is session one and the skill is `kickoff`.
2. The session has a date and a length.
3. You are running this inside twenty-four hours of the session. Prep done a week early is prep about a different week, and the open-action list will have moved.

## The fifteen minutes

Hold to it. Prep that takes an hour is the thing it was supposed to replace.

| Minutes | What happens |
| --- | --- |
| 0 to 4 | Read the newest session note end to end |
| 4 to 7 | Scan every decision ever made, and stop at the two that are still live |
| 7 to 10 | The measure check |
| 10 to 13 | Write the page |
| 13 to 15 | Decide the one thing and the one question |

## Step 1 - what changed since last time

Three sources, in this order, and stop at five lines.

1. Actions marked `done` in the newest note, and anything that closed since.
2. Anything sent or received under `between` since the last session.
3. Anything that arrived from the client without being asked for. Data, access, a forwarded email, a new name in the thread. This is the source people skip and it is where the useful signal is.

**Changed means an event with a date.** "Progress on the yield work" is not a change. "The yield report moved to Monday on 18 September" is. If a line has no date in it, it is either not a change or you do not actually know that it happened.

Five lines is the cap. If more than five things changed since the last session, the cadence is wrong and that belongs in a different conversation.

## Step 2 - open actions, and yours go first

Split the open list by owner and put **yours first, always.**

Not out of politeness. If their item is overdue and yours is too, and you open on theirs, you have lost the room and the remaining eighty minutes are defensive. Naming your own late item first costs nothing and buys the right to name theirs.

Three groups, in this order:

1. **Mine, overdue.** Each one with what you are doing about it today.
2. **Theirs, overdue.** With the consequence attached, not the chase. `expectations` has the rung sequence and the second rung is where the consequence gets named.
3. **Theirs, due before the next session.** One line, mentioned once.

Then count appearances. An action that has now appeared in three notes is flagged for dropping, per the rule in `session-note`. Carry the flag onto the page so the decision happens in the session rather than in a fourth note.

## Step 3 - the measure check

This is the block that makes the skill worth running, and it is the one a practitioner would never build for themselves, because everything feels productive right up until the end.

For each of the three measures in `clients/<id>/ledger.md`, answer one question: **when did a session last touch it?**

| Last touched | What it means | What to do |
| --- | --- | --- |
| This session or last | Fine | Nothing |
| Two to five weeks ago | Normal for a slow measure | Note it and move on |
| Six weeks or more | The work has drifted from what will be measured | Put it on the page as the second item |
| Never | The engagement has been running on activity since day one | Put it on the page as the first item, above everything |

A measure with nothing against it for six weeks is not a note-taking failure. It is the engagement quietly becoming unprovable while the client is happy and the work is going well, which is exactly the state `playbooks/metered.md` says caps the fee on the next engagement. Nothing else in the delivery layer catches it.

Then one date. Weeks from today to `ends:` in the brief. If a measure's `period` in the ledger is a trailing twelve months, movement inside the last eight weeks of an engagement is arithmetically impossible, and the honest version of that sentence belongs in this session rather than in the closing pack.

## Step 4 - the one thing this session has to produce

One sentence, written before you walk in. It has to be a **decision, a number, or an agreement.**

Not "an update". Not "alignment". Not "a discussion about the roadmap". Those are session descriptions rather than session outputs, and a session with no output is the thing that makes a client wonder what the fee is for.

**If you cannot name it, the session should be a message.** `between` is the skill for that, and cancelling a session you cannot justify is worth more than running one you cannot. That is `ETHOS.md` principle 2 in its least comfortable form: the instinct when value feels unproven is to hold the meeting anyway, and holding it is what teaches the client that the meeting is the product.

## Step 5 - the one question, and their words from week one

Two lines, and neither takes any preparation.

**One open question you do not know the answer to.** Not a check-in question. Something whose answer would change what you do next. Write it down, because in the room you will fill the gap with an update instead.

**Re-read `renewal_risk`.** `kickoff` recorded the buyer's own answer to what would make them say this was not worth it, verbatim, in week one, before anything went wrong. It takes four seconds to read and it is the most useful line in the notes block.

Then one check: does the thing this session produces touch that sentence? If it does not, you are about to spend ninety minutes on work the buyer will not credit you for. That may still be the right call. It should be a decision rather than an accident.

## The page

Six blocks. Read it aloud against a timer before the first few sessions, because three minutes is a real constraint and the page will fail it on the first attempt.

```markdown
Prep - <Organisation> - session <n> - <YYYY-MM-DD>, <n> min, <where>

## Since <date of last session>

- <event, with a date>
- <event, with a date>

## Open - mine

| Action | Due | Opened | Doing today |
| --- | --- | --- | --- |

## Open - theirs

| Action | Owner | Due | Opened | Consequence if it stays open |
| --- | --- | --- | --- | --- |

Flagged for dropping: <action> - in <n> notes now

## Measures

- M1 <name>: last touched <YYYY-MM-DD>, <n> weeks ago
- M2 <name>: last touched <YYYY-MM-DD>, <n> weeks ago
- M3 <name>: <n> weeks ago, or never
Weeks to <ends>: <n>

## This session has to produce

<one sentence: a decision, a number, or an agreement>

## The one question

<one line>

## Their words, week one

> "<renewal_risk, verbatim>"
```

Caps, and they are limits rather than targets: five lines of change, six open actions, three measure lines, one output, one question, one quote. `ETHOS.md` principle 3 applies to what you read as much as to what the client reads.

## It writes no file

This is the only skill in stage 06 that leaves nothing behind, and that is the design rather than an omission.

Everything on the page already exists in the session notes and the ledger. A prep file is a second copy of a record. Second copies drift, and a drifted copy of the open-action list is worse than none, because somebody will trust it in month five. So the page is produced, read, and thrown away, and the next prep is rebuilt from the record in fifteen minutes.

If the page ends up containing something that is not in the record, that is a finding about the record. It goes into the next session note, not into a file of its own.

## Update state

Nothing.

Prep does not change the state of an engagement. A skill that writes state it did not earn makes `next` wrong, and `next` being wrong is more expensive than any prep note is useful.

The one exception is a correction: if prep finds that `next_action` or `due` on the row disagrees with the newest session note, the note is right and the row is stale. Report it. The Managing Partner writes to `.state/`.

## Output format

```
Prep: <id> - <organisation> - session <n> on <YYYY-MM-DD>

Since <last session date>: <n> changes
  <one line each, dated>

Open - mine: <n>, <n> overdue
Open - theirs: <n>, <n> overdue
Flagged for dropping: <none | action, in n notes>

Measures
  M1 <name>  last touched <YYYY-MM-DD>  <n> weeks
  M2 <name>  last touched <YYYY-MM-DD>  <n> weeks
  M3 <name>  <n> weeks | never
  Drift: <none | M<n> untouched for <n> weeks>
  Weeks to end: <n>

This session produces: <one sentence>
The one question: <one line>
Renewal risk, week one: "<verbatim>"

Read time: <n> seconds at 200 words a minute
Row is stale: <no | next_action or due disagrees with the newest note>
Next: run the session, then session-note within one working day
```

## Rules

- Never let prep run past fifteen minutes or the page past three minutes of reading.
- Never prepare content. No slides, no pack, no re-reading of the proposal.
- Never open on the client's overdue item when one of yours is also overdue.
- Never write a change without a date on it.
- Never skip the measure check because the work is going well. That is the exact condition it exists to catch.
- Never write a prep file to disk. The record is the session notes.
- Never update `.state/engagements.md` from this skill. Report a stale row instead.
- Never run a session you cannot name an output for. Send a message instead and say why.
- Never read a section of `PRACTICE.md` here. If the answer is not in the client record, it is not a prep question.
- Never let the page carry more than one quote. It is there to be re-read, not to be studied.

## Judgement the user has to make, not you

- Whether the one thing this session produces is achievable in the room, or whether it needs a decision from someone who will not be there. That is a scheduling call and getting it wrong costs a whole session.
- Whether a measure untouched for six weeks means the work drifted or the measure was always going to be slow. The ledger's `period` field tells you which is plausible. Only they know which is true.
- Whether to raise an overdue item of theirs at all this session. `expectations` gives the rung. The relationship decides whether this is the week.
- Which open question to bring. An agent can list the unknowns. Only they know which answer would actually change next month's work.
- Whether to cancel. Cancelling a session because it has no output is the correct move and it is the hardest one in this file, because it looks like doing less for the same fee. It is doing less of what was never the product.
