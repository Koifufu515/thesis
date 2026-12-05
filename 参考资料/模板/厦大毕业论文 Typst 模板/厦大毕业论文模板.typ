// 依据同目录上一级「学位论文模板.docx」制作。
// 使用方法：复制整个文件夹，修改下方的基本信息与文末示例。
// 默认采用原 Word 的大写罗马页码，需要小写时将 roman 改为 "i"。
// 章、节、小节写成 #chapter、#section、#subsection，同时填写英文目录标题。
// 预览：在 VS Code 打开本文件，使用 Tinymist 的“预览”。
// 中文优先使用 Word 自带 SimSun、SimHei、KaiTi，其次才使用 macOS 的对应字体。
// Tinymist 字体目录在「论文与简历.code-workspace」设置。声明与提交要求以学院下发材料为准。
#let thesis = (
  title: "论文中文题目",
  english-title: "English Title of the Thesis",
  author: "作者姓名",
  student-id: "填写学号",
  degree: "硕士",
  supervisor: "填写导师姓名与职称",
  major: "统计学",
  submitted: "20XX 年 XX 月",
  defended: "20XX 年 XX 月",
  awarded: "20XX 年 XX 月",
  cover-date: "20XX 年 XX 月",
  roman: "I",
  declarations: true,
)

#let song = ("Times New Roman", "SimSun", "Songti SC")
#let hei = ("Arial", "SimHei", "Heiti SC")
#let kai = ("Times New Roman", "KaiTi", "Kaiti SC")
#let margins = (top: 30mm, bottom: 25.4mm, x: 31.7mm)

#set document(title: thesis.title, author: thesis.author)
#set text(font: song, size: 12pt, lang: "zh", region: "CN")
#set page(paper: "a4", margin: margins)
#set par(justify: true, leading: 0.5em, spacing: 0.5em,
  first-line-indent: (amount: 2em, all: true))
#show par: set text(top-edge: 0.8em, bottom-edge: -0.2em)
#show list: set par(first-line-indent: 0pt)
#show enum: set par(first-line-indent: 0pt)

#let chinese-heading-number(..numbers) = {
  let ns = numbers.pos()
  if ns.len() == 1 {
    [第#numbering("一", ns.first())章#h(0.8em)]
  } else {
    [#numbering("1.1", ..ns)#h(0.6em)]
  }
}

#set heading(numbering: chinese-heading-number)
#show heading: it => {
  let style = (
    (size: 15pt, above: 24pt, below: 18pt, align: center),
    (size: 14pt, above: 18pt, below: 12pt, align: left),
    (size: 12pt, above: 12pt, below: 12pt, align: left),
  ).at(calc.min(it.level, 3) - 1)
  block(width: 100%, above: style.above, below: style.below, sticky: true)[
    #set par(justify: false, first-line-indent: 0pt)
    #align(style.align, text(font: hei, size: style.size, weight: "bold")[
      #if it.numbering != none {
        context (it.numbering)(..counter(heading).at(it.location()))
      }
      #it.body
    ])
  ]
}

#let bilingual-heading(level, cn, en, numbered: true) = heading(
  level: level,
  numbering: if numbered { chinese-heading-number } else { none },
  [#cn#metadata(en)<xmu-en>],
)
#let chapter(cn, en) = {
  pagebreak(weak: true)
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  counter(math.equation).update(0)
  bilingual-heading(1, cn, en)
}
#let section(cn, en) = bilingual-heading(2, cn, en)
#let subsection(cn, en) = bilingual-heading(3, cn, en)
#let backmatter(cn, en) = {
  pagebreak(weak: true)
  bilingual-heading(1, cn, en, numbered: false)
}

#let page-title(body) = block(width: 100%, below: 24pt, sticky: true)[
  #set par(justify: false, first-line-indent: 0pt)
  #align(center, text(font: hei, size: 18pt, weight: "bold", body))
]

#let cover(info) = {
  set par(justify: false, first-line-indent: 0pt, leading: 0.6em)
  stack(dir: ttb, spacing: 4pt, [学校编码：10384], [学　　号：#info.student-id])
  v(18mm)
  align(center)[
    #image("厦门大学校名.jpeg", width: 48mm)
    #v(8mm)
    #text(size: 22pt, weight: "bold")[#info.degree 学 位 论 文]
    #v(14mm)
    #text(font: hei, size: 18pt, weight: "bold", info.title)
    #v(4mm)
    #text(font: "Times New Roman", size: 16pt, weight: "bold", info.english-title)
    #v(13mm)
    #text(font: kai, size: 18pt, info.author)
    #v(9mm)
    #text(font: kai, size: 15pt)[
      #grid(
        columns: (auto, auto), align: left,
        row-gutter: 0.8em, column-gutter: 0.5em,
        [指导教师姓名：], info.supervisor,
        [专 业 名 称：], info.major,
        [论文提交日期：], info.submitted,
        [论文答辩日期：], info.defended,
        [学位授予日期：], info.awarded,
      )
    ]
    #v(1fr)
    #text(size: 14pt, info.cover-date)
  ]
}

#let declaration(title, body, signature) = {
  page-title(title)
  text(size: 14pt, body)
  v(10mm)
  block(width: 100%)[
    #set par(justify: false, first-line-indent: 0pt)
    #align(right, text(size: 14pt, signature))
  ]
}

#let toc-row(title, page, level, dest) = block(
  width: 100%, above: if level == 1 { 6pt } else { 3pt },
)[
  #set par(justify: false, first-line-indent: 0pt)
  #set text(size: if level == 1 { 14pt } else { 12pt })
  #pad(left: (level - 1) * 1.5em)[
    #link(dest, title)#h(0.45em)#box(width: 1fr, repeat(gap: 0.15em)[.])#h(0.45em)#link(dest, page)
  ]
]
#let english-outline() = context {
  let headings = query(heading.where(outlined: true))
  let titles = query(<xmu-en>)
  for (i, entry) in headings.enumerate() {
    if entry.level <= 3 {
      let dest = entry.location()
      let ns = counter(heading).at(dest)
      let prefix = if entry.numbering == none { [] }
        else if entry.level == 1 { [Chapter #ns.first()#h(0.6em)] }
        else { [#numbering("1.1", ..ns)#h(0.6em)] }
      let title = if i < titles.len() { titles.at(i).value } else { entry.body }
      toc-row(prefix + title, numbering("1", counter(page).at(dest).first()), entry.level, dest)
    }
  }
}

#let running-header() = context {
  let current = here().page()
  let candidates = query(heading.where(level: 1)).filter(h => h.location().page() <= current)
  let odd = calc.odd(counter(page).get().first())
  let title = if odd and candidates.len() > 0 {
    let h = candidates.last()
    let prefix = if h.numbering == none { [] }
      else { chinese-heading-number(..counter(heading).at(h.location())) }
    prefix + h.body
  } else { thesis.title }
  set par(justify: false, first-line-indent: 0pt)
  align(center, text(size: 10.5pt, title))
  v(2pt)
  line(length: 100%, stroke: 0.5pt)
}

#let chapter-number(n) = context {
  let ns = counter(heading).get()
  numbering("1.1", if ns.len() == 0 { 0 } else { ns.first() }, n)
}
#set figure(numbering: chapter-number)
#show figure.caption: set text(font: song, size: 10.5pt, weight: "bold")
#show figure.caption: set par(first-line-indent: 0pt, justify: false)
#show figure.where(kind: table): set figure.caption(position: top)
#set math.equation(numbering: n => [(#chapter-number(n))])
#show math.equation.where(block: true): set block(above: 9pt, below: 9pt)
#let three-line(columns, headers, ..cells) = {
  set text(size: 10.5pt)
  set par(first-line-indent: 0pt, justify: false)
  table(
    columns: columns,
    align: center + horizon,
    inset: (x: 7pt, y: 4pt),
    stroke: none,
    table.header(table.hline(stroke: 0.75pt), ..headers, table.hline(stroke: 0.5pt)),
    ..cells.pos(),
    table.hline(stroke: 0.75pt),
  )
}

#cover(thesis)
#pagebreak()

#if thesis.declarations {
  declaration([厦门大学学位论文原创性声明], [
    本人呈交的学位论文是本人在导师指导下,独立完成的研究成果。本人在论文写作中参考其他个人或集体已经发表的研究成果，均在文中以适当方式明确标明，并符合法律规范和《厦门大学研究生学术活动规范（试行）》。

    另外，该学位论文为（　　　　　　）课题（组）的研究成果，获得（　　　　　　）课题（组）经费或实验室的资助，在（　　　　　　）实验室完成。（请在以上括号内填写课题或课题组负责人或实验室名称，未有此项声明内容的，可以不作特别声明。）

    本人声明该学位论文不存在剽窃、抄袭等学术不端行为，并愿意承担因学术不端行为所带来的一切后果和法律责任。
  ], [
    声明人（签名）：　　　　　　　　#linebreak()
    指导教师（签名）：　　　　　　　　#linebreak()
    年　　　月　　　日
  ])
  pagebreak()
  declaration([厦门大学学位论文著作权使用声明], [
    本人同意厦门大学根据《中华人民共和国学位条例暂行实施办法》等规定保留和使用此学位论文，并向主管部门或其指定机构送交学位论文（包括纸质版和电子版），允许学位论文进入厦门大学图书馆及其数据库被查阅、借阅。本人同意厦门大学将学位论文加入全国博士、硕士学位论文共建单位数据库进行检索，将学位论文的标题和摘要汇编出版，采用影印、缩印或者其它方式合理复制学位论文。

    本学位论文属于：

    （　　）1.经厦门大学保密委员会审查核定的涉密学位论文，于　　 年　 月　 日解密，解密后适用上述授权。

    （　　）2.不涉密，适用上述授权。

    （请在以上相应括号内打“√”或填上相应内容。涉密学位论文应是已经厦门大学保密委员会审定过的学位论文，未经厦门大学保密委员会审定过的学位论文均为公开学位论文。此声明栏不填写的，默认为公开学位论文，均适用上述授权。）
  ], [
    声明人（签名）：　　　　　　　　#linebreak()
    年　　　月　　　日
  ])
  pagebreak()
}

#set page(numbering: thesis.roman, number-align: center + bottom)
#counter(page).update(1)

#page-title[摘　要]

在此填写中文摘要。建议依次说明研究问题、所用数据与方法、主要发现以及结论。摘要应能够独立阅读。

*关键词：* 关键词一；关键词二；关键词三

#pagebreak()
#page-title[Abstract]
#set text(lang: "en")
Write the English abstract here. Use the same research question, data, methods, findings, and conclusions as in the Chinese abstract.

*Keywords:* Keyword one; Keyword two; Keyword three

#pagebreak()
#set text(lang: "zh")
#page-title[目　录]
#block[
  #set par(first-line-indent: 0pt, justify: false)
  #show outline.entry: set text(size: 12pt)
  #show outline.entry.where(level: 1): set text(font: hei, size: 14pt, weight: "bold")
  #outline(title: none, depth: 3, indent: 1.5em)
]

#pagebreak()
#page-title[Table of Contents]
#english-outline()

#pagebreak()
#set page(numbering: "1", header: running-header())
#counter(page).update(1)

// ===== 正文从这里开始。可复制下列章节、表格、公式用法。 =====
#chapter([绪论], [Introduction])

#section([研究背景], [Research Background])

在此填写研究背景。论文正文采用小四号中文字体、两端对齐和两字符首行缩进。正文通常按研究问题与背景、研究方法、数据与结果、结论的顺序组织，可按实际课题调整章、节和小节。

#subsection([研究问题], [Research Question])

此处替换为具体研究问题。节、图、表和公式均可在其后添加 Typst 标签，并用交叉引用引用。

#section([符号与示例], [Notation and Examples])

@tab-example 给出数据表的排版示例，@eq-example 为样本均值。

#figure(
  three-line((1fr, 1fr, 1fr), ([组别], [样本量], [均值]),
    [甲组], [100], [3.52],
    [乙组], [100], [3.68],
  ),
  caption: [描述性统计示例],
  kind: table,
  supplement: [表],
) <tab-example>

#text(size: 9pt)[注：本表仅演示排版。]

$ overline(X) = 1/n sum_(i=1)^n X_i $ <eq-example>

#figure(
  rect(width: 65mm, height: 22mm, stroke: 0.5pt, align(center + horizon)[替换为正式图片]),
  caption: [示例图],
  kind: image,
  supplement: [图],
) <fig-example>

#chapter([研究方法], [Methods])

在此填写研究设计、模型与估计方法。可用下式验证公式编号随章切换。

$ s^2 = 1/(n-1) sum_(i=1)^n (X_i-overline(X))^2 $

#backmatter([参考文献], [References])

// 可改为 #bibliography("references.bib", title: none, style: "gb-7714-2015-numeric")。
#block[
  #set par(first-line-indent: 0pt, hanging-indent: 2em)
  ［1］在此填入真实文献条目。使用 BibTeX 时，可删去这个示例段并启用上方 bibliography。
]

#backmatter([致　谢], [Acknowledgements])

在此填写致谢。
