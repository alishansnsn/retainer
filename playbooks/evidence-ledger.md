# The Evidence Ledger

## You are selling a change, and a change leaves no trace of itself

Playbook 04. Read it in week one of an engagement, and today for any engagement that never had a week one.

---

## The object, not the activity

`playbooks/metered.md` makes the argument that clients buy the distance between where they were and where they end up. This playbook is about the thing that records that distance, because the argument is worthless without it.

The thing is a ledger. Not a report, not a deck, not a dashboard. A ledger is a fixed record of what was true on a date, in a form somebody else can read years later without asking you a question. It has three properties a report does not.

**It is append-only.** A measure, once confirmed, is never edited. If a definition turns out to be wrong, you add a new measure and write down why the old one was superseded. Correcting it in place is how a comparison quietly stops comparing anything.

**It names roles, never people.** The number was produced by the Financial Controller, not by anyone in particular. In eighteen months that person will have moved and their successor will be able to run the same report from the same definition. A ledger built on personal relationships dies when the relationships do.

**It outlives everyone in it.** The sponsor who hired you, the data owner who ran the report, and you. That is the design requirement, and every rule in `baseline` exists to meet it.

Most practitioners have the opposite artefact: impressions in their own head, plus a folder of documents describing what they did. Both are records of your own activity. Neither one records where the client started, which is the only thing that makes the ending mean anything.

---

## Two things that are true at once and both work against you

Here is the first, and it is the one people refuse to believe until it has cost them.

**A client's memory of where they started does not stay still. It drifts toward where they are now.**

This is ordinary human memory, not dishonesty. People reconstruct the past from the present, because the present is the only thing available to reconstruct from. Ask a Managing Director in month six how bad the month-end close was in month one and you get a number anchored to today's close, adjusted slightly for the feeling that it used to be worse. The adjustment is never big enough.

So an unrecorded baseline is not neutral. It is not a blank you fill in later from memory. It is a figure that moves in exactly the direction that destroys your case, every month, without anybody deciding to move it. By the time you need it, the client sincerely believes the starting position was better than it was, and you are arguing against their memory with yours.

The second is worse, and it is the one that punishes good work specifically.

**The more successful the engagement, the smaller it looks.**

A team that has stopped escalating everything to the founder does not feel transformed. It feels normal. Nobody walks around the building noticing the absence of a problem. The end state of a successful engagement is, by definition, unremarkable, and the client is living inside it full time.

Put both together and you get the fact this playbook exists for. Success erases its own evidence. Write the evidence down first or you do not get to have it.

---

## Three measures, and why the third one is the one that matters

`baseline` is strict about the number. Three, not seven. Every measure has to be re-cut months later on identical definitions, possibly by somebody who was not in the room and no longer works there. Each extra measure is another definition to preserve and another chance for the two cuts to disagree. Seven measures produce a spreadsheet nobody re-cuts. Three produce evidence. If you have three and a fourth is genuinely important, replace one.

The selection rule is one from each of three rows.

| Take one that | Why | The test |
| --- | --- | --- |
| Their finance or operations function already produces | It is theirs, it is uncontested, nobody has to build anything | Somebody could send you last month's version today |
| Is closest to the result you actually sold | Without it the engagement can succeed and be unprovable | It appears in the result line of the option they signed |
| Is closest to what the buyer personally complains about | It is what they quote at renewal, and it is often not a finance number | You heard them say it in discovery, in their own words |

The third row is the one practitioners drop. It is soft, it feels unrigorous next to a margin figure, and it is the one that takes the most awkward conversation to record.

Drop it and you lose the only measure that travels. The finance number lives in a system. It gets quoted in meetings you attend, on slides you made. The third measure lives in the buyer's mouth. It is the sentence they say to their chair, to their peer at another company, to the person who replaces them. **The measure the buyer repeats when you are not in the room is worth more than the measure you can defend when you are.** One wins you a renewal you are present for. The other wins you an introduction you never knew was happening.

---

## The definition comes before the number, and it has six parts

Deliberately in that order. A number written first gets a definition retrofitted to it, and a retrofitted definition is the one that turns out in month five to have quietly included a product line nobody mentioned.

Six parts, all required: `name` in their words, `cut` meaning the exact filter and grouping, `source` naming a system and a named report, `period` with an end date, `owner` by job title, and `exclusions`.

`exclusions` is the field everyone skips and the one that breaks the re-cut. Five months later nobody remembers that two months were left out, so the re-cut puts them back in, and you compare two different things and call it a result. Write it down even when the answer is "none".

Then hand the definition to a stranger. If they would have to ask you a question before producing the number, it is not finished.

---

## Worked: Wrayford Group

A specialist insurance broker, 90 staff, owner-managed. The advisor sold a twelve-month engagement on client retention and new business discipline. Baseline recorded in week one, `as_of` 2026-07-31, confirmed in writing by their Finance Director on 2026-08-06.

**M1 - Client retention rate.** Value 84.4%. Cut: commercial lines only, policies renewed within 60 days of expiry as a share of policies due, excluding the two schemes in run-off. Source: their broking system, monthly renewals report, page 2. Period: trailing twelve months to 2026-06-30. Owner: Finance Director. Exclusions: the two run-off schemes, because they are being closed and nobody is trying to retain them.

That is the measure their finance function already produces.

**M2 - New business written per producer.** Value USD 61,000, median across seven producers. Cut: commission on new commercial policies bound, per producer, excluding renewals. Source: same system, new business report, exported monthly. Period: trailing twelve months to 2026-06-30. Owner: Sales Director. Exclusions: two producers with under six months' service, because the median would be dragged by ramp-up.

That is the measure closest to what was sold.

**M3 - What the Managing Director finds out, and when.** Kind: state. Four verbatim sentences from four named roles, dated 2026-07-29, in answer to one question asked identically of each: "What happens today when a client is at risk of leaving?"

> "I find out when the renewal has already gone." - Managing Director
> "We know, but there is nowhere to put it." - Account Executive
> "I raise it with the producer and then I hear nothing." - Client Manager
> "Honestly, we have always found out late." - Operations Manager

That is the measure the buyer complains about. The first sentence is also the one that closed the engagement, which is usually the case.

**Attribution, written in week one, before there was anything to defend.** Counterfactual: retention has fallen about 1.5 points a quarter for six quarters with no intervention. Confounders: a competitor's local office closing in November; two producer hires already in process; a scheme repricing agreed before the engagement started. Claim ceiling: the portion attributable to the at-risk review process and the producer discipline, not the portion attributable to the competitor's closure.

---

## The same ledger, five months later

`measure` appends to a table `baseline` left empty. It never rewrites a row.

| Date | Measure | Value | Cut identical? | Source | Confirmed by |
| --- | --- | --- | --- | --- | --- |
| 2026-12-31 | M1 - Client retention rate | 84.1% | yes | broking system, monthly renewals report, page 2 | Finance Director (2027-01-09) |
| 2026-12-31 | M2 - New business per producer | USD 74,500 | yes | broking system, new business report | Finance Director (2027-01-09) |
| 2026-12-31 | M3 - What the MD finds out, and when | 4 verbatim sentences, see 2026-12-31 note | yes | recorded in person, 2026-12-31 | no |

Look at M1. Retention went from 84.4 to 84.1. It fell. On the face of it the engagement did nothing.

---

## The client whose decline stopped

This is where the largest results in professional services hide, and it is the case practitioners lose most often.

Run the week-one counterfactual forward. Retention was falling about 1.5 points a quarter. Five months is a bit under two quarters, so the do-nothing case lands near 81.9 per cent by the end of December. The measured outturn is 84.1. **The distance travelled is not minus 0.3. It is about 2.2 points, and the client experienced none of it.**

A client whose decline stopped feels nothing at all. No moment, no before and after, no relief. The number in month five looks like the number in month one, the end state feels entirely normal, and both of those things are true. Without the week-one trend written down there is no way to show it, and any attempt sounds like special pleading invented after the fact.

With the trend written down in week one, before anyone knew whether the engagement would work, it is the easiest claim in the file to defend. You are not asking them to believe your model. You are showing them a line they agreed with when it was not helping you, and an endpoint their own finance function signed.

The counterfactual cuts both ways and you have to let it. If the trend was already improving, then the improvement is the trend and not you. Say that out loud in the one place it costs you, and you are believed in the places it does not.

---

## When there is nothing numerical in the work

Plenty of good work has no numbers behind it. Executive coaching. Board advisory. Governance. Anything where the engagement is about judgement rather than throughput.

The answer is not to invent a proxy metric. A satisfaction score built for the occasion is worse than nothing, because it looks like measurement and will not survive one sceptical question.

Record a state instead, to the same standard. Dated, defined, owned, confirmed, with the same six parts applied to a described condition rather than a number. `name` is the condition in their words. `cut` is the precise question you asked and the roles you asked it of. `source` is where and how it was recorded. `period` is the point in time. `owner` is the title of whoever recorded it. `exclusions` is who you deliberately did not ask, and why.

The strongest version is verbatim. Three to five sentences from named roles, marked as verbatim, in answer to one question you will ask again word for word at the end. It survives every argument about attribution because it is not derived from anything, so nobody can re-derive it differently.

One hard rule that goes with it: **never backdate a state.** Ask people in month three what things felt like before you started and you get a description of the present with the word "before" in front of it, and neither of you will be able to tell. If you are recording mid-flight, record it as of today, mark it as such, and say plainly in the file that this measure has no true before state.

---

## What not to do

- **Do not record seven measures because three feels thin.** The fourth one is the one nobody re-cuts, and its absence at the end reads as a gap rather than as a choice.
- **Do not write the number before the definition.** The definition will be shaped to fit the number and neither of you will notice.
- **Do not leave `exclusions` blank.** Write "none". A blank field is read five months later as "nothing was excluded", which is a different statement.
- **Do not edit a confirmed measure block.** Add a new measure and record why the old one was superseded.
- **Do not ask for approval when you mean confirmation.** "Please approve this" goes to legal and sits for three weeks. "Have I cut anything the wrong way?" gets answered on Tuesday.
- **Do not record the baseline while thinking about the fee.** A starting position found with the price in view flatters the result, and everyone in the sign-off meeting can hear it.
- **Do not skip this because the engagement is short.** A six-week engagement with a baseline produces evidence. A six-month one without produces a good feeling.
- **Do not agree a percentage of the upside.** It turns your ledger from a record into a negotiating position, which costs you the only asset the file has.

---

## The skills

- `baseline` records the three measures with six definition parts each, an `as_of` date, a named confirmer and the attribution position written before there is a result to defend. It is two hours and it is the highest-return two hours in this system.
- `measure` re-cuts the same measures on identical definitions and gets the client's own finance or operations function to sign the number.
- `case` turns the signed re-cut into the one page that goes in front of a stranger, in an internal named version and an external anonymised one.
- `kickoff` puts the data owner in the room for the forty minutes the baseline needs, which is the only reason it happens on time.

What you do with the ledger every month is `playbooks/evidence-over-effort.md`. What you do with it at the end of a term is `playbooks/renewal-conversation.md`.
