---
name: attribute
description: Answer what would have happened anyway by sizing the counterfactual and confounders recorded in week one, and produce an honest split with a sentence the client's sceptic can be shown - use once a re-cut exists.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# attribute

Somebody is going to ask what would have happened anyway. Usually a finance director, usually in the meeting where the renewal is decided, usually about four minutes after you show them the number.

`baseline` wrote the answer in week one, before there was a result to defend. That was the whole point of doing it then. This skill collects on it.

`playbooks/metered.md` puts the credibility argument plainly: a practitioner who says roughly two of those three points were ours and the third was the market is more credible than one claiming all three, and considerably more credible than one who has never thought about the question. That is not modesty as a tactic. It is the only version of the claim that survives contact with somebody whose job is to find the hole in it.

The output of this skill is not a percentage. It is a sentence you can put in front of the most sceptical person in their building.

## Reads

`clients/<id>/ledger.md` in full, and specifically:

- the `## Attribution` block written in week one: `counterfactual`, `confounders`, `claim_ceiling`
- the `## M<n>` blocks for the baseline values, `as_of` and `period`
- every row in `## Re-cuts` for this run

```bash
# week-one block only. The $ anchor is load-bearing.
awk '/^## Attribution$/{f=1} /^## Re-cuts/{f=0} f' clients/<id>/ledger.md
awk '/^## Re-cuts/,0' clients/<id>/ledger.md
```

**Anchor the first pattern to end of line.** Step 7 appends `## Attribution - <date>` blocks *below* the `## Re-cuts` table, so from the second run onward an unanchored `/^## Attribution/` matches those too, and because no `## Re-cuts` heading follows them the flag never clears. You would read your own previous conclusion back as if it were the ceiling written before the result existed, which is the one thing this skill is built to keep separate. The same anchor applies anywhere else the week-one block is read on its own.

From `.state/engagements.md`, this client's notes keys: `recut`, `window_overlap`, `confounders_observed`, `attribution`, `participation`.

`clients/<id>/sessions/*.md` for the verbatim answers at both ends, and for `renewal_risk`, which is often the objection you are about to answer.

Do not read section 5 or section 8 of `PRACTICE.md`. An attribution split decided with the fee in view produces a number shaped by what you want, and the shape is visible to everyone but you.

## Preconditions

Stop at the first failure and say which.

1. `measure` has run and there is at least one row in `## Re-cuts` for this run.
2. A `## Attribution` block exists with all three parts. If `baseline` recorded no counterfactual, no confounders and no ceiling, you are doing post-hoc attribution and you must say so in the output and in the case note. It is worth much less and pretending otherwise is the exact dishonesty that destroys the asset.
3. At least one re-cut row has `Cut identical? yes` or `bridged`. A run where every measure is `no` has no comparison in it and there is nothing to attribute.

## Step 1 - The movement is not what you think it is

Take each measure and write three numbers, not two.

```
baseline value      22.4%   as of 2026-08-31
re-cut value        25.5%   as of 2027-01-31
counterfactual      20.6%   projected from the week-one trend
```

The movement against the baseline is 3.1 points. The movement against the counterfactual is 4.9 points. They are different claims and only one of them is the honest answer to "what would have happened anyway".

**Run the counterfactual forward.** The week-one line said what happens with no engagement, and it had a trend behind it. Project it to the re-cut `as_of` using the same trend, and show the arithmetic in one line. Five months at half a point a quarter is a point and a bit down, so a flat outturn is a point and a bit of movement even though the number did not change.

This is the case practitioners lose most often and it is the one where the value is largest. A client whose decline stopped experiences nothing. The number on the page in month five looks like the number on the page in month one, and the end state feels normal, and both of those things are true at once. Without the week-one counterfactual there is no way to show it, and with it, it is the easiest claim in the file to defend.

**The counterfactual cuts both ways and you must let it.** If the trend was already improving half a point a quarter, then a point of improvement over two quarters is the trend and not you. Say that. A practitioner who has visibly subtracted the trend in one place is believed in the other places.

Where the week-one counterfactual has no trend behind it and is an assertion, mark it and carry the mark all the way to the sentence. An asserted counterfactual is worth having and it is not evidence.

## Step 2 - Size every confounder, one at a time

The `confounders` line names two to five things in motion that could produce the same movement. They were named before any of them had helped you, which is what makes the list usable.

For each one, three states and only three:

| State | Test | What it does to the claim |
| --- | --- | --- |
| **Ruled out** | It did not happen, or it happened outside the window, or it moves the measure in the other direction | Nothing. Say so in one clause. |
| **Sized** | It happened, and you can put a number on how much of the movement it explains | Its share leaves your bucket and goes to outside. |
| **Unsizable** | It happened and you cannot separate it from your work | It goes in the sentence, named, unsized. |

**An unsizable confounder is not a ruled-out confounder.** This is the whole discipline of the step. The temptation is to note that the commodity price fell, observe that you cannot work out how much that mattered, and quietly leave it out. Leaving it out is the move that loses you the room, because the finance director knows about the commodity price and is waiting to see whether you mention it.

How to size one:

> "What would this have had to do, on its own, to produce the movement we see? Did it do that?"

The March price increase was 1.2 points on the affected lines, those lines are 40 per cent of the mix, so it accounts for roughly half a point of the 3.1. That is a sized confounder. It came out of the claim before anybody asked.

Sizing usually needs the client's own data owner, which is fine and is in fact the point. A confounder sized with their finance function is a confounder their finance function has already agreed about.

**Confounders that were not on the week-one list.** `measure` step 2 collected these by asking the data owner what else changed before showing them the movement. Treat them as real and mark them as observed rather than anticipated. They are weaker in exactly one way: they were named by somebody who already knew what the number did. Mark them, use them, and do not let a late-arriving confounder that conveniently explains a bad result into the file unchallenged either.

## Step 3 - Give their team their share

Four buckets, not two. This is the step that makes the claim get repeated inside the client's business when you are not there.

| Bucket | What is in it |
| --- | --- |
| **Ours** | The mechanisms in the claim ceiling, where the mechanism is named and traceable to something you did |
| **Their execution** | The same result would not have happened if their team had not done the doing. Their operations manager ran the changeovers. Their controller rebuilt the report. |
| **Outside** | Sized confounders, the trend, the market, one-offs |
| **Unexplained** | The residual |

The second bucket is the one practitioners collapse into the first, and collapsing it is expensive twice over. It is inaccurate, and it removes the reason the client's own people would ever repeat your claim. A sentence that says their operations manager did the hard part is a sentence their operations manager will say out loud in a meeting you are not in. That is the most valuable distribution any claim gets.

`participation` gives you the evidence for this bucket. A client that scored in the top band on action completion did the doing, and you should say so. A client that scored in the bottom band did not, which is a different and more awkward conversation about how the result happened at all.

**The fourth bucket is the credibility instrument.** A split that adds to a hundred with no residual reads as constructed, because real numbers have a bit left over. If you genuinely have no residual, you have not looked hard enough, and the sceptic will find what you missed. Leave the residual in and name it as unexplained. It costs you two points of claim and buys the other ninety.

## Step 4 - Apply the ceiling, which you may not exceed

`claim_ceiling` from week one. Read it again exactly as written.

> Of any margin recovery in the two named families, we will claim the portion attributable to yield and changeover, and not the portion attributable to the March price increase already agreed with the retailer.

Three rules and they are absolute.

**You may claim less than the ceiling.** Frequently you should. If the sized confounders take more out than the ceiling anticipated, the smaller number is the claim.

**You may not claim more than the ceiling.** Not on any argument, including a good one. The ceiling was set by you, at a moment when you did not know whether the engagement would work, and that is precisely what gives it force. A ceiling that moves up when the result is good is not a ceiling, and everybody in the room will understand what happened.

**If the result genuinely exceeds the ceiling, say so and still claim the ceiling.** Write one sentence naming the mechanism the week-one position did not anticipate. Then set a higher ceiling in the next engagement's baseline, where it is again decided before there is a result. You lose the claim once. You gain the only thing that makes any of your claims worth anything.

And the standing refusal, which arrives again at this exact moment: a client who enjoys the attribution conversation will sometimes suggest tying your fee to the upside. Decline. `playbooks/metered.md` and the `baseline` skill both say why. It puts you in a two-year argument about attribution with no leverage, and it turns your own ledger into a negotiating position rather than a record.

## Step 5 - Grade the confidence, by test not by feel

Three grades. Apply in order and take the first match.

| Grade | Conditions, all of them | Rung it can support |
| --- | --- | --- |
| **Strong** | The counterfactual has a trend behind it; every week-one confounder is ruled out or sized; the re-cut is `Cut identical? yes`; the number was signed in writing by the client's own finance or operations function | Up to L4 |
| **Working** | The number is signed, the cut is identical or bridged, and one or more confounders are unsizable but named | Up to L3 |
| **Weak** | The number is unsigned, or the counterfactual is an assertion with no trend, or the cut is not identical and not bridged | L2. It is a defined output, not a result. |

The grade travels with the claim into `case` and into section 8 of `PRACTICE.md`, and `value-audit` and `proposal` will read it. A weak attribution cannot support L4 no matter how large the number is. This is the gate that stops a big unsigned figure from buying a fee the evidence cannot hold, which is the failure mode `playbooks/metered.md` describes as every failed attempt at value pricing.

## Step 6 - Write the sentence

One sentence, or at most three, in this shape. It is written to be repeated by somebody else.

> "Gross margin on the two chilled families moved from 22.4 per cent to 25.5 per cent between August and January. On the six-quarter trend it would have been about 20.6, so the distance is nearer five points than three. We claim about two of it, from yield and changeover. Roughly half a point is the March price increase, which was agreed before we started. About a point is their operations team running the changeover discipline every day, which we designed and did not do. The rest we cannot explain. The figure is from their accounting system management pack, page 4, on the same cut as the baseline, signed by their Financial Controller on 6 February."

What makes that sentence work, in order of importance:

1. It names what is not ours, first and without being asked.
2. It gives their team a bucket by name.
3. It leaves a residual unexplained.
4. It ends with the source and the signature, so the listener can check it.
5. It uses their numbers and their systems, not your framework.

**Then run the sceptic test.** Take the sentence to the person in their organisation most likely to argue with it. The finance director, or whoever owns the area. Not for approval. One question:

> "Which part of this would you push back on?"

Whatever they say is either a correction you needed before you published it, or it is the exact objection you will face in the renewal meeting, delivered early and for free by the person who will raise it. This is the same instrument `kickoff` uses with its one question, at the other end of the engagement, and it works for the same reason.

Record what they said, verbatim, and record whether you changed the sentence. A sentence that survived the sceptic unchanged is a materially stronger object than one that has never been tested, and you should be able to say which it is.

## Step 7 - Write it to the ledger

Append a dated block to `clients/<id>/ledger.md`, below the `## Re-cuts` table. Never touch the week-one `## Attribution` block. Two blocks with the same name and different dates is the point: one written before the result existed, one after, and the distance between them is visible.

```markdown
## Attribution - 2027-02-09

- covers: re-cut as of 2027-01-31
- counterfactual_projected: 20.6% by 2027-01-31, from the six-quarter trend recorded 2026-09-04
- movement_vs_baseline: +3.1 points
- movement_vs_counterfactual: +4.9 points
- confounders_ruled_out: competitor exit, which did not happen in the window
- confounders_sized: March retailer price increase, roughly 0.5 points of the 3.1
- confounders_unsizable: dairy commodity price falling since May 2026, direction correct, size not separable
- confounders_observed: new production planner started October 2026, named by the Group Operations Manager before seeing the movement, was on the week-one list
- split_ours: about 2 points, yield and changeover
- split_their_execution: about 1 point, changeover discipline run daily by their operations team
- split_outside: about 0.5 points, the March price increase
- split_unexplained: about 1.4 points against the counterfactual
- ceiling_respected: yes
- confidence: working - the commodity price is named and not sized
- sentence: <the sentence from step 6, on one line>
- sceptic: Finance Director, 2027-02-09 - "I would want the price increase taken out before you say two points." Sentence unchanged, it already was.
```

Then in `.state/engagements.md`:

- `stage`: stays `07`
- `next_action`: `Run case on <id>`
- Notes: `attribution_final: <the sentence, condensed to one line> - confidence <strong|working|weak> (<YYYY-MM-DD>)`

Nothing goes into section 8 of `PRACTICE.md` from here. `case` writes that row, after the consent gate, because the publishability of a claim and the claim itself are decided by different people.

## Output format

```
Attribution: <id> - <organisation>   <YYYY-MM-DD>

Covers re-cut as of <YYYY-MM-DD>, baseline as of <YYYY-MM-DD>

M1  <name>
    baseline <value>  re-cut <value>  counterfactual <value>
    vs baseline: <+/-n>    vs counterfactual: <+/-n>

Confounders
  Ruled out:   <n> - <named>
  Sized:       <n> - <named, with the size of each>
  Unsizable:   <n> - <named>
  Observed late: <n> - <named>

Split (against the counterfactual)
  Ours              <n>   <the named mechanism>
  Their execution   <n>   <what their team did>
  Outside           <n>   <the sized confounders and the trend>
  Unexplained       <n>

Ceiling: <respected | claim reduced below it because ... | result exceeded it, claiming the ceiling anyway>
Confidence: <strong | working | weak> - <the condition that set it>
Rung this can support: <L2 | L3 | L4>

The sentence
  <the sentence>

Sceptic test: <not run | <title>, <date> - "<verbatim>" - sentence <unchanged | revised>>

File: clients/<id>/ledger.md - ## Attribution - <YYYY-MM-DD> appended
Next: run case on <id>. Nothing is publishable until consent has been asked for explicitly.
```

## Rules

- Never claim above the week-one ceiling. Not for any reason, not on any argument.
- Never present a split with no residual.
- Never fold their team's execution into your bucket.
- Never treat an unsizable confounder as a ruled-out one.
- Never omit a confounder because it is inconvenient. The sceptic already knows about it.
- Never rewrite or delete the week-one `## Attribution` block. Append a dated one.
- Never grade a claim strong on an unsigned number.
- Never claim against the baseline when the counterfactual is available, in either direction. It cuts both ways and using it only when it helps is visible.
- Never agree a percentage of the upside. `playbooks/metered.md`.
- Never write a number into section 8. That is `case`.
- Never let the split become a model. Four buckets, rough shares, one sentence. A spreadsheet of attribution weights is a document nobody believes and everybody can argue with.
- Never state a market or sector benchmark you cannot source. If you use a working figure to size a confounder, say it is a working figure and say whose it is.

## Judgement the user has to make, not you

- Whether the week-one counterfactual is still the right counterfactual, when something structural changed in month two that nobody anticipated. Revising it is sometimes right and it is always suspicious, so if you revise it, say when and why in the same breath.
- How to size a confounder that only the client can size, when the client's answer is convenient for them. Their finance function has its own reasons to want the movement attributed to the market rather than to a consultant.
- The share in each bucket. This skill gives you the four buckets and the tests. The numbers in them are a judgement about your own contribution and nobody else can make it for you. Too generous and you have given away the case; too greedy and you lose the room at the exact moment you needed it.
- Whether to run the sceptic test at all on a relationship that is already tense. It is the strongest thing in this file and it is not free.
- Whether a weak-confidence claim is worth making. A claim graded weak still supports L2 and it still goes in section 8. It also puts a number in front of somebody who may ask a question you cannot answer.
