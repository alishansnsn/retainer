---
name: between
description: Run the gap between client sessions on one conditional nudge and one unconditional month note and refuse everything else - use between sessions, when momentum is slipping, or when a client asks for a shared channel.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# between

The gap between sessions is where engagements quietly die, and every standard fix for it makes the problem worse.

Add a call and you have taught the client that the meeting is the product, which is `ETHOS.md` principle 2 arriving on a calendar invitation. Open a shared channel and you have converted an engagement priced on a result into an engagement priced on your availability. Send a weekly update and you have added a document to the inbox of somebody who already cannot read the ones they are paid to read. Send an article, and you have sent homework.

The diagnosis is in `ETHOS.md` principle 3 and it is not that the client has too little from you. **They have too much from everyone.** The three actions they owe you are competing with a board pack, a supplier problem and forty unread messages, and they are losing that competition on merit. Nothing you add to the pile helps. The only things that help are a message that removes work from their week and a message that puts a real consequence on a date.

## The position

Two artefacts exist in the between layer and there is no third.

1. **The nudge.** Conditional, at most one per gap, often none, six lines, and it ends by saying what you will do if they say nothing.
2. **The month note.** Unconditional, once a month, half a page, and there is no ask on it.

A hard ceiling sits over both: **two messages a month outside sessions, under three hundred words between them.** Above that you are producing a service the client did not buy and cannot evaluate, and the volume will be read as effort rather than as value. `playbooks/metered.md` is explicit that volume buries the signal.

## Reads

The client record only.

The newest file in `clients/<id>/sessions/` for the open actions, their owners and their dates.

```bash
ls clients/<id>/sessions/ | sort | tail -1
```

`clients/<id>/brief.md`: `comms_channel` and `sponsor` from `## Intake`, `quiet_clause` from `## Terms`, and `response_window_theirs`, `homework` and `access_due` from `## Expectations`.

The notes block in `.state/engagements.md`: `between`, `expectation_break`, `session`.

For a month note, every session note dated inside the month:

```bash
ls clients/<id>/sessions/2026-09-*.md
```

**No section of `PRACTICE.md`.** Same reason as `session-prep`: the delivery layer works from the client record, and a message to one client should not be shaped by anything about the practice.

## Preconditions

1. There is at least one session note. Before that, `welcome` owns the space and it has its own limit of three items in 72 hours.
2. `comms_channel` is filled. A message sent on a channel they do not read is not a light touch, it is an absence with your name on it.
3. Nothing sends itself. Drafts go to `drafts/<id>-<YYYY-MM-DD>.md` and wait for the user. `ETHOS.md` principle 5.

## 1. The nudge

### When

At the **two-thirds point of the gap**, and nowhere else.

| Cadence sold | Nudges per gap | Sent on |
| --- | --- | --- |
| Weekly | 0 | The session is close enough |
| Fortnightly | 0 or 1 | Day 10 |
| Monthly | 0 or 1 | Day 20 |
| Six weeks or longer | 1, occasionally 2 | Day 28, then day 35 |

Two-thirds is not arbitrary. A nudge on day three makes you a person who chases, and the client starts triaging you accordingly. A nudge on day twenty-nine is not a nudge, it is a complaint about something it is now too late to fix. Two-thirds is the last point at which the thing can still happen and the first point at which it is fair to ask.

### What it looks like

Six lines including the sign-off. The subject line is a statement, never a question, because a question in a subject line becomes a task.

> **Subject: Management accounts access, and the December re-cut**
>
> The finance access was due on the 12th and has not come through.
>
> Nothing needed from you if it is already queued with the service desk. I just do not know which it is.
>
> If it lands after 20 October the December comparison has two measures in it instead of three, and margin is the one the board asked about.
>
> I will assume it is queued and pick it up at the session on the 21st.

Four lines of content. Look at what the last one does.

**State your default so that silence is a valid answer.** That single line removes the message from their to-do list while leaving the deadline entirely real. It costs nothing and it is the difference between a message that lowers load and a message that adds a small obligation to a person who has run out of room for small obligations. It is the same mechanism the expectations page uses when it says what happens if nobody replies, applied one message at a time.

### What earns a message

**The master test: if it can wait until the session with no loss, it waits.**

| Earns a nudge | Does not |
| --- | --- |
| One of their actions is overdue and the next session depends on it | "Just checking in" |
| You did something that removes a step from their week | An article, a report, a framework, a link they did not ask for |
| A number moved and you can source it | A number might have moved |
| A decision you are waiting on now costs something different than it did | Restating a decision they already have |
| Something outside scope arrived and needs one paragraph and a price before you touch it | A thought you had |
| A date is moving, yours or theirs | Anything that would survive being said in three weeks |

The right-hand column is not a list of bad practice. Every item on it is something a conscientious practitioner sends believing it demonstrates engagement, and every one of them spends attention that has to come back out of the session you are being paid for.

**Never send a third nudge on the same item.** Two is the ceiling. A third is a chase, and a chase teaches the client that the deadline was decorative, which is precisely the lesson `expectations` warns about at the second rung.

## 2. The month note

Half a page, once a month, sent whether or not anything went well.

This is `playbooks/metered.md` under "Start here", turned into a habit with a date on it. Write what you did last month and what changed because of it, facts and dates and numbers where you have them, no offer, no ask, no invoice attached. Send it. Do it for two quarters and the renewal conversation changes without you ever having made the argument, because the buyer has six pieces of paper telling them what you are worth.

It costs about ten minutes, because it is assembled from session notes that already exist. It is the cheapest evidence-building act in this repo and the only unconditional one in stage 06.

### Shape

Five parts, in this order, and nothing else.

1. **One line: what changed.** If nothing changed, that is the line. "Nothing moved on the measures this month" is a more credible sentence than most of what a client receives, and they will notice that you wrote it.
2. **Two or three lines: what happened, with dates.** From the Decisions and Actions tables of the month's notes.
3. **One line per measure the month touched.** Sourced, per `session-note`. A measure that did not move gets a line saying so and why, not silence.
4. **One line: what is next, and when.**
5. **Nothing.** No ask, no question, no attachment.

The fifth part is the one that gets broken and it is the one doing the work. An ask converts the note from evidence into a request, and a request gets triaged. A document with nothing to answer gets read, because reading it is free and there is no cost waiting on the other side.

**Never send the month note in the same week as an invoice.** It turns a piece of evidence into a justification and it will be read as one, permanently.

### Where it goes

The body of an email, not an attachment. An attachment is a decision to open something. A body is four lines already on the screen of a person who has thirty seconds.

If the client's own culture is genuinely document-driven, and some are, `deliverable` renders it with `kind: Note` and that is the only reason to. A branded PDF of four lines is a costume.

### Where it is filed

`drafts/<id>-<YYYY-MM-DD>.md`, and no further. The month note is derived entirely from the session notes, so it is reproducible from the record and does not need to be stored twice. Second copies drift, and a drifted copy of what you told a client is worse than none.

## The shared channel question

A client will ask for a shared channel. The answer is no, and it is worth knowing why before the conversation rather than during it.

A shared channel is the most expensive thing you can give away, because the cost is invisible on the day. It prices you on responsiveness. Responsiveness is availability, availability is an hour by another name, and `playbooks/metered.md` describes exactly what happens next: an engagement sold at L3 or L4 gets read by the client as L0 inside about six weeks, because the thing they can see themselves consuming is your attention rather than your result.

It also destroys the record. A decision taken in a channel does not appear in a session note, so the open-action list stops being complete, `session-prep` breaks, and stage 07 finds nothing to build evidence from.

When they insist, and sometimes they will and the reason is legitimate, three conditions and they go in writing before the channel opens:

1. **A stated window**, matching `response_window_yours` from the brief. Two working days, same day on anything blocking their team. Not "when I see it".
2. **No decisions in the channel.** Anything decided there gets restated in the next session note or it did not happen. Say this once, plainly, and then apply it without apologising.
3. **Logistics and blockers only.** Substance goes to a session, because substance is what the fee is for.

A channel under those three conditions is survivable. Without them it is the fastest route in this entire system to becoming staff.

## When they go quiet

The rung sequence lives in `expectations` and is not repeated here. This is where the first two rungs actually happen.

| Rung | Where it fires | The between-layer version |
| --- | --- | --- |
| First | The next session note | One line restating it, no commentary, no chase |
| Second | A nudge | The consequence, with a date, and your stated default |
| Third | Not here | A written change to scope or dates, which is a conversation and not a message |

The floor is the `quiet_clause` in the `## Terms` block of the brief. A client past it is not a between-layer problem, it is a stage 08 question, and `between` stops sending rather than escalating on its own.

## The load arithmetic

Worth doing once, because the numbers are the argument.

A conscientious default looks like a weekly check-in, a live channel and a monthly report. Call it four emails, fifteen channel exchanges and an eight-page document. Roughly twenty touches and several thousand words a month, every one of which asks for a fragment of the buyer's attention.

This skill's ceiling is two messages, under three hundred words, one of which is evidence, and neither of which requires a reply.

Same engagement, same result, a fraction of the client's attention. The difference is not wasted. It goes into the session, and the session is what was actually sold.

## Update state

- Notes: `between: <nudge | month note> (<YYYY-MM-DD>) - <one line of what it said> - <reply needed | no reply needed>`
- `last_touch`: the date it actually went. **Never on a draft.** A draft is not contact and marking it as contact is how a client goes three weeks without hearing from you while the board says otherwise.
- `next_action` and `due`: unchanged by a month note. A nudge that names a consequence with a date sets `next_action` to `WAITING: <what> from <name, title>` and `due` to that date.
- Notes, when a rung fires: `expectation_break: <which one> - occurrence <n> (<YYYY-MM-DD>) - <what changed>`

`stage` does not move.

The `between:` key is in the documented keys table in `.state/engagements.md`. Keep the shape exactly as written there.

## Output format

```
Between: <id> - <organisation>

Type: <nudge | month note | nothing, and why>
Gap: session <n> was <YYYY-MM-DD>, session <n+1> is <YYYY-MM-DD>
Two-thirds point: <YYYY-MM-DD>   Today: <YYYY-MM-DD>   <on time | early | late>

Earns a message: <the row from the table that fired | none, and it waits>
Channel: <from comms_channel>
Words: <n>   Lines: <n>
Reply needed: <no, default stated: "<the line>" | yes, and why>

Month note this month: <sent <date> | due <date> | not applicable>
Messages this month: <n> of 2

Draft: drafts/<id>-<YYYY-MM-DD>.md
Next: read it, then send it yourself
```

## Rules

- Never propose a call, a channel or a longer document as the fix for a quiet client. `ETHOS.md` principle 2.
- Never exceed two messages a month outside sessions.
- Never send a nudge before the two-thirds point of the gap.
- Never send a third nudge on the same item. Escalate to a written change or let it go.
- Never send a nudge without stating what you will do if nobody replies.
- Never put an ask on the month note.
- Never send the month note in the same week as an invoice.
- Never send an article, a link, a framework or a report nobody asked for. It is a cost dressed as a gift.
- Never take a decision in a channel. If one happens there, it goes into the next session note or it did not happen.
- Never send anything from this skill. Drafts wait in `drafts/` for the user, every time. `ETHOS.md` principle 5.
- Never set `last_touch` on a draft.
- Never write a number into a message without a source and a date. `UNKNOWN` is a real answer.
- Never keep a second copy of the month note. It is reproducible from the session notes.

## Judgement the user has to make, not you

- Whether this gap earns a nudge at all. The table narrows it. Only they know whether this particular buyer reads a nudge as diligence or as pressure, and the same message lands differently across two clients in the same sector.
- Whether to hold the line on the shared channel. Refusing costs goodwill in month one and saves the pricing unit for the whole engagement. Some relationships genuinely cannot take the refusal, and then the three conditions are the fallback rather than the ideal.
- Whether a month with nothing to report gets the note anyway. It should. It is also the month it is hardest to send, and only they can decide whether this client reads honesty as confidence or as a problem.
- Whether an out-of-scope request in the gap gets the one-paragraph-and-a-price treatment now or waits for the session. Waiting is tidier and occasionally the work has already started by then.
- Whether silence means they are busy or the engagement is drifting. The rungs give you a sequence, not a diagnosis, and the difference is usually audible in the last session rather than visible in the record.
