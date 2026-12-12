#import "@preview/pubmatter:0.2.2"
// JDH title block (title, boxed author cards) on top of published pubmatter.
#import "./jdh-frontmatter.typ"
#import "@preview/tablex:0.0.9": tablex, cellx, hlinex, vlinex
#let tableStyle = (:)
#let columnStyle = (:)

#let venueLogo = "logo-text.svg";

// Horizontal alignment between body text, paragraph numbers, and callout content.
#let body-gutter = 2.5em

// Shared geometry for full-bleed colored blocks (hermeneutics + narrative code).
#let callout-block = (
  inset: (left: body-gutter, right: 14pt, top: 18pt, bottom: 18pt),
  right-outset: 100%,
  spacing: 1em,
)

#let jdh-theme = (
    color: black,
    font: "Libertinus Serif",
    title-color: black,
    title-font: "Fira Sans",
    title-size: 23pt,
    title-leading: 0.5em,
    author-box-gap-after-name: 9pt,
    author-box-gap-after-affiliation: 7.6pt,
    author-box-size: 11pt,
    author-box-meta-size: 10.6pt,
    keyword-badges-above: 1.2em,
    keyword-badges-below: 1.2em,
    keyword-badge-border-width: 0.4pt,
    keyword-badge-border-color: gray.darken(50%),
    keyword-badge-radius: 2pt,
    keyword-badge-text-size: 9pt,
    link-color: black,
    // Links into the online article (`?idx=`: audio, video, interactive
    // placeholders): JDH purple with an external-link icon in front (JDH-059).
    online-link-color: rgb("#5e2bff"),
    ref-color: black,
    body-size: 11pt,
    body-weight: 300,
    body-leading: 1em,
    body-spacing: 3em,
    body-tracking: 0em,
    // Caption text: italic, a little smaller and tighter than the body (JDH-059).
    caption: (size: 10pt, leading: 0.75em),
    // Block quotes: a line on the left, with the running text's line spacing (JDH-064).
    quote: (line-width: 1.5pt, inset: 1em),
    // Watermark for a PDF built before publication (`preprint` option, JDH-077).
    // A placeholder until JDH give us a design: change the tokens, not the code.
    // The `preprint_text` option overrides `text` without editing the theme.
    preprint: (
      text: "PREPRINT",
      font: "Fira Sans",
      size: 64pt,
      weight: 700,
      tracking: 0.08em,
      // Translucent, so the text it crosses stays readable.
      fill: luma(0).transparentize(90%),
      angle: -30deg,
      // Drawn over the page, not behind it: a hermeneutics band or a figure is
      // opaque and would hide a background watermark on exactly the pages that
      // most need marking.
      over: true,
    ),
    // Code blocks (plain text, no container/padding/syntax highlighting).
    code: (
      font: "Fira Code",
      size: 8pt,
      weight: 400,
      line-height: 10pt,
      max-lines: 20,
      fade-lines: 6,
      // Rendered-line estimate: `max-lines` applies to estimated wrapped lines,
      // not just newline-separated source lines.
      wrap-estimate-char: "0",
      wrap-width-scale: 1.0,
      more-text-size: 10pt,
      more-text-weight: 400,
      more-text-bottom-inset: -4pt,
    ),
    // Page geometry, measured from JDH's guideline mockup (A4, Dec 2025):
    // text column 25%–92% of the page width, first line ~37pt from the top,
    // body ends ~59pt above the bottom, footer rule 48pt from the bottom.
    // Explicit right margin (Typst defaults the right side when only `left` is set,
    // which leaves `page.margin.right` as `auto` and prevents exact bleed maths).
    page-margin-right: 8%,
    page-margin-top: 1.45cm,
    page-margin-bottom: 2.1cm,
    // How far the footer (rule + page number) is lowered into the bottom margin:
    // margin 59.5pt − 11.5pt puts the rule 48pt from the page bottom.
    footer-descent: 11.5pt,
    // Title page, relative to the top of the body area: the title starts ~68pt
    // from the page top, the logo ~33pt and the fingerprint ~67pt (mockup p1).
    title-page-offset: 26.75pt,
    logo-dy: -8.25pt,
    fingerprint-dy: 25.75pt,
    // Left sidebar column (logo, fingerprint, publication details) starts ~22pt
    // from the page edge, as a fraction of the text column width.
    sidebar-dx: -31.6%,
    // Sidebar (publication, licence, QR) relative to the bottom of the body area:
    // its last line sits level with the footer rule.
    sidebar-dy: 11.5pt,
    // Shared horizontal inset for body text, paragraph numbers, and callouts.
    body-gutter: body-gutter,
    // Heading typography from JDH Figma tokens (px converted to pt at 96dpi).
    // 10px -> 7.5pt, 12px -> 9pt, 14px -> 10.5pt, 20px line-height -> 15pt.
    heading: (
      abstract: (size: 10pt, weight: 700, line_height: 15pt),
      h1: (size: 14pt, weight: 700, line_height: 20pt),
      h2: (size: 12pt, weight: 700, line_height: 20pt),
      h3: (size: 10pt, weight: 700, line_height: 20pt),
    ),
    // Paragraph numbering (margin-anchored counters next to each block).
    paragraph-number: (
      size: 10pt,
      weight: "regular",
      style: "normal",
      fill: gray.darken(20%),
      // Horizontal offset of the number column's left edge from the body
      // text column's left edge (negative = into the left margin).
      // Defaults to `body-gutter`; callout `inset.left` uses the same token.
      margin: body-gutter,
      // Width of the number column; the digits are right-aligned in it,
      // so the right edge sits `margin - width` to the left of the body.
      width: 2em,
      // Vertical offset of the number's top relative to the top of the
      // first line of the anchored block. Used by the heading rule
      // (block-level place anchored at the heading's top edge). 0pt
      // aligns the number's top with the line's top; positive values
      // push it down toward the line's baseline.
      baseline: 0.1em,
      // Same idea, but for paragraphs. The inline `box()` we use to
      // make the place follow page breaks anchors the place at the
      // first line's *baseline* (inline boxes sit on the baseline by
      // default), so we have to shift up by roughly the line's ascent
      // to get the number aligned with the line top. Tune in em units
      // of the body text size.
      inline-baseline: -0.64em,
    ),
    // Full-bleed callout geometry (shared by hermeneutics and narrative-code).
    callout-block: callout-block,
    // Dialogue bubbles (`#jdh-dialogue`), from the guideline mockup p12–p13.
    dialogue: (
      radius: 4pt,
      inset: (x: 5pt, y: 7pt),
      column-gutter: 16pt,
      // Space between the speaker names and the first turn.
      name-gap: 6pt,
      // Turns alternate columns and almost touch, staggered (mockup p12).
      row-gutter: 2pt,
      // Inside a hermeneutics block: a pale tint of the block colour, no border.
      hermeneutics-fill: rgb("#E9FDFB"),
      hermeneutics-stroke: none,
      // Elsewhere: white with a soft drop shadow, no outline (mockup p13).
      fill: white,
      stroke: none,
      // Typst has no blur: the shadow is `layers` stacked translucent copies,
      // each `step` larger, shifted down by `dy`. Measured on the mockup at
      // 200dpi: ~3pt below (≈13% black at the edge), ~2.5pt at the sides.
      shadow: (layers: 4, step: 0.8pt, dy: 1.4pt, alpha: 3.2%),
      // Space between the last bubble and the caption line. Typst's figure
      // default (0.65em) sits too tight here, because the bubble's drop shadow
      // already eats ~4pt of it (JDH-081).
      caption-gap: 16pt,
      // Turns taller than this (about 12 lines) may break across pages,
      // outlined instead of shadowed (JDH-062).
      long-height: 200pt,
      long-stroke: 0.5pt + luma(215),
    ),
    // Hermeneutics blocks (`:::{hermeneutics}`): fill only; geometry from callout-block.
    hermeneutics: callout-block + (
      // Background — saturated aqua/cyan (tweak hex to match JDH target PDF).
      fill: rgb("#D3FFF6"),
      // Margin callouts beside hermeneutics code ("HERMENEUTICS CODE EXCERPT",
      // "HERMENEUTICS CODE", "END"). Turned off by default (JDH-099): they marked
      // code on the hermeneutics layer as distinct from hermeneutics text, and in
      // V3 articles code always lives on the code layer, so the distinction no
      // longer describes anything. The drawing code below is kept as a template
      // feature — set this to true to bring the callouts back.
      show-code-marker: false,
      code-marker: (
        // Position the marker in the left sidebar column, not in the paragraph
        // number gutter. Coordinates are relative to the padded code content.
        width: 12em,
        dx: -16.5em,
        // Align marker rules with the cyan block edges. These are relative to
        // the code content, which starts after the hermeneutics block inset.
        start-dy: -16.5pt,
        // End marker text sits above the line, so subtract approximately one
        // marker line-height + line gap from the bottom inset.
        end-dy: 4pt,
        text-size: 9pt,
        text-weight: 400,
        text-fill: black,
        stroke-width: 0.8pt,
        stroke-fill: black,
        line-gap: 6pt,
        text-line-height: 6pt,
      ),
    ),
    // Narrative code blocks: fill only; geometry from callout-block.
    narrative-code: callout-block + (
      fill: rgb("#E8E8E8"),
      // Extra vertical shift for the block-level paragraph number (negative = up).
      paragraph-number-dy: -3pt,
    ),
    // JDH tables (`:::{jdh-table}` from pipeline); truncation defaults match plugin.
    table: (
      max-rows: 4,
      max-columns: 6,
      header-inset: (x: 5pt, y: 5pt),
      row-inset: (x: 4pt, y: 6pt),
      shell-inset: (x: 2pt, y: 2pt),
      stripe-fill: rgb("#E8E8E8"),
      border: rgb("#BFBFBF"),
      border-width: 0.5pt,
      header-weight: 700,
      body-size: 8pt,
      more-text-size: 8pt,
      more-weight: 700,
    ),
)


#let show-jdh-copyright(fm) = {
  let author-names = if ("authors" in fm and fm.authors.len() > 0) {
    fm.authors.map(author => author.name).join(", ", last: ", and ")
  } else {
    none
  }
  // The article's licence (JDH-041), e.g. id "CC-BY-4.0" → "CC-BY".
  let license = fm.at("license", default: none)
  let license-url = if type(license) == dictionary { license.at("url", default: none) } else { none }
  let license-short = if type(license) == dictionary and "id" in license { license.id.replace(regex("-\\d+(\\.\\d+)?$"), "") } else { "CC-BY-NC-ND" }
  let license-url = if license-url != none { license-url } else { "https://creativecommons.org/licenses/by-nc-nd/4.0/" }
  [
    © #author-names. Published by De Gruyter in cooperation with the University of Luxembourg Centre for Contemporary and Digital History. This is an Open Access article distributed under the terms of the #link(license-url)[Creative Commons Attribution License #license-short]
  ]
}

/// Renders keywords as a row of badges (PubMata style).
/// Accepts either a comma-separated string or an array of strings.
#let keywords-badges(theme, keywords-val, above: none, below: none) = {
  let kws = if keywords-val == none {
    ()
  } else if type(keywords-val) == array {
    keywords-val.map(kw => if type(kw) == str { kw.trim() } else { str(kw) }).filter(kw => kw != "")
  } else if type(keywords-val) == str and keywords-val.trim() != "" {
    keywords-val.split(",").map(kw => kw.trim()).filter(kw => kw != "")
  } else {
    ()
  }
  if kws.len() == 0 {
    []
  } else {
    block(
      above: if above != none { above } else { theme.at("keyword-badges-above", default: 1.2em) },
      below: if below != none { below } else { theme.at("keyword-badges-below", default: 0.6em) },
    )[
      #for (i, kw) in kws.enumerate() {
        box(
          inset: (
            left: theme.at("keyword-badge-padding-x", default: 6pt),
            right: theme.at("keyword-badge-padding-x", default: 6pt),
            top: theme.at("keyword-badge-padding-y", default: 5.5pt),
            bottom: theme.at("keyword-badge-padding-y", default: 5.5pt),
          ),
          stroke: theme.at("keyword-badge-border-width", default: 0.5pt) + theme.at("keyword-badge-border-color", default: gray.darken(80%)),
          fill: white,
          radius: theme.at("keyword-badge-radius", default: 3pt),
        )[
          #set text(size: theme.at("keyword-badge-text-size", default: 9pt))
          #kw
        ]
        if i < kws.len() - 1 { h(6pt) }
      }
    ]
  }
}

/// Figure, table, dialogue, sound and video captions (JDH guideline mockup p6–p13):
/// the label ("Figure 2") in bold in the left margin, where paragraph numbers
/// sit (outside a hermeneutics block's fill); the caption text upright in the
/// column, with no full stop after the number. A caption gets no paragraph
/// number of its own.
#let leftCaption(it) = context {
  let th = state("THEME").get()
  let theme = if th == none { jdh-theme } else { th }
  let pn = jdh-theme.paragraph-number + theme.at("paragraph-number", default: (:))
  let pn-margin = pn.at("margin", default: body-gutter)
  let pn-width = pn.at("width", default: 2em)
  // (Defined before the state variables below, so look the state up by key.)
  let left-offset = state("jdh-paragraph-number-left-offset", 0pt).get()
  let label-width = 8em
  let cap = jdh-theme.caption + theme.at("caption", default: (:))
  set text(size: theme.body-size)
  set align(left)
  // Set before the label: a par setting changed mid-caption splits the paragraph.
  set par(justify: true, leading: cap.leading)
  state("jdh-p-skip").update(true)
  // Right edge of the label lines up with the right edge of paragraph numbers.
  box(width: 0pt, height: 0pt, place(
    left,
    dx: -pn-margin - left-offset - (label-width - pn-width),
    dy: pn.at("inline-baseline", default: -0.75em),
    box(width: label-width, align(right + top, text(weight: "bold", style: "normal")[#it.supplement #it.counter.display(it.numbering)])),
  ))
  text(style: "italic", size: cap.size, it.body)
  state("jdh-p-skip").update(false)
}

#let fullwidth(it) = {
  place(top, dx: -30%, float: true, scope: "parent",
  box(width: 135%, it))
}

#let paragraph-number-left-offset = state("jdh-paragraph-number-left-offset", 0pt)

/// Paragraph number for the next block, as the JDH website numbers cells
/// (JDH-042). jdh-cli puts `#jdh-cell(n)` before each markdown cell; the
/// cell's first paragraph, heading, quote or list shows `n`, and the rest of
/// the cell shows none. Without any markers, paragraphs are counted in order.
#let jdh-cell(n) = {
  state("jdh-cell-mode", false).update(true)
  state("jdh-cell-num", none).update(n)
}

/// Code appendix (jdh-cli build --code-appendix). `jdh-code-cell(n)` goes before
/// each body code cell: the next narrative code block shows `n` in the margin
/// and links to its entry in the appendix. It is its own state, apart from
/// `jdh-cell`, so paragraph numbering is untouched.
#let jdh-code-num = state("jdh-code-num", none)
#let jdh-code-cell(n) = jdh-code-num.update(n)
/// On while an appendix entry is drawn: code is not truncated, and its number does not link on.
#let jdh-no-truncate = state("jdh-no-truncate", false)
#let in-hermeneutics-block = state("jdh-in-hermeneutics-block", false)
#let in-narrative-code-block = state("jdh-in-narrative-code-block", false)
#let in-jdh-table-block = state("jdh-in-jdh-table-block", false)

/// tablex style dictionary for JDH pipeline tables (zebra rows, no gridlines).
#let jdh-table-style(header-rows: 1, hidden-rows: 0, data-rows: 0) = {
  let tb = jdh-theme.table
  let stripe = tb.at("stripe-fill", default: rgb("#E8E8E8"))
  let body-size = tb.at("body-size", default: 8pt)
  let header-weight = tb.at("header-weight", default: 700)
  let header-inset-x = tb.at("header-inset", default: (x: 5pt)).at("x", default: 5pt)
  let header-inset-y = tb.at("header-inset", default: (y: 5pt)).at("y", default: 5pt)
  let row-inset-x = tb.at("row-inset", default: (x: 4pt)).at("x", default: 4pt)
  let row-inset-y = tb.at("row-inset", default: (y: 6pt)).at("y", default: 6pt)
  let cell-align = left + horizon
  let footer-y = if hidden-rows > 0 { header-rows + data-rows } else { -1 }
  (
    inset: 0pt,
    auto-vlines: false,
    align: cell-align,
    map-hlines: line => {
      if line.y == header-rows {
        line.stroke = tb.at("border-width", default: 0.5pt) + tb.at("border", default: gray)
      } else {
        line.stroke = 0pt
      }
      line
    },
    map-cells: cell => {
      // “K rows more” row is emitted as a pre-styled cellx cell by the plugin.
      if hidden-rows > 0 and cell.y == footer-y {
        return cell
      }
      let is-header = cell.y < header-rows
      let fill = if is-header {
        white
      } else if calc.rem(cell.y - header-rows, 2) == 0 {
        stripe
      } else {
        white
      }
      let inset = if is-header {
        (x: header-inset-x, y: header-inset-y)
      } else {
        (x: row-inset-x, y: row-inset-y)
      }
      let content = if is-header {
        strong(text(cell.content, body-size, weight: header-weight))
      } else {
        text(cell.content, body-size)
      }
      (..cell, fill: fill, inset: inset, align: cell-align, content: content)
    },
  )
}

/// Full-width colspan cell for the “K rows more” summary row (last tablex row).
/// Footer row of a shortened table: the full table's size when known
/// ("11105 rows × 42 columns", as on the JDH website, JDH-045), else "N rows more".
#let jdh-table-more-cell(columns, hidden, total-rows: none, total-cols: none) = {
  let tb = jdh-theme.table
  let stripe = tb.at("stripe-fill", default: rgb("#E8E8E8"))
  let row-inset = tb.at("row-inset", default: (x: 4pt, y: 6pt))
  let more-size = tb.at("more-text-size", default: 8pt)
  let more-weight = tb.at("more-weight", default: 700)
  cellx(
    colspan: columns,
    fill: stripe,
    align: center + horizon,
    inset: (
      x: row-inset.at("x", default: 4pt),
      y: row-inset.at("y", default: 6pt),
    ),
  )[
    // JDH-098: say which number this is. A reader cannot tell whether "11105 rows"
    // is the whole table or only what is still to come, so the total case is
    // labelled "total" and the remainder case keeps "more".
    #text(size: more-size, weight: more-weight)[#if total-rows != none [total #total-rows rows × #total-cols columns] else [#hidden rows more]]
  ]
}

/// Gray border + slight inset around the whole table (including summary row).
#let jdh-table-shell(body) = {
  let tb = jdh-theme.table
  let shell-inset = tb.at("shell-inset", default: (x: 2pt, y: 2pt))
  let inset = if type(shell-inset) == dictionary { shell-inset } else { (x: shell-inset, y: shell-inset) }
  let shell(breakable) = block(
    width: 100%,
    stroke: tb.at("border-width", default: 0.5pt) + tb.at("border", default: gray),
    inset: inset,
    breakable: breakable,
  )[
    #body
  ]
  // Tables sit in the text flow (JDH-040). One that fits on a page moves to the
  // next page whole; only a table taller than the page breaks between rows.
  layout(size => {
    let height = measure(shell(true), width: size.width).height
    shell(height > size.height)
  })
}

/// Mark start of a JDH table (sets styling state for paragraph numbering).
#let jdh-table-enter(hidden-rows: 0, hidden-cols: 0) = {
  in-jdh-table-block.update(true)
}

/// End of JDH table styling scope (summary row is inside tablex, not a separate block).
#let jdh-table-leave() = {
  in-jdh-table-block.update(false)
}

/// Dialogue (JDH `dialog-*` cells, emitted by jdh-cli's jdh-dialogue plugin).
/// Speaker names head the columns (repeated after a page break); each turn is
/// a bubble in its speaker's column, in order. `rows` holds one entry per speaker per row (`none` when
/// that speaker is silent); the last speaker's bubbles align right.
#let jdh-dialogue(speakers: (), rows: ()) = context {
  let th = state("THEME").get()
  let theme = if th == none { jdh-theme } else { th }
  let n = calc.max(1, speakers.len())
  let dl = jdh-theme.dialogue + theme.at("dialogue", default: (:))
  let in-herm = in-hermeneutics-block.get()
  let shaded(b) = layout(size => {
    let m = measure(b, width: size.width)
    let sh = dl.shadow
    box(width: m.width, height: m.height, {
      for k in range(sh.layers) {
        let o = (k + 1) * sh.step
        place(dy: sh.dy, box(
          width: m.width,
          height: m.height,
          radius: dl.radius + o,
          outset: o,
          fill: black.transparentize(100% - sh.alpha),
        ))
      }
      place(b)
    })
  })
  let bubble(body, at-right) = align(
    if at-right { right } else { left },
    {
      let b = box(
        fill: if in-herm { dl.hermeneutics-fill } else { dl.fill },
        stroke: if in-herm { dl.hermeneutics-stroke } else { dl.stroke },
        radius: dl.radius,
        inset: dl.inset,
        {
          set par(leading: theme.body-leading)
          align(left, text(size: theme.body-size, body))
        },
      )
      if in-herm { b } else { shaded(b) }
    },
  )
  // A long turn may not fit on the page: a breakable block that continues on
  // the next page instead of leaving a gap (JDH-062, Chronoferencing p23). The
  // drop shadow is measured to a fixed size and can't break, so a long bubble
  // outside a hermeneutics block gets a thin outline instead.
  let long-bubble(body, at-right) = align(
    if at-right { right } else { left },
    block(
      breakable: true,
      fill: if in-herm { dl.hermeneutics-fill } else { dl.fill },
      stroke: if in-herm { dl.hermeneutics-stroke } else { dl.long-stroke },
      radius: dl.radius,
      inset: dl.inset,
      {
        set par(leading: theme.body-leading)
        align(left, text(size: theme.body-size, body))
      },
    ),
  )
  // Height at the column's width: a turn taller than `long-height` may break.
  // (A width test missed turns made of many short lines, Chronoferencing p27.)
  let turn(body, at-right) = layout(size => {
    let h = measure(
      block(width: size.width, inset: dl.inset, {
        set par(leading: theme.body-leading)
        text(size: theme.body-size, body)
      }),
    ).height
    if h > dl.long-height { long-bubble(body, at-right) } else { bubble(body, at-right) }
  })
  // No margin paragraph numbers inside the dialogue (same flag as tables).
  in-jdh-table-block.update(true)
  block(width: 100%, breakable: true, {
    set par(justify: false, first-line-indent: 0pt)
    set align(left)
    grid(
      columns: (1fr,) * n,
      column-gutter: dl.column-gutter,
      row-gutter: dl.row-gutter,
      // Speaker names as a repeating header: never left alone at the foot of a
      // page (Typst keeps a header with the next row), and repeated at the top
      // of each page a long dialogue continues onto.
      grid.header(
        repeat: true,
        // Names line up with the text inside the bubbles, as in the mockup.
        ..speakers.map(s => pad(left: dl.inset.x, bottom: dl.name-gap, text(size: theme.body-size, weight: "bold", s))),
      ),
      ..rows
        .map(r => range(n).map(i => {
          let c = r.at(i, default: none)
          if c == none { [] } else { turn(c, n > 1 and i == n - 1) }
        }))
        .flatten(),
    )
  })
  in-jdh-table-block.update(false)
}

/// Hermeneutics blocks (methodological commentary) from `:::{hermeneutics}` in MyST.
/// Fill/padding come from `jdh-theme.hermeneutics` via `state("THEME")` (merged in `template`).
/// Right bleed intentionally over-extends; the page clips the fill at the physical edge.
#let hermeneutics-block(body) = context {
  let th = state("THEME").get()
  let theme = if th == none { jdh-theme } else { th }
  let hm-def = jdh-theme.at("hermeneutics")
  let hm = theme.at("hermeneutics", default: hm-def)
  let body-gutter = theme.at("body-gutter", default: jdh-theme.body-gutter)
  let fill = hm.at("fill", default: hm-def.at("fill"))
  let inset = hm.at("inset", default: hm-def.at("inset"))
  let right-outset = hm.at("right-outset", default: hm-def.at("right-outset"))
  let block-spacing = hm.at("spacing", default: hm-def.at("spacing", default: 1em))
  let left-inset = if type(inset) == dictionary {
    inset.at("left", default: body-gutter)
  } else {
    inset
  }
  // Full width even when the cell holds only a heading (7XSDVCtnbXva p8): a
  // block without a width shrinks to its content.
  block(
    width: 100%,
    breakable: true,
    spacing: block-spacing,
    fill: fill,
    inset: inset,
    outset: (right: right-outset),
  )[
    #in-hermeneutics-block.update(true)
    #paragraph-number-left-offset.update(left-inset)
    #body
    #paragraph-number-left-offset.update(0pt)
    #in-hermeneutics-block.update(false)
  ]
}

/// Narrative code blocks (main-flow code cells) from the narrative-code MyST plugin.
/// Fill/padding come from `jdh-theme.narrative-code`; truncation from `jdh-theme.code`.
/// `back`, if given, is content drawn in the right-hand margin inside the fill, level with
/// the first line of code (the code appendix's "Back" link, mirroring the left cell number).
/// `width` is auto for body code; the appendix passes 100% so the fill always reaches the margin.
#let narrative-code-block(body, back: none, width: auto) = context {
  let th = state("THEME").get()
  let theme = if th == none { jdh-theme } else { th }
  let nc-def = jdh-theme.at("narrative-code")
  let nc = theme.at("narrative-code", default: nc-def)
  let body-gutter = theme.at("body-gutter", default: jdh-theme.body-gutter)
  let fill = nc.at("fill", default: nc-def.at("fill"))
  let inset = nc.at("inset", default: nc-def.at("inset"))
  let right-outset = nc.at("right-outset", default: nc-def.at("right-outset"))
  let block-spacing = nc.at("spacing", default: nc-def.at("spacing", default: 1em))
  let left-inset = if type(inset) == dictionary {
    inset.at("left", default: body-gutter)
  } else {
    inset
  }
  block(
    width: width,
    breakable: true,
    spacing: block-spacing,
    fill: fill,
    inset: inset,
    outset: (right: right-outset),
  )[
    #if back != none {
      // Placed in the block's own body, so it is positioned against the block and
      // only on its first page when the block breaks across pages.
      let right-inset = if type(inset) == dictionary { inset.at("right", default: 0pt) } else { inset }
      place(top + left, layout(size => move(dx: size.width + right-inset, box(width: 24pt, align(left, text(size: 8pt, back))))))
    }
    #in-narrative-code-block.update(true)
    #paragraph-number-left-offset.update(left-inset)
    #body
    #jdh-code-num.update(none)
    #paragraph-number-left-offset.update(0pt)
    #in-narrative-code-block.update(false)
  ]
}

/// Whether `target` (a label) is in the document: a link to a missing label is a compile error.
#let jdh-has-target(target) = target != none and query(target).len() > 0

/// The "all code" appendix (jdh-cli build --code-appendix): every code cell in full, in
/// the order given, each with its cell number and a link back to where it appears in
/// the article. `entries` are (num, lang, kind, label, code) dictionaries.
///
/// Each entry is labelled `<jdh-appendix-N>`, which the body code blocks link forward to.
/// Body code is labelled `<jdh-code-N>` by the narrative-code plugin; figures, tables and
/// media by their own label. A link whose target is not in the document is left out.
/// Links are boxed because a link alone in a paragraph breaks PDF export (see the
/// paragraph-number injection in `show par`).
///
/// This only stores `entries`; the template draws them with `jdh-code-appendix-render`
/// after the References, so the appendix comes last.
#let jdh-code-appendix(entries) = state("jdh-code-appendix-entries").update(entries)

#let jdh-code-appendix-render() = context {
  if state("jdh-code-appendix-on", false).get() {
    let entries = state("jdh-code-appendix-entries", ()).final()
    if entries.len() == 0 { return }
    pagebreak(weak: true)
    // One number per cell: with no number waiting, nothing in the appendix is numbered.
    jdh-cell(none)
    let th = state("THEME").get()
    let link-color = (if th == none { jdh-theme } else { th }).at("online-link-color", default: rgb("#5e2bff"))
    heading(level: 1, outlined: false, text(10pt, "Appendix: Code"))
    for e in entries {
      let target = if e.kind == "body" {
        label("jdh-code-" + str(e.num))
      } else if e.label != none {
        label(e.label)
      } else { none }
      let back = if jdh-has-target(target) { box(link(target, text(fill: link-color)[Back])) }
      // Keeps the height of the caption strip this entry used to have above its block.
      v(16.2pt)
      jdh-code-num.update(e.num)
      jdh-no-truncate.update(true)
      [#narrative-code-block(raw(e.code, lang: e.lang, block: true), back: back, width: 100%)#label("jdh-appendix-" + str(e.num))]
      jdh-no-truncate.update(false)
    }
  }
}

// Tidy the bibliography MyST writes before Typst reads it (JDH-072).
// - Numeric months (`month = {9}`) are not read by Typst, so the month was lost: use names.
// - A DOI given as a full URL got doi.org printed twice: keep only the DOI.
// - MyST takes a "DOI" from any URL containing "10" and digits (e.g. archive.org/post/1009990/...):
//   drop any DOI that does not start with "10.".
#let jdh-bib-months = ("jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec")
// jdh-cli hides the access date in `note` because MyST's bibliography rebuild keeps `note`
// and drops `urldate` (JDH-083). Lift it back into a real `urldate` field and take the
// marker out of the note, so APA prints "Retrieved <date>, from <url>".
#let jdh-urldate-marker = "jdh-urldate="
#let jdh-restore-urldate(entry) = {
  let found = entry.find(regex(jdh-urldate-marker + "(\d{4}-\d{2}-\d{2})"))
  if found == none { return entry }
  let date = found.slice(jdh-urldate-marker.len())
  entry
    // Drop the marker, and the "; " that joined it to whatever note was already there.
    .replace(regex(";?\s*" + jdh-urldate-marker + "\d{4}-\d{2}-\d{2}"), "")
    // An entry always has a url when it has an access date, so anchor on that line.
    .replace(
      regex("(?m)^(\s*url\s*=\s*\{[^}\n]*\},?[ \t]*\r?\n)"),
      m => m.captures.at(0) + "\turldate = {" + date + "},\n",
    )
}

// Standalone-letter LaTeX commands and the characters they stand for. Typst's bibliography
// engine turns some of these (\o, \r {A}) into a stray mark on the preceding letter, so
// they are written out as Unicode before it sees them.
#let jdh-bib-letters = (
  o: "ø", O: "Ø", l: "ł", L: "Ł", ss: "ß", ae: "æ", AE: "Æ", oe: "œ", OE: "Œ",
  aa: "å", AA: "Å", dh: "ð", DH: "Ð", th: "þ", TH: "Þ", dj: "đ", DJ: "Đ", ng: "ŋ", NG: "Ŋ",
)

// Accent commands on a CAPITAL letter, as the precomposed character. Typst's bibliography
// engine drops the accent onto the neighbouring letter for these (\" {O} printing as a
// diaeresis before a bare O) although it copes with the same accents on lowercase letters,
// which are left to it. Pairs with no precomposed form are not listed and so stay as written.
#let jdh-bib-accents = (
  "'": (A: "Á", C: "Ć", E: "É", G: "Ǵ", I: "Í", K: "Ḱ", L: "Ĺ", M: "Ḿ", N: "Ń", O: "Ó", P: "Ṕ", R: "Ŕ", S: "Ś", U: "Ú", W: "Ẃ", Y: "Ý", Z: "Ź"),
  "\"": (A: "Ä", E: "Ë", H: "Ḧ", I: "Ï", O: "Ö", U: "Ü", W: "Ẅ", X: "Ẍ", Y: "Ÿ"),
  "v": (A: "Ǎ", C: "Č", D: "Ď", E: "Ě", G: "Ǧ", H: "Ȟ", I: "Ǐ", K: "Ǩ", L: "Ľ", N: "Ň", O: "Ǒ", R: "Ř", S: "Š", T: "Ť", U: "Ǔ", Z: "Ž"),
  "r": (A: "Å", U: "Ů"),
  "`": (A: "À", E: "È", I: "Ì", N: "Ǹ", O: "Ò", U: "Ù", W: "Ẁ", Y: "Ỳ"),
  "^": (A: "Â", C: "Ĉ", E: "Ê", G: "Ĝ", H: "Ĥ", I: "Î", J: "Ĵ", O: "Ô", S: "Ŝ", U: "Û", W: "Ŵ", Y: "Ŷ", Z: "Ẑ"),
  "~": (A: "Ã", E: "Ẽ", I: "Ĩ", N: "Ñ", O: "Õ", U: "Ũ", V: "Ṽ", Y: "Ỹ"),
  "=": (A: "Ā", E: "Ē", G: "Ḡ", I: "Ī", O: "Ō", U: "Ū", Y: "Ȳ"),
  ".": (A: "Ȧ", B: "Ḃ", C: "Ċ", D: "Ḋ", E: "Ė", F: "Ḟ", G: "Ġ", H: "Ḣ", I: "İ", M: "Ṁ", N: "Ṅ", O: "Ȯ", P: "Ṗ", R: "Ṙ", S: "Ṡ", T: "Ṫ", W: "Ẇ", X: "Ẋ", Y: "Ẏ", Z: "Ż"),
)

#let jdh-clean-bib(src) = {
  src
    // \' E, \" {O}, \v S, \r A and the rest: an accent command, optional space, then a capital
    // with or without its own braces. \v and \r are letters, so a space is needed to end the command.
    .replace(regex("\\\\(['\"`^~=.vr])\\s*(?:\\{([A-Z])\\}|([A-Z]))"), m => {
      let accent = m.captures.at(0)
      let braced = m.captures.at(1) != none
      let letter = if braced { m.captures.at(1) } else { m.captures.at(2) }
      if not braced and accent in ("v", "r") and m.text.at(2) not in (" ", "\t") { m.text } else {
        jdh-bib-accents.at(accent).at(letter, default: m.text)
      }
    })
    // \r {A} / \r {a}: the ring accent with a braced letter.
    .replace(regex("\\\\r\\s*\\{([Aa])\\}"), m => if m.captures.at(0) == "A" { "Å" } else { "å" })
    // \o{}, {\o}, \o followed by a space, \ss{}. The whole command name is read first, so
    // \oe is not taken for \o, nor \ll for \l; names not in the table are left alone.
    // A trailing {} or run of spaces belongs to the command, as in TeX. A doubled backslash is a line break.
    .replace(regex("\\\\\\\\|\\\\([a-zA-Z]+)(?:\\{\\}|[ \\t]+)?"), m => {
      let letter = if m.captures.len() > 0 and m.captures.at(0) != none { jdh-bib-letters.at(m.captures.at(0), default: none) } else { none }
      if letter == none { m.text } else { letter }
    })
    .replace(regex("(\bmonth\s*=\s*)\{0?(\d{1,2})\}"), m => {
      let n = int(m.captures.at(1))
      if n >= 1 and n <= 12 { m.captures.at(0) + "{" + jdh-bib-months.at(n - 1) + "}" } else { m.text }
    })
    // MyST writes curly double quotes as LaTeX ``…'', which Typst prints as-is: put them back.
    .replace("``", "“")
    .replace("''", "”")
    .replace(regex("(\bdoi\s*=\s*\{)\s*https?://(?:dx\.)?doi\.org/"), m => m.captures.at(0))
    .replace(regex("(?m)^\s*doi\s*=\s*\{([^}\n]*)\},?[ \t]*\r?\n"), m => {
      if m.captures.at(0).starts-with("10.") { m.text } else { "" }
    })
    // Typst's APA style links only the DOI itself, not the "https://doi.org/" before it,
    // but links a URL in full. Give each entry with a DOI that as its URL instead (same text).
    .split("\n@")
    .map(jdh-restore-urldate)
    .map(entry => {
      let doi = entry.find(regex("(?m)^\s*doi\s*=\s*\{10\.[^}\n]*\}"))
      if doi == none { return entry }
      let id = doi.split("{").at(1).trim("}")
      entry
        .replace(regex("(?m)^\s*url\s*=\s*\{[^}\n]*\},?[ \t]*\r?\n"), "")
        .replace(doi, "\turl = {https://doi.org/" + id + "}")
    })
    .join("\n@")
}

// Links from each reference back to the text (JDH-058). A PDF link can't know where the
// reader came from, so clicking the author goes to the reference's first citation.
// Typst's bibliography entries don't carry their key, so each entry is matched to a key
// by its year and the start of its title (or first author when there is no title), read from the .bib file.
#let jdh-bib-norm(s) = lower(s).replace(regex("[^a-z0-9]"), "")
// BibTeX accents ({\' e}, {\c c}) are dropped whole, as non-ASCII letters are in the PDF text.
#let jdh-bib-norm-tex(s) = jdh-bib-norm(s
  .replace(regex("\\\\[cvHukrdbt](\\s+[a-zA-Z]|\\{[a-zA-Z]\\})"), "")
  .replace(regex("\\\\[^a-zA-Z\\s]\\s*\\{?[a-zA-Z]\\}?"), "")
  .replace(regex("\\\\[a-zA-Z]+(\\{\\})?"), ""))
#let jdh-bib-index(src) = src.split("\n@").map(entry => {
  let key = entry.match(regex("^@?[a-zA-Z]+\\{([^,\\s]+),"))
  if key == none { return none }
  let field(name) = {
    let m = entry.match(regex("(?m)^\\s*" + name + "\\s*=\\s*\\{(.*)\\},?\\s*$"))
    if m == none { "" } else { m.captures.at(0) }
  }
  let title = jdh-bib-norm-tex(field("title"))
  let first-author = field("author").split(" and ").first().split(",").first()
  (
    key: key.captures.at(0),
    year: field("year"),
    title: title.slice(0, calc.min(25, title.len())),
    author: jdh-bib-norm-tex(first-author),
  )
}).filter(e => e != none and (e.title != "" or e.author != ""))
#let jdh-plain-text(c) = {
  if type(c) == str { c }
  else if c.has("text") { c.text }
  else if c.has("children") { c.children.map(jdh-plain-text).join("") }
  else if c.has("body") { jdh-plain-text(c.body) }
  else { "" }
}
#let jdh-first-text(c) = {
  if c.has("text") { return c.text }
  if c.has("children") {
    for ch in c.children {
      let t = jdh-first-text(ch)
      if t != none and t.trim() != "" { return t }
    }
    return none
  }
  if c.has("body") { return jdh-first-text(c.body) }
  none
}

#let jdh-bibliography(src, ..args) = {
  let src = jdh-clean-bib(src)
  let index = jdh-bib-index(src)
  show bibliography: it => {
    show block: b => context {
      let raw = jdh-plain-text(b.body)
      let text = jdh-bib-norm(raw)
      // The year as printed, "(2018", so a year inside another title doesn't count.
      let hits = index.filter(e => (
        (e.year == "" or raw.contains("(" + e.year))
          and (if e.title != "" { text.contains(e.title) } else { text.starts-with(e.author) })
      ))
      if hits.len() > 1 { hits = hits.filter(e => e.author != "" and text.starts-with(e.author)) }
      // A short title ("Internet Archive") can sit inside another entry: the longest title wins.
      if hits.len() > 1 {
        let longest = calc.max(..hits.map(e => e.title.len()))
        hits = hits.filter(e => e.title.len() == longest)
      }
      if hits.len() != 1 { return b }
      let cites = query(cite.where(key: label(hits.first().key)))
      let author = jdh-first-text(b.body)
      if cites.len() == 0 or author == none { return b }
      show author: it => link(cites.first().location(), it)
      b
    }
    it
  }
  bibliography(bytes(src), ..args)
}

#let template(
  frontmatter: (),
  heading-numbering: none,
  kind: none,
  paper-size: "a4",
  // The path to a bibliography file if you want to cite some external works.
  page-start: none,
  max-page: none,
  // Build options (e.g. qr_code, fingerprint). Resolved separately in the template.
  options: (),
  // Content parts from the build (e.g. abstract). Resolved separately in the template.
  parts: (),
  // The paper's content.
  body
) = {
  // Top-level dictionaries: fm from frontmatter only; options and parts as passed (per template.yml).
  let fm0 = pubmatter.load(frontmatter)
  let venue_value = if (type(frontmatter) == dictionary) { frontmatter.at("venue", default: none) } else { none }
  let github_value = if (type(frontmatter) == dictionary) { frontmatter.at("github", default: none) } else { none }
  // The licence comes from the front matter (jdh-cli sets it from the JDH API,
  // JDH-041); CC BY-NC-ND is the fallback.
  let license_value = if (type(frontmatter) == dictionary) { frontmatter.at("license", default: none) } else { none }
  let fm = fm0 + (
    open-access: true,
    license: if type(license_value) == dictionary and license_value.at("id", default: "") != "" { license_value } else { (
      id: "CC-BY-NC-ND-4.0",
      name: "Creative Commons Attribution Non Commercial No Derivatives 4.0 International",
      url: "https://creativecommons.org/licenses/by-nc-nd/4.0/",
    ) },
    venue: (if venue_value != none { venue_value } else { fm0.at("venue", default: none) }),
    github: github_value,
  )
  let options = if (type(options) == dictionary) { options } else { (:) }
  let parts = if (type(parts) == dictionary) { parts } else { (:) }
  let parts_abstract = parts.at("abstract", default: none)
  let nested_parts = fm.at("parts", default: ())
  let nested_parts_abstract = if (type(nested_parts) == dictionary) { nested_parts.at("abstract", default: none) } else { none }
  let abstract_content = if (parts_abstract != none) {
    parts_abstract
  } else if (nested_parts_abstract != none) {
    nested_parts_abstract
  }
  let dates;
  if ("date" in fm and type(fm.date) == datetime) {
    dates = ((title: "Published", date: fm.date),)
  } else {
    dates = date
  }

  // Set document metadata.
  set document(title: fm.title, author: fm.authors.map(author => author.name))
  // Font resolution: Typst looks up font names in --font-path dirs, then system fonts.
  // Bundled paths are listed in font-paths.txt (see README).
  let theme = jdh-theme
  let heading-theme = theme.heading
  let body-gutter = theme.at("body-gutter", default: jdh-theme.body-gutter)
  let pnum-theme = theme.at("paragraph-number", default: (
    size: 9pt,
    weight: "regular",
    style: "normal",
    fill: gray.darken(20%),
    margin: body-gutter,
    width: 2em,
    baseline: 0.1em,
    inline-baseline: -0.75em,
  ))
  let pnum-margin = pnum-theme.at("margin", default: body-gutter)

  // --- Paragraph numbering helpers ---
  // Numbers each top-level block (paragraphs, headings) sequentially in
  // the left margin, matching the JDH Figma design. Code blocks step the
  // counter but suppress the displayed number. Based on the option-4
  // workaround from https://github.com/typst/typst/issues/5001.
  // Defined up here (before the show-heading rule) so the heading rule
  // can inject `p-display` *inside* its block to align the number with
  // the heading text rather than the spacing above it.
  let p-counter = counter("jdh-paragraph")
  let p-step = p-counter.step()
  // The `p-skip` state suppresses the show-par numbering for paragraphs
  // emitted inside a heading body (Typst auto-wraps heading text in a
  // paragraph, which would otherwise double-step the counter).
  let p-skip = state("jdh-p-skip", false)
  // Block-level number used by the heading rule (emitted at block scope
  // before the heading text). Headings rarely break across pages so a
  // simple `place()` at flow position is sufficient.
  //
  // The whole call is wrapped in `text(size: theme.body-size)` so any
  // `em` units in the theme (margin, width, baseline) are resolved
  // against the body font size rather than the surrounding context.
  // Otherwise headings (with their larger font) would push the number
  // further left than the paragraph version, causing the columns to
  // not line up.
  let p-display-for(num, to: none) = context {
    let left-offset = paragraph-number-left-offset.get()
    let dy-extra = 0pt
    if in-narrative-code-block.get() {
      let th = state("THEME").get()
      let merged = if th == none { jdh-theme } else { th }
      let nc = merged.at("narrative-code", default: jdh-theme.narrative-code)
      dy-extra = nc.at("paragraph-number-dy", default: -3pt)
    }
    text(size: theme.body-size, place(
      left,
      dx: -pnum-margin - left-offset,
      dy: pnum-theme.at("baseline", default: 0pt) + dy-extra,
      box(
        width: pnum-theme.width,
        align(right + top, text(
          font: theme.font,
          size: pnum-theme.size,
          weight: pnum-theme.weight,
          style: pnum-theme.style,
          fill: pnum-theme.fill,
          {
            let shown = if num == auto { p-counter.display("1") } else { num }
            // A code number links to its appendix entry; boxed, see `jdh-code-appendix`.
            // The fill sits inside the link: the link rule's black would otherwise win over the grey.
            if to != none { box(link(to, text(fill: pnum-theme.fill, shown))) } else { shown }
          },
        )),
      ),
    ))
  }
  let p-display = p-display-for(auto)
  // Inline variant used by the paragraph rule. Wrapping `place()` in a
  // zero-size `box()` lets the place call live *inside* the paragraph
  // body, so its vertical anchor is the paragraph's first line rather
  // than the flow position before the paragraph. This keeps the number
  // with its paragraph across page breaks (otherwise the place lands at
  // the bottom of the previous page when a paragraph starts after a
  // page break). The outer `text(size: ...)` keeps em units resolved
  // against the body size so the inline column lines up exactly with
  // the heading column.
  let p-display-inline-for(num) = context {
    let left-offset = paragraph-number-left-offset.get()
    text(size: theme.body-size, box(width: 0pt, height: 0pt, place(
      left,
      dx: -pnum-margin - left-offset,
      dy: pnum-theme.at("inline-baseline", default: -0.75em),
      box(
        width: pnum-theme.width,
        align(right + top, text(
          font: theme.font,
          size: pnum-theme.size,
          weight: pnum-theme.weight,
          style: pnum-theme.style,
          fill: pnum-theme.fill,
          if num == auto { p-counter.display("1") } else { num },
        )),
      ),
    )))
  }
  let p-display-inline = p-display-inline-for(auto)
  // Cell numbering (JDH-042): set by `jdh-cell(n)` markers from jdh-cli.
  let cell-mode = state("jdh-cell-mode", false)
  let cell-num = state("jdh-cell-num", none)
  // Number for a block (heading, quote, list): the cell's number if one is
  // waiting, else the running count when there are no markers.
  let block-number = context {
    if cell-mode.get() {
      let n = cell-num.get()
      if n != none [#p-display-for(str(n))#cell-num.update(none)]
    } else [#p-display#p-step]
  }

  if (page-start != none) {counter(page).update(page-start)}
  state("THEME").update(theme)
  state("jdh-code-appendix-on").update(options.at("code_appendix", default: false) == true)
  // Watermark across every page of a pre-publication build (JDH-077). Placeholder
  // styling: the wording comes from the `preprint_text` option, everything else
  // from `jdh-theme.preprint`, so JDH can restyle it without touching this code.
  let wm-def = jdh-theme.at("preprint")
  let wm = theme.at("preprint", default: wm-def)
  let preprint-watermark = if options.at("preprint", default: false) == true {
    let label = options.at("preprint_text", default: wm.at("text", default: wm-def.at("text")))
    place(center + horizon, rotate(wm.at("angle", default: wm-def.at("angle")), text(
      font: wm.at("font", default: wm-def.at("font")),
      size: wm.at("size", default: wm-def.at("size")),
      weight: wm.at("weight", default: wm-def.at("weight")),
      tracking: wm.at("tracking", default: wm-def.at("tracking")),
      fill: wm.at("fill", default: wm-def.at("fill")),
      label,
    )))
  } else {
    none
  }
  let wm-over = wm.at("over", default: wm-def.at("over")) == true
  set page(
    paper: paper-size,
    background: if wm-over { none } else { preprint-watermark },
    foreground: if wm-over { preprint-watermark } else { none },
    margin: (left: 25%, right: theme.page-margin-right, top: theme.page-margin-top, bottom: theme.page-margin-bottom),
    footer-descent: theme.footer-descent,
    header: none,
    footer: block(
      width: 100%,
      stroke: (top: 1pt + gray),
      inset: (top: 12pt, right: 0pt),
        context [
        #set text(font: theme.font, size: theme.body-size, fill: gray.darken(50%))
        // Page count only, as in the guideline; the issue name is in the sidebar.
        #h(1fr)
        #counter(page).display() of #counter(page).final().first()
      ]
    ),
  )

  let logo = [
    #image(venueLogo, width: 100%)
  ]

  let fingerprint_path = options.at("fingerprint", default: none)
  let fingerprint = if (fingerprint_path != none and type(fingerprint_path) == str and fingerprint_path != "") {
    [#image(fingerprint_path, width: 100%)]
  } else {
    none
  }

  show link: it => {
    if type(it.dest) == str and it.dest.contains("?idx=") {
      let color = theme.at("online-link-color", default: rgb("#5e2bff"))
      // External-link icon (a box with an arrow out of its corner), drawn in the link colour.
      let icon = image(bytes(
        "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='" + color.to-hex()
          + "' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'><path d='M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6'/><path d='M15 3h6v6'/><path d='M10 14 21 3'/></svg>"
      ), format: "svg", height: 0.8em)
      text(fill: color, style: "normal", box(baseline: 0.1em, icon) + h(0.3em) + it)
    } else [#text(fill: theme.link-color)[#it]]
  }
  show ref: it => {
    if (it.element == none)  {
      // A citation: "(Hellman, 2001)" in APA 7th, JDH's house style (JDH-048),
      // set in italic (JDH-059).
      show regex("([\d]{1,4}[a-z]?)"): it => text(fill: theme.ref-color, it)
      text(style: "italic", it)
      return
    }
    // The rest of the references, like `Figure 1`
    set text(fill: theme.ref-color)
    it
  }

  // Set the body font, and the language that drives hyphenation patterns and
  // smart quotes. `hyphenate: auto` (Typst's default) hyphenates whenever a
  // paragraph is justified, which ours are, so `--no-hyphenate` has to say so
  // explicitly (JDH-112).
  set text(
    font: theme.font,
    size: theme.body-size,
    weight: theme.body-weight,
    tracking: theme.body-tracking,
    lang: options.at("lang", default: "en"),
    hyphenate: options.at("hyphenate", default: auto),
  )
  // Configure equation numbering and spacing.
  set math.equation(numbering: "(1)")
  show math.equation: set block(spacing: 1em)

  // Configure lists.
  set enum(indent: 10pt, body-indent: 9pt)
  set list(indent: 10pt, body-indent: 9pt)

  // Configure headings: numbering is disabled for this template.
  set heading(numbering: none)
  show heading: it => context {
    let loc = here()
    // Find out the final number of the heading counter.
    let levels = counter(heading).at(loc)
    set text(size: heading-theme.h3.size, weight: heading-theme.h3.weight)
    set par(leading: heading-theme.h3.line_height)
    if it.level == 1 [
      // First-level headings are centered smallcaps.
      // We don't want to number of the acknowledgment section.
      #let is-ack = it.body in ([Acknowledgment], [Acknowledgement],[Acknowledgments], [Acknowledgements])
      // #set align(center)
      #set text(
        size: if is-ack { heading-theme.abstract.size } else { heading-theme.h1.size },
        weight: if is-ack { heading-theme.abstract.weight } else { heading-theme.h1.weight },
      )
      #set par(leading: if is-ack { heading-theme.abstract.line_height } else { heading-theme.h1.line_height })
      #show: smallcaps
      #show: block.with(above: 42pt, below: 16pt, sticky: true)
      // Paragraph number is placed *inside* the block so its `place()` is
      // anchored to the heading text's top, not to the above-spacing.
      #block-number
      // Skip paragraph numbering inside the heading body (Typst auto-
      // wraps the body in a paragraph that would otherwise double-step
      // the counter via the `show par` rule).
      #p-skip.update(true)
      #if it.numbering != none and not is-ack {
        numbering(heading-numbering, ..levels)
        [.]
        h(7pt, weak: true)
      }
      #it.body
      #p-skip.update(false)
    ] else if it.level == 2 [
      // Second-level headings are run-ins.
      #set par(first-line-indent: 0pt)
      #set text(size: heading-theme.h2.size, weight: heading-theme.h2.weight)
      #set par(leading: heading-theme.h2.line_height)
      #show: block.with(above: 38pt, below: 15pt, sticky: true)
      #block-number
      #p-skip.update(true)
      #if it.numbering != none {
        numbering(heading-numbering, ..levels)
        [.]
        h(7pt, weak: true)
      }
      #it.body
      #p-skip.update(false)
    ] else [
      // Third level headings are run-ins too, but different.
      #set text(size: heading-theme.h3.size, weight: heading-theme.h3.weight)
      #set par(leading: heading-theme.h3.line_height)
      #show: block.with(above: 38pt, below: 15pt, sticky: true)
      #block-number
      #p-skip.update(true)
      #if it.numbering != none {
        numbering(heading-numbering, ..levels)
        [. ]
      }
      #(it.body)
      #p-skip.update(false)
    ]
  }
  if (logo != none) {
    place(
      top,
      dx: theme.sidebar-dx,
      dy: theme.logo-dy,
      float: false,
      box(width: 70pt, logo),
    )
  }
  if (fingerprint != none) {
    place(
      top,
      dx: theme.sidebar-dx,
      dy: theme.fingerprint-dy,
      float: false,
      box(width: 27%, fingerprint),
    )
  }


  let corresponding = fm.authors.filter((author) => "email" in author).at(0, default: none)
  let qr_code_path = options.at("qr_code", default: none)
  let margin = (
    (
      title: "Publication",
      content: [
        #set par(justify: true)
        #set text(size: 7pt)
        // Issue, date, DOI and article URL from the JDH API (JDH-041).
        #let issue = if type(fm.venue) == dictionary and fm.venue.at("title", default: "") != "" { fm.venue.title } else if type(fm.venue) == str and fm.venue != "" { fm.venue } else { none }
        #if issue != none { issue; linebreak() }
        #let pub-date = fm.at("date", default: none)
        // MyST fills in today's date when there is none, so jdh-cli says when the
        // article isn't published yet.
        #if options.at("forthcoming", default: false) == true or type(pub-date) != datetime {
          "Forthcoming"
        } else {
          "Published on " + pub-date.display("[month repr:short] [day], [year]")
        }\

        #let doi-val = fm.at("doi", default: none)
        #if type(doi-val) == str and doi-val != "" {
          let doi-href = if doi-val.starts-with("https://doi.org/") { doi-val } else if doi-val.starts-with("http") { doi-val } else { "https://doi.org/" + doi-val }
          let doi-disp = if doi-val.starts-with("https://doi.org/") { "doi.org/" + doi-val.slice(18) } else if doi-val.starts-with("http") { doi-val } else { "doi.org/" + doi-val }
          link(doi-href, doi-disp)
        } else {
          "DOI unknown"
        }\

        #let article-url = options.at("article_url", default: none)
        #if type(article-url) == str and article-url != "" {
          // No hyphens in the URL; it may wrap after "/article/".
          link(article-url, text(hyphenate: false, article-url.replace(regex("^https?://"), "").replace("/article/", "/article/\u{200B}")))
        }
      ],
    ),
    (
      title: [License #h(1fr) #pubmatter.show-license-badge(fm)],
      content: [
        #set par(justify: true)
        #set text(size: 7pt)
        #show-jdh-copyright(fm)
      ]
    ),
    if corresponding != none {
      (
        title: "Correspondence to",
        content: [
          #corresponding.name\
          #link("mailto:" + corresponding.email)[#corresponding.email]
        ],
      )
    },
    (
      title: "Github Repository",
      content: [
        #if type(fm.github) == str and fm.github != "" {
          link(fm.github, fm.github)
        } else {
          "Unknown repository"
        }
      ],
    ),
    (
      title: "Partners",
      content: [
        #set par(justify: true)
        #set text(size: 7pt)
        This Open Access article was published by De Gruyter in cooperation with the University of Luxembourg Centre for Contemporary and Digital History.
      ]
    ),
    if (qr_code_path != none and type(qr_code_path) == str and qr_code_path != "") {
      (
        title: "Explore the full interactive article",
        content: [
          #image(qr_code_path, width: 1.2cm, height: 1.2cm)
        ]
      )
    }
  ).filter((m) => m != none)

  // Placed before the title so it always lands on page 1, even when a long
  // abstract runs onto page 2 (JDH-060).
  place(
    left + bottom,
    dx: theme.sidebar-dx,
    dy: theme.sidebar-dy,
    box(width: 27%, {
      set text(font: theme.font)
      grid(columns: 1, gutter: 2em, ..margin.map(side => {
        text(size: 7pt, {
          if ("title" in side) {
            text(fill: theme.title-color, weight: "bold", side.title)
            [\ ]
          }
          set enum(indent: 0.1em, body-indent: 0.25em)
          set list(indent: 0.1em, body-indent: 0.25em)
          side.content
        })
      }))
    }),
  )

  // Title and subtitle (lower on the title page than the body's top margin).
  v(theme.title-page-offset)
  jdh-frontmatter.show-title-block(fm)

  // Render abstract section directly under authors when present:
  // title -> keyword badges -> abstract body (italic).
  if (abstract_content != none) {
    block(above: 1em, below: 0.6em)[
      #set text(font: theme.font, size: theme.body-size, weight: theme.body-weight, tracking: theme.body-tracking)
      #text(fill: theme.color, weight: "semibold", "Abstract")
      #parbreak()
      #keywords-badges(theme, fm.at("keywords", default: none))
      #parbreak()
      #set par(justify: true, leading: theme.body-leading)
      #text(style: "italic", abstract_content)
    ]
  } else {
    // Without abstract, keep keywords immediately after authors.
    keywords-badges(theme, fm.at("keywords", default: none))
  }

  show par: set par(spacing: theme.body-spacing, justify: true, leading: theme.body-leading)

  let hermeneutics-code-marker = (label, kind: "start", dy: 0pt) => context {
    let hm-def = jdh-theme.at("hermeneutics")
    let hm = theme.at("hermeneutics", default: hm-def)
    let marker-def = hm-def.at("code-marker")
    let marker = hm.at("code-marker", default: marker-def)
    let marker-width = marker.at("width", default: marker-def.at("width"))
    let marker-dx = marker.at("dx", default: marker-def.at("dx"))
    let marker-stroke = marker.at("stroke", default: marker.at("stroke-width", default: marker-def.at("stroke-width")) + marker.at("stroke-fill", default: marker-def.at("stroke-fill")))
    let marker-line = line(length: 100%, stroke: marker-stroke)
    let marker-label = {
      set text(
        font: theme.at("code", default: jdh-theme.code).at("font", default: "Fira Code"),
        size: marker.at("text-size", default: marker-def.at("text-size")),
        weight: marker.at("text-weight", default: marker-def.at("text-weight")),
        fill: marker.at("text-fill", default: marker-def.at("text-fill")),
      )
      set par(leading: marker.at("text-line-height", default: marker-def.at("text-line-height")))
      align(center, label)
    }
    place(
      left,
      dx: marker-dx,
      dy: dy,
      box(width: marker-width)[
        #if kind == "end" {
          stack(
            dir: ttb,
            spacing: marker.at("line-gap", default: marker-def.at("line-gap")),
            marker-label,
            marker-line,
          )
        } else {
          stack(
            dir: ttb,
            spacing: marker.at("line-gap", default: marker-def.at("line-gap")),
            marker-line,
            marker-label,
          )
        }
      ],
    )
  }

  show raw.where(block: true): (it) => {
      let code-theme = theme.at("code", default: jdh-theme.code)
      set text(
        font: code-theme.at("font", default: "Fira Code"),
        size: code-theme.at("size", default: 10pt),
        weight: code-theme.at("weight", default: 400),
      )
      set raw(theme: none)
      set par(leading: code-theme.at("line-height", default: 16pt))
      set align(left)
      layout(size => context {
        let code-lines-all = it.text.split("\n")
        let code-lines = if code-lines-all.len() > 0 and code-lines-all.at(code-lines-all.len() - 1) == "" {
          code-lines-all.slice(0, code-lines-all.len() - 1)
        } else {
          code-lines-all
        }
        let line-height = code-theme.at("line-height", default: 16pt)
        let max-lines = if jdh-no-truncate.get() { 1000000 } else { code-theme.at("max-lines", default: 15) }
        let estimate-char = code-theme.at("wrap-estimate-char", default: "0")
        let wrap-scale = code-theme.at("wrap-width-scale", default: 1.0)
        let char-width = measure(text(
          font: code-theme.at("font", default: "Fira Code"),
          size: code-theme.at("size", default: 10pt),
          weight: code-theme.at("weight", default: 400),
          estimate-char,
        )).width
        let chars-per-line = calc.max(1, calc.floor((size.width * wrap-scale) / char-width))
        let estimated-line-count = {
          let n = 0
          for line in code-lines {
            let chars = line.clusters().len()
            n += calc.max(1, calc.ceil(chars / chars-per-line))
          }
          n
        }
        let hidden-lines = if estimated-line-count > max-lines { estimated-line-count - max-lines } else { 0 }
        let hm-def = jdh-theme.at("hermeneutics")
        let hm = theme.at("hermeneutics", default: hm-def)
        let nc-def = jdh-theme.at("narrative-code")
        let nc = theme.at("narrative-code", default: nc-def)
        // Code appendix: the cell number set by `jdh-code-cell`, shown in the margin and
        // linked to the block's appendix entry (not inside the appendix itself).
        let code-n = jdh-code-num.get()
        let appendix-target = if code-n != none and not jdh-no-truncate.get() {
          let t = label("jdh-appendix-" + str(code-n))
          if jdh-has-target(t) { t } else { none }
        } else { none }
        let code-number = if code-n != none { p-display-for(str(code-n), to: appendix-target) }
        // The fade must match the box the code is drawn on: a narrative code
        // block inside a hermeneutics band is grey, not teal (JDH-099).
        let fade-fill = if in-narrative-code-block.get() {
          nc.at("fill", default: nc-def.at("fill"))
        } else if in-hermeneutics-block.get() {
          hm.at("fill", default: hm-def.at("fill"))
        } else {
          white
        }
        let code-body = if hidden-lines > 0 {
          let fade-lines = code-theme.at("fade-lines", default: 2)
          let fade-height = fade-lines * line-height
          block(height: max-lines * line-height)[
            #block(
              height: max-lines * line-height,
              clip: true,
            )[
              #it
            ]
            #place(
              bottom,
              scope: "parent",
              float: true,
              block(
                width: 100%,
                height: fade-height,
                fill: gradient.linear(fade-fill.transparentize(100%), fade-fill, angle: 90deg),
              )[
              #align(center + bottom)[
                #box(inset: (bottom: code-theme.at("more-text-bottom-inset", default: 1pt)))[
                  #text(
                    font: theme.font,
                    size: code-theme.at("more-text-size", default: theme.body-size),
                    weight: code-theme.at("more-text-weight", default: theme.body-weight),
                    fill: theme.color,
                  )[
                    #let more = [#hidden-lines #if hidden-lines == 1 { "line more" } else { "lines more" }]
                    #if appendix-target != none { box(link(appendix-target, text(fill: theme.at("online-link-color", default: rgb("#5e2bff")), more))) } else { more }
                  ]
                  ]
                ]
              ],
            )
          ]
        } else {
          it
        }
        if in-hermeneutics-block.get() {
          let marker-def = hm-def.at("code-marker")
          let marker = hm.at("code-marker", default: marker-def)
          // JDH-099: off by default; the drawing code stays for whoever wants it back.
          let show-code-marker = hm.at("show-code-marker", default: hm-def.at("show-code-marker", default: false))
          // Step the counter but hide the margin number; p-skip suppresses
          // internal paragraphs (code lines, "N lines more" footer).
          [
            #p-step
            #code-number
            #p-skip.update(true)
            #if show-code-marker {
              hermeneutics-code-marker(if hidden-lines > 0 [HERMENEUTICS\ CODE EXCERPT] else [HERMENEUTICS\ CODE], kind: "start", dy: marker.at("start-dy", default: marker-def.at("start-dy")))
            }
            #code-body
            #if show-code-marker {
              hermeneutics-code-marker([END], kind: "end", dy: marker.at("end-dy", default: marker-def.at("end-dy")))
            }
            #p-skip.update(false)
          ]
        } else if in-narrative-code-block.get() {
          // Number the code block once at the first line (body-sized column), and
          // suppress the show-par rule inside code / truncation footer paragraphs.
          [
            #context if not cell-mode.get() [#p-display#p-step]
            #code-number
            #p-skip.update(true)
            #code-body
            #p-skip.update(false)
          ]
        } else {
          code-body
        }
      })
  }
  // JDH style: table captions below the table (Typst defaults auto-detected tables to top).
  let jdh-table-figure(it) = {
    set figure.caption(position: bottom)
    [
      #p-skip.update(true)
      #it
      #p-skip.update(false)
    ]
  }
  show figure.where(kind: table): jdh-table-figure
  show figure.where(kind: "table"): jdh-table-figure
  show figure.caption: leftCaption
  // Figures stay where they are in the text (JDH-043): floating (`auto`) moved
  // them away from the paragraphs around them. `jdh-cli build --figure-placement
  // auto` floats them again (JDH-049). Tables and dialogue always stay in place.
  set figure(placement: if options.at("figure_placement", default: "none") == "auto" { auto } else { none })
  // Dialogues can be longer than a page: keep them in the text flow so they
  // break between turns (a floating figure can't break). The caption also needs
  // more room than Typst's default gap leaves (JDH-081).
  let dialogue-theme = jdh-theme.dialogue + theme.at("dialogue", default: (:))
  show figure.where(kind: "dialogue"): set figure(
    placement: none,
    gap: dialogue-theme.at("caption-gap", default: 16pt),
  )
  // Tables too: one taller than a page has to break between rows, with its
  // header repeated (JDH-040, Chronoferencing Table 4).
  show figure.where(kind: table): set figure(placement: none)
  show figure.where(kind: "table"): set figure(placement: none)
  // Sound (jdh-cli emits audio as kind "sound"): a small speaker icon,
  // left-aligned above its caption, as in the guideline mockup p12.
  // (A figure centres its body internally, so lay this kind out directly.)
  show figure.where(kind: "sound"): it => block(width: 100%, breakable: false, {
    set align(left)
    stack(dir: ttb, spacing: 8pt, it.body, it.caption)
  })

  // Figures and videos start at the left edge of the text column, with the
  // caption under them, also left-aligned (JDH-065); the label stays in the
  // margin (leftCaption). Floating figures (`figure_placement: auto`) keep
  // Typst's layout, which handles the float.
  let left-figure(it) = {
    if it.placement != none { return it }
    block(width: 100%, breakable: false, {
      set align(left)
      it.body
      if it.caption != none {
        v(it.gap, weak: true)
        it.caption
      }
    })
  }
  show figure.where(kind: "figure"): left-figure
  show figure.where(kind: image): left-figure
  show figure.where(kind: "video"): left-figure

  // Hand-authored native Typst tables (not pipeline tablex) may still use show table.

  // In-text citations in italic (JDH-084). Confirmed by Mirjam and Marion on
  // 20 Nov as a JDH house rule: italics make a citation easier to pick out when
  // reading the PDF. APA 7th sets them roman, so this is a deliberate departure
  // and applies to the in-text citation only — the reference list is untouched,
  // since its entries are not `cite` elements.
  show cite: it => text(style: "italic", it)

  // APA 7th unless a CSL file is supplied (`csl` option, JDH-078). `template.typ`
  // passes the same style to its own `#jdh-bibliography` call, which wins; this
  // covers a document that calls `#bibliography` itself.
  let csl-path = options.at("csl", default: none)
  set bibliography(
    title: text(theme.body-size, "References"),
    style: if type(csl-path) == str and csl-path != "" { csl-path } else { "apa" },
  )
  show bibliography: it => context {
    let th = state("THEME").get()
    let merged = if th == none { jdh-theme } else { th }
    set text(size: merged.at("body-size", default: jdh-theme.body-size))
    set block(spacing: 0.9em)
    it
  }

  // --- Paragraph numbering show rules ---
  // (Counter and `p-display` are defined near the top of the function so
  // the heading show rule can reuse them.) Headings handle the number
  // injection themselves inside their block; here we cover paragraphs
  // blocks (narrative code gets an explicit number at the first line; other
  // raw code does not participate).
  show par: it => context {
    // Skip numbering for paragraphs inside headings (handled directly
    // by the heading show rule) and for our own recursive wrap.
    let first-child = it.body.at("children", default: ()).at(0, default: none)
    if p-skip.get() or in-jdh-table-block.get() {
      it
    } else if first-child == p-display-inline or first-child == p-step {
      it
    } else if type(first-child) == content and first-child.func() == metadata and first-child.value == "jdh-num" {
      it
    } else if cell-mode.get() {
      // One number per cell: only the cell's first paragraph shows it.
      let n = cell-num.get()
      if n == none { it } else {
        par(metadata("jdh-num") + p-display-inline-for(str(n)) + cell-num.update(none) + it.body)
      }
    } else {
      // Inject the number *inside* the paragraph body via a zero-size
      // box so its vertical anchor follows the paragraph's first line
      // across page breaks. (Emitting `place()` at block level before
      // the par leaves the number at the bottom of the previous page
      // when the paragraph itself starts on the next page.) The display
      // must run *before* `p-step` so it reads the pre-step counter
      // value; otherwise every paragraph would render `n+1`.
      par(p-display-inline + p-step + it.body)
    }
  }
  // Long URLs may break after / ? & = + . - _ (7XSDVCtnbXva p10: a search URL
  // ran into the margin). A zero-width space marks each break point. Smart
  // quotes split a URL into separate texts, so match any long unspaced run
  // that contains URL punctuation, not just one starting with http.
  // Only in paragraphs and block quotes (whose text is not a `par`): code
  // blocks are neither, so copied code stays clean.
  let url-breaks(it) = {
    show regex("[^\\s]{30,}"): t => {
      if t.text.contains(regex("[/?&=]")) {
        t.text.replace(regex("([/?&=+._-])"), m => m.text + "\u{200B}")
      } else { t }
    }
    it
  }
  show par: url-breaks
  show quote: url-breaks
  // Block quotes and lists hold no `par`, so a cell that starts with one
  // shows its number here (6ig87tC5GKjQ's quote cell, JDH-042).
  let quote-block(it) = {
    let q = jdh-theme.quote + theme.at("quote", default: (:))
    url-breaks(block(
      width: 100%,
      stroke: (left: q.line-width + theme.color),
      inset: (x: q.inset),
      {
        set par(justify: true, leading: theme.body-leading)
        it.body
      },
    ))
  }
  show quote.where(block: true): it => context {
    if cell-mode.get() and cell-num.get() != none [#block-number#quote-block(it)] else { quote-block(it) }
  }
  show list: it => context {
    if cell-mode.get() and cell-num.get() != none [#block-number#it] else { it }
  }
  show enum: it => context {
    if cell-mode.get() and cell-num.get() != none [#block-number#it] else { it }
  }
  // Start counting from 1: the display reads the counter *before* its
  // accompanying step, so without this bump the first paragraph shows 0.
  p-counter.update(1)

  // Display the paper's contents.
  body
}
