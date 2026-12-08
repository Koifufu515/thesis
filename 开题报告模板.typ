// 根据《开题报告.docx》转换。修改下方封面字段，再替换正文中的填写提示。
#let degree = [硕士/博士] // 填写“硕士”或“博士”
#let title-zh = [填写中文论文题目]
#let title-en = [English Thesis Title]
#let student = []
#let school = []
#let major = []
#let cohort = []
#let student-id = []
#let date = [年　　　月　　　日]

#let song = ("Times New Roman", "SimSun", "Songti SC")
#set document(title: "学位论文开题报告")
#set text(font: song, size: 12pt, lang: "zh", region: "CN")
#set page(
  paper: "a4",
  margin: (left: 84pt, right: 80pt, top: 71pt, bottom: 53pt),
)
#set par(justify: true, first-line-indent: (amount: 2em, all: true),
  leading: 0.5em, spacing: 0.65em)
#show par: set text(top-edge: 0.8em, bottom-edge: -0.2em)
#show math.equation.where(block: true): set block(breakable: false)

#let field(label, value) = grid(
  columns: (62pt, 210pt),
  align: (left + horizon, center + horizon),
  label, box(width: 100%, stroke: (bottom: 0.6pt), inset: (bottom: 3pt))[#value],
)

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(61pt)
  #image("开题报告素材/厦门大学校名.jpeg", width: 255pt)
  #v(59pt)
  #text(size: 26pt, weight: "bold")[#degree 学位论文开题报告]
  #v(21pt)
  #block(width: 100%, text(size: 18pt)[论文题目：#title-zh])
  #v(9pt)
  #block(width: 100%, text(size: 16pt)[#title-en])
  #v(51pt)
  #text(size: 16pt)[
    #stack(
      spacing: 12pt,
      field([姓　名：], student),
      field([学　院：], school),
      field([专　业：], major),
      field([年　级：], cohort),
      field([学　号：], student-id),
    )
  ]
  #v(38pt)
  #text(size: 16pt, weight: "bold")[#date]
]

#pagebreak()
#set page(
  margin: (left: 84pt, right: 80pt, top: 61pt, bottom: 53pt),
  numbering: "1",
  number-align: center + bottom,
)
#counter(page).update(1)
#set heading(numbering: (..nums) => {
  let levels = nums.pos()
  if levels.len() == 1 { numbering("一、", ..levels) }
  else { numbering("1.1", ..levels) }
})
#show heading: it => {
  let main = it.level == 1
  block(above: if main { 14pt } else { 10pt }, below: 7pt, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: if main { 16pt } else { 14pt }, weight: if main { "bold" } else { "regular" })[
      #context numbering(it.numbering, ..counter(heading).at(it.location()))#h(0.25em)#it.body
    ]
  ]
}

#align(center, text(size: 24pt, weight: "bold")[目　录])
#v(14pt)
#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 8pt)
  #set text(size: 14pt)
  #show outline.entry: it => block(above: 10pt, below: 10pt, it)
  #outline(title: none, depth: 2, indent: 1.5em)
]

#pagebreak()

= 研究背景、意义和创新点

== 研究背景

【填写研究背景。】

== 意义和创新点（个人贡献）

【填写研究意义及拟完成的个人贡献。】

= 文献综述

【填写文献综述。】

= 研究方案

== 研究目标

【填写研究目标。】

== 研究内容和研究框架

【填写研究内容及研究框架。】

== 研究思路

【填写研究思路。】

== 研究的重点和难点及拟采取的措施

【填写重点、难点及拟采取的措施。】

== 可行性分析

【填写数据、方法和实施条件。】

= 论文提纲

【填写拟定的章节结构。】

= 预期进度

+ 第一阶段：【填写时间与工作内容。】
+ 第二阶段：【填写时间与工作内容。】
+ 第三阶段：【填写时间与工作内容。】
+ 第四阶段：【填写时间与工作内容。】

= 参考文献

// 替换下列填写项。使用 BibTeX 时，可改为 #bibliography("references.bib", title: none)。
+ 【填写参考文献。】
