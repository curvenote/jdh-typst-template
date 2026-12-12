#import "jdh.typ": *

[-IMPORTS-]

#let tableStyle = (
  map-cells: cell => {
    if (cell.y == 0) {
      return (..cell, content: strong(text(cell.content, 8pt)))
    }
    (..cell, content: text(cell.content, 8pt))
  },
  auto-vlines: false,
  map-hlines: line => {
    if (line.y == 0 or line.y == 1) {
      line.stroke = gray + 1pt;
    } else {
      line.stroke = 0pt;
    }
    return line
  },
)

#show: template.with(
  frontmatter: (
    title: "[-doc.title-]",
  [# if doc.subtitle #]
    subtitle: "[-doc.subtitle-]",
  [# endif #]
  [# if doc.short_title #]
    short-title: "[-doc.short_title-]",
  [# endif #]
  [# if doc.open_access !== undefined #]
    open-access: [-doc.open_access-],
  [# endif #]
  [# if doc.github !== undefined #]
    github: "[-doc.github-]",
  [# elif project !== undefined and project.github !== undefined #]
    github: "[-project.github-]",
  [# endif #]
  [# if doc.doi #]
    doi: "[-doc.doi-]",
  [# endif #]
  [# if doc.venue #]
    // pubmatter takes the venue as a string: the JDH issue name (JDH-041).
    [# if doc.venue.title #]
    venue: "[-doc.venue.title-]",
    [# else #]
    venue: "[-doc.venue-]",
    [# endif #]
  [# endif #]
  [# if doc.date #]
    date: datetime(
      year: [-doc.date.year-],
      month: [-doc.date.month-],
      day: [-doc.date.day-],
    ),
  [# endif #]
  [# if doc.keywords #]
    keywords: (
      [#- for keyword in doc.keywords -#]"[-keyword-]",[#- endfor -#]
    ),
  [# endif #]
    authors: (
  [# for author in doc.authors #]
      (
        name: "[-author.name-]",
  [# if author.orcid #]
        orcid: "[-author.orcid-]",
  [# endif #]
  [# if author.email #]
        email: "[-author.email-]",
  [# endif #]
  [# if author.affiliations #]
        affiliations: ([#- for aff in author.affiliations -#]"[-aff.index-]"[#- if not loop.last -#],[#- endif -#][#- endfor -#]),
  [# endif #]
      ),
  [# endfor #]
    ),
    affiliations: (
  [# for aff in doc.affiliations #]
      (
        id: "[-aff.index-]",
        name: "[-aff.name-]",
      ),
  [# endfor #]
    ),
  [# if doc.license.content #]
    license: (id: "[-doc.license.content.id-]", name: "[-doc.license.content.name-]", url: "[-doc.license.content.url-]"),
  [# endif #]
  ),
  options: (
  [# if options.qr_code #]
    qr_code: "[-options.qr_code-]",
  [# endif #]
  [# if options.fingerprint #]
    fingerprint: "[-options.fingerprint-]",
  [# endif #]
  [# if options.article_url #]
    article_url: "[-options.article_url-]",
  [# endif #]
  [# if options.forthcoming #]
    forthcoming: true,
  [# endif #]
  [# if options.csl #]
    csl: "[-options.csl-]",
  [# endif #]
  [# if options.preprint #]
    preprint: true,
  [# endif #]
  [# if options.code_appendix #]
    code_appendix: true,
  [# endif #]
  [# if options.preprint_text #]
    preprint_text: "[-options.preprint_text-]",
  [# endif #]
  [# if options.figure_placement #]
    figure_placement: "[-options.figure_placement-]",
  [# endif #]
  [# if options.hyphenate !== undefined #]
    // Not `if options.hyphenate`: the only value worth sending is `false`.
    hyphenate: [-options.hyphenate-],
  [# endif #]
  [# if options.lang #]
    lang: "[-options.lang-]",
  [# endif #]
  ),
  parts: (
  [# if parts.abstract #]
    abstract: [[-parts.abstract-]],
  [# elif doc.parts and doc.parts.abstract #]
    abstract: [[-doc.parts.abstract-]],
  [# endif #]
  ),
  [# if doc.first_page #]
  page-start: [-doc.first_page-]
  [# endif #]
)

// This may be moved below the first paragraph to start columns later
// #set page(columns: 2, margin: (x: 1.5cm, y: 2cm),)

[-CONTENT-]

[# if doc.bibtex #]
[# if options.csl #]
#jdh-bibliography(read("[-doc.bibtex-]"), title: text(10pt, "References"), style: "[-options.csl-]")
[# else #]
#jdh-bibliography(read("[-doc.bibtex-]"), title: text(10pt, "References"), style: "apa")
[# endif #]
[# endif #]

#jdh-code-appendix-render()
