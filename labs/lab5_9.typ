#import "style_lab5_8.typ": bang, layout, student-info

#set document(
  title: "Báo cáo thực hành phương pháp tính – Bài 5 đến Bài 9B",
  author: "Lương Hải Long",
  keywords: (
    "Nội suy",
    "Hồi quy",
    "Đạo hàm",
    "Tích phân",
    "Phương trình vi phân",
    "MATLAB App Designer",
  ),
)
#show: layout

#align(center)[
  #v(2.9cm)
  #text(16pt, weight: "bold")[BÁO CÁO THỰC HÀNH PHƯƠNG PHÁP TÍNH]
  #v(0.35em)
  #text(14pt, weight: "bold")[BÀI 5 ĐẾN BÀI 9B]
  #v(0.8em)
  #line(length: 5.6cm, stroke: 0.6pt)
]
#v(0.8em)
#student-info()
#v(1.4em)

#align(center)[#text(14pt, weight: "bold")[MỤC LỤC]]

#let lessons = (
  ("5", "Đa thức nội suy"),
  ("6", "Hồi quy bình phương tối thiểu"),
  ("7", "Tính gần đúng đạo hàm và tích phân"),
  ("8", "Giải gần đúng nghiệm phương trình vi phân"),
  ("9A", "MATLAB App Designer"),
  ("9B", "MATLAB App Designer (tiếp theo)"),
)

#context {
  let rows = lessons.map(((num, name)) => {
    let target = query(label("lab-" + num)).first().location()
    ([Bài #num], link(target, name), [#counter(page).at(target).first()])
  })
  bang(([Bài], [Nội dung], [Trang]), rows, columns: (1.85cm, 1fr, 1.45cm))
}

#v(1.3em)
#align(center)[_Thành phố Hồ Chí Minh, tháng 12 năm 2026_]

#pagebreak(weak: true)
#include "lab5/main.typ"
#pagebreak(weak: true)
#include "lab6/main.typ"
#pagebreak(weak: true)
#include "lab7/main.typ"
#pagebreak(weak: true)
#include "lab8/main.typ"
#pagebreak(weak: true)
#include "lab9a/main.typ"
#pagebreak(weak: true)
#include "lab9b/main.typ"
