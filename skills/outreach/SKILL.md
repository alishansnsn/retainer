---
name: outreach
description: Draft a first-contact message built from the prospect's own signal rather than the user's offer, saved to drafts for approval - use when the user wants to write a cold email, first message, intro request, or reach out to a prospect.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# outreach

One message, to one person, about one thing that is happening to them.

The message is built from their situation. Your offer appears late or not at all. This is the whole method and it is the reason this skill exists rather than a template.

Nothing sends. Drafts go to `drafts/` and wait for the user.

## Reads

Sections 1, 4 and 9 of `PRACTICE.md`.

```bash
awk '/^## 1\./{f=1} /^## 2\./{f=0} f' PRACTICE.md
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

Do not read section 5. No rate goes in a first message. Do not read section 8 unless you need one specific claim, and then take only that row with its source.

## Preconditions

Check all four before writing. Stop at the first failure and say which.

1. The prospect row exists in `.state/engagements.md` with `type: prospect`.
2. The notes block records a buyer with a name, an exact title, and a source.
3. The `signal` column has an event dated within the last 30 days.
4. The route is classified: `warm`, `semi-warm`, `public` or `cold`.

If there is no signal, do not write. Run `signal-watch`. A message with no signal is about your offer, and a message about your offer is deleted.

If the route is `warm`, write the introduction request instead. See the variant below. It is a different message with a different job.

## The four moves

Under 120 words. Count them.

**1. The signal, named exactly.** What happened, when, where you saw it. One sentence. No compliment attached. "Congratulations on the new role" is not a signal, it is a greeting.

**2. The consequence you have seen follow it.** What tends to happen next to organisations in that position. Specific enough that they recognise their own week in it. This is where your experience shows, and it is the only place in the message where being good at your job is visible.

**3. One piece of substance.** An observation, a number, or a question nobody has asked them. It has to cost you something to write. If it could have been written to any of the 25 prospects on the list, it fails and you rewrite it.

**4. A low-load ask.** Answerable in one line. Their attention is the scarce resource, so spend as little of it as possible. `ETHOS.md` principle 3.

Your offer may appear in move 4 in half a sentence. It is allowed to be absent entirely.

## The substance test

Move 3 is the whole message. Before writing the draft, answer this out loud:

> What do I know or notice that this specific person would find worth two minutes?

If the answer is a feature of your service, start again. If the answer is generic sector commentary, start again. If the answer requires you to have read something they wrote or looked at something they published, you have it.

Three things that pass:

- A number from their own published results, read against something the reader would not have connected to it
- A pattern from the user's past engagements that matches the prospect's exact situation, with the specific mechanism named
- A question that only makes sense if you understood their operation

## Worked example

Signal: `new group operations director 2026-07-14`, type `people`, source a trade press appointment notice. Practice: margin recovery for food manufacturers. Route: `public`.

```
Subject: your ready-meal line changeovers

I saw you joined Fenwick as Group Operations Director on the 14th.

The pattern in chilled manufacturing is that a new ops director inherits a
margin number nobody can decompose. Finance has it by product family, the
plant has it by line, and the two sets do not reconcile. It usually takes a
quarter to find that out.

Your 2025 accounts show cost of sales up 9 per cent on volume up 3. If that
gap sits in changeover time rather than input prices, it is recoverable
without touching your specifications. If it is in yield, it is not.

Worth knowing which before your first board paper. Do you have the split?
```

98 words. Move 1 is one line. Move 2 names a specific and recognisable mechanism. Move 3 uses two numbers from their own filed accounts and draws a distinction that changes what they do next. Move 4 is one question, answerable in five words. The offer is never mentioned.

## Channel variants

### Email

Subject line: 5 to 8 words, lowercase, no colon, about their thing rather than yours. `your ready-meal line changeovers`. Never a question mark in the subject. Never their company name alone.

Include a working opt-out line if you are sending cold in a jurisdiction that requires it, which is most of them. One short line at the bottom.

### Platform message

Cut to 60 words. Moves 2 and 3 merge. No subject line. No link on first contact.

### Warm introduction request

Different message, different recipient. You are writing to your contact, not the prospect.

Under 80 words, and it does the work for them:

1. What you are asking for, in the first line.
2. Why this specific prospect, in one line.
3. A two-sentence block they can forward without editing.
4. An explicit exit: make it easy to say no without it being awkward.

Draft the forwardable block in your contact's voice, not yours. They will send it as written, so it has to sound like them.

## Write the draft

Delegate to the rainmaker agent (`agents/rainmaker.md`). Brief it with the organisation, the buyer name and title, the signal with its date and source, the route, and the sections 1, 4 and 9 slices. Nothing else. The rainmaker does not get the client roster or the rate card.

It writes to `drafts/<prospect-id>-<YYYY-MM-DD>.md` in the format its own file specifies, including the self-critique block. Read that block. If the weakest line is in move 3, send it back once.

## Update state

After the draft exists:

- `stage`: `03`
- `next_action`: `Review draft at drafts/<file>, then send`
- `due`: today plus 2 days
- `last_touch`: unchanged. It changes when the user actually sends.

After the user confirms they have sent it:

- `next_action`: `WAITING: reply from <name>`
- `due`: today plus 6 working days
- `last_touch`: today

The `WAITING:` prefix takes it out of the `next` queue until the due date passes. When it resurfaces, run `follow-up`. It owns touches 2 to 4, it will not let you send a reminder, and it stops at four.

Record this message as touch 1 in the notes so `follow-up` knows what angle has already been used:

```markdown
- touch: 1 of 4 - <YYYY-MM-DD> - <channel> - <the angle in one phrase> - SENT
- sequence: live, touch 1 of 4, next <YYYY-MM-DD>
```

## Output format

```
Drafted: <n> messages
  <prospect-id> - <route> - <n> words - signal <n> days old
Skipped: <prospect-id> - <reason>
Files: drafts/<...>
Next: read the drafts. Nothing has been sent.
```

## Never

- Never send, transmit, schedule, or open a mail client. Draft only. `ETHOS.md` principle 5.
- Never reuse a message. Two prospects with the same signal get two different move 3s, or one of them does not get a message.
- Never open with "I came across", "I hope this finds you well", "I noticed", "quick question", or a compliment on their content.
- Never ask for "15 minutes", "a quick call", "a coffee", or to "pick your brain".
- Never attach anything or link to anything on first contact.
- Never mention that a tool, a script or an agent found them.
- Never claim a result that does not have a source and a date in section 8.
- Never write to more than one person at the same organisation in the same week.
- Never use a signal older than 30 days.
- Never pad to look thorough. If it works at 70 words, send 70.

## Judgement the user has to make, not you

- Whether move 3 is actually insightful or only looks it. They know the sector.
- Whether a public statement is safe to quote back.
- Whether to spend a warm route on this prospect now or save it.
- Every send. Every single one.
