---
name: end
description: Close an engagement so the client keeps the method, you keep the provable result and the relationship becomes an advocate - covers a planned close, a client you are firing and a client who fired you.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# end

Most engagements do not end. They fade. The last session happens without anyone calling it the last session, the final invoice goes out, replies get slower, and four months later you notice you have not spoken.

A faded ending costs three things, all of them expensive. The final re-cut never happens, so the result stays unprovable and the rung stays where it was. The handover never happens, so the method leaves with you and the client's improvement decays. And the referral never happens, because there was no moment to attach it to.

A clean ending is worth more than the last month of the engagement. It is also the cheapest new business in the map: a past client with a provable result is the highest-yield row in `.state/engagements.md`, and the `referral-ask` skill is what spends it.

**The order in this file is the whole method. Evidence, then handover, then the conversation, then the referral, and access comes off last.**

## Reads

`clients/<id>/ledger.md` in full. The measures, the definitions, the `## Re-cuts` table, and `## Attribution` as written in week one.

`clients/<id>/brief.md`: `confidentiality`, `sign_off_function`, `data_owner`, `measure_source`, the `ends:` line, and the `## Terms` block for notice, payment timing and the quiet clause.

`clients/<id>/sessions/`, all of it, for the decision log and what they said over time.

The row and notes block: `renewal`, `risk`, `expansion`, `change`, `expectation_break`, `renewal_risk`, `signed`, `baseline`, `attribution`.

`clients/<id>/contract/` for the notice terms and the baseline and evidence clause, which is the clause that says the measures remain yours to use on the confidentiality terms already agreed.

Sections 4, 7 and 8 of `PRACTICE.md`.

```bash
awk '/^## 7\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

## Preconditions

1. The row is `type: client`. A prospect that went away is `declined` and that is a different thing entirely.
2. You know which of the four endings this is. Step 1.
3. Data access is still live, or you know exactly how long it will be. Everything in step 2 depends on it and access is the thing that disappears first.

## Step 1 - Which ending is this

Four kinds. They share the handover and they differ in almost everything else.

| Ending | What happened | Referral available? |
| --- | --- | --- |
| Completed | The result was delivered and the engagement was always going to finish | Yes, and this is the strongest version |
| Not renewed | The term ended and neither of you took it further | Usually yes, if the result is provable |
| Ended by us | You are firing the client | No |
| Ended by them | They fired you | No |

Write the answer down before you do anything else, because it decides the conversation, the referral and what goes in the notes. And be honest about which one it is. "Completed" written over an ending that was really "not renewed" is a small lie you will find in your own records in two years, at the moment you are trying to work out why a pattern keeps repeating.

## Step 2 - The final evidence pack, first, while access is live

**Do this before the offboarding conversation and before anything is announced.** The single most common way a practice loses a result is that access is revoked on the last day and the final re-cut was never run. Access goes within days of an ending and sometimes within hours, and no amount of goodwill gets a former supplier back into a finance system.

One page, built from `clients/<id>/ledger.md`. Six parts.

1. **The three measures, then and now**, on identical definitions, with the `Cut identical?` answer for each. A measure that could not be re-cut on the same cut is reported as not comparable. Say so plainly. An honest gap in a pack is worth more than a number their finance function would not recognise, because the number gets checked and the gap does not.
2. **The attribution position as written in week one**, quoted, not rewritten. Then what you claim inside that ceiling and what you do not.
3. **The state measure, then and now.** The same question asked of the same roles, their words both times, side by side. This is the part that gets repeated internally after you have gone.
4. **The sign-off.** Who confirmed the closing numbers and in what function, from `sign_off_function`. A number their own finance or operations function signed is a different object from one you calculated, and `playbooks/metered.md` explains what it is worth on the ladder.
5. **The confidentiality position**, in full, from intake: whether you may name them, publish the number, or use it anonymised. Written on the pack so that in eighteen months you do not have to remember.
6. **What is not proven**, named. There is always something.

Then the pack produces one more thing, and it is the reason the pack exists:

**A row for section 8 of `PRACTICE.md`.** Claim, client or "anonymised", number, dated, source, publishable yes or no. Section 8 is read by `proposal` to set the rung the whole practice can quote at, by `objections`, and by the `referral-ask` skill at its first gate. **Without that row, the referral ask is blocked and this ending produced nothing durable.** Propose the row, with the source and the date, and let the user put it in - nothing in this stage writes a number into section 8 without a source and a date, ever.

File the pack at `clients/<id>/close-<YYYY-MM-DD>.md`. Never delete a client directory when an engagement ends, which is a rule in `clients/README.md` and the reason stage 07 still works years later.

## Step 3 - The handover

Five things. The test for all five is one sentence: **can they re-cut the measures and run the method without you?**

That test sounds like it gives away the shop. It does the opposite. A number that stays true after you leave is a number they keep repeating, and a method they can run is a result they attribute to the engagement rather than to your presence. A client who needs you to sustain the improvement is a client who eventually resents the improvement.

1. **The measure definitions.** All six parts each, in a file they own, with the source system and the report named. If they can produce the number themselves next year, the result survives a change of buyer.
2. **The decision log.** What was decided, by whom, why, and **what was ruled out**. The ruled-out list is the valuable half and the half everyone omits. It is what stops a new hire reopening a settled question in month three and undoing the thing you were paid for.
3. **Open items, with named owners and dates.** Anything with no owner is closed, not handed over. A handover document full of ownerless intentions is a list of things that will not happen with your name at the top.
4. **What to watch, with a tripwire on each.** Two or three measures that will move first if it slides back, and the number that means act. This is the part clients remember and quote, and it is the reason they call you rather than someone new.
5. **Access.** Theirs to revoke, and you tell them in writing which systems you had, so it gets done. Never let a client discover six months later that your login still works. Do this after the pack, never before.

What the handover is not: a portal, a repository, a shared channel that stays open, or "I am always here if you need anything". A standing open door is unpaid work and it is the last place the hour comes back into a relationship you spent a year getting off the hour. If they want continued access, that is a named offer with a fee, priced by `proposal`.

## Step 4 - The offboarding conversation

Thirty minutes, scheduled, and it is not a thank-you meeting. Four questions, and you write the answers down verbatim.

**1. "What changed that you would not have expected?"**

The case note material, in their words. The answer is usually not the thing you were hired for, and the gap between what you sold and what they valued is the most useful positioning input you will get all year. It belongs in section 4 thinking and in `icp-define`.

**2. "What did I do that was not worth it?"**

The only question in this system that improves your offer, and the only time anyone will tell you honestly where you over-delivered. Ask it plainly, take the answer, and **do not defend it**. One sentence of acknowledgement, then write it down. Half the practices reading this are giving away a deliverable nobody has read since the engagement started, and this is the question that finds it. `ETHOS.md` principle 2 is the theory. This is the measurement.

**3. "If this came up again in two years, what would make you call me rather than someone new?"**

The route back, in their words, which is worth more than any version you would write yourself. It also tells you, sometimes uncomfortably, exactly what they think they bought.

**4. "Who else has this problem?"**

**Only if you are not in the same conversation as an invoice, and only if the ending is completed or not renewed.** Otherwise it waits. See step 5, which is the rule and not a preference.

Two things not to do in the room. Never present the final invoice and these questions in the same meeting, because every answer you get will be shaped by the number on the table. And never ask for a testimonial in the meeting. Ask afterwards by email, with the sentence they already said written out for them to correct, which is the same move `baseline` uses for confirmation and it works for the same reason.

## Step 5 - The referral, and its timing

**A client who ends becomes an advocate. `referral-ask` is the downstream skill and this is the handover.**

the `referral-ask` skill owns the ask and its timing rules win over anything in this file. Two of them apply directly here:

- **Its gate 2** blocks an ask inside a live commercial conversation. A final invoice is a live commercial conversation.
- **Its "wrong moment two"** is the final invoice, in as many words, and the fix it names is the month after the close, attached to the evidence note, when there is no invoice in the room.

So `end` does not ask. It sets the date and hands over.

- `next_action`: `Run referral-ask on <id>`
- `due`: the close date plus 30 days
- Notes: `advocate: yes - referral-ask due <YYYY-MM-DD>`

No prefix on the action, deliberately, so `next` surfaces it when the date arrives rather than parking it forever. This is the one place in the map where a `past` row is supposed to come back into the working queue, and a `HOLD:` here is how a practice quietly loses its best channel.

The ask is stronger then than at any point during delivery, because the pack from step 2 is the attachment and gate 1 of `referral-ask` is satisfied by the section 8 row it produced.

**Set `advocate: no` when any of these is true:**

- The ending was `ended by us` or `ended by them`
- The confidentiality position forbids naming them and the anonymised version has nothing in it
- No section 8 row exists, because no measure could be re-cut

Then `next_action`: `HOLD: past client - no referral ask, <reason>` and `due`: `-`.

After the ask has run, `referral-ask` writes its own `referral_ask:` key and its gate 3 sets the frequency: not again for six months. Park the row then, not now.

## Step 6 - Ending badly

Two versions, and they are not symmetrical.

### A client you are firing

**The evidence you should already have.** Three or more `expectation_break` occurrences on the same expectation. A change note declined and the work requested anyway. Payment past the suspension line more than once. The working team treated in a way you would not accept from an employer. One of these is a conversation. Three is an ending, and if you are reading this you probably had the evidence a quarter ago.

**How.** Notice exactly as the contract defines it, from `clients/<id>/contract/`. Finish the current cycle. Take on nothing new from the day you decide. Hand over the same full pack as any other ending, because the handover is about your standards rather than about them.

Say it once, in two sentences, and do not itemise:

> "I am not going to renew, and I would like to close at the end of the current cycle. The handover will be complete and the measures and definitions are yours."

A list of grievances invites a rebuttal, a rebuttal invites a negotiation, and you do not want the negotiation. You want the ending. If they ask why, one honest sentence about the pattern, no examples, no second sentence.

**Never fire a client by degrading service until they leave.** It costs the evidence, the reference and the only thing you genuinely own, which is your own judgement about who to work with.

**Then learn it.** Write the pattern down in one line while it is fresh, and raise it the next time `icp-define` runs, because section 3 is the anti-ICP and `icp-define` is the only skill that writes it. A client you fired and did not learn from is a client you will sign again in a slower quarter, and you will recognise them in month two.

`advocate: no`. And no ask, ever, on this ending.

### A client who fired you

**The first hour: nothing.** No reply that argues, no reply that negotiates, no reply at all. Acknowledge, and stop.

Then, in this order, and the first one has a deadline measured in hours.

**1. Protect the evidence today.** Re-cut everything you can while access is live. Access usually goes within days and often immediately. This is the only step in the whole file with an urgent clock on it, and it is the one that decides whether a lost engagement leaves you with a provable result or with a story.

**2. One question, asked once, plainly.** *"So I get it right next time: what should I have done differently?"* Not an appeal, not a request to reconsider, no offer attached. Some will answer honestly, and that answer is worth more than the fee you lost. Ask once. Never twice.

**3. Read the contract, not the mood.** Notice period, fees due, the quiet clause if it applies, and the baseline and evidence clause, which says the measures recorded to date remain valid and remain yours on the confidentiality terms already agreed. the `contract` skill puts that clause in on day one for exactly this day.

**4. Never discount the final invoice to end it warmly.** A discount here is read as an admission, it will be repeated to their next supplier, and it will find its way back to somebody you are pitching. The work was done. Invoice it.

**5. The post-mortem, in writing, for you.** Put the last three `risk` scores next to what actually happened. If the score was green all the way to the ending, the signal set missed something, and the fix is to add the signal you can now name. That is the only mechanism by which `risk` gets better, and it only works if you write it down in the fortnight when you still remember.

And one honest allowance: sometimes it is not about you. The sponsor left, the budget went, the company was sold. Record which one, because the pattern only appears across several endings and you cannot see it from inside one.

`advocate: no`.

## Update state

- `type`: `past`. **Never `declined`.** `declined` means a row that never became a client, and `icp-find` and `screen` read it as an exclusion when they build lists. A past client filed as `declined` is removed from precisely the work where they are worth the most.
- `stage`: stays `08`. A past client's stage is the one it ended at, and `progress` reads it that way.
- `next_action`: `Run referral-ask on <id>`, or `HOLD: past client - no referral ask, <reason>`
- `due`: close date plus 30 days, or `-`
- `last_touch`: the offboarding conversation date
- `value`: unchanged. Leave the fee of the term that ended. A zeroed row hides what the relationship was worth and every later read of this file wants that number.
- `signal`: leave whatever is there. It becomes useful again if they move organisation.
- Notes: `ended: <completed|not renewed|ended by us|ended by them> (<YYYY-MM-DD>) - clients/<id>/close-<YYYY-MM-DD>.md`
- Notes: `advocate: yes - referral-ask due <YYYY-MM-DD>` or `advocate: no - <reason>`

Nine columns, no tenth, and everything else is a notes key.

Then, outside the pipeline file:

- Section 7 of `PRACTICE.md`: set that client's `Status` to `closed`. Leave the row and leave `Baseline recorded?` as it stands, because `value-audit` counts recorded baselines across the whole history and closing an engagement does not un-record one.
- Section 8 of `PRACTICE.md`: the row from step 2 goes to the Evidence Officer as a candidate, with its source and its date, and it writes it. This skill never writes section 8 itself. The rule is in `PRACTICE.md`.
- `clients/<id>/`: keep, forever. Nothing here is deleted on an ending.

## Output format

```
End: <id> - <organisation>

Ending: <completed | not renewed | ended by us | ended by them>
Term ran: <YYYY-MM-DD> to <YYYY-MM-DD>   Total fees: <currency and amount>

Evidence pack: clients/<id>/close-<YYYY-MM-DD>.md
  M1 <name>  <baseline> -> <close>  comparable: <yes|no - why>
  M2 <name>  <baseline> -> <close>  comparable: <yes|no - why>
  M3 <name>  <baseline> -> <close>  comparable: <yes|no - why>
  Signed off by: <name, title, function | nobody>
  Claiming: <one line>   Not claiming: <one line>
  Not proven: <what, plainly>
  Access at time of re-cut: <live | already gone - <n> measures lost>

Section 8 row proposed: <yes - claim, number, date, source | no - and why>
Confidentiality: name <yes|no> / publish <yes|no> / anonymised <yes|no>

Handover: <n> of 5 parts complete
  Missing: <which, and who has to produce it>

Offboarding conversation: <YYYY-MM-DD | not scheduled>
  "What was not worth it": <their answer, verbatim, or pending>

Advocate: <yes - referral-ask due <YYYY-MM-DD> | no - <reason>>

Next: <the one action>. Nothing has been sent.
```

## Rules

- Never run the offboarding conversation before the final re-cut. Access is the perishable asset.
- Never let an engagement fade. An ending with no date is an ending with no pack, no handover and no referral.
- Never write a number into section 8 without a source and a date. `ETHOS.md` principle 1.
- Never claim more than the claim ceiling written in week one, whatever the result turned out to be.
- Never present the final invoice and the four questions in the same meeting.
- Never ask for the referral at the close. Set the date and let `referral-ask` own it.
- Never defend your answer to "what was not worth it".
- Never leave a standing open door in place of a priced offer.
- Never hand over without the definitions. A result they cannot re-cut is a result that stops being true.
- Never fire a client by letting the service decay.
- Never itemise grievances when ending a relationship you are ending.
- Never discount a final invoice to make an ending feel better.
- Never mark a past client `declined`, and never delete a client directory. `clients/README.md`.
- Never ask a client who fired you for a referral, a testimonial or a reference.

## Judgement the user has to make, not you

- Which ending this actually is. The file records what you tell it, and the honest label is worth more to you in two years than the flattering one.
- Whether to push for the closing sign-off from their finance function when the relationship is thin. It is the difference between a rung and a story, and pushing has a real cost on a bad ending.
- How much of the method to hand over. This file argues for all of it. There are engagements and sectors where that judgement is genuinely different, and you are the one carrying the consequence.
- Whether a client you are considering firing is a pattern or a bad quarter. Three breaks say pattern. Only you know whether the third one happened during their acquisition.
- Whether to ask the one question after being fired. Some relationships will answer it usefully and some will use it to relitigate. You can tell and no file can.
- Whether this ending should have happened three months earlier. Write the answer down either way. It is the input that changes what you sell next.
