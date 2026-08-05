# INTEGRATIONS

Six optional integrations. Two make stages 02, 03, 04 and 10 cheaper and faster. One removes the chasing from stage 05. Two produce client documents at stage 06. One removes the assembly from stage 09 billing. None of them is required.

You can run every skill in this repo with no integrations at all. `icp-find`, `enrich`, `signal-watch`, `linkedin-engine`, `antenna-watch`, `contract`, `deliverable` and `invoice` each document a manual path that uses only your agent's built-in web tools, a browser, a PDF and your own judgement. Start there. Add an integration when the manual path is the thing slowing you down, and not before.

The first two touch a platform account and the burner warning below applies to both. The other four do not touch a social platform at all and have a different risk shape, described in their own sections. Three of those four never make a network call: typst and Stirling-PDF are local, and Stirling-PDF stays local for a reason the section spells out.

---

## Read this first - use a burner account

Every platform in this file prohibits automated access in its terms. Not "discourages". Prohibits. The local outreach tool's own legal notice puts it plainly: there is no safe level of automation, and even low-volume use carries risk.

What that risk looks like when it lands:

- Temporary restriction, permanent suspension, or a full ban
- Loss of your connections, your message history and your network in one action
- No appeal that arrives on a useful timescale, and no export

**The rule for this repo: any account you point automation at is an account you can afford to lose.**

That means a secondary account. Not the profile your clients look at before a call. Not the profile that carries eleven years of connections, your recommendations, and the record of who you worked with. If the account being restricted would cost you a client conversation, it is the wrong account.

Named sessions exist precisely so you can keep the two apart:

```bash
linkedin-cli session open --session burner
linkedin-cli login        --session burner
```

The session name scopes the browser profile and the stored login. One session for the account you automate, one for nothing at all, and the account your reputation lives on never appears in a command.

Three more things the local tool does with the account you give it, all documented in its own legal notice at `~/Desktop/Work/Pitches/linky/LEGAL_NOTICE.md`, all worth knowing before you hand over a login:

- **It sends promotional connection requests about itself, from your account.** That is the freemium model. The volume is a fraction of your own activity and it is unrelated to your targets, but it is your account doing it.
- **Outside the EU, EEA, UK, Switzerland, Canada, Brazil, Australia, Japan, South Korea and New Zealand, it auto-subscribes the account's email to its own newsletter** on first run, without an explicit opt-in. You can turn it off in the admin interface or at onboarding.
- **It contributes resolved work email addresses to a central store the project maintainer operates**, and reads from that store before spending a paid lookup. Outside the EU, EEA, UK and Switzerland, contribution is on by default and cannot be turned off without editing the source. Emails you contribute may be served to other operators. Contacts located in the EU, EEA, UK, Switzerland, or of undetermined location, are never written to it.

None of that is hidden and none of it is a reason to avoid the tool. It is a reason to give it an account you chose deliberately.

Every skill in this repo that touches a platform login repeats a one-line pointer back to this section. If you find one that does not, that is a bug.

---

## RETAINER reads credentials from nowhere

This is a hard boundary, not a preference.

The outreach tool owns its own secrets. They live in its own env file at `~/Desktop/Work/Pitches/linky/ali.env`, which is already in that project's `.gitignore`, plus whatever it stores in its own database and browser session state.

**Rules for agents, without exception:**

- Never read, open, `cat`, `grep`, source, or fetch that env file or any file like it.
- Never copy a credential out of it, into a prompt, into a draft, into `.state/`, into `PRACTICE.md`, or into a terminal.
- Never echo a credential, a session cookie, a token or a password, even to confirm it exists.
- Never reference its contents in output, a summary, a log line, or an error message.
- Never write a credential into any file in this repo. `PRACTICE.md` holds an email address you want prospects to reply to and nothing else that could be used to log in as you.

RETAINER calls the tool's CLI and reads what the CLI prints on stdout. That is the entire integration surface. If a task appears to need a credential, it does not: it needs the tool to already be logged in, which is the user's job and happens once, interactively, outside this repo.

If a skill ever seems to require reading that file, stop and say so. It is a bug in the skill, not a permission to open it.

---

## OpenOutreach - local adapted copy

`~/Desktop/Work/Pitches/linky`

A locally adapted copy of OpenOutreach. Point every command in this repo at that directory, not at the public upstream. The local copy is what has been read, configured and adapted, and its behaviour is what the rest of this file describes.

A LinkedIn and email outreach daemon. Its own README pitches powerful automation without account bans or subscription lock-in. Read that claim next to the burner warning above and hold both.

You describe your product and your target market. It generates platform searches, scrapes and embeds candidate profiles, runs a Bayesian model over them to decide who to evaluate next, has an LLM classify each one, and surfaces qualified leads. It also tries to resolve a qualified lead's work email locally so you can write to them by hand.

**Used by:** `icp-find` (lead discovery), `enrich` (buyer identification and email resolution), `linkedin-engine` (reading profiles and posts for the engagement queue), `signal-watch` (profile and post reads). Not used by `outreach`, `follow-up`, `referral-ask` or anything in stage 04. See the limits below.

**Licence:** GPLv3. It is a separate program you run yourself. Read its licence before you build anything on top of it.

### What you need first

1. **A LinkedIn account: email and password.** Read the burner section. Decide which account before you type either.
2. **An already-authenticated local CLI for AI.** By default the daemon shells out to a locally installed, logged-in agent CLI and uses your existing subscription. No LLM API key. That authentication is machine-local, so the daemon runs best on the machine where you are already logged in.
3. **Optionally, an OpenRouter key instead.** Set it in the admin interface under `SiteConfig.llm_api_key` and all AI routes over HTTP to OpenRouter, pay per token, fully headless, no local CLI needed. Pick one route. Do not put the key anywhere in this repo.
4. **A written description of your offer and your target market.** Take these from sections 2 and 4 of `PRACTICE.md`.

### Setup

Docker is the quickest path. First run walks you through interactive onboarding and asks for the platform login there. Data persists on the host between restarts.

```bash
docker run --pull always -it -e ENABLE_VNC=true -p 5900:5900 -p 6080:6080 \
  -v ~/.openoutreach/data:/app/data ghcr.io/eracle/openoutreach:latest
```

With `ENABLE_VNC=true` you can watch the browser at `http://localhost:6080/vnc.html`. Watch the first session. It is the cheapest way to learn what the tool actually does with the account.

From the local copy, running directly:

```bash
cd ~/Desktop/Work/Pitches/linky
make setup   # deps, browsers, migrations, CRM bootstrap
make run     # interactive onboarding on first run, resumable after that
```

The admin interface is where configuration lives. A `SiteConfig` for keys and behaviour, a `Campaign` for the market you are targeting, rate limits per profile.

```bash
python manage.py createsuperuser   # first time only
make admin
# then open http://localhost:8000/admin/
```

### The CLI, which is the part RETAINER actually calls

The platform layer is also published standalone as `linkedin-agent-cli`. Every verb prints a human summary, or the full result as JSON with `--json`, and errors go to stderr with stable types. That is a clean tool-use contract, and it is the only surface RETAINER uses.

```bash
pip install linkedin-agent-cli
python -m playwright install chromium

linkedin-cli session open --session work          # launch and bind a browser
linkedin-cli login        --session work          # authenticate in that session
linkedin-cli search "head of growth" --network first --json
linkedin-cli profile some-public-id --json
```

**Sessions are named and scoped.** `--session work` is a different browser profile and a different stored login from `--session burner`. Use that. One named session per account, named for what it is, and never two accounts in one session.

RETAINER uses the read verbs. `search` and `profile` feed `icp-find`, `enrich` and `linkedin-engine`. The send verbs exist and RETAINER does not call them. See the next section for why.

---

## Agent-Reach

<https://github.com/Panniantong/Agent-Reach>

Gives your agent read access to forums, social platforms, video, RSS and code repositories through one CLI, without paying for platform APIs.

**Used by:** `signal-watch` (trigger events), `enrich` (role and route research), `icp-find` (finding where your buyers actually gather), `discovery-prep` (what has changed at a prospect in the last 90 days), `objections` (what the prospect's sector says out loud about this kind of spend), `antenna-watch` (sector news, competitor positioning and public complaints from the ICP).

**Licence:** MIT.

### What it can read

Web pages, GitHub, YouTube, RSS, Twitter/X, Reddit, LinkedIn, Facebook, Instagram, plus several Chinese-language platforms including Bilibili, Xiaohongshu, V2EX, Xueqiu and Xiaoyuzhou.

Most sources need no configuration. A few need you to be logged in, which you do by exporting cookies from your browser or by signing in through a browser session it controls. Anything that needs a login gets the burner account. See the top of this file.

### What you need first

- Python 3.10 or later
- Node.js, the `gh` CLI, and `mcporter`. It installs these itself if they are missing.

### Setup

Installation is driven by your agent. Give it this instruction:

```
Install Agent Reach for me: https://raw.githubusercontent.com/Panniantong/agent-reach/main/docs/install.md
```

The agent reads that document and completes the install. To update later, point it at `update.md` in the same directory.

Then check what actually works:

```bash
agent-reach doctor
```

That prints the status of every channel. Some will be green with no setup. Others will say they need a login. Configure only the ones you need:

```bash
agent-reach configure reddit
agent-reach configure linkedin
```

### How it behaves

There is no wrapper command you call for every read. Agent-Reach installs its own skill file, and your agent then knows which underlying tool to reach for. Web pages go through a reader service, GitHub through `gh`, YouTube through `yt-dlp`, RSS through a feed parser, and so on. You ask for the content and it picks the route.

That means the skills do not hard-code Agent-Reach commands. They name the sources they want and let your agent get them however it can. If Agent-Reach is installed, more sources are reachable. If it is not, the skill falls back to plain web search and tells you which sources it could not check.

---

## Documenso

<https://github.com/documenso/documenso>

An open source alternative to the large electronic signature platforms. Self-hostable, or run as a hosted service by the people who build it.

**Used by:** `contract`, and nothing else. Stage 05 only.

**Licence:** AGPL v3. You are running it, not redistributing it, so this is almost certainly irrelevant to you. Read it before you modify it and host it for other people.

### What it actually buys you

One thing: you stop chasing a PDF. The document goes out, both parties sign in a browser, there is an audit trail, and a countersigned copy lands in both inboxes without anybody scanning anything.

That is worth something on the eighth engagement of the year. It is not worth a deployment on the first one. The manual path in `contract` produces the same signed contract with four more emails.

### What you need first

- **Hosted:** an account and an API token. This is the sensible starting point.
- **Self-hosted:** Docker, a Postgres database, an SMTP route for the emails it sends, and **a signing certificate you generate yourself.** The certificate is the part that trips up most first deployments. A self-signed `.p12` works and produces a signature that PDF readers flag as untrusted. A certificate from a real authority does not, and costs money.

Self-hosting is worth it if client documents may not leave infrastructure you control. It is not worth it to save a subscription.

### How RETAINER uses it

`contract` builds the document, creates it in Documenso as a **draft** with the recipient and the signature fields placed, and stops. It reports the draft URL. The user opens it, reads it, and presses send.

That boundary is not negotiable and it is the same boundary the rest of this file draws. Sending a contract is a transmission to a third party, it is the least recoverable action in stage 05, and `ETHOS.md` principle 5 is why the button belongs to a human.

```bash
# create as a draft only. never call the send endpoint.
curl -s -X POST "$DOCUMENSO_URL/api/v1/documents" \
  -H "Authorization: $DOCUMENSO_API_TOKEN" \
  -F "file=@contracts/<id>-<YYYY-MM-DD>.pdf" \
  -F 'recipients=[{"email":"<signer>","name":"<signer>","role":"SIGNER"}]'
```

The token lives in the user's shell environment. The credentials rule at the top of this file applies without modification: reference `DOCUMENSO_API_TOKEN` by name, never read its value, never echo it, never write it into any file in this repo, including a client record.

### The honest limits

- **The API has more than one version and they are not identical.** There is a v1 and a newer one alongside it. Check <https://docs.documenso.com> before wiring anything and pin the version you use. The snippet above is the shape of the call, not a promise about the current endpoint.
- **The signing certificate on self-host is your problem**, and an untrusted signature in a PDF reader is a bad look on a contract. Sort it before the first real client, not during.
- **It does not tell you whether an electronic signature is valid where you are.** Most jurisdictions accept them for a services contract. Some documents in some places still need wet ink. That is a question for a solicitor and this repo is not one.
- **The free hosted tier has document limits.** A solo practice signing under ten engagements a year will not notice. Check anyway.
- **It does not read your contract.** It moves a PDF and collects signatures. Every clause that prevents a dispute was written by `contract` before Documenso saw the file, and a signing platform has never once saved an engagement from a scope argument.

### The manual fallback, which is fine

Export to PDF. Email it to the signer with the deposit invoice attached at the same time. They sign and return it however their organisation does that. You countersign. File it at `clients/<id>/contract/<YYYY-MM-DD>-signed.pdf`.

Attaching the invoice with the contract rather than after it removes about a week of drift and nobody has ever objected to it. That single habit is worth more than the integration.

---

## typst

<https://github.com/typst/typst>

A markup typesetting system. You write markup, it produces a PDF.

**Used by:** `deliverable`, and nothing else. Stage 06 only.

**Licence:** Apache 2.0.

### What it actually buys you

An agent writes typst the way it writes markdown, so the document is **generated rather than designed**. That is the whole argument. When a figure turns out to be wrong, you correct the source and recompile, and the document is right again in four seconds. A document that was laid out by hand has to be laid out by hand again, which is why in practice it never is, and why the number stays wrong.

The template lives in `brand/`. `brand/tokens.typ` holds the colours, spacing and type scale, `brand/document.typ` holds the one document function, and `brand/example.typ` compiles as a worked example. Skills import `document.typ` and never copy it, because two copies drift and then the fourth client document does not look like the first three.

### What you need first

One binary.

```bash
brew install typst      # or a prebuilt binary from the releases page
typst compile clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.typ
```

No account, no service, no network call. It reads a file and writes a file.

### The honest limits

- **It is a typesetter, not a designer.** It will set badly judged content beautifully. `brand/README.md` covers the four document kinds and the reason there is no fifth, and most things stage 06 produces are not documents at all.
- **The language is young and it moves.** Syntax has changed across versions. Pin the version you compile with and check the current reference before writing anything clever.
- **A compile failure is a broken build, not a warning.** If the client document has to go out today, compile it the day before.
- **It has no idea what your numbers mean.** Every figure in a generated document came from a file somebody else wrote, and the regeneration argument only pays off if that file is the one you corrected.

### The manual fallback, which is fine

Markdown in an email body. Or write the content, print to PDF, and add the practice name, the client name and a page footer by hand. Ten minutes, and the document is exactly as useful to the client.

Full coverage is in `skills/deliverable/SKILL.md`, including the table of things that should not be documents.

---

## Stirling-PDF

<https://github.com/Stirling-Tools/Stirling-PDF>

A local toolkit for operations on PDFs that already exist: merge, split, stamp, rotate, extract pages.

**Used by:** `deliverable`, and nothing else. Stage 06 only.

### What it actually buys you

The part typst cannot do. typst generates your own documents. Stirling-PDF works on files you did not generate: the client's own report you are appending, the countersigned contract going into a closing pack, the scanned appendix somebody sent as eleven separate files.

```bash
docker run -d -p 8080:8080 -v ./stirling:/configs stirlingtools/stirling-pdf:latest
```

One command, then a local web interface and an API on `localhost`.

### The rule that belongs here rather than only in the skill

**Never upload a client document to a hosted instance you do not control.** Not a public one, not a convenient one, not once.

The request body carries their numbers, their staff names and their contract terms. A merge is a thirty-second convenience and the upload is permanent in a way you cannot audit. Self-host it or use the desktop tool you already have. This is the same boundary the credentials section at the top of this file draws, applied to content rather than secrets.

### The honest limits

- **It is a deployment.** A container, a port, and a thing to keep updated, in exchange for merging PDFs. Be honest about whether that trade is worth it at your volume.
- **A hosted instance is the wrong answer for client material.** See above. This is the limit that matters and it is the easy one to ignore on a busy afternoon.
- **It does not read the document either.** Merging a pack in the wrong order produces a correctly merged pack in the wrong order.
- **OCR and conversion features exist and are not what this is for here.** `deliverable` uses merge, stamp and split.

### The manual fallback, which is fine

Any desktop PDF tool merges and splits by dragging pages. For a practice producing a dozen documents a year, that is faster than a deployment and always will be.

---

## Invoice Ninja

<https://github.com/invoiceninja/invoiceninja>

Invoicing, quotes and time tracking. Self-hostable, or run as a hosted service by the people who build it.

**Used by:** `invoice`, and nothing else. Stage 09 only. `chase` deliberately does not use it and the section below says why.

**Licence: read it before you build on it.** It is source-available rather than OSI open source, and the terms restrict providing it to third parties as a hosted service. Running it for your own practice is the ordinary case and is almost certainly fine. Check the `LICENSE` file in the repository yourself, because the project's licensing has changed across major versions and this file is not a substitute for reading it.

### What it actually buys you

Three things: a sequential invoice number you cannot accidentally reuse, a record of what was raised and what was paid that your accountant can read, and the assembly of a correctly formatted document from fields you already hold.

That is worth something at forty invoices a year. It is worth nothing at eight. The manual path in `invoice` produces the same document from a markdown file and a PDF export, and the seven fields that determine whether you get paid are the same either way.

### What you need first

- **Hosted:** an account and an API token. The sensible starting point.
- **Self-hosted:** a PHP application server, a database, and **a working outbound mail route.** The mail route is the part that trips up most first deployments, in the same way the signing certificate is for Documenso. Sort it before the first real invoice, not during.

### How RETAINER uses it

`invoice` assembles the invoice, creates it in Invoice Ninja as a **draft** with the client, the legal entity, the purchase order number, the line description and the due date, attaches the evidence page, and stops. It reports the reference. The user opens it, reads it, and sends it.

The token lives in the user's shell environment. The credentials rule at the top of this file applies without modification: reference the variable name, never read its value, never echo it, never write it into any file in this repo, including a client record or an invoice file.

**Never call the send or email endpoint, and never enable the automatic payment reminders.** The reminder feature is the one thing in this tool that transmits to a client on a schedule with nobody reading it. It is exactly the failure `chase` exists to prevent: rungs 0 to 2 are template and could be scheduled, and rungs 3, 4 and 5 are judgement about a relationship, a contract clause and a decision to stop working. A scheduler cannot make any of the three, and a client who receives an automated escalation about money will remember it for longer than the invoice.

That is also why `chase` writes to `drafts/` and not into this tool. The ladder is a sequence of decisions, not a sequence of emails.

### Time tracking, and the narrow use it has here

The tool tracks time. RETAINER does not price on time, and no figure it produces ever reaches a client, a proposal, an invoice line or a contract.

The one legitimate use is internal: `capacity` needs hours per client per month to compute a ceiling, and `time-audit` needs hours per administrative task to rank them. Both files say the same thing in their own rules. Measure hours to plan with, never to sell with.

### The honest limits

- **It is source-available, not open source.** Read the licence. This is the first thing to check and the easiest to assume.
- **The API and its endpoints move between major versions.** Check the current reference before wiring anything and pin the version you use.
- **It does not know your contract.** Payment timing, the suspension date and the quiet clause come from `clients/<id>/brief.md`, where `contract` wrote them. The tool will happily let you invoice on a schedule nobody agreed to.
- **It does not know your tax position.** What you are required to charge, register for or state is a question for your accountant, and so is the treatment of a written-off invoice. This repo is not qualified on any of it.
- **Its reminder feature is off, permanently.** See above.
- **A sequential number is only unbroken if everything goes through it.** One invoice raised by hand outside the tool creates a gap you will be asked about at audit and will not remember.

### The manual fallback, which is fine

A markdown file at `invoices/<id>-INV-<NNNN>.md` with the seven fields and the evidence page under a `## Evidence` heading, exported to PDF, emailed to the billing contact or submitted through the portal, with the submission date recorded. A running list of number, date, amount, due date and paid date.

Under forty invoices a year that is not the thing slowing you down.

---

## What RETAINER uses these for, and what it refuses to

**Discovery, enrichment and signal reading. Nothing else.**

Pull the list out, put it into `.state/engagements.md`, and stop there. Reading is where the leverage is and where the risk is lowest. Sending is where both invert.

This is a deliberate position, not an oversight, and it has two parts.

**Automated sending on a platform you care about is a bad trade.** The upside is volume. The downside is the account, and the account is the asset. You cannot buy back eleven years of connections with a better sequence. Even on a burner, the arithmetic is poor: the whole argument in `playbooks/metered.md` is that you win by writing a message that proves you understood one specific situation. A sequence that sends itself cannot do that. A solo practice sending five good messages a week beats one sending five hundred generic ones, and the five hundred cost an account.

**You carry the compliance risk, entirely.** Cold email is regulated. GDPR and PECR in the UK and EU, CAN-SPAM in the US, CASL in Canada, the Spam Act in Australia, and sector rules on top. You are the sender, you are the data controller, and you are the one who answers for it. Resolving and storing a person's work email is itself processing of personal data. The tool provides the mechanism, not legal cover, and it states plainly that it assumes no liability. Neither does this repo, and neither of us is giving you legal advice.

So the boundary is:

| RETAINER will | RETAINER will not |
| --- | --- |
| Run read verbs and search verbs | Run send, connect or message verbs |
| Resolve an address through the tool's own resolver | Construct an address from a pattern |
| Write drafts to `drafts/` and wait | Send, schedule, queue or transmit anything |
| Record what a signal was and where it came from | Enrol a prospect in an automated sequence |
| Tell you which touch in a sequence is due today | Fire that touch for you |
| Create an invoice as a draft and report its reference | Send an invoice, or enable an automatic payment reminder |
| Tell you which chase rung is due today and draft it | Run a dunning sequence, or escalate to a client without a human |
| Generate and merge a client document on your own machine | Upload a client document to a hosted instance you do not control |

`follow-up` sequences the touches and hands each one to you. `linkedin-engine` builds the queue and you do the clicking. `ETHOS.md` principle 5 is the reason: the recoverable option is the default, and a sent message is the least recoverable thing in this system.

---

## All six are optional, and every skill says so

| Skill | Uses | Manual fallback |
| --- | --- | --- |
| `icp-find` | OpenOutreach discovery | Trade association directories, statutory registers, conference lists. Path A in the skill, and it is the default. |
| `enrich` | OpenOutreach address resolution, Agent-Reach reads | Leadership pages, statutory filings, trade press appointment notices. Source order is in the skill. |
| `signal-watch` | Agent-Reach | Filings, company news pages, trade press, job boards, RSS. Seven manual sources listed in the skill. |
| `linkedin-engine` | `linkedin-cli` read verbs for the queue | Open the platform in a browser for 20 minutes, three days a week. Slower per prospect and better per comment. |
| `discovery-prep` | Agent-Reach for the 90-day sweep | Plain web search plus the prospect's own newsroom and filings. |
| `objections` | Agent-Reach for sector commentary | The user's own memory of the last five fee conversations, which is better data anyway. |
| `contract` | Documenso, draft creation only | PDF by email with the deposit invoice attached, countersign, file it. Four more emails and the same signed contract. |
| `deliverable` | typst for generation, Stirling-PDF for merge and split | Markdown in an email body, or print to PDF and add three things by hand. Ten minutes and the document is exactly as useful. |
| `invoice` | Invoice Ninja, draft creation only | Markdown invoice, PDF export, email or portal, submission date recorded. Same seven fields either way. |
| `antenna-watch` | Agent-Reach | Trade press, association news, regulator notices, job boards, public tender portals, three named competitors' own sites. Seven manual sources listed in the skill, and this is the default path. |

Any skill that cannot reach an integration says which sources it could not check and continues. A gap you know about is manageable. A gap you assume away is not.

---

## Deciding whether you need any of them

| Situation | What to do |
| --- | --- |
| You are trying RETAINER for the first time | None. Run `init` and `value-audit`. They need no integrations. |
| You have fewer than 30 prospects and a warm network | None of the prospecting ones. Manual `icp-find` and `referral-ask` will beat both, because your warm routes are better data than any tool has. |
| You have signed fewer than five engagements this year | Not Documenso. Emailing a PDF is not the thing slowing you down. |
| You are chasing signatures more than twice per engagement, or client documents may not leave your own infrastructure | Documenso. Lowest risk of the three, because it touches no platform account. |
| You are sending fewer than five client documents a year | Neither typst nor Stirling-PDF. The manual fallback in `deliverable` is genuinely fine. |
| You have merged a closing pack by hand twice and been annoyed both times | Stirling-PDF, self-hosted, never a hosted instance. |
| You raise fewer than forty invoices a year | Not Invoice Ninja. A markdown file and a PDF export is not what is slowing you down. |
| You are reconstructing what was raised and paid at the end of every quarter, or your accountant has asked twice | Invoice Ninja. It touches no platform account and the risk shape is the same as Documenso. |
| You are burning hours a week on manual prospect research | Agent-Reach. Cheap, MIT-licensed, read-only, lowest risk of the two. |
| You are watching the market by hand more than an hour a fortnight | Agent-Reach, on the same reasoning as the prospect research row above. `antenna-watch` runs without it and says which sources it could not reach. |
| You need volume discovery and address resolution, and you have read the whole of this file | The local OpenOutreach copy, discovery and enrichment only, on a burner account. |
| You are about to point it at the profile your clients look at | Stop. Read the burner section again. |
| You want an automated cold sequence that sends itself | Not what this is for. Read `playbooks/metered.md` and reconsider. |
