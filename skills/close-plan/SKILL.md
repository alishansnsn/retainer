---
name: close-plan
description: Build a dated mutual action plan naming who signs, what unblocks them and by when, then send it to them to correct - use when a proposal is out, a deal is stalling, or the user asks how to move something to signature.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# close-plan

Who signs, what unblocks them, by when.

The industry calls this a mutual action plan. The word doing the work is **mutual**. A close plan you keep to yourself is a forecast, and forecasts are how a pipeline fills with things that were never going to happen. The version you send to them, and ask them to correct, is a qualification instrument disguised as an administrative courtesy.

A prospect who will not correct a dated plan will not sign one. That is the finding, and it arrives weeks earlier than it otherwise would.

## Reads

The `decision` notes key from `discovery-debrief`, the proposal, the objections file, and `screen_flags`.

Nothing from `PRACTICE.md` except section 10 for the start date you can actually honour.

```bash
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

Section 10 matters here because a close plan with a start date you cannot staff is worse than no plan.

## Preconditions

1. `decision` names a person in `signs`. If it says `UNKNOWN` or "the leadership team", stop. The one action is a single question to the buyer, not a plan.
2. A proposal exists and has been sent, or is about to be.
3. They have shown interest in a specific option. A close plan built before anyone has expressed a preference is a plan for a decision nobody is making.

## The four questions

Every plan answers these four and nothing is written until all four have an answer or an explicit `UNKNOWN`.

**1. Who signs?** Exact name, exact title. Not a function, not a committee, not "procurement". If two people have to sign, both names, and which one goes first.

**2. What has to be true before they can sign?** This is the list nobody asks for and everybody has. Legal review. A procurement portal registration that takes three weeks. Insurance certificates. A budget line that does not exist until the next cycle. Another director's agreement. A board meeting on a fixed date. An approval threshold above which a different person signs.

Ask it plainly: *"Between agreeing this and starting, what has to happen at your end?"* Most buyers answer it in full, because it is a question about their own process rather than about the money, and nobody is defensive about their own process.

**3. What happens on day one, and what date is that?** A start date makes the decision concrete. "Week commencing the 8th, two days on site, and by the Friday you have the baseline numbers." A decision with a date attached to a real event is easier to make than one that resolves into an unspecified future.

**4. What is the date after which this is dead?** Every plan has one. Naming it is how you avoid a pipeline full of corpses, and it is the field practitioners refuse to write because it feels like giving up. It is the opposite. A kill date is what makes the other three dates mean something.

The kill date is derived, not guessed. Take the date driver from the debrief and work backwards through the steps in question 2. If they need it live before a November board paper, and the baseline takes two weeks, and procurement takes three, the last useful signature date is in early September, and the kill date is a fortnight after that.

## The plan

A table. Five to eight rows. Every row has an owner, a date and the thing it unblocks. Nothing else.

| # | Step | Owner | By | Unblocks |
| --- | --- | --- | --- | --- |
| 1 | Confirm which option | Them | 2026-08-07 | Everything |
| 2 | Send the FD the one-page summary | You | 2026-08-08 | Step 3 |
| 3 | FD confirms the margin baseline is available | Them | 2026-08-14 | Scope of week one |
| 4 | Vendor registration on the procurement portal | You | 2026-08-15 | Signature |
| 5 | Contract to legal | Them | 2026-08-18 | Signature |
| 6 | Signature | <name, title> | 2026-08-25 | Start |
| 7 | Two days on site, baseline recorded | Both | 2026-09-01 | The whole engagement |

**Kill date: 2026-09-08.** After that the November board paper cannot be hit and the reason for doing it now is gone.

Rules for the table:

- **Every row has one owner.** "Both" appears once, at the start of delivery, and nowhere else. A step owned by two people is owned by nobody.
- **More than half the rows are theirs.** If most steps are yours, you have written a delivery plan, not a close plan, and you are doing the buying for them.
- **Every date is a working day and a real one.** Not "week 3". Not "TBC".
- **The steps that fired as `screen_flags` get their own row.** If procurement appeared early in screening, procurement is a numbered step with a date, not a surprise in week four.

## Sending it

This is the part that makes it work and the part people skip.

Send it. In the body of an email, as a short list, not as an attachment. Then ask one question:

> "I have written down how I think this goes from here. Five lines. Have I got the dates and the people right, or is there a step I have missed?"

Three things happen and all three are useful.

- **They correct it.** Now you have their process, in their words, and a shared document. This is the best outcome and it is common.
- **They confirm it.** You have a dated commitment from a named person, which is not a signature and is much more than a hope.
- **They do not reply.** That is the qualification. A buyer who intends to sign will spend two minutes correcting the dates on their own process. One who will not is telling you something a cheerful follow-up call would have hidden for six weeks.

Never call it a mutual action plan when you send it. Internally it is a mutual action plan. To them it is five lines about who does what.

## Slippage

Slippage is data. Read it rather than absorbing it.

| What happened | What it means | What you do |
| --- | --- | --- |
| One date slips | Normal. Things move. | Reset it once. No comment. |
| The same step slips twice | The step is not real, or the owner cannot do it | Ask what is actually in the way. One question, direct, not a chase. |
| The same step slips three times | Dead | `type: declined`, reason `close plan stalled at step <n>` |
| A new approver appears | The decision map was wrong | Back to `discovery-debrief`, update `decision`, rebuild the plan |
| The kill date passes | Dead | `type: declined`, reason `kill date passed` |
| They ask to move the kill date | Alive, and the date driver changed | Rebuild the plan from the new driver. Once. |

The rule on the second slip is the one that matters. The instinct is to send an encouraging note. The useful move is a plain question: *"Step 3 has moved twice. What is actually in the way?"* Buyers answer that honestly, more often than not, and the answer is usually a person you have not met.

## Update state

While live:

- `stage`: stays `04`
- `next_action`: the next undone step. Prefix `WAITING:` if the owner is them.
- `due`: that step's date
- `last_touch`: the day the plan was sent
- Notes: `close_plan: proposals/<id>-close-plan-<YYYY-MM-DD>.md (<date>) - signature target <YYYY-MM-DD>`
- Notes: `kill_date: <YYYY-MM-DD>`

On signature, meaning countersignature and nothing less:

- `type`: `client`
- `stage`: `05`
- `next_action`: `Run welcome on <id>`
- `due`: the day after countersignature
- `value`: the fee actually signed, which may not be the option 2 figure
- Notes: `signed: <option name> - <fee> (<YYYY-MM-DD>)`

Then add the row to section 7 of `PRACTICE.md` with `Baseline recorded? no`, and add the fee basis. That `no` is deliberate and it is what `next` rule 8 fires on until the baseline exists.

**Step 7 of the plan is the handover.** Stage 05 is built and it runs in this order: `intake`, `contract`, then the signature this plan is about, then `welcome`, `expectations`, `kickoff`, and `baseline`. In practice `intake` and `contract` will already have run before step 6, because a contract has to exist before there is a signature.

the `baseline` skill is what captures the three measures written into the proposal, with their definitions and the attribution position, and writes them to `clients/<id>/ledger.md`. It derives its method from `playbooks/metered.md`, the section headed "Make the distance visible". The row does not leave stage `05` until that file exists and the measures are confirmed.

One skill writes the `prospect` to `client` flip and while a close plan is live that is this one. If a client signs with no close plan open, `contract` writes the same fields. The transition is documented in `.state/engagements.md`.

On death:

- `type`: `declined`
- `next_action`: `HOLD: declined - <reason>`
- `due`: `-`
- Notes: `declined: <reason> - stalled at step <n> (<YYYY-MM-DD>)`

## Output format

```
Close plan: <prospect-id> - <organisation>

Signs: <name, title>
Option in play: <name> - <fee>
Date driver: <one line, from the debrief>

Steps: <n> (<n> theirs, <n> yours)
Next step: <n> - <step> - <owner> - <date>
Signature target: <YYYY-MM-DD>
Kill date: <YYYY-MM-DD>

Slipped so far: <step numbers and how many times, or none>
Unknowns: <fields still UNKNOWN, or none>

File: proposals/<file>
Next: send it and ask them to correct it. Nothing has been sent.
```

## Rules

- Never write a plan where `signs` is a function rather than a person.
- Never write a plan without a kill date.
- Never write a plan where most steps are yours.
- Never use "TBC", "week 3", "end of the month", or "ASAP" in a date column.
- Never keep the plan to yourself. An unsent close plan is a forecast and forecasts flatter.
- Never chase a slipped step with encouragement. Ask what is in the way.
- Never reset a kill date more than once.
- Never mark a row `client` before the signature exists. A verbal yes is not a signature and pipelines built on verbal yeses are the reason quarters miss.
- Never let a dead row sit at stage `04` with a stale date. Mark it `declined` and let `progress` show the truth.

## Judgement the user has to make, not you

- Whether a slipped step is a real obstacle or an avoidance. They have heard the tone of the replies.
- Where to set the kill date. The arithmetic gives you a candidate. Only they know whether this client is worth holding a slot open past it.
- Whether to send the plan to the buyer or to the person who actually signs, when those are different people. Getting this wrong can embarrass the buyer, and an embarrassed buyer stops championing you.
- Whether to hold a delivery slot for a deal at step 3. That decision costs real money either way.
