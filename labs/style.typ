#import "@preview/codly:1.3.0": *
#let report(lab, title, body) = {
  set document(
    title: "Báo cáo thực hành phương pháp tính — Bài " + str(lab),
    author: "Lương Hải Long",
    keywords: ("MATLAB", "22207056", "24DTV_DKD3"),
  )
  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
    numbering: "1",
    header: [
      #set par(first-line-indent: 0pt, justify: false)
      #grid(
        columns: (1fr, auto),
        [_Đại học Khoa học Tự nhiên_], [_Khoa Điện tử – Viễn thông_],
      )
      #v(2pt)
      #line(length: 100%, stroke: 0.5pt)
    ],
    footer: context [
      #set par(first-line-indent: 0pt, justify: false)
      #grid(
        columns: (1fr, auto),
        [_Báo cáo thực hành MATLAB – 2026_], [#counter(page).display()],
      )
    ],
  )
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(justify: true, leading: 0.5em, spacing: 0.7em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set heading(numbering: "1.1", outlined: true)
  show heading: set text(size: 13pt, weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): it => block(above: 0.7em, below: 0.5em)[
    #strong(it.body)
  ]
  show math.equation: set text(font: "Cambria Math", size: 13pt)
  set math.equation(numbering: "(1)")
  show raw: set text(font: "Times New Roman", size: 13pt)
  show raw.where(block: false): set text(font: "Times New Roman", size: 13pt)
  show: codly-init.with()
  codly(
    languages: (matlab: (name: "MATLAB", color: rgb("#1F4B73"))),
    display-name: true,
    display-icon: false,
    fill: luma(98%),
    stroke: 0.55pt + luma(60%),
    radius: 2pt,
    breakable: false,
  )
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: c => {
    set par(first-line-indent: 0pt, justify: false)
    align(center)[#context strong[#c.supplement #c.counter.display(
          c.numbering,
        )]#c.separator#c.body]
  }
  show link: underline
  block(breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    Bài #lab:
    #v(0.3em)
    *#title*
    #v(0.4em)
    Học phần: Thực hành phương pháp tính.
    #v(0.2em)
    Giảng viên: *ThS. Lê Việt Dũng*; *Th.S Huỳnh Quốc Thịnh*.
    #v(0.4em)
    #table(
      columns: (0.7cm, 1.35fr, 0.85fr, 1fr, 0.65fr),
      stroke: 0.5pt,
      inset: (x: 4pt, y: 4pt),
      align: center,
      table.header([*TT*], [*Họ và tên*], [*MSSV*], [*Lớp*], [*Ghi chú*]),
      [1], [Lương Hải Long], [22207056], [24DTV\_DKD3], [Cá nhân],
    )
  ]
  v(0.6em)
  body
}

#let picture(name, caption) = figure(
  image("assets/" + name, width: 100%),
  caption: caption,
  supplement: [Hình],
)
#let data-table(..cells) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  table(columns: (1fr, 1fr, 1fr), inset: 5pt, stroke: 0.5pt, ..cells)
}
#let explanation(rows) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  block(breakable: false, table(
    columns: (1.3cm, 1fr),
    inset: (x: 5pt, y: 2pt),
    stroke: 0.45pt,
    table.header([*Dòng*], [*Giải thích*]),
    ..rows.map(r => ([#r.at(0)], [#r.at(1)])).flatten(),
  ))
}
