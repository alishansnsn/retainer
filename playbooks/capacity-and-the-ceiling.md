# Capacity and the Ceiling

## How many clients you can actually hold, and why the next one can cost you money

Playbook 18. Read this before you say yes to an engagement you are not sure you have room for.

---

## Nobody knows their number

Every solo practice has a ceiling. A number of concurrent clients above which the work degrades, the evidence slips and the pipeline empties. Almost nobody knows what theirs is, so the answer to "can I take this one" gets decided by whether the fee sounds good on the day it is offered.

That is not a discipline problem. The arithmetic has simply never been done, and without it the only available inputs are optimism and the size of the number in the email. This playbook does it once, in full, for an invented practice.

---

## Annual hours, not weekly hours

Start here, because everything downstream is wrong if this is wrong.

A weekly figure flatters. It silently assumes fifty-two of them, and you do not get fifty-two.

```
A = W x (52 - L)      annual delivery hours
D = A / 12            delivery hours in an average month
```

`L` is the weeks a year you are not delivering. Leave, public holidays, illness, and the ones nobody plans for. **The working figure is eight weeks**: five of leave, roughly one of public holidays, and two a year for the things that are nobody's fault. Replace it with your own last two years, and expect your first instinct to be about two weeks too low.

Take Ashenden Advisory. Thirty delivery hours a week, eight weeks off.

```
A = 30 x 44 = 1,320
D = 1,320 / 12 = 110 hours a month
```

The practice had been planning on 30 x 4.33 = 130. The gap is twenty hours a month, permanently, and it is why the year always feels tighter than the plan said.

---

## Then take off everything that is not delivery

The number that matters is not delivery hours available. It is what is left after everything that is not delivery has taken its share. Four categories, all as hours a month.

**Selling.** Discovery calls, proposals, follow-up, referral work. Ashenden has five selling hours a week, so 5 x 4.33 is 22 hours a month. If your section 10 delivery hours are already net of selling, which they are for most people, skip this and do not count it twice.

**Practice administration.** Invoicing, chasing, bookkeeping, scheduling, filing. Measure it rather than guessing. `time-audit` exists for this and it is the only one of the four you can meaningfully shrink. Ashenden measured 16 hours a month.

**Own-practice work.** Positioning, writing, keeping the network warm, running this calculation. Nine hours. It looks optional and it is the thing that produces next year.

**Unbilled overrun.** Hours worked on the last engagement beyond the hours billed or implied, divided by its length in months. Ashenden's last engagement ran 168 hours against 132 implied across four months: 36 hours over, nine a month.

That last one is usually the largest of the four and the only one that is invisible. Every practitioner wants to leave it out on the grounds that the last engagement was unusual. It is always unusual and it is always there. `playbooks/over-delivery-audit.md` is the file about where it comes from.

```
N = 22 + 16 + 9 + 9 = 56
U = D - N = 110 - 56 = 54 usable delivery hours a month
```

Fifty-four. The practice believed it had 130.

---

## The ceiling

```
C = floor(U / H)
```

`H` is hours per client per month. Ashenden's engagements take thirteen.

```
C = floor(54 / 13) = 4
```

Four clients. At four, the practice consumes 52 of its 54 usable hours, which is a utilisation of **96 per cent**.

Ninety-six per cent sounds like an achievement. It is not. `capacity` calls 85 to 100 per cent full, meaning any new engagement comes out of the non-billable block: out of selling, or out of baselines. The working band, with enough slack to absorb a bad week without a client noticing, tops out at 85 per cent.

Eighty-five per cent of 54 is 46 hours. Forty-six hours buys three clients and change.

**So four is your ceiling and three is your plan.** The fourth slot is not a place to live. It is a slot you fill deliberately, for a stated reason, with an end date on it.

---

## The fifth client, in money

Now the case everyone thinks is impossible.

Ashenden holds four: Norbury Foods at GBP 3,600 a month, Marchmont Clinics at 3,400, Thurlow Wealth at 3,000, Calderbrook Systems at 2,800. Twelve thousand eight hundred a month. Calderbrook's engagement completes on term at month twelve, as planned.

Westhaven Partners appear in month one and want the same work at GBP 2,100 a month. Below the usual fee, but it is 2,100 that was not there before.

**First, the honest part.** On pure fee arithmetic, the fifth client almost always pays. `capacity` gives the break-even: holding at `N` clients over two years earns the same as taking one more when

```
r' = N x (1 + r) / (N + 1) - 1
```

At four clients on an 80 per cent renewal rate, `r'` is 0.44. Renewal would have to collapse from 80 per cent to below 44 per cent before the fifth client loses money on fees alone. If that were the whole picture the answer would be take the work, and anyone telling you otherwise is selling you a feeling.

It is not the whole picture, because that formula holds the average fee constant, and the average fee is the thing that moves.

**The hours.** Five clients at thirteen hours is 65 against a usable 54. Eleven hours a month short. Every client drops to 10.8 hours, a loss of 2.2 hours each, a sixth of their delivery gone. Nobody agreed to that and nobody is told.

Those eleven hours come out of somewhere. They come out of the block with no client waiting on it, which is selling. Selling falls from 22 hours a month to around 14.

**Two years, side by side.**

*Path A. Hold at four.*

- Months 1 to 12: 12,800 a month. **GBP 153,600.**
- Calderbrook completes on term. Selling was intact all year, a proposal was already out, and the baseline and re-cut on Calderbrook both landed, so `value-audit` reads the same evidence rung and `proposal` can quote at it. The replacement signs at GBP 4,200.
- Months 13 to 24: 12,800 - 2,800 + 4,200 = 14,200 a month. **GBP 170,400.**
- **Two-year total: GBP 324,000.**

*Path B. Take Westhaven at 2,100.*

- Months 1 to 12: 14,900 a month. **GBP 178,800.** Year one is 25,200 ahead. This is the number people see, and it is the reason they never find out what happens next.
- Calderbrook still completes at month twelve.
- Norbury's mid-term re-cut never happened, because a re-cut has no external deadline and everything with a deadline came first. Two sessions were rescheduled. At month fourteen Norbury does not renew.
- Months 13 to 14: 12,100 a month. **GBP 24,200.**
- Months 15 to 17: 8,500 a month. **GBP 25,500.**
- Selling ran at 14 hours a month all year, so the replacement does not arrive until month eighteen. And the missing baseline dropped the practice a rung in `value-audit`, so `proposal` capped the quote lower. It signs at GBP 2,900, not 4,200.
- Months 18 to 24: 11,400 a month. **GBP 79,800.**
- **Two-year total: GBP 308,300.**

Path A wins by GBP 15,700, having looked GBP 25,200 worse at the end of year one.

Three mechanisms did that, and only the first is obvious. The marginal client ate the selling hours that would have won a better one. It degraded delivery on the existing four until a renewal slipped. And it cost a baseline, which is not one client's problem: **a rung is the fee level of every proposal the practice writes for the next two years.**

---

## Plan on your worst month, not your average

Here is the point that will annoy you.

Everything above ran on averages. Averages are the right way to compute a ceiling and the wrong way to decide whether you can live at it.

Ashenden at four clients needs 52 hours in an average month. Now take a real one. A client's board date moves forward three weeks, so their work compresses. A session runs long and generates analysis nobody scoped. You lose four days to a virus.

Call the uplift sixteen hours. Demand is 68 against a usable 54. The practice is fourteen hours short, and there is no reserve, because the reserve was 2 hours.

Run the same month at three clients. Demand is 39 plus 16, which is 55 against 54. One hour short. That is an evening, and nobody notices.

**Your ceiling is set by your worst month, not your average one**, and planning on the average is why every solo practice is periodically overwhelmed by something entirely predictable. The board date is not a surprise. The virus is not a surprise. The surprise is a plan with no room for either.

The practical version: find the months in the last two years when a baseline slipped or a re-cut was missed, and look at what utilisation they ran at. That is your real ceiling, and it will be lower than you want.

---

## The reserve, which is what selling actually is

**A practice running at 100 per cent utilisation has no capacity to sell, which means its pipeline empties at exactly the moment the current work ends.**

This is the most common shape of a bad year in solo practice and it is entirely mechanical. The practice fills. Selling is the only block with nobody waiting on it, so selling is what gets eaten. Three months later the engagements complete on schedule, all at once, and there is nothing behind them. Then there is a thin quarter, so the practice takes anything at any fee, and the cycle restarts one rung lower.

The reserve is not slack. It is the production line for next year, and it has to be defended in the months when it feels least necessary, which are exactly the months when the practice is full and confident.

Two ways to hold it. Plan to `C` minus one, so the top slot is always a deliberate decision. Or hold utilisation at 85 per cent of usable hours and let the client count fall out of that.

---

## Hours to plan with, never to sell

`playbooks/metered.md` argues at length that the hour is a terrible unit. This playbook counts hours obsessively. That is not a contradiction, it is the entire discipline.

Ron Baker's argument against the timesheet is about pricing, and it is correct: the hour measures your effort rather than the client's result, so it is the wrong thing to put in front of a buyer. Nothing about that makes it a bad planning instrument. Hours are how you find out whether the work fits, who it comes out of, and what breaks first.

So the rule is a boundary rather than a ban. Count hours in `capacity`. Use them to decide what you accept. Never let one appear in a proposal, an invoice, a contract or a conversation with a client. The moment a planning number crosses that line it becomes a price, and you have handed back the unit you spent a year escaping.

---

## Where this does not apply

**Seasonal practices.** A financial educator whose year runs January to April cannot use an annual average, because the ceiling is set by the peak month rather than the year. Run the same arithmetic on your busiest month instead of `D`, and accept a different answer for the other eight. The mistake is taking year-round commitments in the trough that are unpayable in the peak.

**Practices with a large flat retainer base.** Fourteen clients at two hours a month each is genuinely flat load, and the model above is built for lumpy load. If your per-client hours barely vary and no engagement can double overnight, plan weekly, plan on your average, and stop here. Your failure mode is concentration and renewal timing, not overload, and `forecast` is the file that finds it.

---

## What not to do

- **Do not plan on 52 weeks**, and never plan on weekly hours without turning them into annual ones first.
- **Do not compute utilisation against gross available hours.** Against usable hours or not at all. Gross is the number that makes an overloaded practice look comfortable.
- **Do not leave unbilled overrun out** because the last engagement was unusual.
- **Do not let the arithmetic overrule a stated hard limit.** If section 6 says three and the model says four, note that they disagree and decide as a person. The stated limit usually encodes something true about the attention the work needs, which the model cannot see.
- **Do not solve a capacity problem with longer days, more availability or a weekend.** That is over-delivery with a scheduling label on it, and it shows up as unbilled overrun in next quarter's calculation.
- **Do not take the extra client because the fee sounded good.** Going over the ceiling deliberately, for a named reason, with an end date, is a decision. Going over because the number was nice is not.
- **Do not fill the reserve slot in a thin quarter.** An empty slot with the right client in it three weeks later beats a full one now, and it will not feel that way at the time.
- **Do not run this once.** Administration shrinks, overrun grows, and the ceiling moves with them.

---

## The skills

- `capacity` runs every calculation above from sections 6 and 10 of `PRACTICE.md`, produces the ceiling, and reports the three tests on taking one more: hours, break-even renewal rate, and which baseline is the one that will slip.
- `forecast` is the other half. It projects next quarter as a range with its own error bars, and it is where you see the emptying pipeline three months before it empties.
- `time-audit` measures the administration figure `capacity` takes as an input. It is the only one of the four non-billable blocks you can actually shrink.
- `screen` is the stop valve. Most capacity problems are engagements that should never have reached a proposal.
- `proposal` caps the fee at the evidence rung, which is the mechanism that turns a lost baseline into a smaller number two years later.
- `revenue` and `next` keep the ceiling honest between runs: three separate revenue numbers, and one action at a time.
