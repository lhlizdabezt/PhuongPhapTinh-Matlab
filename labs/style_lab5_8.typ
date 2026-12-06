#import "@preview/codly:1.3.0": *

#let layout(body) = {
  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
    numbering: "1",
    header: [
      #set par(first-line-indent: 0pt, justify: false)
      #text(11pt)[
        #grid(
          columns: (1fr, auto),
          [_Trường Đại học Khoa học Tự nhiên_], [_Khoa Điện tử - Viễn thông_],
        )
      ]
      #v(2pt)
      #line(length: 100%, stroke: 0.5pt)
    ],
    footer: context [
      #set par(first-line-indent: 0pt, justify: false)
      #text(11pt)[
        #grid(
          columns: (1fr, auto),
          [_Báo cáo thực hành MATLAB – 2026_], [#counter(page).display()],
        )
      ]
    ],
  )
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    overhang: false,
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(justify: true, leading: 0.5em, spacing: 0.7em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set heading(numbering: none)
  show heading: set text(size: 13pt, weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): it => block(
    above: 0.9em,
    below: 0.55em,
  )[#it.body]
  show math.equation: set text(font: "Cambria Math")
  set math.equation(numbering: "(1)", supplement: [Phương trình])
  show raw: set text(font: "Times New Roman", size: 13pt)
  show raw.where(block: false): it => box(
    fill: luma(95%),
    stroke: 0.4pt + luma(89%),
    inset: (x: 3pt, y: 1pt),
    radius: 1.5pt,
  )[#text(font: "Times New Roman", size: 13pt)[#it]]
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
  show figure.caption: c => [
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #context text(size: 10.8pt)[
        #strong[#c.supplement #c.counter.display(
            c.numbering,
          )]#c.separator#c.body
      ]
    ]
    #v(0.10cm)
  ]
  body
}

#let student-info() = {
  set par(first-line-indent: 0pt, justify: false)
  [Học phần Thực hành Phương pháp tính]
  v(0.18em)
  [Trường Đại học Khoa học Tự nhiên, Đại học Quốc gia Thành phố Hồ Chí Minh]
  v(0.18em)
  [Giảng viên #strong[M.Sc. Lê Việt Dũng] và #strong[M.Sc. Huỳnh Quốc Thịnh]]
  v(0.45em)
  table(
    columns: (0.85cm, 1.5fr, 0.85fr, 1.1fr, 0.9fr),
    stroke: 0.5pt,
    inset: (x: 4pt, y: 4pt),
    align: center,
    table.header([*TT*], [*Họ và tên*], [*MSSV*], [*Lớp*], [*Ghi chú*]),
    [1], [Lương Hải Long], [22207056], [24DTV\_DKD3], [],
  )
}

#let report(lab, title, body) = {
  let section = [
    #metadata(str(lab)) #label("lab-" + str(lab))
    #block(breakable: false)[
      #set par(first-line-indent: 0pt, justify: false)
      Bài #lab
      #v(0.22em)
      #heading(level: 1, outlined: false)[#title]
      #v(0.18em)
      #student-info()
    ]
    #v(0.5em)
    #body
  ]
  if sys.inputs.at("series", default: "0") == "1" {
    section
  } else {
    set document(
      title: "Báo cáo thực hành phương pháp tính – Bài " + str(lab),
      author: "Lương Hải Long",
      keywords: ("MATLAB", "22207056", "24DTV_DKD3"),
    )
    layout(section)
  }
}

#let bang(headers, rows, columns: auto) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  table(
    columns: if columns == auto { headers.len() } else { columns },
    inset: (x: 4pt, y: 3.6pt), stroke: 0.45pt,
    table.header(..headers.map(h => strong(h))),
    ..rows.flatten(),
  )
}

#let hinh(body, caption) = figure(
  body,
  caption: caption,
  supplement: [Hình],
)

#let giaithich(rows) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  table(
    columns: (1.3cm, 1fr),
    inset: (x: 5pt, y: 3pt),
    stroke: 0.45pt,
    table.header([*Dòng*], [*Giải thích*]),
    ..rows.flatten(),
  )
}
