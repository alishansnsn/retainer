# PRACTICE

Ground truth for this practice. Everything else in RETAINER reads from here.

Fill it once with the `init` skill, then edit one section at a time as things change. Put the date you last changed a section next to its heading.

## How to read this file

Do not load this file whole. Load the section you need.

```
# read section 4 only
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md

# read sections 2 and 3
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
```

Section headings are stable. Never renumber them, never rename them, never reorder them. Skills and agents address sections by number.

Section 11 is a worked example for a fictional practice. It is reference material. Never route it to a skill and never treat it as user data.

## Placeholder convention

Unfilled fields look like this:

```
[[FILL: what goes here]]
```

Rules for agents:

- If a section you need still contains `[[FILL:`, stop and tell the user which section is empty.
- If the whole file contains `[[FILL:` markers, run the `init` skill.
- Write `UNKNOWN` where the user genuinely does not know something. `UNKNOWN` is a real answer and skills handle it. An invented answer is not.

## Which skill reads which section

| Skill | Reads |
| --- | --- |
| `init` | writes all sections |
| `value-audit` | 4, 5, 6, 7, 8 |
| `icp-define` | 1, 4, 7, 8 and writes 2, 3 |
| `icp-find` | 2, 3 |
| `enrich` | 2, 9 |
| `signal-watch` | 2, 9 |
| `outreach` | 1, 4, 9 |
| `follow-up` | 1, 4, 9 |
| `referral-ask` | 1, 7, 8, 9 |
| `linkedin-engine` | 2, 9 |
| `screen` | 2, 3, 10 |
| `discovery-prep` | 2, 4 |
| `discovery-debrief` | 4 |
| `proposal` | 4, 5, 8 |
| `objections` | 8 |
| `close-plan` | 10 |
| `intake` | 4, 6 |
| `contract` | 4, plus the payment terms line of 5 |
| `welcome` | 6 |
| `expectations` | 4, 6 |
| `kickoff` | 6 |
| `baseline` | 4, and writes 7 |
| `session-prep` | none |
| `session-note` | none |
| `between` | none |
| `deliverable` | none |
| `measure` | 7, and writes 7 |
| `attribute` | none |
| `case` | 7, 8, and writes 8 |
| `participation` | none |
| `risk` | none |
| `renew` | 4, 8, and writes 7 when a renewal resets the baseline |
| `expand` | 4, 10 |
| `end` | 4, 7, 8, and writes 7 |
| `next` | 10 |
| `progress` | 10 |
| `invoice` | the payment terms line of 5 only |
| `chase` | none |
| `capacity` | 6, 10, plus the two over-delivery lines of 5 |
| `revenue` | 10 |
| `forecast` | 7, 10 |
| `time-audit` | 6, 10 |
| `ledger-save` | none |
| `ledger-replay` | none |
| `antenna-watch` | 2, 3, 4 |
| `antenna-digest` | 2, 3, 4 |
| `quarter-close` | 7, 8, 10 |

Section 5 is read whole by `value-audit` and `proposal` and by nothing else. Of the ten agents, only the Closer receives it whole.

Three skills take a narrow slice of section 5 and none of them sees a rate. `contract` and `invoice` read the payment terms line, because a contract has to say when payment is due and an invoice has to agree with it. `capacity` reads the last two lines, hours worked and hours billed, because unbilled overrun is the largest and most invisible item in the non-billable block. The Chief of Staff agent is passed the payment terms line in its brief rather than reading the section itself, and the Finance agent reads none of section 5 at all: all three facts arrive in its brief. The fee for any given engagement is already agreed by then and arrives as a fact in the `signed:` notes key.

The four stage 06 skills read no section at all, and the Delivery Lead agent reads none either. Delivery works from the client record. A session note shaped by the offer is a session note that argues for the offer, and the record has to survive being read by somebody who does not work here. `risk` reads nothing for the same class of reason: a drift score computed while looking at the fee finds the answer that protects the fee.

Neither antenna skill reads section 5 and neither one recommends a fee. Market rate movement looks like it belongs to section 5 and it does not. It is recorded as an observation with a source and a date, and it is handed to the skill that owns pricing.

### Who writes section 8

**Section 8 has exactly one writer: the `case` skill, run by the Evidence Officer agent. Nothing else writes a row into it, ever.**

Two stages produce claims. Stage 07 produces them from a re-cut, and stage 08 produces one at the end of an engagement. Both go through the same door. `end` composes the closing claim, with its number, its date and its source, and hands it over as a **candidate row**. The Evidence Officer decides whether it goes in, matches it to the existing row format, checks it is not already there, and writes it. If it does not go in, the reason lands on the Gaps line instead.

This mirrors how section 5 is already handled with `contract`. An agent that sets a fee does not also write the terms protecting it. An agent that closes an engagement, and therefore has every reason to want the ending to look good, does not also write the practice's proof table. The claim that enters section 8 sets the rung `proposal` may quote at, which makes it the one write in this system that changes what can be charged.

The same rule covers writes from anywhere else. `quarter-close` reads section 8 and never writes it. The Retention Analyst proposes and never writes. The Managing Partner routes a section 8 write to the Evidence Officer rather than making it itself, even though it holds the whole file. Section 7 is different and stays with the Managing Partner, which is why `measure` and `end` hand their section 7 changes back rather than applying them.

---

## 1. Identity

Last updated: [[FILL: YYYY-MM-DD]]

- **Practice name:** [[FILL: trading name, or your own name]]
- **Operator:** [[FILL: your name]]
- **Contact:** [[FILL: email you want prospects to reply to]]
- **What you do, in one sentence a client would use:** [[FILL: plain words, no category jargon]]
- **Discipline:** [[FILL: consulting / executive coaching / advisory / financial education / other]]
- **Years doing this:** [[FILL: number]]
- **Where you work:** [[FILL: geography, time zone, remote or on site]]
- **Language of business:** [[FILL: e.g. English]]

## 2. Who you serve (ICP)

Last updated: [[FILL: YYYY-MM-DD]]

- **Organisation type:** [[FILL: e.g. owner-managed manufacturer, VC-backed SaaS, family office]]
- **Size band:** [[FILL: revenue, headcount or AUM range]]
- **Sector or niche:** [[FILL: be narrower than feels comfortable]]
- **Geography:** [[FILL]]
- **Buyer role titles:** [[FILL: the person who signs, exact titles]]
- **Blocker roles:** [[FILL: who can stop it, exact titles]]
- **The situation they are in when they need you:** [[FILL: the trigger, not the demographic]]
- **What they have already tried:** [[FILL: usually the thing that failed before you]]
- **What they say out loud when they call you:** [[FILL: their words, not yours]]
- **What it costs them to do nothing, per quarter:** [[FILL: money, or the closest proxy you can defend]]

## 3. Who you refuse (anti-ICP)

Last updated: [[FILL: YYYY-MM-DD]]

Hard filters. If a prospect matches any line here, decline. Write the reason so future you does not relitigate it.

- [[FILL: disqualifier 1 and why]]
- [[FILL: disqualifier 2 and why]]
- [[FILL: disqualifier 3 and why]]
- **Below this fee, decline:** [[FILL: number and currency]]
- **Work you will not do at any price:** [[FILL]]

## 4. Offer

Last updated: [[FILL: YYYY-MM-DD]]

For each offer, one block. Two or three offers is plenty.

### Offer A

- **Name:** [[FILL: what you call it]]
- **Result the client gets:** [[FILL: state it as a change, with a direction and a rough size]]
- **Who it is for:** [[FILL: which slice of section 2]]
- **What is in scope:** [[FILL]]
- **What is explicitly out of scope:** [[FILL]]
- **Length:** [[FILL: weeks or months]]
- **Baseline you measure at the start:** [[FILL: the number or state you record in week one]]
- **Evidence of the result at the end:** [[FILL: what you will be able to show]]
- **Client effort required:** [[FILL: hours of their time, per month. Lower is better.]]

### Offer B

[[FILL: same block, or delete]]

## 5. Pricing and unit

Last updated: [[FILL: YYYY-MM-DD]]

- **Current unit you are priced on:** [[FILL: hour / day / session / month / deliverable / result]]
- **Rate as quoted to clients:** [[FILL: number, currency, per what]]
- **Typical engagement total:** [[FILL]]
- **Payment terms:** [[FILL: up front, monthly, on milestone]]
- **Highest fee ever accepted:** [[FILL: number, and what made it possible]]
- **Last time you raised your rate:** [[FILL: YYYY-MM]]
- **Discount you gave most recently, and why:** [[FILL: be honest, this matters]]
- **Hours actually worked on your last engagement:** [[FILL: number]]
- **Hours you billed or implied on that engagement:** [[FILL: number]]

The last two lines are the over-delivery check. `value-audit` uses them.

## 6. Delivery model

Last updated: [[FILL: YYYY-MM-DD]]

- **Contact cadence:** [[FILL: e.g. one 60-minute call a fortnight, async in between]]
- **Where the work happens:** [[FILL: calls, documents, workshops, in person]]
- **What you hand over:** [[FILL: list the artefacts]]
- **Who does the doing:** [[FILL: you, the client's team, or both]]
- **How you record progress:** [[FILL: file, doc, tracker]]
- **Your hard limit on concurrent clients:** [[FILL: number]]
- **Time you spend per client per month:** [[FILL: hours]]

## 7. Clients

Last updated: [[FILL: YYYY-MM-DD]]

Active and recent. Companies and roles only. No personal contact details in this file.

| Client | Sector | Since | Offer | Fee basis | Status | Baseline recorded? |
| --- | --- | --- | --- | --- | --- | --- |
| [[FILL: company]] | [[FILL]] | [[FILL: YYYY-MM]] | [[FILL: A or B]] | [[FILL]] | active / paused / closed | yes / no |

## 8. Proof

Last updated: [[FILL: YYYY-MM-DD]]

Only things you can date and source. If you cannot point at where it came from, leave it out.

| Claim | Client | Number | Dated | Source | Can you publish it? |
| --- | --- | --- | --- | --- | --- |
| [[FILL: what changed]] | [[FILL: or "anonymised"]] | [[FILL]] | [[FILL: YYYY-MM]] | [[FILL: where the number came from]] | yes / anonymised / no |

**Gaps:** [[FILL: results you believe you produced but cannot evidence. Naming them is the first step to fixing them.]]

## 9. Channels

Last updated: [[FILL: YYYY-MM-DD]]

- **Where your last five clients actually came from:** [[FILL: one line each]]
- **Warm routes available to you:** [[FILL: past colleagues, alumni, associations, communities you are actually in]]
- **Public presence:** [[FILL: profiles, newsletter, podcast, none]]
- **Communities where your buyers gather:** [[FILL: named, with links if online]]
- **Channels you have tried that did not work:** [[FILL: and why you think so]]
- **Outreach volume you can sustain per week:** [[FILL: number of first messages]]

## 10. Constraints and capacity

Last updated: [[FILL: YYYY-MM-DD]]

- **Selling hours available per week:** [[FILL: number]]
- **Delivery hours available per week:** [[FILL: number]]
- **Open client slots right now:** [[FILL: number]]
- **Revenue target for the quarter:** [[FILL: number and currency]]
- **Committed revenue already booked this quarter:** [[FILL]]
- **Minimum revenue you need to be fine:** [[FILL]]
- **Personal constraints:** [[FILL: travel, caring, health, other work]]
- **What you will not sacrifice:** [[FILL]]

---

## 11. Worked example (reference only, fictional)

This section is an illustration of a filled file. It describes a practice that does not exist. Never route it to a skill and never copy its numbers into your own sections.

### 11.1 Identity

- Practice name: Ridgeline Advisory
- Operator: the principal (sole operator)
- Contact: hello@ridgeline.example
- What you do, in one sentence a client would use: "She finds the margin that has leaked out of a factory and helps the owner get it back."
- Discipline: operations and margin advisory
- Years doing this: 11
- Where you work: UK and Ireland, GMT, on site for the first two weeks then remote
- Language of business: English

### 11.2 Who you serve (ICP)

- Organisation type: owner-managed food and drink manufacturers
- Size band: GBP 40m to 120m revenue, 80 to 400 staff
- Sector or niche: chilled and ambient food manufacturing, private label heavy
- Geography: UK and Ireland
- Buyer role titles: Owner, Managing Director, Group Operations Director
- Blocker roles: Finance Director, Group Operations Manager
- The situation they are in when they need you: gross margin has fallen three to six points over two years, volume is flat or up, and nobody can say exactly where it went
- What they have already tried: a Big Four cost review that produced a deck, and a new ERP module nobody uses
- What they say out loud when they call you: "We are busier than ever and making less money."
- What it costs them to do nothing, per quarter: on GBP 60m revenue, four points of gross margin is roughly GBP 600k a quarter

### 11.3 Who you refuse (anti-ICP)

- Private equity portfolio companies inside their first year of ownership. The sponsor rewrites the mandate every six weeks and the baseline never holds.
- Businesses under GBP 15m revenue. There is not enough margin to recover to pay for the work, so the engagement cannot succeed on its own terms.
- Anyone who wants the work framed as headcount reduction. It poisons the shop-floor cooperation the method depends on.
- Below this fee, decline: GBP 18,000
- Work you will not do at any price: expert witness, redundancy programmes, interim operational management

### 11.4 Offer

**Offer A - Margin Recovery**

- Name: Margin Recovery
- Result the client gets: two to four points of gross margin identified and at least half of it recovered inside two quarters
- Who it is for: chilled manufacturers, GBP 40m plus, with private label exposure
- In scope: line-level yield and waste analysis, changeover time study, specification versus actual cost reconciliation, supplier price-variance review, a recovery plan the client's own team runs
- Out of scope: implementing the plan, hiring, ERP configuration, negotiating with retailers
- Length: 14 weeks, then an optional quarterly review
- Baseline recorded in week one: gross margin by product family for the trailing 12 months, waste percentage by line, average changeover minutes by line
- Evidence of the result at the end: the same three measures, re-cut on the same definitions, signed off by the client's Finance Director
- Client effort required: six hours a month from the Operations Director, two from Finance

**Offer B - Quarterly Margin Review**

- Name: Quarterly Margin Review
- Result: the recovered margin does not leak back
- Who it is for: past Margin Recovery clients only
- In scope: one day on site a quarter, the three measures re-cut, a one-page variance note to the owner
- Out of scope: anything new
- Length: rolling, 12-month terms
- Baseline: closing position of the Margin Recovery engagement
- Evidence: quarter-on-quarter movement in the same three measures
- Client effort required: two hours a quarter

### 11.5 Pricing and unit

- Current unit priced on: month, for Offer A. Day, for one legacy client.
- Rate as quoted: Offer A, GBP 9,000 a month for 14 weeks. Offer B, GBP 2,200 a quarter.
- Typical engagement total: GBP 29,000
- Payment terms: 40 per cent on signature, balance monthly
- Highest fee ever accepted: GBP 46,000. The client had already lost a retailer listing over cost and had a board date to hit.
- Last time you raised your rate: 2025-09
- Discount you gave most recently, and why: 15 per cent to a referred client because the referrer asked. No reason connected to the value of the work.
- Hours actually worked on your last engagement: 210
- Hours billed or implied on that engagement: 140

### 11.6 Delivery model

- Contact cadence: two weeks on site at the start, then a 60-minute call each fortnight
- Where the work happens: on the factory floor first, then in documents
- What you hand over: the baseline pack, a weekly one-page variance note, the recovery plan, a closing evidence pack signed by Finance
- Who does the doing: the client's team, always. You diagnose and design.
- How you record progress: one running document per client, plus the three measures in a spreadsheet
- Hard limit on concurrent clients: 3 on Offer A, plus any number on Offer B
- Time per client per month: 34 hours on Offer A, 3 on Offer B

### 11.7 Clients

| Client | Sector | Since | Offer | Fee basis | Status | Baseline recorded? |
| --- | --- | --- | --- | --- | --- | --- |
| Halbrook Foods | chilled ready meals | 2024-03 | A then B | monthly | active | yes |
| Merren Provisions | ambient sauces | 2025-01 | A | monthly | active | yes |
| Ashcote Dairy | dairy | 2023-06 | A | day rate | closed | no |
| Fenwick Bakery Group | bakery | 2025-11 | A | monthly | active | partial |

### 11.8 Proof

| Claim | Client | Number | Dated | Source | Can you publish it? |
| --- | --- | --- | --- | --- | --- |
| Gross margin recovered on two product families | Halbrook Foods | 3.1 points | 2024-11 | client management accounts, FD sign-off | anonymised |
| Waste reduced on the ready-meal line | Halbrook Foods | 6.4% to 3.9% | 2024-10 | line waste log | yes |
| Changeover time cut across four lines | Merren Provisions | 71 min to 44 min | 2025-06 | time study, repeated | anonymised |
| Annualised margin benefit | Merren Provisions | GBP 780k | 2025-07 | joint model with client Finance | no |

**Gaps:** the Ashcote Dairy engagement produced a bigger result than Halbrook and there is no baseline, so there is no defensible claim from three years of work. Fenwick's baseline is missing the changeover measure because the first two weeks were cut short.

### 11.9 Channels

- Where the last five clients came from: two referrals from the same Finance Director who moved firms, one from a trade association talk, one inbound from a comment left on an industry forum thread about yield loss, one from a former colleague now at a packaging supplier
- Warm routes available: 14 years of contacts across three manufacturers, two trade associations, one supplier network that sees inside 60 factories
- Public presence: a professional profile, and a short monthly note to 340 subscribers
- Communities where buyers gather: two trade association regional groups, one closed operations forum, the annual sector conference
- Channels tried that did not work: paid ads, generic cold email with no signal. Both put the offer first and the buyer's situation nowhere.
- Outreach volume sustainable per week: 5 first messages, written by hand

### 11.10 Constraints and capacity

- Selling hours available per week: 4
- Delivery hours available per week: 30
- Open client slots right now: 1 on Offer A
- Revenue target for the quarter: GBP 90,000
- Committed revenue already booked this quarter: GBP 61,400
- Minimum revenue needed to be fine: GBP 45,000
- Personal constraints: no travel in school holidays, Fridays are not available
- What you will not sacrifice: the two weeks on site at the start of every Offer A engagement. Without it there is no baseline, and without a baseline there is no proof.
