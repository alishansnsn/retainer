---
name: follow-up
description: Sequence the second, third and closing touch after a first message, each with a new angle, and stop at four - use when a prospect has not replied, the user asks about chasing, bumping, or following up, or a WAITING row has come due.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# follow-up

Four touches. Then the row is dead and you write that down.

Most practitioners do one of two things. They send once and conclude the market is unresponsive, or they send eleven times and conclude the market is hostile. Both are the same mistake: treating the sequence as a volume decision rather than a content decision.

The position this skill takes: **the number of touches is fixed and small, and every touch after the first must contain something the previous one did not.** If you cannot write a new angle, you do not send a reminder. You send the close-out and move on.

Nothing sends. Drafts go to `drafts/` and wait for the user.

## Reads

Sections 1, 4 and 9 of `PRACTICE.md`. The same slice `outreach` reads, for the same reason.

```bash
awk '/^## 1\./{f=1} /^## 2\./{f=0} f' PRACTICE.md
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

Plus the prospect's notes block in `.state/engagements.md`: `buyer`, `route`, `signal`, `address`, and every existing `touch` line.

Do not read section 5. No rate appears in a follow-up. A fee quoted before a conversation is an anchor you set against yourself.

## Preconditions

1. The row exists, `type` is `prospect`, and `stage` is `03`.
2. At least one `touch` line exists in the notes. If there is none, this is a first contact and the skill is `outreach`.
3. `last_touch` is a real date, not `-`.
4. The prospect has not replied. Any reply at all ends the sequence and moves the row to `screen`.

## The sequence

Four touches, and the gaps widen. Day 0 is the first message, which `outreach` wrote.

| Touch | Day | Channel | What changes | What it must contain |
| --- | --- | --- | --- | --- |
| 1 | 0 | The route from `enrich` | - | The original four moves. `outreach` owns this one. |
| 2 | +4 | Same channel, same thread | A different angle on the same signal | One new fact, number or observation. Not a restatement. |
| 3 | +11 | A different channel | The angle changes and the medium changes | Something they can use whether or not they reply |
| 4 | +25 | Back to the original channel | The ask becomes a yes or no about closing the file | Two lines. No new argument. |

Nothing after touch 4. Not at day 40, not "one last try", not a newsletter enrolment.

### Touch 2 - the second angle

The most common failure in this whole system is a touch 2 that says "just following up on my note below". That message tells the recipient one thing: the sender had nothing else to say and wants attention anyway.

Touch 2 takes the same signal and looks at it from a different side. Under 70 words.

- If touch 1 named a consequence, touch 2 names the counter-case. "The other way this goes is that the gap is in input prices, in which case none of it is recoverable and it is worth knowing that early."
- If touch 1 asked a question, touch 2 answers a version of it with something you found since. This is the strongest form, because it demonstrates you did more work on their problem after being ignored.
- If touch 1 used a public statement, touch 2 uses a different public artefact. Their filed accounts, a job posting, a competitor's move.

Never reference touch 1. Never apologise for writing again. Never say "in case you missed it". The thread already shows they got it.

### Touch 3 - change the channel

Same person, different medium. Email becomes a platform message, or the reverse. If a warm route exists and has not been spent, this is where it gets spent, and the message goes to the contact rather than the prospect.

Under 60 words, and it carries something usable. A one-line finding, a link to a public source they would not have seen, a named question. The test: if they never reply, did this message still leave them better off? If no, do not send it.

Touch 3 is where the channel switch does the work. A message arriving somewhere new reads as a person, not a sequence.

### Touch 4 - the close-out

The highest-yield touch in the sequence and the one almost nobody writes.

Two lines. No new argument, no new fact, no third attempt at the pitch.

```
I'm going to close the file on this one.

If the subject is wrong, no reply needed. If it's the timing that's wrong,
tell me when and I'll come back then.
```

That is the whole message. It works because it is honest, it costs them nothing, and it gives a no a place to land. A prospect who was never going to reply now does not have to. A prospect who was interested and buried now has a two-second action.

Whatever comes back, the sequence is over. A "come back in Q1" is a `HOLD:` with a date, not touch 5.

## When to stop early

Stop before touch 4 in every one of these cases. Stopping early is not failure, it is the sequence working.

| What happened | What you do |
| --- | --- |
| Any reply, including a no | Sequence ends. Route to `screen`. |
| An explicit no | Sequence ends immediately. One line back, thanking them, no counter-argument. `type: declined`. |
| An out of office with a return date | Pause. Push the next touch to two days after they return. Does not consume a touch. |
| "Not now, ask me in <period>" | Sequence ends. `HOLD:` with the date they gave. This is a good outcome. |
| They left the organisation | Sequence ends. Re-run `enrich` for the successor. New row state, new signal, new sequence. |
| The signal that started it is now over 90 days old | Sequence ends at the current touch. Go straight to touch 4. Chasing a dead signal reads as surveillance. |
| You cannot write a new angle for the next touch | Skip to touch 4 now. A reminder is worse than a close-out. |

## When it is dead

Four touches, no reply. That is the answer, and it is a real one.

- `type`: `declined`
- `next_action`: `HOLD: declined - sequence exhausted`
- Notes: `declined: no reply after 4 touches (<YYYY-MM-DD>)`
- Notes: `sequence: closed - exhausted (<YYYY-MM-DD>)`

The row stays. It is what stops `icp-find` rediscovering them next quarter and what tells you, after twenty of these, whether the problem is the list or the message.

**Reopening.** A genuinely new signal, dated, at least 90 days after the close-out. Set `type` back to `prospect`, put the new signal in the column, and start a new sequence at touch 1 with a new `outreach` draft. Maximum two sequences per organisation in twelve months. There is no third.

## Learn your own number

Four is this skill's position, not a law of nature. It is set where it is because the gaps widen, each touch has to earn itself, and a solo practice writing by hand cannot sustain more without the quality collapsing.

Your own number is measurable and you should measure it. Every reply that arrives, record which touch produced it:

```markdown
- touch: 3 of 4 - 2026-08-11 - platform message - competitor's recall, different channel - REPLIED
```

After twenty completed sequences, count. If nothing has ever come back from touch 3 or 4, cut the sequence to two and take the time back. If touch 3 is carrying the whole thing, the problem is touch 1 and you should be reading `outreach` again, not sending more.

That count is a real finding about your market. Nobody else's number applies to it.

## Write the draft

Delegate to the rainmaker agent (`agents/rainmaker.md`). Brief it with: the organisation, the buyer name and title, the original signal with its date and source, the route, the touch number, the full text of every previous touch, and the sections 1, 4 and 9 slices. Nothing else.

The critical line in the brief: **the angle used in every previous touch, so it cannot reuse one.** The rainmaker writes to `drafts/<prospect-id>-t<n>-<YYYY-MM-DD>.md` in its own format, including the self-critique block. Read that block. If the weakest line is the opening, send it back once.

## Update state

When the draft exists:

- `next_action`: `Review drafts/<file>, then send touch <n>`
- `due`: today plus 2 days
- `last_touch`: unchanged
- Notes: append `touch: <n> of 4 - <planned date> - <channel> - <angle> - DRAFTED`

When the user confirms they sent it:

- `next_action`: `WAITING: reply from <name>`
- `due`: the date of the next touch, from the table above
- `last_touch`: today
- Notes: update the touch line, `DRAFTED` becomes `SENT`
- Notes: `sequence: live, touch <n> of 4, next <YYYY-MM-DD>`

When a reply arrives:

- `next_action`: `Run screen on <id>`
- `due`: today plus 1 day
- `last_touch`: today
- Notes: mark the touch line `REPLIED`, and `sequence: closed - replied at touch <n> (<date>)`
- Leave `stage` at `03`. `screen` moves it to `04` or to `declined`.

## Output format

```
Sequence: <prospect-id> - touch <n> of 4
Angle: <one line, and how it differs from the previous touch>
Drafted: drafts/<file> - <n> words
Channel: <channel> (<changed from touch n-1 / same as touch n-1>)

Due list today: <n> other rows have a touch due
Closing out: <ids where touch 4 was the last one>
Declined this run: <ids and the touch count>

Next: read the draft. Nothing has been sent.
```

## Never

- Never write "just following up", "bumping this", "circling back", "in case you missed it", "did you see my note", "any thoughts", or "gentle nudge".
- Never send a touch with no new content. Go to touch 4 instead.
- Never send two touches in the same week.
- Never move to a fifth touch. Not once, not for a big one.
- Never add a discount, a free session, or a shortened offer to a follow-up. That is a price cut sent to someone who has not said yes to a price. `ETHOS.md` principle 2.
- Never attach anything or add a link on touch 2. Touch 3 may carry one link if it is genuinely useful to them.
- Never enrol anyone in an automated sequence. `INTEGRATIONS.md` explains why RETAINER reads with these tools and never sends with them.
- Never restart a sequence on the same signal.
- Never chase a prospect who gave an explicit no. One thank-you line and the row goes `declined`.

## Judgement the user has to make, not you

- Whether touch 2's angle is genuinely different or is the same point rewritten. They know what they said.
- Whether to spend a warm route on touch 3 or hold it for a better prospect.
- Whether a soft no is a real no. "Interesting, let me think" from a buyer with a board date means something different from the same words from a buyer with no trigger.
- Every send. Every single one.
