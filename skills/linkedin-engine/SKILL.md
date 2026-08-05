---
name: linkedin-engine
description: Run a comment, connect and convert rhythm on a named list of buyers so first contact is never cold - use when the user asks about LinkedIn, social selling, warming up prospects, engaging before outreach, or building presence with buyers.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# linkedin-engine

Three moves on a rhythm: comment, connect, convert. The point is that by the time you send anything, your name is not new.

A connection request to a stranger is a cold approach with a worse reply rate than email and no subject line. Three substantive comments over two weeks changes what that request is. The engine exists to make the gap between those two states systematic rather than occasional.

**Use a burner account.** Platform automation, at any volume, risks restriction or a permanent ban, and the account your professional reputation lives on is not the one to risk. Named sessions exist so you can keep them apart. Read the burner section at the top of `INTEGRATIONS.md` before you run this once.

## Reads

Sections 2 and 9 of `PRACTICE.md`.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

Plus every `type: prospect` row and its notes block.

Do not read sections 4, 5 or 8. Nothing you write in this skill mentions your offer, your rate or your results.

## The rhythm

Three sessions a week, twenty minutes each. Not daily, and not an hour on a Sunday.

| Day | Minutes | What you do |
| --- | --- | --- |
| Mon | 20 | Read the queue. Comment on 4 to 6 posts. |
| Wed | 20 | Comment on 4 to 6 posts. Send the connection requests that have earned themselves. |
| Fri | 20 | Comment on 4 to 6. Move anyone at `conversation` to `outreach`. Prune the queue. |

Sixty minutes a week, forever. That is the entire commitment and it is the reason this works when a two-hour burst in January does not. The mechanism is repeated recognition over weeks, which cannot be compressed.

The queue is 25 named people at 15 organisations, taken from `.state/engagements.md`. Not a follower count, not a content strategy, not a posting schedule. Twenty-five people.

## The four states

Every person in the queue is in exactly one. `engine_state` in their notes block holds it.

| State | Means | Exit condition |
| --- | --- | --- |
| `cold` | On the queue, never engaged | Three substantive comments logged, across at least two weeks |
| `engaged` | They have seen your name in their own notifications at least three times | Connection request sent |
| `connected` | Request accepted | A reply, or a signal worth writing about |
| `conversation` | They have replied to something | Hand to `outreach`, platform message variant |

Nobody skips a state. A prospect who arrives with a warm route from `referral-ask` does not belong in the engine at all, they go straight to `screen` or `outreach`. The engine is for people you have no route to.

## Comment - the only part that matters

The comment is the whole method. Everything else is administration.

**Comment on their own post, not on a post in their feed.** A comment on someone else's viral thread is not seen by your target. Their own post produces a notification with your name on it.

Four rules, all of them load-bearing.

1. **Two to four sentences.** One sentence is a reaction. Five is a blog post in someone else's house.
2. **Add a fact, a counter-case or a specific question.** Never agreement. "Great post" and "so true" are worse than silence because they register your name attached to nothing.
3. **Disagreement is allowed and is the highest-yield form,** if it is specific and generous. "The changeover number is the one I'd push back on - in the plants I've seen, that figure usually excludes the first-off quality check, which is where most of it actually sits." That gets replied to.
4. **Nothing about you.** No offer, no link, no "I wrote about this", no tagging anyone in.

If you cannot pass rule 2 on a given post, skip it. An empty comment slot is fine. Three real comments a week beats fifteen hollow ones and the platform's own ranking agrees with that.

**Log every comment.** Notes line: `engine_log: <YYYY-MM-DD> - comment - <what the post was about and what you added>`. Without the log you cannot tell who is at three comments and who is at one, and the gate stops meaning anything.

## Connect - the gate

Send the request only when all four are true:

1. Three logged comments, at least two of which they replied to or reacted to.
2. Spread over at least fourteen days. Three comments in one afternoon is not recognition, it is a burst.
3. You have something to say in the note that references a real exchange.
4. Your weekly cap is not spent.

**The note.** Either no note at all, or 25 words referencing the exchange. Never a pitch, never your offer, never "I'd love to connect and share what we do".

```
That point about the first-off check has been in my head since Tuesday.
Worth staying in touch.
```

No note is often better than a bad note. A bad note converts a warm recognition into a sales approach in one line.

## Convert - on a signal, not a schedule

`connected` becomes `conversation` when they reply to something, or when a signal appears that gives you a reason to write. Not after a fixed number of days, and never by opening with a pitch in the direct message.

When it happens, this skill stops and `outreach` starts. Platform message variant, 60 words, the four moves, no link on first contact. The signal is either the thing they just said or whatever `signal-watch` found. The advantage you have bought is that move 1 can reference a real exchange rather than a public event.

Hand over with `stage: 03` and the exchange history in the brief.

## Volume ceilings

The platform's own limits are the constraint, and exceeding them is the single most common cause of restriction. These are conservative defaults. Adjust them down, never up.

| Action | Weekly cap | Notes |
| --- | --- | --- |
| Connection requests | 15 | From one session. Withdraw any that sit unaccepted for 30 days. |
| Comments | 15 | Spread across three days, never all in one. |
| Direct messages | 10 | Only to `connected` people, only via `outreach`. |
| Profile views | no cap set here | High-volume automated viewing is a detectable pattern. Do not script it. |

**Any warning, challenge, checkpoint, unusual login prompt or temporary restriction is a hard stop.** Stop all activity on that session for two weeks. Do not reduce the volume and continue. Do not create a second account to route around it. The restriction is the platform telling you it noticed.

If the account being restricted would cost you a client conversation, you are using the wrong account. Go back to `INTEGRATIONS.md`.

## Tooling

### With the local outreach tool

`linkedin-cli` read verbs build and refresh the queue. Named session, burner account.

```bash
linkedin-cli session open --session burner
linkedin-cli login        --session burner
linkedin-cli search "group operations director" --network first --json
linkedin-cli profile <public-id> --json
```

Use it for `search` and `profile` only, to find the 25 people and to read what they have published. RETAINER does not call the send, connect or message verbs. `INTEGRATIONS.md` explains why, and the credentials rule there is absolute: this skill never reads, copies or echoes the tool's env file.

### Manual fallback

Open the platform in a browser and spend the twenty minutes. Build the queue by searching the buyer titles from section 2 against the organisations already in `.state/engagements.md`.

This is slower per prospect and better per comment, because you read the post rather than a JSON summary of it, and the comment is the whole method. If you only ever run this manually, the skill still works completely.

## Update state

Per person, in their prospect's notes block:

```markdown
- engine_state: engaged
- engine_log: 2026-07-14 - comment - their post on changeover benchmarking, added the first-off check point
- engine_log: 2026-07-22 - comment - reply to their yield question, named the two places it usually hides
- engine_log: 2026-07-29 - comment - their conference recap, asked what the private-label panel concluded
- engine_log: 2026-08-03 - connect - request sent, 22-word note referencing 07-22
```

On the row:

- `stage`: stays `02` while `cold`, `engaged` or `connected`. Moves to `03` when `outreach` drafts.
- `next_action`: `Comment on <name>'s next post` while cold or engaged, `WAITING: connection request` after sending, `Run outreach on <id>` at conversation
- `due`: the next session day
- `last_touch`: the date of the last comment or message. A comment is a real touch and counts.
- `signal`: fill it if something they posted qualifies. Their own words are the highest-yield signal type. See `signal-watch`.

## Output format

```
Queue: <n> people at <n> organisations
  cold <n> / engaged <n> / connected <n> / conversation <n>

This session: <n> comments logged, <n> requests sent, <n> withdrawn
Weekly usage: <n>/15 requests, <n>/15 comments

Ready to connect: <ids> - three comments logged, spread over <n> days
Ready for outreach: <ids> - replied on <date>
Pruned: <ids> - <reason>

Warnings from the platform: none
Next: run outreach on <id>.
```

If a warning appeared, that line replaces the whole output and the run stops.

## Never

- Never run this on the account your clients look at. `INTEGRATIONS.md`, first section.
- Never automate a comment, a connection request or a message. The comment is the method and an automated comment has no method in it.
- Never comment with agreement, praise, or an emoji alone.
- Never put a link, an offer or a call to action in a comment.
- Never tag a third party into a comment to get their attention.
- Never send a connection request before the three-comment gate, however good the prospect looks.
- Never pitch in a connection note or in the first direct message after acceptance.
- Never continue after a platform warning. Two weeks off, then reassess whether this channel is worth it at all.
- Never post content as part of this skill. Publishing is a different activity with a different cost and it is not what this engine does.
- Never keep someone in the queue for more than 90 days with no movement. Prune them.

## Judgement the user has to make, not you

- Which 25 people. The queue is a bet on where your market actually pays attention, and it is theirs to make.
- Whether a comment adds something or only looks like it does. Read it back as the recipient.
- Whether a disagreement is generous or merely contrarian in public, under their name, on their post.
- Whether this channel is worth sixty minutes a week in their market at all. In some sectors the buyers are not there and the honest answer is to spend the hour on `referral-ask`.
- Which account to use, before the first command.
