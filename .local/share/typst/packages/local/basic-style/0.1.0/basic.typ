#let apply(title: "", author: "", body) = {
  set page(
    paper: "a4",
    margin: (x: 25mm, y: 25mm),
    columns: 1,
    numbering: "1",
    number-align: center,
  )

  set text(
    font: "Harano Aji Mincho",
    weight: "regular",
    lang: "ja",
    size: 11pt
  )

  set heading(numbering: "1.1")
  show heading: it => {
    let size = (15 - it.level * 1.5) * 1pt
    set text(font: "Harano Aji Gothic", weight: "regular", size: size)
    par(text(size: 0pt, ""))
    it
  }

  set enum(numbering: "(1)", indent: 1em)

  set par(first-line-indent: 1em)

  set math.equation(numbering: "(1)")

  show figure.where(kind: table): set figure.caption(position: top)
  let frame(stroke) = (x, y) => (
    top: if y < 2 { 0.5pt } else { 0pt },
    bottom: 0.5pt,
  )
  set table(stroke: frame(rgb("000000")), align: right)

  show "、": ","
  show "。": "."

  align(center, {
    text(size: 18pt, title)
    v(0.5em)
    text(size: 15pt, author)
    v(0.5em)
    text(size: 14pt, datetime.today().display("レポート最終更新日：[year]年[month]月[day]日"))
  })

  set align(left)

  body
}

