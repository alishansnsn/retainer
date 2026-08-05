---
name: screen
description: Score a live prospect for fit and for nightmare-client tells before booking a discovery call, and decline the ones that fail - use when someone has replied, an enquiry has come in, or the user asks whether a lead is worth a call.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# screen

A discovery slot is the scarcest thing a solo practice owns. Section 10 of `PRACTICE.md` says how many selling hours there are in a week, and for most practices the honest number is four. Every discovery call is a quarter of that, gone, whatever comes of it.

This skill spends thirty minutes deciding whether to spend ninety.

**It is the stop valve for the whole Convert chain.** A decline here ends the row. Nothing downstream runs, no brief is written, no proposal is drafted, no close plan is opened. That is the point of it existing.

## Reads

Sections 2, 3 and 10 of `PRACTICE.md`. Section 3 is the anti-ICP and it is the first gate.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

Plus the prospect's row and its whole notes block: `buyer`, `blocker`, `route`, `signal`, `referred_by`, every `touch` line, `engine_log`, and the text of whatever they actually sent back.

Do not read sections 4, 5 or 8. Screening is not a pricing decision and reading the rate card here biases the score towards anything that looks expensive.

## Preconditions

1. There is a real reply, enquiry or introduction. Screening a prospect who has not spoken is guessing.
2. `buyer` is recorded with an exact title, or the reply itself establishes it.
3. `.state/quarter.md` has `open_slots` filled. The capacity rule below needs it.

## Gate 0 - the anti-ICP

Walk section 3 line by line against what you know. **One hit is a decline.** No score, no discussion, no exception for a slow quarter.

The whole value of an anti-ICP is that it was written when you were not hungry. Overriding it now is the precise failure it exists to prevent, and `icp-define` says so.

Record which line fired. If the same line fires three times in a quarter, the filter and the search grammar disagree and one of them is wrong. That is a finding for `icp-find`, not a reason to relax the filter.

## The fit score

Four axes, 0 to 3 each. Twelve is the ceiling.

**Budget evidence** - can they pay, on evidence, not on hope.

| Score | What you have |
| --- | --- |
| 3 | They named a number or a band, unprompted |
| 2 | They have bought something comparable before, and you can see it |
| 1 | The organisation is plainly the right size, nothing else |
| 0 | No evidence, or evidence they cannot |

**Authority** - is the person you are talking to the person who signs.

| Score | What you have |
| --- | --- |
| 3 | The buyer is the budget holder and said so |
| 2 | The buyer holds the budget for this line but has one approver |
| 1 | The buyer is a sponsor who has to build a case internally |
| 0 | Unknown, or the buyer is gathering options for someone unnamed |

**Trigger** - is something forcing this now.

| Score | What you have |
| --- | --- |
| 3 | The trigger from section 2 is happening to them, dated inside 60 days |
| 2 | A related event that makes the trigger likely inside two quarters |
| 1 | A general intention with no event behind it |
| 0 | You initiated it and nothing has changed at their end |

**ICP match** - how close to the profile that has actually worked.

| Score | What you have |
| --- | --- |
| 3 | Matches organisation type, size band and sub-sector |
| 2 | Matches two of the three |
| 1 | Matches one |
| 0 | Matches none and is here because they replied |

## The nightmare score

Real tells, weighted, all of them observable before you book anything. Add every one that fires. There is no ceiling and there does not need to be.

| Tell | Weight | Where you see it before the call |
| --- | --- | --- |
| Free work requested as a test | 3 | "Could you do a short audit first so we can see your thinking" |
| The first question is your day rate | 3 | Opening line of the reply or the enquiry form |
| The buyer is not the budget holder and cannot name who is | 3 | "I'd need to take this to the team" with no name attached |
| Three suppliers in this lane in two years | 3 | Public case studies, appointment notices, procurement records |
| The whole diagnosis is one named department's fault | 2 | The reply blames finance, or operations, or the last consultant, entirely |
| A previous supplier described as a disaster, with no self-implication | 2 | Nothing they did contributed, in their telling |
| Procurement is in the conversation before scope exists | 2 | A portal invitation, a vendor onboarding form, an NDA before a call |
| A proposal requested before a conversation | 2 | "Can you send me something with pricing" |
| Payment terms raised before scope | 2 | "We pay on 90 days" in the second message |
| They will not name what the problem costs, asked twice | 2 | Two attempts, two deflections |
| Urgency driven by a board date rather than the problem | 1 | The deadline is a meeting, not a consequence |
| More than four people copied on the first reply | 1 | A committee has formed before a scope exists |
| The role has changed hands twice in eighteen months | 1 | Filings or appointment notices |

Two of these deserve their weight explained, because people argue about them.

**Free work as a test** is a 3 because it is not a test, it is the first negotiation. A practice that does the sample audit has established that its diagnosis is free and that the paid part is the writing up. Every fee conversation after that starts from there. The correct answer is a paid short engagement, or nothing.

**Three suppliers in two years** is a 3 because the common factor in three failed engagements is not three suppliers. Sometimes it genuinely is bad luck, and you find that out by asking what they think went wrong, but the base rate says otherwise and the base rate is what a score is for.

## The decision rule

Apply in order. First match wins. Do not average, do not blend, do not talk yourself past a line.

| Condition | Decision |
| --- | --- |
| Any anti-ICP line fired | **Decline.** Gate 0. |
| Nightmare 6 or more | **Decline.** Whatever the fit score says. |
| Fit under 6 | **Decline.** A pleasant prospect who cannot buy is still a spent slot. |
| Nightmare 3 to 5 and fit 8 or more | **Proceed, with conditions.** Name the two conditions in writing before the call. |
| `open_slots` is 0 and fit under 10 | **Park.** `HOLD:` with a date, not a decline. You have nowhere to put them. |
| Otherwise | **Proceed.** |

**Proceed with conditions** means you write the conditions down and send them, in one line each, before the call happens. Two examples that work:

> "Before we book it, two things. Is there a budget already allocated for this, or would it need to be found? And who else has to be comfortable with the decision?"

If either answer is bad, you have saved ninety minutes with two questions. If both are fine, the nightmare score just got smaller and you go in knowing more than you did.

**Park** is not a soft decline. It is an honest capacity statement with a date on it, and it beats running a discovery call you cannot deliver against.

## How to decline

Do it the same day and do it in four lines. A decline that arrives late, or wrapped in an explanation, does more damage than the decline itself.

```
Thanks for coming back to me.

I don't think I'm the right person for this one - the work I do sits with
owner-managed manufacturers above about USD 40m, and the fit isn't close
enough for me to be useful.

One thing that might help anyway: the changeover figure is the one I'd look
at first, and any decent industrial engineer can cut that for you without
outside help.

Good luck with it.
```

Four rules for the decline:

1. **Never explain the score.** Nobody benefits from hearing they scored 7 on a nightmare axis.
2. **Give one reason and make it structural.** Size, sector, scope, capacity. Never a judgement about them.
3. **Leave one useful thing behind.** It costs a sentence and it is the difference between a closed door and a person who remembers you well.
4. **Do not offer to stay in touch** unless you mean it and will act on it.

## Update state

**On decline:**

- `type`: `declined`
- `next_action`: `HOLD: declined - <structural reason>`
- `due`: `-`
- `last_touch`: today
- Notes: `screen: fit <n>/12, nightmare <n> - decline (<YYYY-MM-DD>)`
- Notes: `screen_flags: <the tells that fired, comma separated>`
- Notes: `declined: <reason, and the anti-ICP line if that is what fired> (<YYYY-MM-DD>)`

The chain stops here. Do not write a brief, do not draft a proposal, do not leave a `next_action` that someone will pick up in three weeks.

**On proceed:**

- `stage`: `04`
- `next_action`: `Run discovery-prep on <id>`
- `due`: today plus 2 days, and before the call date
- `last_touch`: today
- `value`: expected fee from section 5, or `-` if you genuinely do not know yet
- Notes: `screen: fit <n>/12, nightmare <n> - proceed (<YYYY-MM-DD>)`
- Notes: `screen_flags: <the tells that fired, even on a proceed>`

`screen_flags` is carried forward on a proceed for a reason. `objections` derives from it, and `close-plan` uses it to work out where this will stall. A tell that fired and did not stop the deal is still the most likely place the deal breaks.

**On park:**

- `next_action`: `HOLD: no slot until <YYYY-MM-DD>`
- `due`: the date a slot opens
- Notes: `screen: fit <n>/12, nightmare <n> - parked, no capacity (<YYYY-MM-DD>)`

## Output format

```
Screened: <prospect-id> - <organisation>

Fit: <n>/12
  budget <n> - <one line of evidence>
  authority <n> - <one line>
  trigger <n> - <one line>
  ICP match <n> - <one line>

Nightmare: <n>
  <tell> (<weight>) - <where you saw it>
  <tell> (<weight>) - <where you saw it>

Anti-ICP: <clear, or the line that fired>
Slots: <n> open

Decision: <proceed | proceed with conditions | park | decline>
Reason: <one line, the rule that fired>
Conditions to send first: <the two questions, or none>

Next: <run discovery-prep on <id> | send the decline | nothing, row is parked>
```

## Rules

- Never skip gate 0 because the fit score looks strong. That combination is the exact shape of every engagement people regret.
- Never lower a weight because you like the prospect.
- Never proceed on a nightmare score of 6 or more by promising yourself you will manage it. You will not, and it will cost more than the fee.
- Never screen without the reply text in front of you. The tells live in the wording, not in the summary.
- Never score budget on the organisation's revenue alone. Large organisations refuse small invoices constantly.
- Never leave a declined row without a reason. The reason is what makes the next quarter's screening faster.
- Never delete a declined row. `icp-find` reads them so it does not resurface the same organisation.
- A referred prospect gets the same screen as a cold one. A warm route raises the fit score by moving `authority` and `trigger` up on real evidence, and it does nothing at all to the nightmare score.

## Judgement the user has to make, not you

- Whether a tell is genuinely present or is a bad day in an email. Read the wording again before scoring a 3.
- Whether "three suppliers in two years" is a market with a hard problem or a client nobody can satisfy. Asking them is allowed and their answer is informative either way.
- Whether to override a park when a prospect is unusually good. The honest version of this is deciding which existing client gets less, and only they can decide that.
- Whether a decline is worth the one useful thing left behind. Sometimes it is not, and four lines becomes two.
