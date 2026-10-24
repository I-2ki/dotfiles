#let apply(title: "", author: "", body) = {
  set page(
    paper: "a4",
    margin: (x: 25mm, y: 25mm),
    columns: 1,
    numbering: "1",
    number-align: center,
  )

  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    text(it, font: "Harano Aji Gothic", weight: "regular", size: 15pt)
    par(text(size: 0pt, ""))
  }
  show heading.where(level: 2): it => {
    text(it, font: "Harano Aji Gothic", weight: "regular", size: 13pt)
    par(text(size: 0pt, ""))
  }
  show heading.where(level: 3): it => {
    text(it, font: "Harano Aji Gothic", weight: "regular", size: 12pt)
    par(text(size: 0pt, ""))
  }
  show heading.where(level: 4): it => {
    text(it, font: "Harano Aji Gothic", weight: "regular", size: 11pt)
    par(text(size: 0pt, ""))
  }
  set enum(numbering: "(1)", indent: 1em)

  set par(first-line-indent: 1em)
  set text(
    font: "Harano Aji Mincho",
    size: 11pt,
    weight: "regular",
    lang: "ja",
  )

  set math.equation(numbering: "(1)")

  show figure.where(kind: table): set figure.caption(position: top)
  let frame(stroke) = (x, y) => (
    top: if y < 2 { 0.5pt } else { 0pt },
    bottom: 0.5pt,
  )
  set table(stroke: frame(rgb("000000")), align: right)
  show "、": ","
  show "。": "."

  set text(size: 18pt)
  [#title]

  set text(size: 15pt, weight: "regular")
  [#author]

  set align(center)
  set text(size: 14pt, weight: "regular")
  datetime.today().display("レポート最終更新日：[year]年[month]月[day]日")

  body
}

