---
name: deliverable
description: Produce a branded client document from typst source using the template in brand/, with Stirling-PDF for merge, stamp and split, both optional and with a documented manual fallback - use when a client genuinely needs a document rather than an email.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# deliverable

A branded PDF looks like proof of effort, and usually it is proof of effort. That is the problem with it.

`ETHOS.md` principle 2 is unambiguous: the instinct to produce something substantial when a client seems unsure of your worth is the mechanism that keeps the hourly trap shut. A document costs the client attention to consume and costs you an afternoon to make, and neither of those was what you were hired for. Most of what wants to be a document should be four lines in an email body.

And yet. Some things genuinely have to be documents. A proposal that goes to procurement, an evidence note that goes to a finance director who was not in any of the rooms, a closing pack that outlives the buyer who commissioned it. When those exist they should look like a firm produced them, because a good argument typed into an email body loses to a worse argument in a well-set PDF for reasons that have nothing to do with the argument.

**So the rule is not "no documents". It is few documents, all identical.** The identical part is what `brand/` exists for.

## When a document is the wrong answer

Check this first. It is the most valuable thirty seconds in the skill.

| The thing | A document? | What it actually is |
| --- | --- | --- |
| A session note | No | One page of markdown in an email body. `session-note`. |
| A nudge between sessions | No | Four lines. `between`. |
| A month note | No | Email body. `between`, which documents the one exception. |
| The expectations page | No | The body of the second welcome email. `expectations` says so directly. |
| A welcome pack | No | It should not exist. `welcome` explains why at length. |
| A methodology explainer | No | It should not exist. `kickoff` explains why. |
| A proposal | Yes | `kind: Proposal` |
| A quarter or mid-point review | Yes | `kind: Review` |
| An evidence or case note | Yes | `kind: Evidence` |
| A closing pack | Yes | `kind: Evidence`, merged with the ledger extract |

Four kinds, and the list is short on purpose. A document that fits none of them is almost always a document that should have been a message, and offering to produce it is the failure `ETHOS.md` principle 2 describes.

## Reads

`brand/README.md` for the template contract, and `brand/tokens.typ` for what has been filled in.

The client record, for content: the header block of `clients/<id>/brief.md`, the `## M<n>` blocks and `## Re-cuts` table of `clients/<id>/ledger.md`, and whichever session notes the document draws on.

Whatever the calling skill hands over. `proposal` passes its option blocks, stage 07 passes a re-cut. This skill does not go looking for material it was not given.

**No section of `PRACTICE.md`.** The calling skill has already read what it needed and passes the content in. A typesetting step that reads the rate card is a typesetting step that will eventually put a rate in a document that should not have one.

## Preconditions

1. The document is one of the four kinds. If it is not, stop and say what it should be instead.
2. **The tokens file has been filled in.** A document with placeholder branding on it is worse than plain markdown, because plain markdown does not claim to be a firm.

```bash
grep -n 'Your Practice' brand/tokens.typ   # no output means it has been filled in
```

3. The user is going to read the whole thing before it goes anywhere. This skill stops at the file and never at the send.

## The HTML page, which is the default

`brand/page.md` holds the whole contract: copy `brand/page.html`, fill the slots from `brand/kit.json`, one self-contained file that reads in light and dark, prints cleanly and needs nothing installed. Run `brand-kit` first if `brand/kit.json` does not exist yet.

It also documents the path from that file to a PDF, using headless Chrome and a manual fallback that takes twenty seconds.

Reach for typst below instead when the document is going to procurement, a legal function or an archive, and page breaks and a repeating `n / total` footer genuinely matter. That is a smaller share of documents than it feels like.

The words inside either path are written to `brand/language.md`, and its two greps run before anything leaves the machine.

## Path A - typst

<https://github.com/typst/typst>

A markup typesetting system. **Used by:** `deliverable`, and by anything that calls it.

**Licence:** Apache 2.0 for the compiler. You are running it, which raises no question worth thinking about.

### Why typst rather than a design tool

An agent writes typst the way it writes markdown. `= Heading`, `- bullet`, `*bold*`, `_italic_`, and a table is four lines. The layout lives in `brand/document.typ` and is never touched, so the thing being written is content and the thing being applied is a template.

That separation is what makes the document reproducible, and reproducibility is the property that matters. A document laid out by hand cannot be regenerated when a number changes. A document compiled from source regenerates in two seconds, which matters more than it sounds, because a number changes between the draft and the send more often than anyone expects and the alternative is a manual correction in a file you have already stopped checking.

### Install and verify

```bash
brew install typst            # macOS
cargo install --locked typst-cli   # anywhere with a Rust toolchain
typst --version               # 0.13 or later
```

Prebuilt binaries for every platform are on the releases page of the repository above. It is a single executable with no runtime dependencies.

### Generate

```bash
mkdir -p clients/<id>/deliverables
cp brand/example.typ clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.typ
# then change the import to the absolute form:
#   #import "/brand/document.typ": document, q, measures, callout

typst compile clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.typ
```

`typst watch <file>.typ` recompiles on every save while you write, which is the sane way to work on anything longer than a page.

### The honest limits

- **It is young.** Version 0.x, and syntax has changed between minor releases. Pin the version you use and expect to fix a line or two after an upgrade. The error messages name the file and the line, which is more than most typesetting systems manage.
- **It is not a word processor.** No track changes, no comment threads. If your client redlines documents, they redline the PDF and you carry the changes back into the source by hand.
- **Fonts you do not have do not appear.** `brand/README.md` covers this and the defaults are chosen so it cannot bite you.
- **It will not tell you the document is too long.** Nothing will, except `ETHOS.md` principle 3 and the length table below.

## Path B - no typst, and it is fine

Three steps, and the outcome is a document that is worse-looking and exactly as useful.

**1. Write the same content as markdown**, in the same order the template imposes: the answer in the first four lines, then the headings. The structure is where the value is and the structure is free.

**2. Send it in the body of an email.** That is the whole fallback for a Note or a Review. A one-page note in a body gets read considerably more often than a PDF gets opened, so for two of the four kinds this is not a downgrade at all.

**3. When a real PDF is genuinely required** - a proposal going to procurement, an evidence note going to a finance function that files things - print the markdown to PDF from any editor or browser and add three things by hand in whatever tool you have:

- your practice name at the top of page one
- the client name and the date under the title
- a footer with the client name and a page number

That is three of the six things the template guarantees, it takes about ten minutes, and it is enough. **The document that gets read is worth more than the document that looks right.** If the choice is an afternoon on the layout or an afternoon on the argument, the argument wins every time and it is not close.

No fallback is needed for a session note, a nudge or a month note, because none of them was ever supposed to be a document.

## Stirling-PDF - merge, stamp, split

<https://github.com/Stirling-Tools/Stirling-PDF>

A self-hostable tool and API for operating on PDFs that already exist. **Used by:** `deliverable`, and nothing else.

Typst generates. Stirling-PDF handles the three things typst cannot, because they involve files typst did not produce.

| Operation | When it actually comes up |
| --- | --- |
| **Merge** | The closing pack. Evidence note, plus a ledger extract, plus the countersigned contract, as one file. This is the operation that justifies the deployment, because the other two files were not generated by you. |
| **Stamp** | A visible watermark that a client's own legal function requires. The footer confidentiality line already comes from `brand/tokens.typ`, so this is only for the case where a mark across the page is being asked for by name. |
| **Split** | Sending one section of a pack to somebody who should not see the rest. Common with a finance function that needs the numbers and not the narrative. |

### Run it locally

```bash
docker run -d -p 8080:8080 --name stirling-pdf \
  ghcr.io/stirling-tools/stirling-pdf:latest
# then open http://localhost:8080
```

The container serves both a web interface and an API browser. Use the interface first. A practice producing under a dozen documents a year may never need the API at all.

```bash
# the shape of a merge call, not a promise about the current endpoint.
# check the API browser your own instance serves before wiring anything.
curl -s -X POST "http://localhost:8080/api/v1/general/merge-pdfs" \
  -F "fileInput=@clients/<id>/deliverables/<YYYY-MM-DD>-evidence.pdf" \
  -F "fileInput=@clients/<id>/contract/<YYYY-MM-DD>-signed.pdf" \
  -o clients/<id>/deliverables/<YYYY-MM-DD>-pack.pdf
```

### The rule that is not negotiable

**Never upload a client document to a hosted instance you do not control.** The request body contains their numbers, their staff names, their contract terms and sometimes their bank details. The self-host is one docker command on your own machine. There is no version of this trade that comes out in your favour.

The credentials rule in `INTEGRATIONS.md` applies here without modification and a document processor is not an exception to it.

### The manual fallback, which is also fine

Preview on macOS merges and splits PDFs by dragging pages in the sidebar. Every operating system has an equivalent and every one of them is faster than a deployment for a practice producing a handful of packs a year.

The honest advice: do not install Stirling-PDF until you have merged a pack by hand twice and been annoyed both times. Then it will take ten minutes and you will know exactly what you want from it.

## Writing the source

The template is in `brand/README.md` and the contract there is the authority. What belongs in this file is the content discipline, which is where the actual work is.

**The answer goes in `summary`.** The first four lines carry the whole point of the document. `ETHOS.md` principle 3: assume the reader reads those four lines and nothing else, and if the answer is not there the document has failed regardless of what is below it.

**Every number carries a source and a date.** Taken from `clients/<id>/ledger.md` or from a session note, never from memory and never from a calculation you did not write down. `ETHOS.md` principle 1: an invented number destroys the only asset this system builds, and a number that is invented in a well-set document is more damaging than one in an email because it will be forwarded.

**Client verbatim goes through `#q()`** and it comes from the `## In their words` block of a session note, unedited. Never write a new sentence into a quote block. `session-note` carries the same rule and it is the strongest rule in either file.

**One `#callout` per document.** Two callouts is zero callouts.

**Length by kind, and these are limits rather than targets.**

| Kind | Pages |
| --- | --- |
| Note | 1 |
| Review | 2 |
| Evidence | 2 |
| Proposal | 3 |

A document that will not fit is a document with discussion in it where a decision should be. Cut the discussion first, then the background, then the appendices. Never cut the source lines on the numbers.

## Where the file goes

```
clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.typ    the source
clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.pdf    what was actually sent
```

Both are kept. The source so the document can be regenerated when a figure changes, the PDF because it is the object the client has, and in six months the question will be what they received rather than what you meant.

`clients/README.md` documents the per-client structure and lists `deliverables/`. Creating the directory at run time is correct.

**One exception.** A stage 04 proposal stays in `proposals/`, because `.state/engagements.md` already routes it there and the `proposal:` notes key points at it. A prospect has no client directory to write into anyway.

## Update state

- Notes: `deliverable: clients/<id>/deliverables/<file> (<YYYY-MM-DD>) - <kind>, <n> pages - <typst | manual>`
- `last_touch`: on send, never on generate.
- `stage` does not move. Producing a document is not a stage change and pretending otherwise makes `progress` lie.

`deliverable:` is in the documented keys table in `.state/engagements.md`. Keep the shape exactly as written there.

## Output format

```
Deliverable: <id> - <organisation>

Kind: <Note | Review | Evidence | Proposal>
Should this be a document at all: <yes, and which row of the table | no, send <what> instead>

Path: <html | typst <version> | manual fallback>
Brand kit: <brand/kit.json (<updated>) | missing - run brand-kit>
Tokens filled in: <yes | no - practice.name is still the placeholder>

Source: clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.typ
PDF: clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.pdf
Pages: <n> of <limit>
Answer in the first four lines: <yes | no>
Numbers: <n>, all sourced and dated: <yes | which one is not>
Quotes: <n>, all lifted from a session note: <yes | which one is not>
Callouts: <n>

Merged with: <none | which files, via Stirling-PDF | merged by hand>

Next: read it end to end, then send it yourself
```

## Rules

- Never produce a document for something in the "no" half of the first table. Say what it should be instead.
- Never add a fifth kind.
- Never copy `brand/document.typ` into a skill or a client directory. Import it.
- Never change a colour, a size or a name by editing `document.typ`. That is what `tokens.typ` is for.
- Never send a document with placeholder branding on it.
- Never write a number into a document without a source and a date.
- Never write a sentence into a `#q()` block that a client did not say.
- Never exceed the page limit for the kind. Cut discussion, never sources.
- Never upload a client document to a hosted PDF service you do not control.
- Never put a credential, a portal login or an API token in a `.typ` file.
- Never delete the `.typ` source after compiling. The source is what makes a correction cheap.
- Never send. This skill stops at the file, every time, including when the user has approved a similar document before. `ETHOS.md` principle 5.
- Never propose a longer document, an appendix or a pack as the answer to a value objection. Propose better proof. `ETHOS.md` principle 2.

## Judgement the user has to make, not you

- Whether this client's organisation genuinely needs a document. Some buyers file things and some forward emails, and the same content lands differently. The table narrows it. They know their buyer.
- Whether to install typst at all. The manual fallback is real and for a practice producing four documents a year the install is not the bottleneck.
- Whether a number that is sourced but weak belongs in the document. An unconfirmed figure in a well-set PDF carries more authority than it has earned, and `baseline` is explicit that the honest move is to say so in the document every time it is used.
- Which quote to lift. There will be three good ones in the session notes and the document has room for one. The right one is the one a sceptical reader would find hardest to dismiss, and that is a judgement about people rather than about text.
- Whether the closing pack gets merged at all. One file is tidier and three files let a finance function read only the part that concerns them, which is often what gets the number signed off.
