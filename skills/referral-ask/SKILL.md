---
name: referral-ask
description: Decide who to ask for a referral, when in the engagement to ask, and whether to ask for a name or an introduction, then draft it - use when the user wants referrals, introductions, or to work their existing clients for new business.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# referral-ask

The highest-yield channel in the whole map, and the one most practices never systematise. They ask when they are short of work, which is exactly when the ask reads as need rather than confidence.

Two things this skill decides before it writes anything: **who to ask**, and **which of the two asks to make**. Getting the second one wrong is what costs people the relationship.

Nothing sends. Drafts go to `drafts/` and wait for the user.

## The two asks are different objects

This is the whole skill. Everything else follows from it.

| | Asking for a name | Asking for an introduction |
| --- | --- | --- |
| What you get | A company and a role, sometimes a person | A warm handover with their name on it |
| What it costs them | Ten seconds and no reputation | Their standing with a third party |
| What it costs you | Nothing | An ask you can only make a few times per relationship |
| What you can do with it | Approach with a reference. Better than cold, not warm. | The route classified `warm` in `enrich` |
| How often | Twice a year per client, comfortably | Once or twice per relationship, ever |
| The failure mode | They give you a name that goes nowhere | They regret it, and it sits in the relationship |

**The rule: never ask for an introduction where a name would do, and never ask for a name when you have already earned the introduction.**

Ask for the name first, every time. The introduction is usually volunteered in the reply, and a volunteered introduction is worth more than an extracted one, because they have decided their own reputation is safe. If it is not volunteered, you have learned something, and you have not spent anything.

## Reads

Sections 1, 7 and 8 of `PRACTICE.md`. Section 9 for the existing warm routes so you do not ask for a route you already have.

```bash
awk '/^## 1\./{f=1} /^## 2\./{f=0} f' PRACTICE.md
awk '/^## 7\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

Plus every `type: client` and `type: past` row in `.state/engagements.md` and its notes block.

Do not read section 5. A referral conversation that touches your rate stops being a referral conversation.

## Step 1 - Who to ask

Score every client and past client. Three gates, then a rank. A client who fails any gate is not asked, whatever the score.

**Gate 1 - can you name the result?** There is a row in section 8 of `PRACTICE.md` for this client, with a number, a date and a source. If there is not, you have nothing to refer to and the ask is a request for a favour. Fix the evidence first. This gate alone disqualifies most of the list, and that is the finding.

**Gate 2 - is the relationship clear right now?** No live fee negotiation, no open complaint, no missed deadline in the last month, no renewal in the next six weeks. A referral ask inside a commercial conversation converts the relationship into a transaction, and they will read every future warm word as a set-up.

**Gate 3 - have you asked in the last six months?** If yes, do not ask. Frequency is what turns a good referrer into someone who stops replying.

Then rank the survivors:

| Signal | Weight | Where you see it |
| --- | --- | --- |
| They said something unprompted about the work | 3 | An email, a message, a comment in a call you wrote down |
| They have already referred you once | 3 | Section 9, or the notes on their row |
| The result is signed off by their own finance or operations function | 2 | Section 8, the source column |
| They sit in an association, a peer group or a network of similar organisations | 2 | Section 9, or their public profile |
| They moved organisation recently | 2 | A person who moves takes the relationship and arrives needing wins |
| The engagement is live and going well | 1 | The row |

Take the top three. Not the whole list. Three considered asks beat eleven identical ones, and eleven identical ones is how a network learns to ignore you.

## Step 2 - When in the engagement

Timing is the second thing people get wrong. There is one right moment and two tempting wrong ones.

**The right moment: the evidence moment.** The first time a measure you baselined actually moves, and the client says so themselves. That is when the result is real to them, recent, and theirs. Ask within a fortnight of it. In a typical engagement this is somewhere in month two or three, not at the end.

**Wrong moment one: kickoff.** There is nothing to refer to. The client's honest answer is "let me see how this goes", and now you have used your ask and have to wait six months for the next one.

**Wrong moment two: the final invoice.** They have moved on, the result has become normal to them, and an ask arriving with a closing document reads as you leaving and wanting something on the way out. If you have missed the moment, do not ask at the end. Ask in the month after, attached to the evidence note, when there is no invoice in the room.

Two other legitimate moments:

- **The month after a renewal signature.** They have just re-committed. The decision is fresh and they have justified it to themselves.
- **When they move organisation.** They are new somewhere, they need a quick win, and they will name people freely because their new network is not yet load-bearing.

## Step 3 - Write the ask

Both versions attach to the evidence, not to the relationship. "You know me and you like me" is not a reason for anyone to spend their standing.

### The name ask

Under 80 words. It is a question, not a request. It should be answerable in one line while walking.

```
The changeover work closed out at 44 minutes against 71 in March. Your ops
team did the work, I just pointed at it.

One thing, and no rush on it. Who else in the sector is sitting on the same
problem? Not asking you to introduce anyone, just the names. I'd rather
approach them properly than guess.
```

The structural moves:

1. **The result, in one line, with the number.** Theirs, not yours. Credit the client's own team, because that is both true and what makes them comfortable repeating it.
2. **Lower the stakes explicitly.** "Not asking you to introduce anyone" is the line that does the work. It removes the reputational cost before they have had to think about it.
3. **One question.** Named, specific, bounded to their sector or their peer group. "Who else has this problem" beats "do you know anyone who might need me".
4. **An exit that costs nothing.** "No rush on it" is enough. Never "if you have a moment", which implies they owe you the moment.

### The introduction ask

Under 100 words, and it does all the work for them. Never make someone compose an email on your behalf.

```
The margin work at your place closed out at 3.1 points, signed off by your FD.

Would you be willing to introduce me to the Operations Director at Ashcote?
Only if it feels right - if it's awkward for any reason, say so and I'll
approach them cold, no issue at all.

If it is easy, here's something you could forward:

  "I worked with her on our margin numbers last year. She found about three
  points we couldn't see. Worth twenty minutes if you've got the same problem."

Change any of that to sound like you.
```

The structural moves:

1. **The result with the sign-off named.** The sign-off is what makes the introduction safe for them to make. They are not vouching for you, they are repeating a number their own finance function confirmed.
2. **One named person at one named organisation.** Never a general request to think of people. A general request produces nothing and makes them feel they owe you something they cannot deliver.
3. **An explicit, real exit.** "If it's awkward, say so" and then the alternative you will take instead. Without the alternative, the exit is decorative and they know it.
4. **A forwardable block written in their voice.** Two sentences, plain, slightly understated, no adjectives about you. They will send it as written, so it has to sound like them and not like a testimonial.
5. **Permission to edit it.** Which they will use, and the edited version is always better.

The forwardable block is the part that determines whether this works. Draft it in the client's register, not yours. If your client writes in short flat sentences, the block is short and flat.

## Step 4 - Handle what comes back

| What comes back | What you do |
| --- | --- |
| Two or three names | Create prospect rows. Route is `semi-warm` and you say who suggested them. Never claim the referrer sent you unless they did. |
| An offer to introduce, unprompted | Take it. Send the forwardable block within 24 hours while it is live. |
| One name and no offer | Take the name. Do not follow up asking for the introduction. |
| Silence | Nothing. No chase, ever. A referral ask is the one message in this system with no follow-up. |
| "Let me think about it" | Nothing. If it comes back, it comes back. |
| A no, however phrased | Thank them once, in one line, and never raise it again. Then look at gate 1, because a no here usually means the result was less visible to them than you thought. |

Silence on a referral ask is not a scheduling problem. It is an answer, and chasing it damages a relationship worth more than any prospect it would have produced.

## Update state

On the client or past-client row:

- Notes: `referral_ask: <YYYY-MM-DD> - <name|introduction> - <outcome>`
- `last_touch`: today
- Do not change `stage`, `type` or `value`.

For every name given, create a prospect row in `.state/engagements.md`:

- `type`: `prospect`, `stage`: `02`
- `next_action`: `Find the <buyer role title> and confirm the route in`
- `due`: today plus 5 days
- `last_touch`: `-`
- `value`: expected fee from section 5, or `-`
- `signal`: `-` unless the referrer gave you one, in which case record it with today's date and the referrer as the source
- Notes: `referred_by: <client-id> (<YYYY-MM-DD>, <introduction|name>)`
- Notes: `route: semi-warm - named by <client-id>, no introduction offered` or `route: warm - introduction offered by <client-id>`

Then run `enrich` on the new rows. A referred name still needs the exact title verified, and a referral that arrives at the wrong desk is worse than a cold message, because it burns the referrer too.

If the ask produced an introduction, the prospect skips `outreach` and `follow-up` entirely and goes to `screen` once the conversation starts. That is the whole point of the channel.

## Output format

```
Eligible clients: <n> of <n> (gates failed: <reason> x<n>)
Asked: <n>
  <client-id> - <name|introduction> - drafts/<file>

Blocked by evidence gate: <ids> - no dated result in section 8
Blocked by timing gate: <ids> - <reason>

New prospect rows: <n> (<n> warm, <n> semi-warm)
Next: read the drafts. Nothing has been sent.
```

## Never

- Never ask a client who has no dated result in section 8. Build the evidence, then ask.
- Never ask in the same conversation as a fee, a renewal, a scope change or an invoice.
- Never ask more than twice a year per client, or more than three clients per run.
- Never chase a referral ask. Not once.
- Never offer a fee, a discount or a commission for a referral. It converts a relationship into a channel and prices it at the lowest number either of you will ever say out loud.
- Never name the referrer to the prospect without the referrer's explicit permission.
- Never write a forwardable block that describes you in adjectives. Numbers and plain sentences only.
- Never send the same ask to two clients in the same week. They talk.
- Never ask a client to post publicly about you as a substitute. That is a different request with a different cost.

## Judgement the user has to make, not you

- Whether the relationship is actually strong enough for the introduction ask. No file knows this and no score captures it.
- Whether the evidence moment has happened. They were in the room.
- Which three clients from the ranked list. The rank is a starting point, not an instruction.
- Whether a name given is one they would be embarrassed to see approached badly.
- Every send.
