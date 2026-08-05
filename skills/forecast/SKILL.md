---
name: forecast
description: Project next quarter from contracted carry-in, renewals due and the weighted pipeline, as a range with its own error bars stated rather than a single confident number - use at a quarter boundary, before committing to a target, or when deciding whether the pipeline is thin enough to act on.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# forecast

A forecast is a decision aid, not a prediction. It exists to answer one question: is there a gap between what is likely and what is needed, and is it big enough to change what happens this week.

A single number cannot answer that, because a single number carries no information about how wrong it might be. A practice that forecasts USD 70,000 and needs USD 60,000 is either fine or in serious trouble depending entirely on the width of the range, and the width is the part everyone drops.

So this skill produces a range, states how it was built, and states how much confidence the underlying data can support. **On a solo practice's sample sizes, that is usually much less than the arithmetic suggests, and saying so is the most useful thing this file does.**

## Reads

`.state/engagements.md`, the pipeline table and the notes block, with the same parse as `next` and `progress`.

`.state/quarter.md` for the current quarter's dates, target and floor.

`clients/<id>/brief.md` for `starts` and `ends` on each client, which is where renewals due come from, and the `## Terms` payment schedule, which is where the collected forecast comes from.

Section 7 of `PRACTICE.md` for the client history the renewal rate is computed from, and section 10 for the target and floor.

```bash
awk '/^## 7\./{f=1} /^## 8\./{f=0} f' PRACTICE.md
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

The most recent `revenue-*.md` and `forecast-*.md` in the working directory. The old forecast is not history, it is the input to the error bars.

```bash
ls -1 revenue-*.md | tail -1
ls -1 forecast-*.md | tail -1
```

Do not read sections 4 or 5. This skill never derives a fee.

## Step 1 - The three components, kept separate

They have completely different reliability and averaging them into one number destroys the only useful information in the report.

### Carry-in - contracted, already signed

Engagements whose term overlaps the horizon, allocated by the share of their term that falls inside it. Same allocation rule as `revenue`, deliberately, so the two skills never disagree.

This is the most reliable component and it is still not certain. Two things take it away: an engagement that ends early, and a suspension under `chase` rung 4. Any client carrying a `suspended:` key is excluded from carry-in until the invoice is paid, and its value goes into the range as upside rather than base.

### Renewals due - contracted, ending inside or just before the horizon

Any client whose `ends` date falls before the end of the horizon is a renewal decision, and a renewal decision that nobody has had is a gap.

Weight each one by the practice's own renewal rate, computed from section 7:

```
renewal rate = clients whose engagement was extended or repeated / clients whose engagement ended
```

If section 7 holds fewer than five ended engagements, **there is no renewal rate.** Write `UNKNOWN` and run the renewals as three scenarios instead: none renew, half renew, all renew. Three scenarios that admit ignorance beat one number invented from four data points.

The `renewal_risk` key from `kickoff` holds the buyer's own verbatim answer to what would make them say this was not worth it, recorded in week one. Read it for every renewal in the horizon. It is the best single predictor available and it costs nothing to look at.

### Pipeline - not contracted

Weighted by stage, using **the same weights `progress` uses**, because two files reporting different weighted pipelines is worse than either one alone:

| Stage | Weight | What the row actually is |
| --- | --- | --- |
| `02` | 0.05 | A name on a list |
| `03` | 0.10 | Somebody you have written to |
| `04` | 0.30 | A live conversation |
| `05` and above | 1.00 | Signed |

Use the `value` column, which `proposal` set to the **option 2** fee. Never the highest option.

Then apply a second weight the stage weights do not capture: **can this land inside the horizon at all?** A stage `02` prospect first contacted in week ten of a thirteen-week quarter cannot realistically screen, meet, be proposed to, decide and countersign before the horizon closes. Use `close_plan` and `kill_date` where they exist. Where they do not, apply the practice's own typical time from first contact to signature, from section 7 and the notes history. A prospect that cannot reach signature inside the horizon contributes zero to this forecast and belongs in the next one.

Drop `declined` rows entirely, before anything is computed.

## Step 2 - Build the range

Three figures, each with a stated construction. Never present the middle one on its own.

| | How it is built | What it means |
| --- | --- | --- |
| **Low** | Carry-in only, with suspended engagements removed | What happens if nothing new lands and nothing renews |
| **Mid** | Low, plus renewals x renewal rate, plus pipeline x stage weight x timing filter | The central case, and it is not a promise |
| **High** | Low, plus all renewals, plus every stage `04` row at full value | Not "everything lands". Everything currently in a real conversation lands. Raw pipeline at full value is not a scenario, it is a fantasy, and it never appears here. |

Round to the nearest thousand. A forecast quoted to the dollar is a claim about precision the method cannot support, and readers correctly stop trusting the rest of the document.

## Step 3 - Forecast collected separately, because that is what pays for things

Booked in a quarter and collected in a quarter are different, and the difference is the payment terms. Take each component's payment schedule from `clients/<id>/brief.md` `## Terms`, apply `payment_terms_standard` from intake for what their system actually does, and produce a second range for cash cleared inside the horizon.

For pipeline rows there is no schedule yet, so apply the practice's own standard from section 5's payment terms line and mark it as an assumption.

A quarter that books well and collects badly is a real and common outcome, and `revenue` will report it after the fact. This is where it can be seen in advance.

## Step 4 - The error bars, which is the part that matters

State all five. A forecast without them is a number with a false claim to authority.

### 1. The sample size behind the weights

Say how many engagements the renewal rate and the conversion assumptions are built on. Then say what that sample can support.

If three of the last eight proposals closed, the conversion rate is 38 per cent. A 95 per cent interval on eight observations runs from roughly 7 per cent to roughly 73 per cent. That is not a criticism of the arithmetic, it is what eight observations can carry, and the user can check it against any interval calculator.

**Under ten closed engagements, this output is a scenario, not a forecast.** Label it that way on the front of the report. It is still worth producing, because the gap it reveals is real even when the number is soft.

### 2. Timing, which is the largest single error source

Most forecast error in a solo practice is not deals that die. It is deals that close six weeks late and land in the next quarter. Report separately: **the value of rows whose signature date, if it slipped by four weeks, would move them out of the horizon.** That figure is the practical width of the range and it is usually larger than the difference between low and mid.

### 3. Concentration

If one row is more than a third of the mid case, the forecast is a forecast of one deal wearing a total. Say which row and what happens without it.

### 4. Your own past error

The `## Score` table at the bottom of every forecast file exists for this. One row per quarter, appended when the quarter closes, comparing what this file said to what `revenue` reported.

**After three quarters, your own error band replaces every weight in this file.** That is the intended end state. The weights above are a starting position for a practice with no history, not a claim about your market.

### 5. What is not modelled

Say it plainly, every time: an inbound enquiry that has not happened yet, a referral that has not been asked for, a client who ends early, and a client who doubles. None of these are in the arithmetic. The first two are the reason a thin forecast is not a verdict, and `referral-ask` is the cheapest thing to do about it.

## Update state

Write to `forecast-<YYYY-MM-DD>.md` in the working directory. Carry the `## Score` table forward from the previous forecast file and append to it. It starts empty and is never removed, in the same way `baseline` leaves the `## Re-cuts` table for stage 07.

```markdown
## Score

| Quarter | Forecast low | Forecast mid | Forecast high | Actual booked | Actual collected | Error on mid |
| --- | --- | --- | --- | --- | --- | --- |
```

This skill writes no notes keys and does not touch the pipeline table. It reads and it reports.

If the mid case sits below `floor_revenue`, say so in one line at the top and name the two actions that move it soonest. `next` rule 1 will fire on the same condition once the quarter is half gone, and the point of forecasting is to see it before then.

## Output format

```
Forecast - <horizon> - <YYYY-MM-DD>
<SCENARIO, NOT A FORECAST - built on <n> closed engagements> if n < 10

BOOKED
  Low     USD <n>   carry-in only
  Mid     USD <n>   + renewals x <n>% + pipeline weighted
  High    USD <n>   + all renewals + stage 04 at full value

COLLECTED
  Low     USD <n>   Mid  USD <n>   High  USD <n>

Target USD <n>   Floor USD <n>   Mid clears: <floor yes|no> / <target yes|no>

COMPONENTS
  Carry-in    USD <n>   <n> engagements   <n> suspended and excluded
  Renewals    USD <n>   <n> due, rate <n>% from <n> ended engagements | UNKNOWN
  Pipeline    USD <n> raw / USD <n> weighted / USD <n> can land in the horizon

ERROR BARS
  Sample      <n> closed engagements behind the weights
  Timing      USD <n> moves out of the horizon on a four-week slip
  Concentration  <name> is <n>% of the mid case
  Past error  <n> quarters scored, mean error <n>% | not enough history
  Not modelled  inbound, referrals, early endings, expansions

Gap to floor: USD <n>
Two actions that close it soonest: <one>, <two>

File: forecast-<YYYY-MM-DD>.md
```

## Rules

- Never produce a single number. Low, mid and high, or nothing.
- Never produce a range without the five error bars.
- Never use a stage weight that differs from `progress`. If one changes, both change.
- Never use the option 3 fee. The `value` column carries option 2 and `proposal` says why.
- Never include a `declined` row, a suspended engagement in the base case, or a prospect that cannot reach signature inside the horizon.
- Never compute a renewal rate from fewer than five ended engagements. Write `UNKNOWN` and run three scenarios.
- Never round to the dollar. Nearest thousand.
- Never present the high case as raw pipeline. It is stage `04` at full value and nothing more.
- Never report a forecast without the timing figure. It is the largest error source and it is the one people leave out.
- Never overwrite the `## Score` table. Carry it forward and append.
- Never let a forecast change `committed_revenue`. That number moves on countersignature only.
- Never claim a benchmark. Every weight in this file is a starting position to be replaced by the practice's own scored history.

## Judgement the user has to make, not you

- Whether a renewal is genuinely likely. The rate is arithmetic across all clients. This particular buyer, this particular quarter, is not, and `renewal_risk` from week one is better evidence than the rate.
- Whether a stage `04` row is really a live conversation or a polite silence. The weight cannot tell and the user was on the call.
- Whether a gap to floor is a selling problem or a delivery problem. A thin pipeline with full capacity is a very different quarter from a thin pipeline with two open slots, and `capacity` is the file that separates them.
- Whether to act on a scenario built on fewer than ten engagements. Usually yes, on the direction rather than the number.
- Whether to move the target. Lowering a target because the forecast is thin is sometimes realism and is more often the first step of a bad quarter.
