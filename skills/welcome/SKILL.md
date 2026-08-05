---
name: welcome
description: Run the first 72 hours after signature on two emails and one page, scheduled in advance so none of it needs the practitioner - use straight after a contract is countersigned.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# welcome

The 72 hours after a signature are the most dangerous in the engagement, and the danger is not what people think it is.

The instinct is to prove the fee immediately. A welcome pack. A portal invitation. A methodology document. A "how I work" deck. A reading list. Every one of them is generous, every one of them is a cost imposed on the person who has just agreed to pay you, and together they set a precedent that lasts the whole engagement: *working with this person means material arrives.*

`ETHOS.md` principle 3 is the argument. Senior clients are saturated. Their scarce resource is attention and you have just been given a large amount of it, once, on trust. Spending it on a welcome pack is the most expensive thing you will do all quarter.

**The position this skill takes: two emails and one page, over 72 hours, and nothing else.**

That is not minimalism for its own sake. Every item below has to change what the client does in the next seven days. Nothing else qualifies.

## Reads

`clients/<id>/brief.md`, four fields: `sponsor`, `announcement`, `calendar_route`, `systems_access`.

The `signed:` key for the option name, the fee and the start date.

The proposal, one line only: the `Result` line of the option they signed. That sentence is the whole content of the confirmation email and it is already written.

Section 6 of `PRACTICE.md` for the cadence, so the calendar invite matches what was sold.

```bash
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
```

## Preconditions

1. The contract is countersigned. Not sent, not verbally agreed. Countersigned.
2. `clients/<id>/brief.md` exists with `calendar_route` and `sponsor` filled.
3. `expectations` has produced the one page, or is being run in the same sitting. The page is what the second email carries and there is no welcome sequence without it.

## The three items

Written at signature, scheduled at signature, and then untouched. That is what makes it run without you, which matters because the 72 hours after a signature is exactly when a solo practitioner is least available: they are finishing the previous engagement, or they are on the train back.

### Hour 0 to 2 - the confirmation

Six lines. Send it the same day, and the same day is not a nicety, it is the point.

What goes in, in this order:

1. The result, in the words from the proposal. Their sentence, not a summary of it.
2. The start date and the date of session one.
3. The one thing you need from them this week. One. Not a list.
4. What is attached and how long it takes to read.
5. Who to contact and how, in one line.

**Write it to be forwarded.** This is the single most useful instruction in the skill. Between signature and session one, the buyer is alone with a decision they have to defend internally to at least one person who did not want it. `intake` recorded that person as `internal_sceptic`. The confirmation email is the object the buyer forwards to them, and if it needs editing before it can be forwarded, it will not be forwarded and the sceptic will form their view from nothing.

So: no first-name informality that reads oddly to a stranger, no in-joke from the discovery call, no "great to have you on board". A stranger in the finance function should be able to read it and know what was bought, when it starts, and what it produces.

Use `announcement` from intake to pitch it. If nobody inside knows yet, the email says nothing that assumes they do.

### Hour 24 to 48 - the one page

The expectations page from `expectations`. In the body of the email, not as an attachment, because an attachment is a decision to open a file and half of them are not opened.

One page. Ten to fourteen lines. It says what they owe you and what you owe them, both directions, with numbers on it.

Nothing else goes in this email. No "some background reading". No "here is how I work".

### Hour 48 to 72 - the invitation and the access request

Two things, sent separately, to two different people.

**The calendar invite** for session one, to the sponsor, with the agenda in the body of the invite rather than attached. Six lines from `kickoff`. A meeting invite with an agenda in it gets prepared for. One without gets moved.

**The access request** goes to the person `intake` named as granting it, not to the buyer. This is the item practices get wrong and it costs them the baseline. The buyer cannot grant a system login, and forwarding it takes them four days, and by then session one is next week and the data owner has not started. Send it directly, name the buyer as the sponsor, and say the date it is needed by and why.

That is the third item. There is no fourth.

## What does not go in

The test for anything you are tempted to add:

> **Does this change what the client does in the next seven days?**

If no, it does not go. Applied honestly this removes nearly everything.

| Tempting | Why it does not go |
| --- | --- |
| A welcome pack or onboarding document | Nothing in it changes an action this week, and it establishes volume as the currency |
| A portal, workspace or shared drive invitation | A login they will use twice. Send files. |
| A methodology explanation | They bought a result. Explaining your method is a cost you charge them for the privilege of understanding you. |
| A "get to know your business" questionnaire | `intake` already ran. Asking twice is the failure that skill exists to prevent. |
| A reading list, article or book | The most well-meant load transfer in professional services |
| A shared messaging channel | It converts a defined cadence into unbounded availability, which is `ETHOS.md` principle 2 arriving through a side door on day two |
| A welcome video | Nobody has ever watched one |
| A logo, a folder structure, a colour-coded plan | Decoration reads as billable time spent on decoration |

The hardest one to resist is the shared channel, because clients sometimes ask for it. The answer that works: *"Email is better for this - it means I answer properly rather than fast, and you get a record. If something is blocking your team, phone me."* Then honour the response window in the expectations page, which is what makes the answer credible rather than a dodge.

## Running it without you

Three items, fixed content, scheduled at signature. None of the three needs a judgement made in the moment, which is deliberate, because the judgement you make on a Thursday evening between two engagements is the one that adds a welcome pack.

Write all three at once, into `drafts/<id>-welcome-<YYYY-MM-DD>.md`, as three clearly separated blocks with their send times. Then schedule them in whatever your mail client does. Nothing in this repo sends anything, and the scheduling is the user's hands on the keyboard.

If you are away for the whole 72 hours, the sequence still lands correctly. That is the test of whether this skill did its job.

## Update state

- `stage`: `05`
- `next_action`: `Run kickoff on <id>` if the invite is accepted, otherwise `WAITING: session one date from <sponsor>`
- `due`: the session one date, or today plus 3 days if it is not booked
- `last_touch`: the day the confirmation went out
- Notes: `welcome: drafts/<id>-welcome-<YYYY-MM-DD>.md (<YYYY-MM-DD>) - <n> of 3 sent`
- Notes: `access_requested: <system> to <name, title> (<YYYY-MM-DD>) - needed by <YYYY-MM-DD>`

The `access_requested` line exists so that `kickoff` and `baseline` can see whether the data will actually be there, and so `next` surfaces it when the date passes and nothing has arrived. It is the most common reason a baseline slips.

## Output format

```
Welcome: <id> - <organisation>

Result line: <the sentence from the proposal, verbatim>
Starts: <YYYY-MM-DD>   Session one: <YYYY-MM-DD or not booked>

  Hour 0-2    Confirmation, 6 lines, to <sponsor>          - forwardable: <yes|no>
  Hour 24-48  Expectations page, in the body, to <sponsor>
  Hour 48-72  Invite to <sponsor>, agenda in the body
              Access request to <name, title> - <system> by <YYYY-MM-DD>

Total sent to the client in 72 hours: 3 items, <n> words
Nothing else scheduled.

Considered and cut: <the things the user wanted to add, or none>

File: drafts/<id>-welcome-<YYYY-MM-DD>.md
Next: read them, then schedule them. Nothing has been sent.
```

The word count is on the output on purpose. If the three items together run past about 400 words, something has grown that should not have.

## Rules

- Three items in 72 hours. Not four. This is a limit, not a target, and it is the whole content of this skill.
- Never send a welcome pack, an onboarding document or a methodology explanation.
- Never open a shared channel in the first 72 hours. Offer email and a phone number.
- Never send the access request to the buyer. Send it to the person who grants access.
- Never attach the expectations page. It goes in the body.
- Never write the confirmation email so it needs editing before the buyer can forward it.
- Never ask a question in the confirmation email that `intake` already answered.
- Never fill silence with material. If session one is three weeks away, the correct number of extra emails is zero.
- Never send anything. Draft, schedule, and let the user press the button. `ETHOS.md` principle 5.

## Judgement the user has to make, not you

- Whether this particular client wants more contact than three items. A few genuinely do, and the honest way to find out is to ask in session one rather than to guess by sending more.
- Whether the sceptic gets their own note. Sometimes going round the buyer to reassure a doubter is the right move and sometimes it is a serious breach of the buyer's authority. Only they know which.
- What the one thing you need this week actually is, when there are three candidates. Picking the wrong one costs you a week.
- Whether to hold the calendar invite until the client has read the expectations page. Sending both together is faster and occasionally reads as a lot on the same day.
