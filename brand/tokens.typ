// RETAINER - brand tokens
//
// Every visual decision made by brand/document.typ reads a value from this
// dictionary. Change a colour here, not there. document.typ is the layout and
// it should survive a rebrand untouched.
//
// Nothing in this file is client-specific. Client facts arrive as arguments to
// the document function. See brand/README.md for the contract.

#let tokens = (
  // ---------------------------------------------------------------------
  // Who the document is from. Fill these in once.
  // ---------------------------------------------------------------------
  practice: (
    // Full legal or trading name. Appears in the footer.
    name: "Your Practice Ltd",

    // The wordmark, top left of page one. Set in tracked capitals, so keep it
    // short. Three words is the limit before it stops reading as a mark.
    wordmark: "YOUR PRACTICE",

    // One line under the wordmark. What you do, not a slogan. Set to none to
    // drop the line entirely.
    line: "Operations advisory",

    // No logo ships with this repo. A typographic wordmark is the default and
    // it is the better default for a solo practice: it never renders at the
    // wrong size and it never arrives pixelated on someone's screen.
    //
    // To use a real mark, put an SVG or PNG in brand/ and set:
    //   logo: "logo.svg"
    // The path is resolved relative to brand/document.typ.
    logo: none,
    logo-height: 9mm,
  ),

  // ---------------------------------------------------------------------
  // Colour. Six roles. Adding a seventh is usually a sign the document is
  // trying to be a presentation.
  // ---------------------------------------------------------------------
  colour: (
    ink: rgb("#161513"),      // body text
    paper: rgb("#ffffff"),    // page
    accent: rgb("#1f4d46"),   // rules, headings, the quote mark
    muted: rgb("#6f6b64"),    // labels, footer, secondary numbers
    rule: rgb("#dcd8d1"),     // hairlines and table borders
    wash: rgb("#f5f3ef"),     // callout and table header fill
  ),

  // ---------------------------------------------------------------------
  // Type. Libertinus Serif and DejaVu Sans Mono are bundled inside typst, so
  // these defaults render identically on any machine with nothing installed
  // and produce no font warnings.
  //
  // `sans` is deliberately the same family as `serif`. The label role in this
  // template is carried by capitals and letter-spacing, not by a second
  // typeface, and one family set well reads more like a firm than two families
  // set adequately. If you have a sans you actually own, put it here:
  //   sans: ("Your Sans", "Helvetica Neue", "Arial"),
  // Any family in the list that is not installed produces a compile warning
  // and is skipped, so keep the list short.
  // ---------------------------------------------------------------------
  type: (
    serif: ("Libertinus Serif",),
    sans: ("Libertinus Serif",),
    mono: ("DejaVu Sans Mono",),

    body: 10.5pt,
    small: 8.5pt,
    micro: 7.5pt,
    title: 19pt,
    h1: 12pt,
    h2: 10.5pt,

    leading: 0.66em,   // space between lines
    spacing: 1.00em,   // space between paragraphs
    track: 0.09em,     // letter-spacing on tracked capitals
  ),

  // ---------------------------------------------------------------------
  // Page. A4 by default. Set paper to "us-letter" if your clients are there.
  // ---------------------------------------------------------------------
  page: (
    paper: "a4",
    margin: (top: 22mm, bottom: 18mm, left: 23mm, right: 23mm),
  ),

  // ---------------------------------------------------------------------
  // The footer line that appears on every page, left of the page number.
  // Set to none to drop it.
  // ---------------------------------------------------------------------
  confidentiality: "Commercial in confidence",
)
