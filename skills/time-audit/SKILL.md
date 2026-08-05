---
name: time-audit
description: Rank the practice's manual tasks by hours consumed and by what automating each one would return, with a payback period on every line and the relationship work explicitly excluded - use when the week is full of things that are not the work, or before deciding to build or buy anything.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# time-audit

The premise, and it is the reason this skill exists at all:

**Administration commonly consumes something like a third to a half of a solo practitioner's working week.** That is the target. It is a large enough share that halving it is worth more than almost any change to how the delivery itself is done, and it is made of tasks that are dated, repetitive and dull, which is exactly the profile that automates well.

**Treat the third-to-a-half as a working figure, not a finding about you.** It is a starting hypothesis, offered so the first measurement has something to disagree with. Your practice's number is whatever two weeks of honest recording says it is, and that number replaces this one permanently. Every other figure in this file works the same way.

**The relationship work is explicitly not the target.** The discovery call, the first message written by hand, the referral ask, the difficult conversation about an unpaid invoice, the judgement about which of three options a client should take. Those hours are the product. Automating them removes the only thing a client is buying, and a practice that has automated its relationship work has efficiently arrived at having nothing to sell. `ETHOS.md` principle 2 is the adjacent argument and it applies here with the sign reversed: the answer to a full week is not more output, it is less administration.

## Reads

Section 6 of `PRACTICE.md` for the delivery model and time per client, and section 10 for hours available.

```bash
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

The most recent `capacity-*.md`, which holds the non-billable block this skill is trying to shrink.

```bash
ls -1 capacity-*.md | tail -1
```

`.state/engagements.md` for how many clients and prospects are actually generating the administrative load, since most of it scales with row count rather than with revenue.

Nothing else. This skill does not need the offer, the rates or the client history.

## Step 1 - Measure, and be honest about the weaker method

**Two weeks of recording, in fifteen-minute blocks.** Not a recollection. People routinely mis-estimate where their week went, usually in the direction of remembering the work they enjoyed and forgetting the twenty minutes spent four times a week on something small.

Two weeks rather than one, because a solo practice's week is not representative. Invoicing lands once a month, chasing lands unpredictably, and a single week will either miss both or be dominated by one.

**The weaker method, when two weeks is not going to happen:** reconstruct from the calendar, the sent mail folder and the file system, over the last month. Meetings are recoverable in full. Everything between meetings is not, and reconstruction consistently under-counts the small repeated tasks, which are precisely the ones this skill is looking for. If you reconstruct, mark every figure `reconstructed` and expect the administrative total to be an underestimate.

If your invoicing tool tracks time, use it for this and only for this. It is a capacity and audit instrument. Nothing it produces goes anywhere near a client, a proposal or an invoice line.

## Step 2 - Four categories, and only one of them is the target

| Category | What it is | Automate? |
| --- | --- | --- |
| **Delivery** | The work the client is paying for | No. This is the product. |
| **Relationship** | Discovery, the handwritten message, referral asks, the renewal conversation, the awkward one about money | **Never.** See above. Prepare it, template the structure, and write every one by hand. |
| **Administration** | Invoicing, chasing, scheduling, filing, expenses, bookkeeping, data entry, moving the same fact between three places | **Yes. This is the whole target.** |
| **Own-practice** | Positioning, writing, keeping the network warm, this audit | Partly. The research and assembly automate. The thinking does not. |

The line between relationship and administration is not where people expect it. Booking the discovery call is administration. Preparing for it is own-practice work that partly automates, which is what `discovery-prep` does. Being in it is relationship work and it is untouchable.

## Step 3 - Rank, with a payback period on every line

For each administrative task:

```
hours saved per month  =  hours per month  x  automatable share
payback in months      =  one-off setup hours  /  hours saved per month
```

Three inputs and the third is the one people get wrong. **Automatable share is rarely 100 per cent.** Invoicing automates to maybe eighty per cent, because somebody still has to read the evidence page before it goes. Chasing automates to about forty per cent, because rungs 0 to 2 are template and rungs 3 to 5 are judgement. Scheduling automates high. A task where the automatable share is under a third is usually a task to eliminate or accept rather than automate. All of these are working figures and yours will differ.

Then rank by hours saved per month, not by payback. A three-month payback on twelve hours a month beats a one-month payback on one hour a month, every time, and the second one is what people build first because it is easy.

Three rules that decide more of the outcome than the arithmetic:

**Do not automate anything under an hour a month.** Setup, maintenance, and the cost of discovering it broke will exceed the saving over any horizon you care about. Accept it, batch it, or stop doing it.

**Ask whether it should stop before asking how to automate it.** For every task on the list, the first question is what happens if it simply does not get done for three months. A surprising share of a solo practice's administration is a habit inherited from an employer with a finance department. Eliminating a task returns 100 per cent of its hours for zero setup, and it is the only move on this page with an infinite return.

**The task to automate first is the boring one with a date on it, not the annoying one.** Annoyance is a bad ranking signal. It tracks how a task feels rather than how long it takes, and the genuinely expensive tasks are usually mild and frequent rather than infrequent and irritating.

## Step 4 - Count the risk, not just the saving

Every automation has a failure mode and the cost of the bad ones is not measured in hours.

| Failure mode | Example | What it costs |
| --- | --- | --- |
| **Fails silently** | An invoice that is generated and never submitted to the portal | Weeks, invisibly. `chase` step 0 exists because of this. |
| **Transmits without a human** | A scheduled payment reminder to a client | The relationship, occasionally, and it is unrecoverable. `ETHOS.md` principle 5. |
| **Is wrong at scale** | A template that carries the wrong entity name onto forty invoices | Rework plus credibility |
| **Needs more maintenance than it saves** | Anything with three moving parts and a credential that expires | More than it ever returned |

**Anything that transmits to a client stops at a draft.** That is not a preference in this repo, it is the boundary everything else is built on, and it means a chase sequence, a reminder schedule and an auto-send rule are all off the table regardless of how many hours they would save. `INTEGRATIONS.md` draws the same line for every tool in it.

Score each candidate on all four and drop anything that scores badly on the second, whatever it saves.

## Step 5 - What this system already automates

Before building anything, check what is already sitting in `skills/`. A task on the list that a skill already covers has a setup cost of zero.

| Administrative task | Already covered by |
| --- | --- |
| Working out what to do next | `next` |
| Assembling the whole board | `progress` |
| Prospect research and buyer identification | `icp-find`, `enrich` |
| Watching for trigger events | `signal-watch` |
| Sequencing follow-up touches and stopping at four | `follow-up` |
| Assembling the pre-call brief | `discovery-prep` |
| Building the contract from the proposal | `contract` |
| Raising an invoice with its evidence page | `invoice` |
| Deciding which chase rung is due today | `chase` |
| Three revenue numbers and the ageing | `revenue` |

The remainder, after that table, is the honest build list. It is usually much shorter than the raw audit suggested.

## Output format

```
Time audit - <YYYY-MM-DD> - <measured over <n> weeks | reconstructed>

WEEK           <n> hours recorded
  Delivery     <n>h  <n>%
  Relationship <n>h  <n>%   <- not a target
  Admin        <n>h  <n>%   <- the target
  Own-practice <n>h  <n>%

Working hypothesis was a third to a half in admin. Yours is <n>%.
That number now replaces it.

RANKED - administration only, by hours saved per month

| Task | h/mo | Auto share | Saved h/mo | Setup h | Payback | Risk | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| <task> | <n> | <n>% | <n> | <n> | <n> mo | <the failure mode> | build / already covered by <skill> / eliminate / accept |

Already covered by an existing skill: <n> tasks, <n>h/mo
Eliminate rather than automate: <n> tasks, <n>h/mo
Build: <n> tasks, <n>h/mo saved for <n>h of setup
Below the one-hour floor, accepted: <n> tasks

Total recoverable: <n> hours a month
Where it goes: <delivery | selling | not working>

Not targeted, deliberately: <the relationship hours, listed>

File: time-audit-<YYYY-MM-DD>.md
```

The last line before the file path is not decoration. Recovered hours that are not assigned to something are absorbed within a month and the audit reads, a quarter later, as though nothing happened.

## Update state

Write the report to `time-audit-<YYYY-MM-DD>.md` in the working directory, alongside `capacity-*.md`.

Then propose, for the user to apply, an updated administration figure in the non-billable block of the next `capacity` run. The two files are joined at that number: `capacity` takes administration as an input and this skill is the only thing that measures it.

This skill writes no notes keys and does not touch the pipeline.

## Rules

- Never rank by how annoying a task is.
- Never present the third-to-a-half figure, or any share in this file, as a fact about the user's practice. It is a hypothesis their measurement replaces.
- Never recommend automating anything in the relationship category, at any hours figure.
- Never recommend anything that transmits to a client without a human pressing send.
- Never recommend automating a task before asking what happens if it stops.
- Never recommend building something a skill in this repo already does.
- Never automate a task under an hour a month.
- Never treat a reconstructed audit as equivalent to a measured one. Mark it and say the administrative total is probably low.
- Never let a time figure produced here reach a client, a proposal, an invoice or a contract. It is an internal instrument. `capacity` says the same thing for the same reason.
- Never report recovered hours without saying what they get spent on.
- Never count delivery hours as a candidate for automation. That is the product.

## Judgement the user has to make, not you

- Which tasks are genuinely relationship work. The boundary moves by practice, and a practitioner who classifies too much as relationship work protects a comfortable week, while one who classifies too little automates away the reason clients stay.
- Whether a task should stop entirely. Only they know what it was originally for and whether anyone still needs it.
- Whether the setup hours estimate is real. It is almost always higher than the first guess, and doubling it before computing payback is a reasonable habit.
- Where the recovered hours go. Delivery, selling, or not working. All three are legitimate answers and the third is the one people never choose deliberately.
- Whether the audit is worth repeating. Once a year is usually enough. A practice auditing its own time quarterly has found a new administrative task.
