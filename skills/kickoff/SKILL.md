---
name: kickoff
description: Run session one to a fixed agenda that agrees the expectations out loud and captures the baseline in the room rather than chasing it afterwards - use for the first session of a new engagement.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# kickoff

Session one has exactly one job that cannot be done later, and it is not rapport.

It is the baseline. Everything else on the agenda can slip a week without cost. The baseline cannot, because the moment you start working the before state is contaminated, and every week you wait the client's memory of where they started gets closer to where they are now. `ETHOS.md` principle 1 and `playbooks/metered.md` both come down to this ninety minutes.

So the agenda is built around it. Forty of the ninety minutes are the baseline, and the other fifty exist mostly to make those forty possible.

The second job is smaller and still worth the room: the expectations page gets agreed out loud, in front of the people who owe you the homework. A page that was emailed is a page. A page the sponsor said yes to while their operations director watched is an agreement.

## Reads

`clients/<id>/brief.md` in full. This is the one skill that reads the whole brief, because session one touches every part of it.

The proposal's `Result` line and the three baseline measures with their definitions, from the debrief's output 6.

The expectations page from `expectations`.

Section 6 of `PRACTICE.md` for the cadence, so the next date is booked on the rhythm that was sold.

```bash
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
```

## Preconditions

Stop at the first failure and say which. Three of these are hard.

1. The contract is countersigned.
2. The expectations page has been sent.
3. **`data_owner` in the brief is not `UNKNOWN`, and that person is in the room.** If they are not, move the session. A kickoff without the person who can pull the numbers is a meeting, and a meeting is not what was sold.
4. `systems_access` has either been granted or has a granted-by date before the session. If access is still queued, either the data owner can read the numbers off their own screen in the room, or the session moves.
5. The three measures from the proposal exist and have a named source from `measure_source`.

Preconditions 3 and 4 are the ones that get overridden by optimism. The override is always the same: run the session anyway, agree to receive the numbers afterwards, and then spend five weeks not receiving them. **A number promised in session one arrives in week five in a different cut.** That is not cynicism, it is what happens when a busy person runs a report from memory of a conversation.

## Who is in the room

- The **sponsor**. Non-negotiable. Their presence is what makes the expectations agreement mean anything.
- The **data owner**. Non-negotiable, per precondition 3.
- **At most two** of the working team, and only the ones who owe homework.

That is five people at the outside. A kickoff with nine people in it is a launch event, and launch events produce a warm feeling and no baseline.

**The `internal_sceptic` is not invited.** See them separately, in week two, alone, for thirty minutes. They will not say the true thing in front of the sponsor, and the true thing is what you need. Going to them directly, early, and asking what they think is wrong with this is also the single cheapest way to convert them, because almost nobody ever does.

## The agenda

Ninety minutes, six blocks. Print the minutes on the agenda and hold to them.

| Minutes | Block | What actually happens |
| --- | --- | --- |
| 0 to 10 | What we agreed | Read the `Result` line out loud, verbatim from the proposal |
| 10 to 20 | How we will work | The expectations page, both directions, verbal yes from the sponsor |
| 20 to 60 | **The baseline** | Run the `baseline` method live, with the data owner |
| 60 to 75 | The first thirty days | Three things, each with an owner and a date |
| 75 to 85 | The one question | Ask it, write the answer verbatim |
| 85 to 90 | The next date | Booked in the room, not by email afterwards |

### 0 to 10 - What we agreed

Read the result line, in the words from the proposal. Not the scope, not the method, the result.

It takes twenty seconds and it does two things. Everyone in the room who was not in the sales conversation now knows what this is for, in the buyer's own language. And the buyer hears their own sentence read back as a commitment, which is a different experience from reading it in a document.

Then the out-of-scope list, briefly and without apology. Four lines. This is the last easy moment to say it, and saying it in front of the working team is what stops the scope creep arriving as a series of small friendly requests.

### 10 to 20 - How we will work

The expectations page, out loud, both halves. Yours first.

You are looking for one thing: the sponsor saying yes, in words, with the working team present. Then it is written into the brief as `agreed:` with the date.

If somebody pushes back on the homework figure, that is a good outcome and it is happening at exactly the right time. Fix it now. A homework number nobody agreed to is a number that does not happen.

### 20 to 60 - The baseline

Forty minutes, and it is the reason the session exists.

Run the method in the `baseline` skill live, in the room, with the data owner and their screen. Definitions first, numbers second, in that order and for the reason that skill gives.

Do not accept "we will send it over". Say the sentence plainly and warmly:

> "This is the bit I'd rather do while we're all here. In four months we need to cut exactly the same numbers exactly the same way, and if we write the definitions down now it takes twenty minutes. If we do it later it takes a week and we get a slightly different number."

Almost nobody argues with that, because it is obviously true and it is obviously in their interest.

If a measure cannot be produced in the room, record what is missing, who will produce it, and by when, and put the date inside seven days. Not "next month". A baseline gap with a date inside a week usually closes. One without a date does not close at all.

### 60 to 75 - The first thirty days

Three things. Each with one owner and one date. Not a plan, not a workstream diagram, not a phased approach.

The reason it is three is that the client will remember three, and what they remember is what happens. It goes in the session note and nowhere else.

### 75 to 85 - The one question

Ask it exactly like this, and then be quiet:

> "What would make you say, in four months, that this was not worth it?"

Write the answer down verbatim, in their words, as a quote.

That answer is the renewal objection, delivered eleven weeks early, for free, by the person who will raise it. It is also the most reliable early warning you will get about a mismatch between what you sold and what they think they bought. Practitioners skip this because it invites negativity into a positive room. It invites the negativity you were going to get anyway, at the only point in the engagement where it is cheap.

It goes into the session note as a quote and it gets read again before the mid-point review and before any renewal conversation.

### 85 to 90 - The next date

Booked in the room. On the cadence from section 6, not on whatever feels natural.

A next date agreed by email after a kickoff takes an average of four messages and lands two weeks later than intended. Five minutes in the room removes that entirely.

## What does not happen in session one

- **No methodology presentation.** They bought a result. How you get there is your problem and explaining it transfers work to them.
- **No "tell me about your business".** That was discovery, and asking again says the discovery call did not land.
- **No deck.** If you have built slides for session one, `ETHOS.md` principle 3 is the file to read next.
- **No tool or portal demo.**
- **No introductions round** beyond names and what each person owes. Five people, two minutes.
- **No first deliverable.** Producing something on day one to prove the fee is `ETHOS.md` principle 2 arriving early. The baseline is the deliverable and it is worth more than anything you could have prepared.

## Write it up

`clients/<id>/sessions/<YYYY-MM-DD>-kickoff.md`, within one working day, because that is what the expectations page promised.

```markdown
# Kickoff - <Organisation> - <YYYY-MM-DD>

Present: <name, title>, <name, title>, <name, title>

## The result, as agreed

<the Result line, verbatim from the proposal>

## Expectations

Agreed by <name, title>. Changes from the page as sent: <none, or what changed>

## Baseline

<n> of 3 measures captured in the room.
Outstanding: <measure> - <owner> - by <YYYY-MM-DD>
Full record: clients/<id>/ledger.md

## First thirty days

| # | What | Owner | By |
| --- | --- | --- | --- |
| 1 | <thing> | <name> | <YYYY-MM-DD> |
| 2 | <thing> | <name> | <YYYY-MM-DD> |
| 3 | <thing> | <name> | <YYYY-MM-DD> |

## "What would make you say this was not worth it?"

> "<their answer, verbatim>"
> - <name, title>

## Next session

<YYYY-MM-DD>, <duration>, <where>
```

Send the note to everyone who was in the room. That is the first delivery of the promise on the expectations page and the first time they see what a one-page note from you looks like.

## Update state

- `stage`: stays `05` until the baseline is complete and confirmed. `baseline` moves it to `06`.
- `next_action`: `Run baseline on <id>` if measures are outstanding, otherwise the first thirty-day item that is yours
- `due`: the earlier of the outstanding baseline date and the first thirty-day date
- `last_touch`: the session date
- Notes: `kickoff: clients/<id>/sessions/<YYYY-MM-DD>-kickoff.md (<YYYY-MM-DD>) - <n> of 3 measures captured`
- Notes: `renewal_risk: "<their verbatim answer to the one question>" (<YYYY-MM-DD>)`

`renewal_risk` is written here and read at stage 08. It is the single most useful line in the notes block a year later, because it is the objection in their own words from before anything went wrong.

Also append to `clients/<id>/brief.md`, in the `## Expectations` block: `agreed: <YYYY-MM-DD> with <name, title>`.

## Output format

```
Kickoff: <id> - <organisation> - <YYYY-MM-DD>

Present: <n> people - sponsor <yes|no>, data owner <yes|no>
Ran to time: <yes | which block overran>

Result line read out: <yes|no>
Expectations agreed by: <name, title>  Changes: <none | what>
Baseline: <n> of 3 in the room
  Outstanding: <measure> - <owner> - by <YYYY-MM-DD>
First thirty days: 3 items, <n> theirs, <n> yours
Renewal risk captured: <yes, verbatim | no>
Next session: <YYYY-MM-DD>

File: clients/<id>/sessions/<YYYY-MM-DD>-kickoff.md
Next: <run baseline on <id> | send the note, then <first item>>
```

## Rules

- Never run session one without the data owner in the room. Move the session instead.
- Never accept "we will send the numbers over". Capture what you can in the room and put a date inside seven days on the rest.
- Never present a methodology, a deck, or a tool in session one.
- Never let the room grow past five people.
- Never invite the sceptic to the kickoff. See them alone, in week two.
- Never skip the one question because the room is going well. The room going well is when it is cheapest to ask.
- Never leave without the next date booked.
- Never write the session note later than one working day. The expectations page promised one day and this is the first test of it.
- Never produce a deliverable in session one to demonstrate value. The baseline is the deliverable.
- Never let the first thirty days become more than three items.

## Judgement the user has to make, not you

- Whether to move session one when the data owner cannot attend. Moving it costs a week and protects the baseline, and only they know what the client will read into a rescheduled kickoff.
- How hard to push on a measure the client is reluctant to produce. Reluctance sometimes means the number is embarrassing, which usually means it is the right measure.
- Whether to see the sceptic at all with this client. In some organisations going round the sponsor is a serious breach.
- What the three first-thirty-day items are. You can list candidates from the scope. They know which three this client will actually do.
- Whether the answer to the one question is a real risk or a polite deflection. They heard the tone.
