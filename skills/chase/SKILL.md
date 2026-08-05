---
name: chase
description: Work an unpaid invoice up a five-rung ladder from a soft nudge to the contract's suspension clause, with the wording, the timing and the last rung all fixed in advance - use the day an invoice goes past due and every time it moves up a rung.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# chase

The reason solo practitioners are bad at this is not that they lack the words. It is that every rung is a fresh decision made while feeling something, usually about a client they like, and a decision made that way defaults to waiting another week.

So the ladder is written before the invoice is late. Five rungs, each with its wording, its date and its trigger. When the date arrives you send the rung. You are not deciding whether to chase, you are executing something you already decided.

**The last rung is defined and it is a real stop.** A ladder without a top is a way of feeling active while nothing changes. Rung 4 is the day work stops, and the date is in the contract already.

**This is not legal advice.** Statutory late payment rights, interest, recovery action and the effect of a suspension on your own obligations are legal questions and they differ by jurisdiction and by contract. Where this skill reaches one it says so and tells you to take advice.

## Reads

`clients/<id>/brief.md`, the `## Terms` block, for the suspension line and the quiet clause. The number of days past due at which work stops is in there because `contract` put it there, and **every date on this ladder is derived from that number rather than from anything written here.**

```bash
awk '/^## Terms/{f=1} /^## Expectations/{f=0} f' clients/<id>/brief.md
```

The `invoice:` notes lines for this `id`, for the reference, the amount, the raised date, the due date, the route and the current state.

The `buyer` and `screen_flags` notes keys. `screen_flags` changes where the ladder starts and the next section says how.

`billing_contact` and `invoice_route` from the `## Intake` block.

Nothing from `PRACTICE.md`. This skill does not need the offer, the rate card or the capacity model.

## Step 0 - Before the first rung, check it is actually unpaid

Most invoices that look ignored were never processed. Three causes account for nearly all of it and all three are your side of the line.

| Check | Why it stops the ladder before it starts |
| --- | --- |
| Was it submitted to `invoice_route`? | A portal invoice that was emailed instead does not exist. Nobody will tell you. |
| Does the purchase order number on the document match the one they raised? | A one-digit mismatch is a silent rejection in most accounts payable systems |
| Is the entity on the invoice the one in `legal_entity`? | The group pays for the subsidiary and the subsidiary's name on the document routes it nowhere |

Run these three before rung 1, every time. Sending a chase for an invoice you never submitted is the single fastest way to lose the standing you need at rung 3.

## Where the ladder starts

Usually at rung 1. Two things move it.

**If `screen_flags` contains "payment terms raised before scope"**, start at rung 2 and skip nothing after it. `contract` already gave this client a hard suspension date rather than a discretion, precisely because `screen` saw this coming weeks earlier. The flag fired for this moment.

**If this is the second unpaid invoice from the same client**, start at rung 2 and set the rung 5 decision date at the same time you send it. A single late invoice is administrative. A pattern is a decision about the engagement, and it should be made early rather than at the point where three invoices are outstanding and walking away costs a quarter's revenue.

## The ladder

Timing below uses working days and one contract-derived date. Let **S** be the suspension day: the due date plus the number of days past due named in `## Terms`. Fourteen days is a common line and yours is whatever your contract says.

### Rung 0 - five working days before due. The one that removes half the chasing.

Not a chase. A confirmation, sent while everything is still friendly, to the billing contact.

> Hello <name>. Invoice <ref> for <amount> is due on <date>. It went to <route> on <date> against PO <number>. Is there anything you need from me to get it scheduled?

This rung exists because the question "is there anything you need from me" is answerable in ten seconds and surfaces the missing purchase order, the wrong entity and the unsubmitted portal file while there is still time. Practices that send rung 0 chase far less often than practices with better chase wording.

### Rung 1 - due plus 3 working days. Soft, and it assumes a slip.

To the billing contact only. Not the buyer.

> Hello <name>. Invoice <ref> for <amount> was due on <date> and I do not think it has come through yet. If it has crossed with me, ignore this. If it needs anything from my end, tell me what and I will send it today.

Short, no apology, no explanation of your cash position. The offer to fix something is what makes it easy to reply to.

### Rung 2 - due plus 10 working days. Facts, and a request for a date.

To the billing contact, buyer copied. The copy is the escalation and it does not need to be announced.

> Hello <name>, copying <buyer> for visibility. Invoice <ref>, <amount>, due <date>, now <n> days outstanding. Submitted to <route> on <date> against PO <number>. Could you tell me which stage it is at and the date it is scheduled for payment?

**Asking for a date is the whole move.** "Please pay this" can be acknowledged without anything changing. "Which date is it scheduled for" cannot be answered without somebody opening the system, and once a date has been given to you in writing it becomes something they are managing rather than something you are asking for.

### Rung 3 - three working days before S. The notice, not the suspension.

To the buyer directly, not to accounts. This is the first rung the person who hired you has to read.

> Hello <buyer>. Invoice <ref> is <n> days past due. Under our agreement, work pauses at <n> days past due, which falls on <date>. I would rather not pause it and I do not need to if I have a payment date before then. Who is the right person for me to be speaking to?

Three properties, and all three are deliberate. It states the clause as a fact rather than a threat, because the clause is a fact and they signed it. It gives a date. It offers a way out that costs them nothing. Nobody who can pay you reads this and does nothing.

If the reply is a payment date, accept it, record it, and set the rung 4 date to that date plus three working days. A date that is missed once is not a date.

### Rung 4 - S. Work stops. This is the rung practitioners avoid.

**Stop working. On the day. Not the week after, not once the current piece is finished.**

> Hello <buyer>. As set out in our agreement, I have paused work on <engagement> from today while invoice <ref> is outstanding. Nothing is lost - <what is safe and where it is>. I will restart within <n> working days of payment clearing, and I will send you a revised date for <the next milestone> at that point.

Then actually stop. Clear the sessions from the calendar. Do not answer the substantive questions that arrive over the following week, and do not do the one small thing that would be rude to refuse.

Two reasons this is not optional.

**A suspension you do not enforce teaches the client that the clause is decorative**, and the clause is the only leverage a solo practice has. Once it has been shown to be soft it cannot be re-hardened with the same client.

**Continuing to work makes the invoice a matter of opinion.** While you are still delivering, the unpaid amount is a live question about whether the work is worth it. The moment work stops, the unpaid amount is a fact about their process, and their process is something their own finance function is embarrassed by. You want to be on the second side of that line.

The reason people do not do it is that suspension feels like an escalation against a person they like. It is not. It is the administrative consequence of a clause written months ago by both of you, on a calm day, for exactly this. Say it warmly and say it once.

`contract` clause 4 is where the number came from. If your contract has no suspension clause, this ladder ends at rung 3 with no teeth, and that is the thing to fix in the next contract rather than in this email.

### Rung 5 - a date you set at rung 4. The decision, and it is the last rung.

Set the date when you send rung 4. A working figure is 30 days after suspension, and yours should be a date you can hold. Write it into `due` on the pipeline row so `next` puts it in front of you.

On that date, pick one of three, in writing, and do not pick a fourth called waiting.

| Outcome | What it means | What it costs |
| --- | --- | --- |
| **Payment plan** | Agreed in writing, with dates and amounts, and the first payment lands before work restarts | Slower money, engagement survives, relationship usually survives |
| **Formal recovery** | Letter before action, mediation, small claims, or a collections firm, depending on jurisdiction and amount | **A legal question. Take advice before the first letter.** It almost always ends the relationship and often the referral route with it. |
| **Write it off** | Close the engagement, record the loss, keep the baseline and the evidence, which are yours under the contract's evidence clause | The money, and nothing else. Frequently the cheapest of the three. |

Writing off is not failure and it is usually the rational answer below a threshold you should decide now, while no invoice is outstanding, rather than in the moment. The unrecoverable cost of pursuing a small amount is the weeks of attention it takes from work that pays.

Whichever you pick, one thing goes back upstream: **propose a line for the anti-ICP in section 3 of `PRACTICE.md`** describing the tell you now know about. That line is what makes this cost tuition rather than loss. `icp-define` owns section 3 and the user decides whether the line goes in.

## Update state

Append one `chase:` line per rung sent. The key repeats.

```
chase: INV-0114 - rung 2 of 5 (2026-09-14) - next rung 2026-09-22
```

On rung 4 only, write one `suspended:` line:

```
suspended: INV-0114 - work stopped (2026-09-22) - 14 days past due, clause 4
```

On the pipeline row:

- `next_action`: `WAITING: payment of INV-<NNNN>` at every rung. It stays `WAITING:` because the ball is genuinely with them, and `next` picks a `WAITING:` row back up the moment `due` passes, which is exactly the behaviour this needs.
- `due`: the date of the next rung. Always populated. A chase with no next date is not a ladder.
- `type` and `stage`: unchanged, including through suspension. A suspended client is still a client. Only a write-off at rung 5 moves the row, to `type: past`.

When the invoice is paid, append `invoice: <ref> - ... - paid (<date>)` per the `invoice` skill, set `next_action` back to the delivery action, and stop chasing the same day. Do not send a final note about how long it took.

## Output format

```
Chase: <id> - <organisation>

Invoice: INV-<NNNN>  <amount>  due <YYYY-MM-DD>  <n> days past due
Route checks: submitted <yes|no> / PO matches <yes|no|n a> / entity correct <yes|no>

Rung now: <n> of 5 - <the rung's name>
Sent to: <name, title>  Copied: <name, title | none>
Draft: drafts/<id>-<YYYY-MM-DD>.md

Suspension date: <YYYY-MM-DD> (<n> days past due, from the contract)
Rung 5 decision date: <YYYY-MM-DD | not set yet>

Next rung: <n> on <YYYY-MM-DD>
Next: read the draft, then send it. Nothing has been sent.
```

## Rules

- Never skip a rung upward to save time, and never repeat a rung because the next one feels hard.
- Never chase on a date you did not set in advance.
- Never send a chase before running the three checks in step 0.
- Never chase the buyer at rung 1. Accounts payable is not ignoring you and going over their head on day three costs you the relationship you need at rung 3.
- Never explain your own cash position, your mortgage or your other clients. It converts a process failure on their side into a favour on yours, and favours are optional.
- Never apologise for the invoice.
- Never threaten anything the contract does not already say, and never mention recovery, interest or legal action before taking advice.
- Never keep working past rung 4. This is the rule the whole skill exists for.
- Never raise the next scheduled invoice while this one is at rung 3 or beyond without deciding to, deliberately.
- Never send. Drafts go to `drafts/` and the user sends them. `ETHOS.md` principle 5.
- Never use an invoicing tool's automatic reminder feature to run this ladder. Rungs 3, 4 and 5 are judgement and a scheduler cannot make them.
- Never let a suspended engagement sit with no rung 5 date. Undated suspension is drift wearing a clause number.

## Judgement the user has to make, not you

- Whether the silence is a process failure or a signal that the client is unhappy. They are different problems with different answers and only the user has heard the tone of the last conversation.
- Whether to accept a payment plan, and whether to restart work before the first instalment clears. Restarting before it clears is usually the wrong call and is sometimes the right one.
- The write-off threshold. Decide the number now, while nothing is outstanding, because deciding it while owed the money produces a different and worse answer.
- Whether the buyer is personally embarrassed by their own finance function, which is common, and whether an offer to speak to their finance director on their behalf helps or humiliates.
- Whether formal recovery is worth it. That question needs a solicitor in the right jurisdiction, the contract in front of them, and an honest view of what the referral route from this client was worth.
- Whether the engagement survives this. Some do, entirely. Some are over at rung 3 and pretending otherwise costs another quarter.
