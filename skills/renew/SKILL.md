---
name: renew
description: Open the next term from the re-cut measures and the attributed result rather than from the calendar, decide what the evidence supports as a fee, and handle the case where the evidence is thin - use when a term end is inside the renewal window.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# renew

Two renewal conversations exist and they have almost nothing in common.

The first one is a date. The term is ending, so you ask whether they want to continue. The client hears a request, discovers they have a decision to make, and makes it against a fee they have been looking at for a year. Everything after that is a negotiation about the number, and you are on the wrong side of it because you opened.

The second one is a report. You recorded three measures in week one. You have re-cut them on identical definitions. Here is what moved, here is the share of it you will claim, here is the share you will not, and here is what you would do next. Continuing is what happens afterwards, and it is a smaller decision than the one they have already made in their head while reading.

**The renewal is won in week one, in `baseline`, and lost by opening on "shall we continue".**

## Reads

`clients/<id>/ledger.md`, all of it. The `## M<n>` blocks for the definitions, the `## Re-cuts` table for the movement, and `## Attribution` for the claim ceiling you wrote before there was a result to defend.

`clients/<id>/brief.md`: the `ends:` line in the header for the term end, `payment_schedule` in the `## Terms` block for the timing, `sign_off_function`, `confidentiality`, `known_deadline`, `decision_authority`.

The row and notes block: `renewal_risk` from `kickoff` first, then `risk`, `signed`, `change`, `expectation_break`, `attribution`, `baseline`, `expansion`.

The last three session notes, for what they said in their own words.

Sections 4 and 8 of `PRACTICE.md`. Section 4 for the offer this maps to. Section 8 for what the practice can now claim across all clients, which is what sets the rung.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 8\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

Do not read section 5. The fee for the next term is priced by `proposal` at the rung the evidence supports, exactly like any other engagement, and a renewal fee derived from last year's fee is how the old unit survives a change of term.

## Preconditions

1. The row is `type: client` and the term end in `clients/<id>/brief.md` is inside the window in step 1.
2. A `baseline:` key exists. If it does not, the renewal conversation you are about to have is a conversation about your rate, and it will go the way those go. Run `baseline` mid-flight first, today, even at this stage. the `baseline` skill has the section for exactly this.
3. `risk` has been scored in the last month. If the band is amber or worse, the drift conversation happens first and separately. A renewal offered into a drifting account gets read as a sale, and the drift never gets discussed.

## Step 1 - When to open it

Work backwards from `ends:`, never forwards from today.

Three things have to fit before the term end, in this order:

1. **A re-cut** that covers a full measurement period on the definitions in the ledger. If the measure is a monthly management pack figure, that is a month, and if the pack lands on the tenth, it is a month plus ten days.
2. **Their decision process.** The same question `close-plan` asks at the front of the relationship, asked again: *"Between agreeing this and starting the next term, what has to happen at your end?"* Purchase orders expire. Budget lines are set in a meeting on a date. The person who signed last time may not be the person who signs this time.
3. **Two weeks of slack**, because one of the two above will move.

**Working figures, and they are yours to replace.** For a twelve-month term, ten weeks before the end. For a six-month term, six weeks. These are planning numbers, not findings. Record what your last three renewals actually needed between the first conversation and the signature, and use that instead. It is the only figure in this file worth trusting.

Three moments not to open it:

- **In the same conversation as an invoice, a change note or a fee dispute.** The renewal becomes a term in that negotiation.
- **In the week after a session that went badly.** Wait for the next one. A renewal raised on the back of a bad week is a request for reassurance and both of you will know it.
- **Before the re-cut exists.** This is the whole point. An early renewal with no number in it is the first conversation, wearing the second one's clothes.

## Step 2 - What to bring

One page. Six blocks, in this order, and the order is the argument.

**1. The re-cut.** All three measures, then and now, on identical definitions, with the `Cut identical?` column answered honestly for each. A measure whose cut was not identical is reported as not comparable, and reporting it that way costs you far less than being caught doing the other thing.

**2. The attributed result.** The claim ceiling from `## Attribution`, quoted as written in week one, then the number inside it. Name what you are not claiming. `playbooks/metered.md` is blunt about why this works: a practitioner who says two of those three points were ours and the third was the market is more credible than one claiming all three.

**3. Their own words, then and now.** If M3 was a state measure, ask the same people the same question again and put the two sets of sentences side by side. This is the block the sponsor reads twice, and it is the one they repeat internally when you are not in the room.

**4. The `renewal_risk` line, answered.** Their verbatim answer from week one to what would make this not worth it. Quote it, then answer it in two sentences, with the measure that answers it. If it is still unanswered, say that instead. An unanswered risk that you raise yourself is a fraction of the problem it becomes when they raise it.

**5. What you would do next, and what you would stop.** Both halves. Naming what you would stop is what makes the next term credible, it costs you nothing you were being paid for anyway, and it is the clearest possible signal that you are not selling volume. `ETHOS.md` principle 2.

**6. One decision, with a date.**

What is not on the page: a summary of activity, a list of sessions held, a count of anything you did, a deck, a methodology diagram, a testimonial, or your fee history. Activity is the language of the hour.

## Step 3 - How to open it

Send the page. Then one sentence, and it opens on the measure that did not move.

> "We wrote down three numbers in September. Two moved, one did not. The cut is in here, along with what I would claim and what I would not. The one I would like your view on is the third."

Opening on the miss is what buys attention for the rest of the page. A renewal that opens on your win reads as a sales document and gets skimmed. One that opens on the number that did not move reads as a report from someone honest, and the client reads the whole thing.

Never open with "shall we continue", "where are we with next year", or "I wanted to start thinking about the renewal". All three hand the client a yes or no question, and the `proposal` skill says what happens to yes or no questions.

Say nothing about the fee in this message. The fee arrives after they have responded to the evidence, and it arrives through `proposal` with options, because a renewal at a single number is the same yes or no question with more steps.

## Step 4 - The fee at renewal

The fee moves when the evidence moves. Not annually, not with inflation, and never because a year has passed. An annual increase with no change in what you can prove is the thing that invites procurement into a relationship that did not have procurement in it.

Read the rung ladder in `playbooks/metered.md` and this table together. First match wins, reading down.

| What changed in your evidence since the last signature | What it supports at renewal |
| --- | --- |
| No re-cut, or the definitions drifted and the cut is not comparable | No raise. Renew flat and short with a re-cut written into the terms, or do not renew. |
| Re-cut done, movement recorded, nobody has confirmed it | Hold the fee and narrow the scope. Same fee for a smaller, sharper result is a real raise that nobody has to argue about. |
| Re-cut confirmed by the sponsor | A raise you can state in one sentence with the number in it. |
| Re-cut confirmed by their own finance or operations function | The rung moved on this account. Price the next term against what the next problem costs them, not against the last fee. |
| The result exists here and on two other engagements, at least one signed off by a client's own finance function | L4 across the practice. This raises the ceiling on every proposal you write, not just this one, and it belongs in section 8 of `PRACTICE.md` today. |

**The size of the raise, without a fabricated percentage.** The rule that holds: **the raise has to be smaller than the number you can defend.** If the re-cut shows recovered margin their own finance function signed off, a raise that is a small fraction of it is unarguable and takes ten seconds to justify. A raise approaching the size of the movement starts an attribution argument you may not win, in a meeting where you are outnumbered. Set your own band after three renewals, the same way `proposal` tells you to set your fee band after three engagements.

Three rules on saying it:

- **Never raise the fee and add scope in the same sentence.** That is the trap in `playbooks/metered.md` wearing a renewal's clothes. If you need extra scope to justify the number, the number is not supported.
- **Never discount to close a renewal.** If the fee has to come down, remove scope and name which scope and which result is no longer included. A fee that falls on its own tells the client the first one was invented, and it sets the anchor for every year after.
- **The renewal fee is a new fee, not a percentage of the old one.** Anchoring on last year's number keeps the old unit alive inside the new term.

## Step 5 - When the evidence is thin

It will be, more often than this file makes it sound. Access was refused, the measure turned out to depend on a system that was replaced, the sponsor never got you the pack, or the engagement was six weeks long and one of the measures needs a quarter.

Three honest routes. Take one, out loud, first, before they find the gap themselves.

**1. Name the gap and say what you would fix.** "We did not get a clean re-cut on two of the three, for these reasons, and here is what I would change in the first fortnight of the next term so this does not happen again." A gap you name costs a fraction of a gap they discover, because the first one is candour and the second one is a pattern.

**2. Renew short and flat, with the measurement written into the terms.** A three-month term with a named re-cut date and a named data owner beats a twelve-month term at a fee you cannot defend. You are buying the evidence you should have had, and you are paying for it in term length rather than in fee.

**3. Do not renew.** Sometimes the honest answer, and it is not a failure. A flat renewal you had to argue for sets the fee and the tone for every year that follows, and the account will be back at this conversation in twelve months with the same problem and less goodwill. Run `end`, produce the pack, and leave with the relationship intact.

**What is not available:** buying the renewal with extra scope, more sessions, faster response times, a free workshop, or a standing open door. Every one of them raises the denominator, holds the fee flat, and confirms that the hour is the unit. `ETHOS.md` principle 2 exists for this moment more than any other.

And if the baseline was recorded `confirmed: no`, say so here, as the `baseline` skill requires, every single time it is used. An unconfirmed baseline is worth far more than none and materially less than one they signed.

## Step 6 - The four outcomes

| What happens | What runs next |
| --- | --- |
| They renew on the same result and the same measures | The ledger continues. The latest re-cut row is the starting point for the next term. No new `## M<n>` block, because nothing about the definitions changed. |
| They renew on a different result | New measures, which means a new `## M<n>` block, which means `baseline` runs again. The row goes back to stage `05` so that it does. |
| They want more than the same result | That is `expand`, and it is a separate conversation held a fortnight later, not a variation folded into this one. |
| They do not renew | `end`. The ending is "not renewed", which is a different object from being fired and gets recorded as one. |

Never fold an expansion into a renewal. A renewal with two variables in it becomes a negotiation, and the variable that moves is always the fee.

## Update state

**While the window is open:**

- `stage`: `08`
- `next_action`: `Re-cut the three measures before the renewal conversation with <name, title>`, then the conversation itself
- `due`: the conversation date
- Notes: `renewal: opened - term ends <YYYY-MM-DD> - conversation <YYYY-MM-DD>`

**When the offer is out**, which means `proposal` has run:

- `next_action`: `WAITING: renewal decision from <name, title>`
- `due`: their decision date
- Notes: `renewal: offered - <fee> (<YYYY-MM-DD>) - decision by <YYYY-MM-DD>`

**On signature, meaning countersignature and nothing less:**

- `type`: stays `client`
- `stage`: `06` if the measures carry over, `05` if the next term sells a different result and needs new ones
- `value`: the new fee
- `next_action`: the first delivery action, or `Run baseline on <id>` when the stage went to `05`
- `last_touch`: the signature date
- Notes: `renewal: signed - <fee> (<YYYY-MM-DD>) - term to <YYYY-MM-DD>`

Then update `ends:` in the header block of `clients/<id>/brief.md`, and file the renewal document in `clients/<id>/contract/`. **Never edit the original contract**, which is a rule the `contract` skill sets and this skill inherits. Where the stage went back to `05`, set `Baseline recorded?` to `no` for that row in section 7 of `PRACTICE.md`, which is what makes `next` chase the new baseline.

**On a no:**

- `type`: stays `client` until the work actually stops. `end` writes the change.
- `stage`: stays `08`
- `next_action`: `Run end on <id>`
- Notes: `renewal: declined - <their reason, in their words> (<YYYY-MM-DD>)`

**Never set `type: declined` on a client who did not renew.** `declined` means a row that never became a client, and `icp-find` and `screen` read it that way when they build lists. A past client filed as `declined` is excluded from exactly the work where they are worth the most. The value is `past`, and `end` writes it.

## Output format

```
Renewal: <id> - <organisation>

Term ends: <YYYY-MM-DD>   Window opened: <YYYY-MM-DD>   Days remaining: <n>
Risk band at last scoring: <band> (<YYYY-MM-DD>)

Re-cut
  M1 <name>  <baseline> -> <now>  cut identical: <yes|no - why>
  M2 <name>  <baseline> -> <now>  cut identical: <yes|no - why>
  M3 <name>  <baseline> -> <now>  cut identical: <yes|no - why>
  Confirmed by: <role and date | nobody>

Claim ceiling (written <YYYY-MM-DD>): <one line, verbatim>
Claiming: <one line>   Not claiming: <one line>

renewal_risk from week one: "<verbatim>"
Answered: <yes, by <which measure> | no - and that is the conversation>

Evidence supports: <the row from the step 4 table>
Fee position: <flat | narrowed scope, same fee | raise, and the number you can defend>

Thin evidence route: <none needed | 1 named gap | 2 short and flat | 3 do not renew>

Next: <the one action>. Nothing has been sent.
```

## Rules

- Never open a renewal on "shall we continue". Open on the re-cut.
- Never open before the re-cut exists.
- Never renew without reading the `renewal_risk` line from `kickoff` first.
- Never re-cut on a definition that has drifted and call it comparable. A new definition is a new measure, and the `baseline` skill says why.
- Never edit a confirmed `## M<n>` block to make the comparison look better. Add a measure and say why.
- Never raise a fee that the evidence does not support, and never raise one by more than you can defend out loud.
- Never add scope to justify a renewal fee, and never buy a renewal with availability.
- Never discount. Remove scope and name it.
- Never fold an expansion into a renewal conversation.
- Never negotiate a renewal in the same conversation as an invoice or a change note.
- Never claim a movement without the re-cut row behind it, with a source and a date. `ETHOS.md` principle 1.
- Never quote a percentage of the upside, at renewal or anywhere else.
- Never mark a non-renewing client `declined`.
- One page. If it needs two, the second page is the activity summary and it should not exist.

## Judgement the user has to make, not you

- When to open it, in the end. The arithmetic gives you a date. Only you know whether this sponsor decides early and quietly or late and in a meeting.
- Whether the movement in the measures is genuinely yours. The claim ceiling written in week one is the honest constraint, and applying it against a result you want costs something real.
- Whether a thin-evidence renewal is worth taking flat or worth walking away from. A flat year with a fixable measurement gap is different from a flat year with a client who will never give you the data, and both look identical on the page.
- Whether the person who signed last time is still the person who signs. Ask, do not assume, and only you can read whether asking is safe.
- The fee. This skill produces the defensible position and the reasoning. The number is yours, and `proposal` writes it up.
