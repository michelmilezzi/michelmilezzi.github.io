// ATS-friendly resume, generated from /_data/resume.yml.
//
// Build (from the repository root):
//   typst compile --root . --ignore-system-fonts --input paper=us-letter resume/resume.typ resume/Michel_Milezzi_Resume.pdf
//   typst compile --root . --ignore-system-fonts --input paper=a4        resume/resume.typ resume/Michel_Milezzi_Resume_A4.pdf
//
// ATS rules followed here: single column, no tables/columns/images for layout,
// standard section names, contact info in the body (not header/footer),
// plain "•" bullets, no ligatures, one date format, real document metadata.

#let data = yaml("/_data/resume.yml")
#let paper = sys.inputs.at("paper", default: "us-letter")

#let years = str(datetime.today().year() - data.career_start_year)
#let plain(s) = s.replace("**", "").replace("%years%", years)

#let months = ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")
#let fmt-date(s) = {
  let parts = str(s).split("-")
  if parts.len() == 2 { months.at(int(parts.at(1)) - 1) + " " + parts.at(0) } else { parts.at(0) }
}
#let fmt-range(start, end) = {
  fmt-date(start) + " – " + if end == none or end == "" { "Present" } else { fmt-date(end) }
}

#let keywords = data.experience.map(job => job.technologies).flatten().dedup()

#set document(
  title: data.name + " – Resume",
  author: data.name,
  keywords: keywords,
)
#set page(paper: paper, margin: (x: 1.8cm, y: 1.6cm))
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en", ligatures: false, hyphenate: false)
#set par(justify: false, leading: 0.55em, spacing: 0.75em)
#set list(marker: [•], indent: 0.4em, body-indent: 0.5em, spacing: 0.45em)

#show heading.where(level: 1): it => block(above: 1.3em, below: 0.6em, width: 100%)[
  #set text(size: 11.5pt, weight: "bold")
  #upper(it.body)
  #v(-0.7em)
  #line(length: 100%, stroke: 0.6pt)
]
#show heading.where(level: 2): set text(size: 10.5pt, weight: "bold")
#show heading.where(level: 2): set block(above: 1.1em, below: 0.4em)
#show link: set text(fill: rgb("#1a4d8f"))

// ---------- Header ----------
#align(center)[
  #text(size: 20pt, weight: "bold")[#data.name] \
  #v(0.1em)
  #text(size: 12pt)[#data.title] \
  #v(0.2em)
  #data.contact.location |
  #link("mailto:" + data.contact.email)[#data.contact.email] |
  #link("https://" + data.contact.website)[#data.contact.website] \
  LinkedIn: #link("https://" + data.contact.linkedin)[#data.contact.linkedin] |
  GitHub: #link("https://" + data.contact.github)[#data.contact.github]
]

// ---------- Summary ----------
= Summary
#data.summary.map(plain).join(" ")

// ---------- Skills ----------
= Skills
#for group in data.skills [
  #if group.items.len() > 8 [
    *#group.group*
    #list(..group.items.map(plain))
  ] else [
    *#group.group:* #group.items.map(plain).join(", ")
  ]
]

// ---------- Experience ----------
= Experience
#for job in data.experience [
  == #job.role – #job.company
  #block(above: 0.4em, below: 0.5em)[#job.location | #fmt-range(job.start, job.end)]
  #if job.highlights.len() > 0 { list(..job.highlights) }
  #if job.technologies.len() > 0 {
    block(above: 0.5em)[_Technologies:_ #job.technologies.join(", ")]
  }
]

// ---------- Education ----------
= Education
#for edu in data.education [
  == #edu.degree
  #edu.school | #fmt-range(edu.start, edu.end)
]

// ---------- Projects ----------
= Side Projects
#list(..data.projects)

// ---------- Languages ----------
= Languages
#data.languages.join(", ")
