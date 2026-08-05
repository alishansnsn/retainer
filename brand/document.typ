// RETAINER - the one document template
//
// One template, four kinds of document. The kind changes a label and nothing
// else, on purpose: a client who receives four documents from you over four
// months should recognise the fourth one before reading a word of it.
//
// Contract, arguments and helpers are documented in brand/README.md. Other
// stages import from this file and must not copy it.
//
// Usage:
//   #import "/brand/document.typ": document, q, measures, callout
//   #show: document.with(
//     title: "Month two",
//     client: "Halbrook Foods",
//     kind: "Note",
//     date: "2026-09-30",
//     author: "Ali Shan",
//   )

#import "tokens.typ": tokens

#let t = tokens

// The builtin `document` element, aliased before the template shadows the name.
#let doc-meta = document

// ---------------------------------------------------------------------------
// Small internal pieces
// ---------------------------------------------------------------------------

#let hairline = line(length: 100%, stroke: 0.5pt + t.colour.rule)

#let tag(body) = text(
  font: t.type.sans,
  size: t.type.micro,
  tracking: t.type.track,
  fill: t.colour.muted,
  weight: "medium",
  upper(body),
)

#let wordmark-block() = {
  if t.practice.logo != none {
    image(t.practice.logo, height: t.practice.logo-height)
  } else {
    text(
      font: t.type.sans,
      size: 10pt,
      tracking: t.type.track * 1.6,
      weight: "bold",
      fill: t.colour.ink,
      t.practice.wordmark,
    )
    if t.practice.line != none {
      linebreak()
      v(1.5pt)
      text(
        font: t.type.sans,
        size: t.type.micro,
        tracking: t.type.track,
        fill: t.colour.muted,
        upper(t.practice.line),
      )
    }
  }
}

// ---------------------------------------------------------------------------
// Helpers available to every document. These three are the whole public API
// beyond `document` itself. Adding a fourth needs a reason.
// ---------------------------------------------------------------------------

// A client's own words, lifted verbatim. Never paraphrase into this.
// `who` is a name and a title, or a title alone.
#let q(who: "", body) = block(
  width: 100%,
  inset: (left: 9pt, top: 3pt, bottom: 3pt),
  stroke: (left: 1.5pt + t.colour.accent),
  {
    set text(font: t.type.serif, size: t.type.body, style: "italic")
    body
    if who != "" {
      linebreak()
      v(2pt)
      text(
        font: t.type.sans,
        size: t.type.micro,
        style: "normal",
        tracking: t.type.track,
        fill: t.colour.muted,
        upper(who),
      )
    }
  },
)

// One thing the reader has to notice. One per page at most.
#let callout(body) = block(
  width: 100%,
  fill: t.colour.wash,
  inset: 10pt,
  radius: 1pt,
  {
    set text(size: t.type.small)
    body
  },
)

// The measure table. Rows come from clients/<id>/ledger.md and each one is a
// baseline value, the current value, and the source. Empty cells are written
// "-", never left blank, because a blank reads as zero.
//
// rows: array of (name, baseline, now, source)
#let measures(rows) = {
  set text(size: t.type.small)
  table(
    columns: (1.7fr, auto, auto, 2fr),
    align: (left, right, right, left),
    stroke: none,
    fill: (_, y) => if y == 0 { t.colour.wash },
    inset: (x: 7pt, y: 6pt),
    table.header(
      [#tag("Measure")],
      [#tag("Baseline")],
      [#tag("Now")],
      [#tag("Source")],
    ),
    ..rows
      .map(r => (
        [#r.at(0)],
        [#r.at(1)],
        [#text(fill: t.colour.accent, weight: "bold", r.at(2))],
        [#text(fill: t.colour.muted, r.at(3))],
      ))
      .flatten(),
    table.hline(stroke: 0.5pt + t.colour.rule),
  )
}

// ---------------------------------------------------------------------------
// The template
// ---------------------------------------------------------------------------

#let document(
  title: "",
  client: "",
  kind: "Note",
  date: "",
  author: "",
  reference: none,
  summary: none,
  body,
) = {
  set doc-meta(title: title, author: author)

  set page(
    paper: t.page.paper,
    margin: t.page.margin,
    fill: t.colour.paper,
    footer: context {
      set text(font: t.type.sans, size: t.type.micro, fill: t.colour.muted)
      hairline
      v(4pt)
      grid(
        columns: (1fr, auto),
        align: (left, right),
        [#client
          #if t.confidentiality != none [ #sym.dot.c #t.confidentiality ]],
        [#counter(page).at(here()).first() / #counter(page).final().first()],
      )
    },
  )

  set text(
    font: t.type.serif,
    size: t.type.body,
    fill: t.colour.ink,
    lang: "en",
    hyphenate: false,
  )
  set par(leading: t.type.leading, spacing: t.type.spacing, justify: false)

  show heading: set text(font: t.type.sans, fill: t.colour.ink)
  show heading.where(level: 1): it => block(
    above: t.type.spacing * 1.3,
    below: t.type.spacing * 0.7,
    {
      set par(spacing: 3pt)
      text(size: t.type.h1, weight: "bold", it.body)
      hairline
    },
  )
  show heading.where(level: 2): it => {
    v(t.type.spacing * 0.6)
    text(size: t.type.h2, weight: "bold", it.body)
  }
  show heading.where(level: 3): it => {
    v(t.type.spacing * 0.4)
    tag(it.body)
  }

  show link: set text(fill: t.colour.accent)
  set list(marker: text(fill: t.colour.accent, sym.bullet), indent: 6pt)
  set table(stroke: 0.5pt + t.colour.rule)

  // ---- masthead ----
  grid(
    columns: (1fr, auto),
    align: (left + top, right + top),
    wordmark-block(),
    {
      tag(kind)
      linebreak()
      v(1.5pt)
      text(font: t.type.sans, size: t.type.small, fill: t.colour.muted, date)
    },
  )

  v(9mm)

  text(font: t.type.serif, size: t.type.title, weight: "bold", title)
  linebreak()
  v(3pt)
  text(font: t.type.sans, size: t.type.small, fill: t.colour.muted, client)
  if reference != none {
    text(font: t.type.sans, size: t.type.small, fill: t.colour.muted)[
      #sym.dot.c #reference
    ]
  }

  v(5pt)
  line(length: 100%, stroke: 1.5pt + t.colour.accent)
  v(6mm)

  // ---- the answer first, per ETHOS.md principle 3 ----
  if summary != none {
    block(
      width: 100%,
      inset: (left: 0pt),
      {
        set text(size: 11.5pt)
        summary
      },
    )
    v(4mm)
  }

  body
}
