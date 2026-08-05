---
name: antenna-watch
description: Watch the market for the practitioner - sector news, buyer moves, rate movement, competitor positioning and what the ICP complains about in public - and record only what clears a stated relevance bar, reporting nothing when nothing clears it - use for the weekly market sweep, or when the user asks what is moving in their sector.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# antenna-watch

The market moves and a solo practice is the last to hear about it, because there is nobody whose job it is to listen. This skill is that job, run for twenty minutes a fortnight.

It is also the most dangerous skill in this repo, and `LIFECYCLE.md` says why: the antenna has the highest chance of producing confident noise, and noise is worse than nothing. A watch that returns five things every time it runs is not watching, it is generating. Five plausible market observations a fortnight will slowly rewrite a practitioner's picture of their own market with material that nobody checked.

So the design constraint is suppression, not coverage. **Nothing is recorded until it clears the bar in step 2, and a run that records nothing is a successful run.**

## Not signal-watch

Different skill, different unit, easy to confuse.

| | `signal-watch` | `antenna-watch` |
| --- | --- | --- |
| Unit | One named prospect | The market |
| Output | A reason to contact that organisation this week | Evidence that changes who you target or what you say |
| Feeds | Stage 03 | Stages 01 and 02, through `antenna-digest` |
| Cadence | Weekly | Fortnightly, or monthly |

If something is about one named prospect on the pipeline, it is a signal and it belongs in `signal-watch`, in that row. It does not go in the feed. The exception is a prospect used as evidence of a market pattern, which is recorded as the pattern, not as the organisation.

## Reads

Sections 2, 3 and 4 of `PRACTICE.md`. Section 2 is the bar.

```bash
awk '/^## 2\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
```

**This skill never reads section 5 and never says what the practice should charge.** It records what the market did with rates and hands that to a pricing conversation that has the section 5 context. Recording market movement and setting a rate are two different jobs and only one of them belongs here.

If section 2 still contains `[[FILL:` markers, stop. The bar is derived from section 2, and with no ICP on disk there is no bar, and with no bar this skill is a noise generator with a directory to write into.

## Step 1 - Sweep

Six things worth watching, and nothing else. Anything that does not fit one of these six is not on the beat.

| Beat | What you are looking for | Where it lives |
| --- | --- | --- |
| Sector news | Consolidation, regulation, cost shocks, demand shifts in the ICP's sector | Trade press, regulator sites, association news |
| Buyer moves | The buyer role in section 2 appearing, disappearing or changing title across the sector | Appointment notices, job boards, statutory filings |
| Rate movement | Published rates for work like yours moving up or down | Public frameworks and tenders, published rate cards, contract postings that state a figure |
| Competitor positioning | How other practices describe the same result, and what they have started or stopped selling | Their own sites, their public writing, conference agendas |
| ICP complaints | The ICP naming a problem in public, in their own words | Forums, professional network posts, sector podcasts, conference questions |
| Demand shape | Roles and projects being funded that imply the work exists | Job boards, tender portals, grant and funding announcements |

`ICP complaints` is the highest-yield beat and the one that needs the most discipline, because a forum thread is easy to read and easy to over-read. One person's complaint is one person. Record it only when the same complaint appears from two independent people inside the window, and record it as a pattern with both sources.

### With Agent-Reach

<https://github.com/Panniantong/Agent-Reach>

Optional. It gives your agent read access to forums, social platforms, video, RSS and repositories that plain search does not reach well, which is most of the `ICP complaints` and `competitor positioning` beats.

```bash
agent-reach doctor   # check which channels are live before relying on any of them
```

There is no wrapper command to memorise. Name the source you want and let your agent pick the route. See `INTEGRATIONS.md`.

Use a burner account for any platform that needs a login. Platform automation risks restriction or a permanent ban, so use a secondary account you can afford to lose and never the one your professional reputation lives on. Named sessions exist to keep them apart. See the burner section at the top of `INTEGRATIONS.md`.

### Manual fallback, which is fine

Everything below works with plain web search and fetch, and this is the default path.

1. The two or three trade publications covering the sector, restricted to the window.
2. The trade association news page and its published agenda for the year.
3. The regulator or standards body for the sector, consultations and enforcement notices.
4. Job boards, searched on the buyer role title from section 2 and on the problem language from section 2.
5. Public tender and framework portals, which are the only widely available primary source for what this kind of work is actually paid.
6. Three named competitors' own sites and public writing, read for what changed since last time.
7. The one forum, group or comment section where this ICP argues with each other, if one exists. If none exists, say so once and stop looking every run.

Record which sources you could not reach. A gap you know about is manageable. A gap you assume away is not.

## Step 2 - The bar

Four tests. **All four have to pass before an item is written to the feed at all.** This is a gate, not a score. An item that fails any test is discarded in the run and never appears in any output, because a "low confidence" section is just a slower way of recording noise.

**Test 1 - Sourced and dated.** A URL you actually read, and a publication date. No date or no URL, no record. A date you inferred is not a date.

**Test 2 - ICP tie.** It touches at least one named field of section 2: organisation type, size band, sector, geography, buyer role title, blocker role, the trigger situation, what they have already tried, or what they say out loud. Write down which field. If you cannot name the field, the item is interesting and it is not relevant, and those are different things.

**Test 3 - Decision tie.** It would change one of these five decisions, and you can say which and how:

| Decision | Stage |
| --- | --- |
| Who to target, or who to add to the anti-ICP | 02 |
| What the offer says it produces | 01 |
| What the practice can defend charging for it | 01 |
| Which channel is worth the week | 03 |
| An objection that now has to be answered before it is raised | 04 |

If the honest answer is "it is good to know", discard it. Good to know is the entire failure mode of this skill.

**Test 4 - Novelty.** It is not already in `PRACTICE.md`, not already in `antenna/feed.md` inside the last 90 days, and not something the practitioner already knows because they work in this market every day. A restatement of a known truth with a fresh URL on it is noise wearing a citation.

Then a hard cap: **at most five records per run.** If more than five clear the bar, keep the five with the strongest decision tie and discard the rest. If the same run keeps producing more than five, the bar is being applied loosely, not the market moving fast.

## Step 3 - Grade the basis, and never inflate it

Every record carries a basis, and the basis constrains what may be claimed.

| Basis | What it means | What may be claimed |
| --- | --- | --- |
| `primary` | The party concerned published it themselves: a filing, a rate card, a tender, an official statement | State it as fact, with the date |
| `secondary` | A credible third party reported it | State it as reported, and name who reported it |
| `anecdote` | One or two people said it in public | State it as what those people said, never as what the market thinks |

Rate movement is where fabrication is easiest and most expensive, so it gets one more rule. **A rate figure is recorded only from a primary source that states the figure**: a published framework rate, a public tender, a published rate card, a contract posting with a number in it, or a survey that states its method and its sample size. A figure from a blog post, a vendor page, or a summary of a survey nobody can open is not recorded as a rate. It may be recorded as an `anecdote` about what people say rates are, labelled as exactly that.

Never write a number this skill did not read on a page. Never average two figures into a third. Never convert "several practices" into a percentage. Any benchmark that survives into the feed is a working figure to be replaced by what this practice observes in its own negotiations.

## Step 4 - Write the feed

Append to `antenna/feed.md`, newest last. Create the file and the directory on the first run with the H1 `# ANTENNA FEED` and one line saying what it is.

One block per record, exactly these keys, in this order:

```markdown
### 2026-07-29 - <headline, under ten words>

- source: <the url you read>
- published: <YYYY-MM-DD>
- beat: <sector news|buyer moves|rate movement|competitor positioning|icp complaints|demand shape>
- icp_field: <the exact section 2 field it touches>
- decision: <which of the five decisions, and how it would change>
- claim: <one sentence, what the source actually asserts>
- basis: <primary|secondary|anecdote>
- digested: -
```

`digested:` stays `-` until `antenna-digest` reads it and stamps a date. That is the only field anything else writes.

`claim:` is one sentence and it is what the source says, not what it implies. The implication is a judgement and it belongs to the user, in the digest, where they can see the claim next to it.

The feed is append-only. Never rewrite a past record because a later one contradicts it. Write the later one and let the digest handle the contradiction, because a market that changed its mind is itself the finding.

## Output format

```
Swept: <n> sources across <n> beats, window <YYYY-MM-DD> to <YYYY-MM-DD>
Sources unreachable: <names, or none>

Items looked at: <n>
Cleared the bar: <n>
Discarded: <n> - <n> unsourced, <n> no ICP tie, <n> no decision tie, <n> not new

Recorded to antenna/feed.md:
  <date> - <headline> - <beat> - <basis> - decision: <one line>

Next: run antenna-digest at the end of the period.
```

When nothing clears the bar, the entire output is three lines and that is the correct result:

```
Swept: <n> sources across <n> beats, window <YYYY-MM-DD> to <YYYY-MM-DD>
Nothing cleared the bar. <n> items looked at, <n> discarded for <the main reason>.
Nothing recorded. Next sweep <YYYY-MM-DD>.
```

Do not soften that with a "worth keeping an eye on" paragraph. Do not attach the discarded items as a list. A quiet market is a real finding and reporting it plainly is what makes the loud weeks worth reading.

## Rules

- Never record an item that failed any of the four tests, in any section, under any label.
- Never write a rate figure that is not on a page you read, from a primary source.
- Never turn one person's complaint into "the market is saying".
- Never record something about a named prospect. That is a signal and it goes in `signal-watch`.
- Never read section 5 of `PRACTICE.md` and never recommend a fee, a rate or a rate change.
- Never write to `PRACTICE.md` or `.state/`. The feed is the only thing this skill writes.
- Never exceed five records in a run.
- Public sources only. Nothing behind a login that was not published to you.
- Never fill a gap with a guess. Say which sources you could not reach and continue.
- Never store a named individual's contact details. A person's public post is quoted with the platform and the date, not with their address or their employer's phone number.

## Judgement the user has to make, not you

- Whether an item genuinely ties to their ICP, when the tie is arguable. You can name the section 2 field. They know whether it matters in their market.
- Whether a competitor's positioning change is a threat, a validation, or a mistake they are watching somebody else make.
- Whether a complaint pattern is new or is the same complaint they have heard for five years.
- Whether to widen or narrow the beats. Six is the starting set, not a law, and the honest test is whether any record from a beat has changed a decision in two quarters.
