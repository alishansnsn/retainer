---
name: expectations
description: Write down what the client owes you on access, responsiveness, decision authority and homework, with numbers on it, and get it agreed before session one - use at the start of every engagement.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# expectations

Engagements do not usually go bad over scope and they almost never go bad over price. Scope is written down and price was argued about for six weeks.

They go bad over an expectation nobody said out loud.

You expected the data in week one. They expected you to ask for it. Six weeks later the baseline does not exist, the first review has nothing in it, and both of you are quietly annoyed with the other for something neither of you ever stated. Nobody behaved badly. There was simply no sentence anywhere that said whose job it was.

This skill writes that sentence. Four of them, in fact, and each one has a number attached, because **a commitment without a number is a hope.**

## Reads

`clients/<id>/brief.md`, the `## Intake` block. Six fields do the work: `sponsor`, `decision_authority`, `working_team`, `systems_access`, `comms_channel`, `blackout_periods`.

Section 4 of `PRACTICE.md` for the client-effort line on the signed offer, and section 6 for the cadence and the response window the practice actually operates.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
```

The debrief's `prior_supplier` line, if there is one. What went wrong last time is usually an expectation nobody set, and they will tell you which one if you read it.

## Preconditions

1. The contract is countersigned. This page is not a negotiation and it must not read as one.
2. `working_team` is filled and names people, not a department. "Operations" cannot owe you four hours a month.
3. Section 4 has a client-effort figure for this offer. Without it the homework number is invented, and an invented number is the one they will argue with.

## The four things, each with a number

### 1. Access

Which systems, which people, which sites, granted by whom, by when.

Take it straight from `systems_access` and `site_access`. What goes on the page is not a request, it is a restatement of what they already told you during intake, with dates on it. That difference matters: a restatement gets confirmed, a request gets queued.

**The rule that saves the baseline:** access requested in week one arrives in week three in most organisations. Not because anyone is slow, but because it goes through a service desk with a queue. So either it was asked for before signature, or session one is planned for week three, or the baseline slips. Those are the three options and there is no fourth.

Write it as a line per system with a named grantor and a date:

> Read access to the management accounts pack, granted by the Financial Controller, by 12 August.

Not "access to finance systems".

### 2. Responsiveness, both directions

**Write yours first.** Two reasons. It sets the standard, so theirs reads as symmetry rather than as a demand. And it is your protection, because a stated response window is what lets you not answer an email at nine on a Sunday without it being a failure.

> I reply within two working days on anything, and the same day on anything blocking your team.

Then theirs, and then the clause that makes the whole page load-bearing:

> Two working days on a decision I am waiting on. If I have not heard back by then, I will proceed on the recommendation and tell you what I did.

**Name what happens when they do not reply.** This is the sentence practices leave off, and leaving it off is what makes silence free. An expectation with no consequence is not an expectation, it is a preference, and preferences get deprioritised by busy people entirely reasonably.

Proceeding on the recommendation is the right default in most engagements because it keeps the work moving and it puts a small, survivable cost on silence. Where a decision genuinely cannot be taken without them, say that instead and say what stops: *"If I have not heard back by then, this piece pauses and the end date moves by the same number of days."* Either is fine. Nothing is not.

Take the channel from `comms_channel` and honour it. Setting a two-day window on email while actually reading their internal channel teaches them the window is theatre.

### 3. Decision authority

What the sponsor can decide alone, what needs somebody else, and how long that takes.

This comes from `decision_authority`, which came from the `decision` key, which `discovery-debrief` wrote. It is already known and it goes on the page anyway, because knowing it and having agreed it in front of the working team are different things.

The failure it prevents is specific and expensive: you present a recommendation to a person who cannot say yes to it, and then you do it again six weeks later with a different recommendation. Two sessions gone, and the engagement acquires a reputation internally for producing things that do not happen.

Three lines:

> You decide anything inside the agreed scope and under USD 20,000 of committed spend.
> Anything above that goes to the Board, which meets on the second Tuesday.
> Anything touching headcount goes to the Group HR Director first, and that takes about two weeks.

Numbers and named forums. Not "we will need to socialise it internally".

### 4. Homework

The hours a month their team owes, named per person, taken from the client-effort line in section 4 and split across `working_team`.

> The Operations Director, six hours a month. The Financial Controller, two hours a month, mostly in week one.

Per person, not per organisation. Four hours a month owed by "the team" is owed by nobody.

**And the rule that goes with it, stated on the page:**

> If the homework does not happen twice in a row, that is not a nag. It means either the scope is bigger than the time available, in which case the scope reduces, or the timing is wrong, in which case the dates move. I will raise it once and then we will pick one.

This is `ETHOS.md` principle 2 defended in advance. The instinct when a client's team does not do the work is to do it for them. It feels generous, it is the fastest route to becoming staff, and it converts an engagement priced on a result into an engagement priced on your availability. Naming the consequence on day one is what makes it possible to hold later without it being a confrontation.

## What you owe them

Same page, four lines, and this is what makes it signable rather than a list of demands.

> A one-page note after every session, within one working day, with decisions and owners on it.
> Two working days on anything, same day on anything blocking your team.
> No surprises on fees. Anything outside the agreed scope comes to you as one paragraph with a price before I do it.
> A baseline recorded in week one and re-cut on the same definitions at the end, so neither of us has to have an opinion about whether it worked.

The fourth line is doing more work than it looks. It is the promise that the engagement will produce evidence, stated to the client on day one, which is what makes the baseline session in `kickoff` feel like part of the deal rather than an administrative interruption.

## The page

Ten to fourteen lines. One page and one page is a limit.

It goes in the body of the second email in the `welcome` sequence. Not attached. Then it is agreed verbally at `kickoff`, in front of the working team, and then it is not mentioned again unless something breaks.

Format:

```markdown
# How we will work - <Organisation>

## What I need from you

- Access: <system>, granted by <name, title>, by <date>
- Access: <system>, granted by <name, title>, by <date>
- A reply within two working days on a decision I am waiting on. If I have not
  heard by then I will proceed on the recommendation and tell you what I did.
- <n> hours a month from <name, title>. <n> hours a month from <name, title>.
- Decisions: you decide <what>. Above <threshold> goes to <forum>, which meets <when>.

If the homework does not happen twice running, we change the scope or we change
the dates. I will raise it once and then we pick one.

## What you get from me

- A one-page note after every session, within one working day, decisions and owners.
- Two working days on anything, same day on anything blocking your team.
- Anything outside the agreed scope comes to you as one paragraph with a price
  before I do it, never after.
- A baseline recorded in week one, re-cut the same way at the end.

Agreed <YYYY-MM-DD> with <name, title>.
```

## When an expectation breaks

It will. Apply this and do not skip a rung.

| Occurrence | What you do | What you do not do |
| --- | --- | --- |
| First | Restate it in one line, in the session note, with no commentary. "Still waiting on the finance access, granted by the FC, needed by the 12th." | Chase, apologise, or explain why it matters |
| Second | Name the consequence and put a date on it. "Without the access by the 26th, the mid-point review has no numbers in it." | Absorb it, or do their part yourself |
| Third | Change something in writing. The scope reduces, or the dates move, or the engagement pauses under the quiet clause. | Carry on and hope |

The move people get wrong is the second one. The instinct is a friendlier chase. A friendlier chase teaches the client that the deadline was decorative. Naming the consequence is not aggressive, it is the first time the expectation has actually been an expectation.

The move people get wrong at the third occurrence is doing the work themselves. It resolves the immediate problem, it costs you the engagement's economics, and it guarantees the same thing at renewal.

## Update state

- Append the `## Expectations` block to `clients/<id>/brief.md`:

```markdown
## Expectations

- response_window_yours: 2 working days, same day if blocking
- response_window_theirs: 2 working days, then I proceed on the recommendation
- homework: <name, title> <n>h/month; <name, title> <n>h/month
- decision_threshold: <what they decide alone, and the forum above it>
- access_due: <system> by <YYYY-MM-DD> from <name, title>
- agreed: <YYYY-MM-DD> with <name, title>
```

- Notes: `expectations: clients/<id>/brief.md (<YYYY-MM-DD>) - sent <date>, agreed <date or pending>`
- Notes, when a rung fires: `expectation_break: <which one> - occurrence <n> (<YYYY-MM-DD>) - <what changed>`

`agreed:` stays `pending` until somebody has said yes to it out loud. A page that was sent is not a page that was agreed, and `kickoff` is where the difference gets closed.

## Output format

```
Expectations: <id> - <organisation>

What they owe:
  Access      <n> systems, <n> with a named grantor and a date, <n> without
  Response    <n> working days, silence means <proceed | pause>
  Authority   decides under <threshold>, above goes to <forum> (<cadence>)
  Homework    <n> hours a month across <n> named people

What you owe: <n> lines, response window <n> days

Section 4 client effort: <n> hours a month. On this page: <n>. <match | gap>
Blackout periods honoured: <list, or none recorded>

Length: <n> lines
Sent: <in welcome email 2>   Agreed: <YYYY-MM-DD | pending kickoff>

Next: it goes out with welcome. Agreement happens out loud at kickoff.
```

## Rules

- Every commitment has a number or a named person. No exceptions and no "regularly", "promptly" or "as needed".
- Never write the client's obligations without writing yours on the same page.
- Never leave out what happens when they do not reply. That clause is the point of the page.
- Never assign homework to a department. Name the person.
- Never let the homework figure exceed the client-effort line in section 4 without saying so. If it does, the scope crept and this is the last free moment to fix it.
- Never send this as a separate document from `welcome`. It is the one page in the sequence, not a fourth item.
- Never negotiate this page. It restates what was agreed in the contract and in intake. If it is contentious, something upstream was not actually agreed and that is the real finding.
- Never respond to a broken expectation by doing their part. `ETHOS.md` principle 2.
- Never raise the same break twice at the same rung. Escalate or let it go, and letting it go means it was never an expectation.

## Judgement the user has to make, not you

- Whether silence means you proceed or the work pauses. Proceeding keeps momentum and occasionally produces work the client did not want. They know which failure this client survives better.
- Whether to put the homework rule on the page for a sensitive buyer. Leaving it off makes the page warmer and removes your only lever in month three.
- When to escalate a break to the third rung. The table gives you the sequence. Only they know whether the relationship can carry a written scope change this month.
- Whether the response window they need is genuinely tighter than the one the practice runs. Agreeing to same-day availability for one client changes the economics of every other one, and that decision belongs in section 6, not on a client's page.
