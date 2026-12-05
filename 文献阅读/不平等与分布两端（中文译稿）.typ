#set document(title: "不平等与分布两端：帕尔马命题与比率", author: ("Alex Cobham", "Lukas Schlögl", "Andy Sumner"))
#let accent = rgb("#B45A14")
#let ink = rgb("#20252b")
#set page(paper: "a4", margin: (x: 26mm, top: 21mm, bottom: 21mm), numbering: "1")
#set text(font: ("Times New Roman", "Kaiti SC"), size: 14pt, fill: ink, lang: "zh")
#set par(justify: false, leading: .95em, spacing: 18pt)
#set heading(numbering: none)
#set list(spacing: 5pt)
#show table: set par(justify: false)
#show heading.where(level: 1): it => block(width: 100%, sticky: true, above: 16pt, below: 11pt)[
  #text(size: 20pt, weight: "bold", fill: accent, it.body)
  #v(3pt)
  #line(length: 100%, stroke: .65pt + accent)
]
#show heading.where(level: 2): it => block(sticky: true, above: 23pt, below: 12pt,
  text(size: 17pt, weight: "bold", it.body))
#show raw: set text(font: ("Menlo", "Kaiti SC"), size: 10.5pt)
#show raw.where(block: true): it => block(width: 100%, inset: (x: 8pt, y: 6pt),
  fill: rgb("#F6F6F4"), radius: 2pt, breakable: true, it)
#let toc-title(body) = block(sticky: true, above: 8pt, below: 3pt,
  text(fill: accent, weight: "bold", body))
#let jump(target, title) = link(label(target), text(fill: accent, title))

#show heading.where(level: 3): it => block(sticky: true, above: 17pt, below: 7pt, text(size: 14pt, weight: "bold", it.body))
#show heading.where(level: 4): it => block(sticky: true, above: 17pt, below: 7pt, text(weight: "bold", it.body))

#let muted = rgb("#4f5c63")
#let rule = rgb("#9aa6ab")
#let sans = ("Times New Roman", "Kaiti SC")
#show outline.entry: set text(fill: accent)
#show outline.entry: set block(spacing: 7pt)
#show figure.caption: set text(size: 10pt, fill: muted)
#show figure.where(kind: table): set figure.caption(position: top)
#show math.equation.where(block: true): set text(size: 12pt)

#let original = "参考资料/参考文献/Inequality and the Tails  the Palma Proposition and Ratio.pdf"
#let artwork = "参考资料/帕尔马命题图表/"
#let chart(number, width, caption, source) = figure(
  image(artwork + str(number) + ".png", width: width),
  caption: [#caption#linebreak()#source],
  supplement: [图],
)
#let data-table(columns, headers, cells, caption) = {
  show figure: set block(breakable: true)
  show figure.caption: set par(first-line-indent: 0pt)
  figure(
    {
      set text(size: 9.5pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.32em, spacing: 0.3em)
      table(
        columns: columns, align: center + horizon, stroke: none, inset: (x: 3pt, y: 3pt),
        table.header(table.hline(stroke: 0.8pt), ..headers.map(strong), table.hline(stroke: 0.45pt)),
        ..cells, table.hline(stroke: 0.8pt),
      )
    }, caption: caption, kind: table, supplement: [表],
  )
}

#heading(outlined: false, bookmarked: false)[学习目录] <reading-toc>

#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set par(justify: true, first-line-indent: (amount: 2em, all: true))
#show heading: set par(first-line-indent: 0pt, justify: false)
#show figure.caption: set par(first-line-indent: 0pt, justify: false)
#show list: set par(first-line-indent: 0pt)
#show enum: set par(first-line-indent: 0pt)

#block[
  #set par(first-line-indent: 0pt, spacing: 7pt)
  #text(size: 20pt, weight: "bold", fill: accent)[不平等与分布两端：帕尔马命题与比率]

  Alex Cobham、Lukas Schlögl、Andy Sumner

  伦敦国王学院

  #text(size: 11pt)[_Global Policy_，2016 年 2 月，第 7 卷第 1 期，25–36 页。
  #link("https://doi.org/10.1111/1758-5899.12320")[DOI：10.1111/1758-5899.12320] · #link(original)[英文原文]]
]

= 摘要

帕尔马命题认为，收入或消费不平等的变化几乎完全来自最富 10% 和最穷 40% 的份额变化，因为位于两者之间的「中间」群体往往获得约 50% 的国民总收入（GNI）。帕尔马比率是一项基于上述命题的收入或消费集中度指标，等于最富 10% 的国民总收入份额除以最穷 40% 的份额。本文利用规模更大、内容更新的数据，重新考察发展中国家和发达国家之间及其国内的「中间」份额是否相对稳定。结果再次支持帕尔马命题，而且这种规律随时间变得更明显。

== 政策含义

- 帕尔马比率是与政策相关的消费或收入不平等指标，可作为决策者使用的其他指标的补充。
- 传统的基尼系数在分布两端相对不敏感、对中间的变化过度敏感，可能使决策者误判。
- 决策者需要跟踪分布顶端和底端，也就是最富 10% 和最穷 40% 的变化。
- 政策相关的测量问题值得更多关注，包括收集最高收入群体的税务数据，以及估算和分析非法资金流动。

基尼系数仍是衡量收入、消费或支出不平等的主要指标。不过，追踪高收入群体的兴趣日益增长，有些研究还用高收入数据修正基尼系数。最典型的是世界最高收入项目中 Emmanuel Saez、Thomas Piketty、Tony Atkinson 等人用税务记录进行的研究（Alvaredo 等，2014）。José Gabriel Palma（2006、2011、2013、2014a、2014b）提出另一条路径。他根据经验数据认为，不平等的变化主要由最富 10% 和最穷 40% 决定。无论国家和时期如何变化，两者之间的人口（第 5 至第 9 个十分位组）所占份额大体保持在国民总收入的一半，相比最富和最穷群体更稳定。由此可以用最高十分位组的收入或消费份额与最低 40% 份额的比值衡量集中程度。

过去几年间，帕尔马比率在政策中的引用和使用逐渐增多。经合组织收入分配数据库已常规列出并更新这一指标（Cingano，2014；OECD，2014），联合国开发计划署年度《人类发展报告》、世界银行《全球监测报告》和一些国家统计机构也采用了它（UNDP，2015；World Bank，2015）。

本文重新审视以往的评估。多种检验表明，数据支持帕尔马命题，并显示这一规律随时间变得更明显［1］。第 1 节讨论不平等测量中长期存在的理论和方法问题。第 2 节重新检验并扩展对帕尔马命题的检验。第 3 节讨论由此产生的理论与实证问题。第 4 节总结全文。

= 1 不平等的测量

== 理论问题

收入和消费不平等的测量由来已久，文献经常引用若干公理（Cowell，2000，第 61–74 页）。其中最著名的是庇古—道尔顿转移公理：若收入从较穷的人转移到较富的人，不平等应当上升，至少不应下降。反向转移则相反（Dalton，1920；Pigou，1912）。

基尼系数满足转移公理，也满足几乎所有其他常见公理，但不满足可分解性公理。后者要求总体不平等能与各构成部分（例如人口子群体）的不平等一致地联系起来。某个子群体内的不平等上升时，总体指标也应反映这种上升。例如，全球基尼系数不能明确区分国家内部和国家之间不平等的各自贡献，因为分解中存在不可忽视的重叠或交互项。泰尔指数可以完全分解，但作为熵度量并不直观。泰尔指数一般对洛伦兹曲线两端的变化更敏感，基尼系数则更敏感于分布中部（Cowell，2000、2007；Schröder，2015）。从常见技术公理看，泰尔指数表现很好，常被用作基尼系数的替代指标，不过普通读者难以直观理解（Sen，1973，第 36 页）。

基尼系数仍是最常用的不平等指标，在政策讨论中尤其如此。针对它的技术性批评颇多，大量文献试图寻找技术上更好的指标（Duro，2008；Frosini，2012；Greselin、Pasquazzi 和 Zitikis，2013）。Atkinson（1973）和 Sen（1973）都强调：尽管公理通常给人一种客观的印象，所有不平等指标都包含价值判断。Atkinson 用洛伦兹曲线解释了这一点。若两国曲线不相交，曲线更接近完全平等线的国家比较平等，基尼系数足以得出这个结论。若曲线相交，就没那么清楚了。

Atkinson 举出的英国和西德，两国曲线当时大约在累计人口 50% 处相交。西德最低收入 50% 所得的份额较高，其曲线更接近 45 度线。英国最高收入 50% 的份额则更接近平等状态下的一半，但基尼系数显示英国更平等。一个指标能否促进问责，取决于决策者和公众是否读得懂。除去 0 与 1 两个端点，基尼系数对非专业人士有多直观？对政策而言，一个清楚而易解释的指标有时更有用，即使它不满足某些技术公理。

还有一个更基本的问题：为什么要测量不平等？在具体情境下，测量是为了什么？政策最关心的可能是收入集中引发的极端贫困或冲突。若是如此，眼下需要关注的是可能损害社会的过度收入或消费集中。

如果这些指标用于政策，可以在技术公理之外提出政策公理。以下例子旨在说明，围绕公理的讨论也有政策含义：

+ 阿特金森公理：使用指标所体现的价值判断应足够明确。
+ 政策信号公理：指标变化应让决策者知道不平等变大还是变小。
+ 清晰性公理：非专业公众应能理解发生了什么变化。
+ 政策响应公理：决策者应明白政策会如何影响指标，或者为何不会产生影响。
+ 横向或群体公理：指标既可反映纵向不平等，也可反映性别或族裔语言群体间的横向不平等。

一个合适的指标需要具备足够的技术性质，同时用决策者和公众容易理解的方式呈现信息。若同一指标还可用于测量横向不平等，它的解释成本就更低。总之，无论分析还是政策都需要把指标背后的判断交代清楚，并使决策者和公众能看懂指标及其政策含义。

== 方法问题

收入和消费分配数据的质量与可得性仍是限制。Carr-Hill（2013）发现，调查和普查会系统性地少抽样，甚至在调查设计中排除边缘人群，而这些人可能更贫穷。分布另一端，高收入群体的调查无应答也有明确证据。Korinek、Mistiaen 和 Ravallion（2005）用模型分析美国当期人口调查，发现回答概率随收入上升而单调下降，导致平均收入和不平等都明显低估。在 1998–2004 年样本中，校正使美国基尼系数提高了 3.39 至 5.74 个百分点，大致从 0.45 升至 0.49–0.50［2］。

另一类隐性不平等来自未申报的收入和财富，因此税务行政数据和调查都看不到它。全球化使跨境经济和金融资产所有权普遍起来，国家层面的监管却未能同步。银行保密、匿名公司、信托和基金会、企业透明度不足，以及国际信息交换薄弱，都是障碍。Zucman（2013）估计，未申报的离岸金融资产可能接近全球国内生产总值的 10%。相关非法资金流动可以包括个人和企业逃税、某些避税、犯罪收益洗钱、侵吞国有资产、贿赂公职人员与部分市场滥用，例如通过匿名持有绕开反垄断规定，或掩盖政治利益冲突。

上述隐性不平等影响所有指标。帕尔马比率还针对第三层问题，也就是指标的选择本身可能隐藏不平等。Atkinson（1970，第 256–257 页）指出，基尼系数给影响中等收入群体的转移更多权重。相对于分布两端，基尼系数对中间的变化过度敏感，在高不平等水平上又相对迟钝（Cobham 和 Sumner，2013a、2013b）。这种偏重未被明确说出，重要吗？我们更关心中间还是两端？更关心低不平等还是高不平等时的变化？如果中间实际上很少发生变化，那么基尼系数最敏感的恰是较不常见、也可能较少受到关注的变化，对更容易发生且更受关注的两端变化却较不敏感。

这些问题并非只与学术讨论有关。除了数据限制和隐藏行为，指标选择也可能改变我们理解某一时期的方式。图 1 比较了英国扣除住房成本前的家庭收入基尼系数和帕尔马比率，均以序列起点为 100。两项指标都显示，从 20 世纪 70 年代末到 90 年代末，英国收入不平等大幅上升。此后两者分化：基尼系数显示从 90 年代末到约 2010 年总体持平，帕尔马比率则显示不平等在下降。70 年代初也存在分化，当时基尼系数下降，帕尔马比率基本不变。哪一个叙述更「正确」取决于价值判断。这个例子说明，同一时期可能在不同指标上呈现不同走势。

#chart(1, 130mm, [英国收入不平等：基尼系数与帕尔马比率（图题为 1961–2011/12）。蓝线为基尼系数，红线为帕尔马比率，1961 年均为 100。], [来源：作者使用 IFS（2015）数据估算。])

= 2 收入和消费不平等与分布两端

== 帕尔马比率

帕尔马比率属于分位组份额比这一类指标。常见做法是用最穷 20% 的国民总收入份额除以最富 20% 的份额，或取其倒数。帕尔马比率使用最富 10% 家庭与最穷 40% 家庭的国民收入份额。这一取法基于帕尔马的经验观察：各国中间群体的收入或消费份额相当稳定，因此分配差异主要落在最穷与最富两端。

$ "帕尔马比率" = ("最高 10% 的收入或消费份额") / ("最低 40% 的收入或消费份额"). $

最初由 Palma（2006）提出的帕尔马命题认为，收入或消费不平等的变化来自最高组 D10 和最低四组 D1–4 的份额，中间第 5 至第 9 组 D5–9 的份额保持相对稳定。用帕尔马的说法，中间及中上群体似乎已经对本国一半的国民收入获得了某种稳固的「产权」。另一半在最富 10% 和最穷 40% 之间的分配更具弹性。帕尔马认为，一国分配同时受到两种相反力量影响。一种是「离心力」，使两端的份额走向分化。另一种是「向心力」，使中间 50% 的收入份额趋同。趋同本身就意味着变化，而且是有方向的变化。

Hazledine（2014）质疑中间 50% 份额有多刚性。Palma（2014a）回应说，早期论文讨论的是相对稳定性。中间份额当然不会固定。命题的比较基准是最富和最穷群体份额的变动程度。

Milanovic（2015）在讨论 Krozer（2015）时指出，帕尔马比率作为一般性不平等指标依赖一个将来可能消失的经验规律。他还重申两个技术问题：帕尔马比率对三个群体各自内部的转移都不敏感，另外还有可分解性问题。

怎样检验份额是否稳定？一种做法是比较各份额的离散程度，看中间是否仍较为同质、两端是否仍更不稳定（Cobham 和 Sumner，2013a、2013b）。还可考察份额变化的频率、分布、中心趋势和离散程度。下文数据显示，各群体的份额总体具有一定时间稳定性，而 D5–9 的平均变动最小，仅为 0.27 个百分点，国家之间的变化幅度也最接近。不同发展水平、不同特征的国家，本来就具有相近的中间份额。在这种横截面同质性下，出现较强的跨期稳定性并不意外。D5–9 的跨期变动围绕零，作者此处报告的中位数略为负值，约为 −0.23 个百分点。

帕尔马比率隐含着关于中间份额的部分信息，因此中间总份额的变化可能影响它。但由于它把中间一半人口合并看待，无法反映这一群体内部的变化。这是它作为集中度指标的一项局限，可以与其其他优点权衡。Cobham 和 Sumner（2013a、2013b）已为这一选择提出规范性理由。

即便将来中间份额不再相对稳定，顶端份额本身仍值得注意。表 1 将帕尔马比率与各种以最高十分位组份额作分子、以其他不同组别份额作分母的比例比较。除 D8–9 与 D9 外，各比例与帕尔马比率的相关性都很高，因此分母究竟选哪些组，影响有限。即便第 5 至第 9 组的相对稳定性发生重大变化，帕尔马比率仍可用于衡量集中程度，并且清楚说明了它关注的分布部位。

#data-table((1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr,), ([分母组], [], [], [], [], [], [], [], [],), (
  strong("D1"), strong("D1–2"), strong("D1–3"), strong("D1–4"), strong("D1–5"), strong("D1–6"), strong("D1–7"), strong("D1–8"), strong("D1–9"),
  "0.971**", "0.993**", "0.999**", "1.000**", "0.999**", "0.996**", "0.991**", "0.982**", "0.965**",
  strong("D2"), strong("D2–3"), strong("D2–4"), strong("D2–5"), strong("D2–6"), strong("D2–7"), strong("D2–8"), strong("D2–9"), strong("D3"),
  "0.998**", "1.000**", "0.999**", "0.998**", "0.994**", "0.989**", "0.979**", "0.961**", "0.999**",
  strong("D3–4"), strong("D3–5"), strong("D3–6"), strong("D3–7"), strong("D3–8"), strong("D3–9"), strong("D4"), strong("D4–5"), strong("D4–6"),
  "0.998**", "0.995**", "0.991**", "0.985**", "0.974**", "0.955**", "0.996**", "0.992**", "0.988**",
  strong("D4–7"), strong("D4–8"), strong("D4–9"), strong("D5"), strong("D5–6"), strong("D5–7"), strong("D5–8"), strong("D5–9"), strong("D6"),
  "0.980**", "0.969**", "0.947**", "0.989**", "0.983**", "0.974**", "0.961**", "0.938**", "0.977**",
  strong("D6–7"), strong("D6–8"), strong("D6–9"), strong("D7"), strong("D7–8"), strong("D7–9"), strong("D8"), strong("D8–9"), strong("D9"),
  "0.967**", "0.952**", "0.927**", "0.957**", "0.940**", "0.912**", "0.924**", "0.891**", "0.861**",
), [帕尔马比率与以 D10 为分子、不同组份额为分母的比率之间的相关系数。2012 年或最接近年份。每格样本量为 92，双星号表示在双侧 1% 水平上显著。来源：世界银行（2015）数据，作者估算。])

基尼系数在构造上更敏感于中间，对两端较不敏感。这个指标依然有意义，但对作者关注的部分赋予的权重不够，而且这一取舍通常没有明说。使用者也未必知道，基尼系数在不平等越高时还会越不敏感。这可能使真实的不平等程度被低估。任何单一指标都有弱点。正如 Atkinson 在 1970 年所说，所有指标都体现主观判断，差别在于这些判断是否公开表达。

== 经验检验

我们重新检验中间份额在 1990 年和 2012 年的跨国稳定性，以及同一国家内部的跨期稳定性（表 2、表 3）。使用世界银行（2015）与 2015 年 3 月版 PovcalNet 的收入或消费分布十分位数据，在 1985–1995 年和 2005–2012 年两个窗口内，取最接近 1990 年与 2012 年的年份。合并数据涉及 141 个国家。我们分别分析两个时期的收入份额与消费份额，也将它们放在一起分析。由于没有公认的简便方法统一收入与消费调查口径，作者保留原调查数值，只比较同一国家同类调查之间的变化。

=== 中间群体份额的相对稳定性

表 2 确认，在两个时期，中间 50% 人口所占份额都比较稳定。合并样本的中间份额平均为 52%，最低 30.67%，最高 57.27%，变异系数仅为 0.08。按作者描述，近九成观测集中在 45% 至 56% 附近。最穷四组的变异系数约为 0.27，最富一组为 0.26，均显著高于中间组。按表 2，最富 10% 平均取得约 31%，是其人口占比的约三倍。最穷 40% 平均取得 18%，约为其人口占比的一半。

*译注*　原文这段括号中的两端均值与表 2 的列次对调。上段按表 2 和原文随后对均值的解释对应到各组。表中的数值保持原样。

#data-table((1.7fr, 1fr, 1fr, 1fr,), ([统计量], [最高 10%], [最低 40%], [中间 50%],), (
  table.cell(colspan: 4, align: left, text(weight: "bold", "合并样本（1990 年和 2012 年）")),
  table.cell(colspan: 4, align: left, text(weight: "bold", "收入与消费份额 (141)")),
  "均值", "0.31", "0.18", "0.52",
  "变异系数", "0.26", "0.27", "0.08",
  "最小值", "17.82", "6.74", "30.67",
  "最大值", "59.86", "27.70", "57.27",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅消费份额 (99)")),
  "均值", "0.32", "0.17", "0.51",
  "变异系数", "0.24", "0.25", "0.08",
  "最小值", "20.03", "6.74", "30.67",
  "最大值", "59.86", "25.19", "56.93",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅收入份额 (66)")),
  "均值", "0.29", "0.18", "0.53",
  "变异系数", "0.29", "0.29", "0.07",
  "最小值", "17.82", "7.10", "39.76",
  "最大值", "50.68", "27.70", "58.22",
  table.cell(colspan: 4, align: left, text(weight: "bold", "1990")),
  table.cell(colspan: 4, align: left, text(weight: "bold", "收入与消费份额 (102)")),
  "均值", "0.30", "0.18", "0.52",
  "变异系数", "0.30", "0.31", "0.08",
  "最小值", "17.82", "6.92", "39.76",
  "最大值", "51.20", "27.70", "56.93",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅消费份额 (51)")),
  "均值", "0.34", "0.16", "0.50",
  "变异系数", "0.23", "0.29", "0.08",
  "最小值", "20.03", "6.92", "39.90",
  "最大值", "51.20", "25.19", "56.93",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅收入份额 (60)")),
  "均值", "0.28", "0.19", "0.53",
  "变异系数", "0.33", "0.31", "0.07",
  "最小值", "17.82", "7.10", "39.76",
  "最大值", "50.68", "27.7", "56.80",
  table.cell(colspan: 4, align: left, text(weight: "bold", "2012")),
  table.cell(colspan: 4, align: left, text(weight: "bold", "收入与消费份额 (129)")),
  "均值", "0.31", "0.18", "0.52",
  "变异系数", "0.24", "0.23", "0.07",
  "最小值", "20.76", "6.74", "30.67",
  "最大值", "59.86", "24.51", "57.27",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅消费份额 (92)")),
  "均值", "0.31", "0.18", "0.51",
  "变异系数", "0.23", "0.22", "0.08",
  "最小值", "20.98", "6.74", "30.67",
  "最大值", "59.86", "24.51", "55.83",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅收入份额 (45)")),
  "均值", "0.30", "0.17", "0.53",
  "变异系数", "0.24", "0.26", "0.06",
  "最小值", "20.76", "9.15", "45.20",
  "最大值", "45.67", "24.44", "58.22",
), [1990 年、2012 年及合并样本各组收入与消费份额的跨国离散程度。分组标签括号内为国家数。来源：世界银行（2015）数据，作者估算。])

仅看消费、仅看收入，或者分开看 1990 年与 2012 年时，均值和极值没有很大差异。1990 年到 2012 年，三组变异系数都下降，说明各组各自的份额有所趋同。中间组始终比两端更稳定，其变异系数约为最富或最穷群体的三分之一。按收入调查和消费调查分别计算，也支持中间组相对稳定。

表 3 检查同一国家跨期的稳定性。作者计算总体均值，也就是所有观测之和除以观测总数，此时每个观测等权。另一个做法是先算各国均值，再将各国均值平均，此时无论某国只有 1 年数据还是有 20 年数据，每个国家均等权。两种加权方式下都能看到中间群体份额的变异系数较低，再次支持帕尔马命题。

#data-table((1.7fr, 1fr, 1fr, 1fr,), ([统计量], [最高 10%], [最低 40%], [中间 50%],), (
  table.cell(colspan: 4, align: left, text(weight: "bold", "每个观测等权")),
  table.cell(colspan: 4, align: left, text(weight: "bold", "收入与消费份额")),
  "总体均值**", "0.32", "0.17", "0.52",
  "变异系数", "0.25", "0.29", "0.07",
  "最小值", "17.14", "5.70", "30.67",
  "最大值", "59.86", "29.90", "59.49",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅消费份额")),
  "均值", "0.30", "0.18", "0.52",
  "变异系数", "0.21", "0.22", "0.06",
  "最小值", "17.14", "5.78", "30.67",
  "最大值", "59.86", "29.90", "56.93",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅收入份额")),
  "均值", "0.33", "0.16", "0.51",
  "变异系数", "0.27", "0.36", "0.08",
  "最小值", "17.82", "5.70", "38.08",
  "最大值", "52.56", "27.70", "59.49",
  table.cell(colspan: 4, align: left, text(weight: "bold", "每个国家等权")),
  table.cell(colspan: 4, align: left, text(weight: "bold", "收入与消费份额")),
  "各国均值的均值***", "0.31", "0.17", "0.51",
  "变异系数", "0.23", "0.25", "0.07",
  "最小值", "20.58", "7.85", "36.93",
  "最大值", "55.19", "25.01", "55.67",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅消费份额")),
  "各国均值的均值", "0.32", "0.17", "0.51",
  "变异系数", "0.21", "0.22", "0.07",
  "最小值", "21.92", "7.47", "36.93",
  "最大值", "55.19", "25.01", "55.21",
  table.cell(colspan: 4, align: left, text(weight: "bold", "仅收入份额")),
  "各国均值的均值", "0.30", "0.18", "0.52",
  "变异系数", "0.29", "0.31", "0.07",
  "最小值", "19.45", "6.26", "42.83",
  "最大值", "47.68", "25.49", "56.36",
), [1990–2012 年收入与消费份额的跨期稳定性。#text("**") 为观测等权的总体均值。#text("***") 为国家等权的均值。来源：世界银行（2015）数据，作者估算。])

为什么 D5–9 会占到接近一半？作者认为，这与各国收入或消费分布的形状相近有关。多数国家从低到高各十分位组的份额向右端陡升，最大的百分点差异出现在最高组。图 2 显示，尤其是中上部的几个十分位组，跨国离散程度肉眼可见地很小。塞舌尔在底部方向上是异常值。最低十分位组的形态通常也更接近中间几组。

#chart(2, 100mm, [2012 年或最接近年份，各国第 1 至第 10 十分位组的消费份额。横轴为十分位组，纵轴为占总收入的份额（原图轴标）。], [来源：作者使用世界银行（2015）数据估算。])

将这种形状作为经验事实，在若干假设的指数型分布下计算各组份额。自完全平等出发，随着相邻十分位组的收入倍数上升，D5–9 的份额最初增加，D1–4 则下降。中间份额在约 60% 处达到转折点，随后平缓降向零，最高组的份额则趋近 100%。转折点对应相邻较高十分位组获得较低组约 1.2 倍的收入。

#chart(3, 82mm, [假设的指数型分布下 D5–9 的份额。上图展示各十分位组的收入曲线。下图横轴是相邻十分位组的收入倍数，纵轴是总收入份额。], [来源：作者依据假设分布计算。])

中间份额曲线的这种形状，给接近 50% 的中间份额留下了很大的可能范围。收入分布的指数形状或许可以解释，为什么当前消费数据中 D5–9 的最大份额是 55.83%，中间份额又如此同质。若中间份额高于 60%，可能需要罕见或不现实的分布，例如对数型分布或含离散跳跃的分布。D5–9 的跨期变化集中在零附近，作者在图 4 所述数据中给出的变化中位数约为 −0.04 个百分点。

#chart(4, 96mm, [1990–2010 年或最接近年份，D5–9 的收入或消费份额变化频数。横轴为变化量（百分点），纵轴为频数。], [来源：作者使用世界银行（2015）数据估算。])

Cobham 和 Sumner（2013a、2013b）显示，帕尔马比率与中间 50% 的收入份额密切相关。较高的帕尔马比率通常伴随中间份额受压，因此尽管公式里没有直接用到中间组，指标在实践中往往也反映了这部分的收入集中。图 5 的回归线斜率支持这种判断：D5–9 与 D1–4 的变化关系为正，与 D10 的变化关系为负。低收入群体份额提高时，中间份额也倾向于提高。最高收入群体份额增加时，中间份额往往减少。

#chart(5, 89mm, [1990–2012 年或最接近年份的各组收入或消费份额变化。横轴均为中间组 D5–9 的变化（百分点）。上图纵轴为最低四组 D1–4，下图纵轴为最高组 D10。], [来源：作者使用世界银行（2015）数据估算。])

=== 进一步检验

离散程度的衡量方式各有优缺点。有人可能质疑，变异系数（CV）依赖均值，而均值与十分位组的划分方法有关。可用不依赖均值的稳健指标复核，例如中位数绝对偏差（MAD）和四分位距（IQR）。MAD 是序列中各值与序列中位数之差的绝对值的中位数。IQR 是上四分位数与下四分位数之差。这两种指标不直接依赖样本量，常被看作稳健而有效的离散指标。常见的非稳健指标可能给尾部过大权重，例如标准差对与均值的距离取平方，对异常值高度敏感。

#data-table((1.55fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr,), ([统计量], [消费 高 10%], [消费 低 40%], [消费 中 50%], [收入 高 10%], [收入 低 40%], [收入 中 50%],), (
  table.cell(colspan: 7, align: left, text(weight: "bold", "2012 年或最接近年份")),
  "均值", "0.31", "0.18", "0.51", "0.30", "0.17", "0.53",
  "变异系数", "0.23", "0.22", "0.08", "0.24", "0.26", "0.06",
  "标准差", "7.21", "3.84", "3.90", "7.19", "4.49", "3.19",
  "中位数绝对偏差", "3.54", "2.99", "1.53", "4.34", "4.23", "0.89",
  "四分位距", "6.96", "5.64", "3.18", "11.02", "7.72", "3.57",
  table.cell(colspan: 7, align: left, text(weight: "bold", "1990 年或最接近年份")),
  "均值", "0.34", "0.16", "0.50", "0.28", "0.19", "0.53",
  "变异系数", "0.23", "0.29", "0.08", "0.33", "0.31", "0.07",
  "标准差", "7.87", "4.67", "3.80", "9.13", "5.85", "3.76",
  "中位数绝对偏差", "6.14", "3.75", "2.67", "5.20", "4.38", "1.01",
  "四分位距", "13.03", "6.88", "4.72", "11.72", "9.29", "2.59",
), [跨国十分位组份额的离散程度。来源：世界银行（2015）数据，作者估算。])

表 4 表明，MAD 与 IQR 同样支持中间 50% 所占收入和消费份额的跨国同质性更强。因此，帕尔马命题的证据并不依赖 CV。CV 显示两端的变异程度大体相当，而 MAD 和 IQR 指向另一点：最富一组的份额比最穷四组的份额更不稳定。

标准差给出的大体图景也类似，但 2012 年消费数据例外，中间组比最低群体的标准差略大。考察 D5–9 的消费份额可以看到，分布有很重的左尾，偏度为 −2.6，峰度为 9.4。主要原因是塞舌尔 2006 年的一个可疑异常值。这并非真实消费记录，而是 Povcal 数据库用回归估算的值。图 2 中塞舌尔的曲线明显偏离其他国家。剔除这一点后，该年消费数据中 D5–9 的标准差也最小。总的来说，相对于 D1–4、尤其是 D10，D5–9 的跨国变化明显较小，这一点得到不依赖均值的稳健离散指标支持。

那么，D5–9 是否在时间上也相对稳定？作者认为，这是一个描述统计问题。比较各组份额变化的离散程度，再考察变动的频率、分布与中心趋势，就能判断各组的跨期变化。总体变化有限，其中中间份额的变化尤其小（Cobham 和 Sumner，2013b）。

Hazledine（2014）进一步做回归分析。在假定线性关系下，回归可以说明 D10 或 D1–4 变化时，预期 D5–9 会如何变化。结果提示，D10 的变动大致由 D1–4 与 D5–9 的变动对半解释。最低组与中间组变动间的关系弱一些，使用 1990 年和 2012 年或最接近年份的消费数据，决定系数约为 0.2。不过，回归不能回答这种变化发生的概率。最高十分位组若大幅变动，中间组往往也有一定变动，但描述统计显示，这种大变动并不常见。即使发生，正向和负向变动的可能性相近，可能在较长时间内相互抵消。采用跨期视角和不同离散指标后，中间群体份额高度同质的结论依然成立。

帕尔马比率无法反映中间群体内部的变化，这是它作为集中度指标的一项局限。基尼系数在构造上对中间更敏感，但在作者的数据中，也未体现出比帕尔马比率更多的中间信息。这可能是因为帕尔马命题在实践中足够显著，也可能与使用有限分位数据估算基尼系数有关。作者据此认为，在想了解中间群体时，不能仅靠基尼系数。上述证据未能推翻帕尔马命题，但这一命题及帕尔马比率仍留下若干理论与经验问题。

= 3 理论与经验问题

作者讨论三个问题。其一，不同国家的「中间」能否视作同一人群，以及能否用收入或消费的十分位组讨论作为社会身份的「阶级」。其二，中间组、最低 40% 或最高 10% 各自内部发生了什么变化。其三，哪些机制产生了帕尔马命题描述的现象。

== 各国的「中间」可比吗？

帕尔马命题把第 5 至第 9 个十分位组称为「中间」。第 5 和第 6 组为中下部，第 7 至第 9 组为中上部。这个分组在分布中并非严格对称，而且英国、巴西和布隆迪的 D5–9 对应很不一样的实际收入或消费水平。在布隆迪，许多中间组成员仍生活在绝对贫困之中。社会身份与收入或消费数据只能在很宽泛的意义上联系起来，因为有些国家的穷人就处在中间十分位组。

Palma（2011，第 102 页）注意到了这一点。既然 D5–9 通常获得约一半国民总收入，他建议把「中产阶层」称为「中间收入阶层」。不同国家的教师、初中级公务员、年轻专业人士（不含在金融市场工作的经济学毕业生）、熟练工人、中层管理人员和拥有车辆的出租车司机，若将其收入除以本国人均收入，往往处在相近水平。作者进一步指出，各国中间组的实际收入或消费区间本来就会不同。这不影响关于最高组和最低组主导不平等变动的命题，也不妨碍使用帕尔马比率。

== 群体内部的变化

对不平等测量而言，更重要的问题是组内变化。帕尔马比率无法呈现全分布。它略过中间五组，也不反映最穷 40% 或最富 10% 内部份额的重新分配。因此，它违反常见的庇古—道尔顿转移敏感性：例如，从第 89 百分位向第 41 百分位转移收入，并不会降低帕尔马比率（Cobham 和 Sumner，2013a、2013b）。Palma（2011）也指出，中间组的 D5–6 与 D7–9 所获份额可能有别，D9 与 D10 之间则有很大差别。

可以将帕尔马比率理解为收入或消费集中度指标。若目的是衡量整个分布，指数能否反映组内重新分配就很重要。基尼系数能够反映组内变化，虽然对中间更敏感、对两端较不敏感。若政策明确关注分布两端的集中程度，帕尔马比率就有用途。今天如果 D5–9 在各国相当同质，跨国不平等差异又几乎都体现在 D10 和 D1–4，帕尔马比率就足以反映这种比较所需的主要信息。

== 中间份额形成的机制

中间收入群体怎样获得较稳定或至少较同质的国民收入份额？特征差别很大的国家是否有相同机制？如果机制不同，为何得到近似普遍的份额？Palma（2014b）就部分拉丁美洲中等收入国家提出一种「次优均衡」。这些国家不平等很高，但 D5–9 仍能获得自己的份额。这一局面即使在民主制度中也比想象的稳定。富人处境优越，中间群体可以获得便宜的服务，例如家政服务，服务业扩大带来的工作虽收入不高，却给最穷群体提供了就业。于是，高不平等与低增长、低失业并存。相比之下，南非的 D5–9 所得太少，难以负担低价服务，高不平等因而与高失业并存。

按 Palma（2014b，第 28–29 页）的描述，这种均衡使富人获得巨额收益，而较少受到市场约束。它让中等和中上收入群体享有大量价格低廉的服务，至少让最穷的 40% 获得了较多就业。工作可能不稳定，多数只给最低工资，所在行业也很少有长期提高生产率的可能，但这些毕竟是工作，而且数量不少。

更需要理论解释的是，中间群体最初如何取得约 50% 的国民总收入。为此可能需要研究多个发展中国家的收入与消费不平等史，并识别共性。Nel（2012，第 24–29 页）提出可从资产集中、融入世界经济的方式、经济现代化和治理等因素建立历史框架。这是深入讨论帕尔马命题的一个重要方向。

概括来看，帕尔马命题有两面。一方面，如果 D5–9 今天确实获得并能保住约一半的收入，减少不平等的政策就必须考虑这一格局。另一方面，这一格局如何形成？哪些力量使不同国家的中间和中上群体份额趋同？即使尚不清楚形成机制，了解当前经验规律仍有助于财政等再分配政策确定目标。

= 4 结论

本文重新考察了帕尔马命题及衡量消费或收入集中度的帕尔马比率。结果支持命题的核心，即位于最穷 40% 与最富 10% 之间的中间群体，其份额相对稳定。帕尔马比率主要有两方面吸引力。

第一，帕尔马比率聚焦研究人员和决策者关心的不平等问题，即最富与最穷两端的相对状况。如果明确采用这一价值选择，帕尔马比率就可以直接反映基尼系数相对不敏感的两端变化。若研究目标是衡量整个分布，基尼系数更合适。

第二，帕尔马比率适用于政策讨论，因为它容易解释。基尼系数为 0.5 显示不平等相当严重，但普通人很难直观理解这个量。帕尔马比率为 5 则可以直接说成：全国最富 10% 的人合计收入是最穷 40% 的五倍。作者认为，这种直观性使它在讨论和追踪收入或消费集中程度时至少与基尼系数同样有用，也让讨论集中到政策实际能改变的地方。如果中间组已经稳在 50% 左右，显著减少不平等就需要改变两端的份额。基尼系数难以向公众解释，也可能令技术读者忽视分布两端在这一模式中的作用。帕尔马比率受到重视，提醒我们留意指标中隐含的价值判断，以及让一种指标长期占据主导地位的风险。基尼系数的敏感性偏向若未得到充分认识，也会让部分不平等继续被隐藏。

= 注释

+ 本文重新考察作者此前对帕尔马命题的讨论，见 Cobham 和 Sumner（2013a、2013b）。
+ Atkinson、Piketty 和 Saez（2011）利用高收入群体数据复核同一问题，结果相近。2006 年修正后的基尼系数为 0.519，较原先的 0.470 高 4.9 个百分点。

= 参考文献

#block[
  #set text(size: 11pt, lang: "en")
  #set par(first-line-indent: 0pt, hanging-indent: 1em, spacing: 7pt)

#text("African Development Bank/Global Financial Integrity (2013) Illicit Financial Flows and the Problem of Net Resource Transfers from Africa: 1980–2009. Tunis: African Development Bank.")

#text("Alvaredo, F., Atkinson, A., Piketty, T. and Saez, E. (2014) The World Top Incomes Database [online]. Available from: http://topincomes.gmond.parisschoolofeconomics.eu [Accessed 14 May 2015].")

#text("Anand, S. and Segal, P. (2014) The Global Distribution of Income. Oxford Department of Economics Discussion Paper 714. Oxford: Oxford University.")

#text("Atkinson, A. (1973) ‘On the Measurement of Inequality’, reprinted from Journal of Economic Theory (1970), with nonmathematical summary, pp. 46–68, in A. Atkinson (ed.), Wealth, Income and Inequality. Harmondsworth: Penguin Education.")

#text("Atkinson, A., Piketty, T. and Saez, E. (2011) ‘Top Incomes in the Long Run of History’, Journal of Economic Literature, 49 (1), pp. 3–71.")

#text("Atkinson, T. (1970) ‘On the Measurement of Inequality’, Journal of Economic Theory, 2, pp. 244–263.")

#text("Boyce, J. and Ndikumana, L. (2012) ‘Capital flight from Sub-Saharan African countries: Updated estimates, 1970–2010’, Political Economy Research Institute (PERI) Research Report. Amherst, MA: University of Massachusetts.")

#text("Carr-Hill, R. (2013) ‘Missing Millions and Measuring Development Progress’, World Development, 46, pp. 30–44.")

#text("Cingano, F. (2014) Trends in Income Inequality and its Impact on Economic Growth. OECD Social, Employment and Migration Working Papers 163. Paris: OECD.")

#text("Cobham, A. and Sumner, A. (2013a) ‘Putting the Gini Back in the Bottle? “The Palma” as a Policy-Relevant Measure of Inequality’, Mimeograph. London: King’s College London.")

#text("Cobham, A. and Sumner, A. (2013b) Is It All About the Tails? The Palma Measure of Income Inequality. CGD Working Paper. Washington DC: CGD.")

#text("Cowell, F. A. (2000) ‘Measurement of Inequality’, in A. B. Atkinson and F. Bourguignon (eds), Handbook of Income Distribution. Amsterdam: North Holland, pp. 87–166.")

#text("Cowell, F. A. (2007) Measuring Inequality 3rd edn. Hemel Hempstead: Oxford University Press.")

#text("Dalton, H. (1920) ‘The Measurement of the Inequality of Incomes’, Economic Journal, 30, pp. 348–361.")

#text("Doyle, M. and Stiglitz, J. (2014) ‘Eliminating Extreme Inequality: A Sustainable Development Goal, 2015–2030’, Ethics and International Affairs, 28 (10), pp. 1–7.")

#text("Duro, J. (2008) ‘Cross-Country Inequalities in Welfare and its Decomposition by Sen Factors: The Virtues of the Theil Index’, Applied Economics Letters, 15 (13), pp. 1041–1045.")

#text("Engberg-Pedersen, L. (2013) Development Goals Post 2015: Reduce Inequality. Danish Institute for International Studies Policy Brief. Copenhagen: DIIS.")

#text("European Commission (EC) (2014) EU Employment and Social Situation Quarterly Review: Towards a Better Measurement of Welfare and Inequalities. Brussels: EC.")

#text("Frosini, B. (2012) ‘Approximation and Decomposition of Gini, Pietra-Ricci and Theil inequality measures’, Empirical Economics, 43 (1), pp. 175– 197.")

#text("Greselin, F., Pasquazzi, L. and Zitikis, R. (2013) ‘Contrasting the Gini and Zenga Indices of Economic Inequality’, Journal of Applied Statistics, 40 (2), pp. 282–297.")

#text("Hazledine, T. (2014) ‘Does the Centre Hold? Testing Palma’s Proposition (A Comment)’, Development and Change, 45 (6), pp. 1409–115.")

#text("IFS (Institute for Fiscal Studies) (2015) IFS Inequality and Poverty Dataset [online]. Available from: www.ifs.org.uk/tools_and_resources/incomes_in_uk [Accessed: 9 June 2015].")

#text("Korinek, A., Mistiaen, J. and Ravallion, M. (2005) Survey Nonresponse and the Distribution of Income. World Bank Working Paper 3543. Washington DC: World Bank.")

#text("Lustig, N., Gray-Molina, G., Higgins, S., Jaramillo, M., Jimenez, W., Paz, V. and Pereira, C. et al. (2012) The Impact of Taxes and Social Spending on Inequality and Poverty in Argentina, Bolivia, Brazil, Mexico and Peru: A Synthesis of Results. Commitment to Equity Working Paper 3. New Orleans: Tulane University.")

#text("Milanovic, B. (2012) ‘Global Inequality Recalculated and Updated: The Effect of New PPP Estimates on Global Inequality and 2005 Estimates’, Journal of Economic Inequality, 10 (1), pp. 1–18.")

#text("Milanovic, B. (2015)‘Why I am Still Not Excited by the Palma’ [online]. Available from: http://glineq.blogspot.co.uk/2015/06/why-i-am-stillnot-excited-by-palma.html [Accessed 1 August 2015].")

#text("Nel, P. (2012) The Politics of Economic Inequality. Basingstoke: Palgrave Macmillan.")

#text("OECD (2014) OECD Income Distribution Database (IDD) [online]. Available from: http://www.oecd.org/social/income-distribution-data base.htm [Accessed 14 May 2015].")

#text("ONS (2015) The Effects of Taxes and Benefits on Household Income, Financial Year Ending 2014 [online]. Available from: http://www. ons.gov.uk/ons/rel/household-income/the-effects-of-taxes-and-benefitson-household-income/2013-2014/index.html [Accessed 14 July 2015].")

#text("Oxfam (2014) Even It Up: Time to End Extreme Inequality. Oxford: Oxfam.")

#text("Palma, G. (2006) Globalizing Inequality: ‘Centrifugal’ and ‘Centripetal’ Forces at Work. UN DESA Working Paper 35. New York, NY: UN DESA.")

#text("Palma, G. (2011) ‘Homogeneous Middles vs Heterogeneous Tails, and the End of the “Inverted-U”: The Share of the Rich is What It’s All About’, Development and Change, 42 (1), pp. 87–153.")

#text("Palma, G. (2013) Has the Income Share of the Middle and Upper-Middle been Stable Over Time, or is its Current Homogeneity Across the World the Outcome of a Process of Convergence? The ‘Palma Ratio’ Revisited. Cambridge Working Papers in Economics 1437. Cambridge: University of Cambridge.")

#text("Palma, G. (2014a) ‘Has the Income Share of the Middle and UpperMiddle Been Stable Around the “50/50 Rule”, or has it Converged Towards That Level? The “Palma Ratio” Revisited’, Development and Change, 45 (6), pp. 1416–1448.")

#text("Palma, G. (2014b) ‘Why is Inequality so Unequal across the World? Could it be that Every Nation Gets the Inequality it Deserves?’, in J. Stiglitz and K. Basu (eds). Paper to be presented at the Plenary Session “Shared Prosperity and Growth” of the 17th World Congress of the International Economic Association, June 2014.")

#text("Pigou, A. C. (1912) The Economics of Welfare. London: Transaction Publishers.")

#text("Schröder, M. (2015) ‘Mythical Measures: The Problem of Objective Inequality Measurement in Economics and the Social Sciences’, Groundings, 8, pp. 129–144.")

#text("Sen, A. (1973) On Economic Inequality. New York, NY: Norton.")

#text("Shaheen, F. (2014) Reducing economic inequality as a Sustainable Development Goal: Measuring up the options for beyond 2015. London: New Economics Foundation.")

#text("UNDESA (2013) Inequality Matters: Report on the World Social Situation 2013. New York, NY: UNDESA.")

#text("UNDP (2014) Human Development Report. New York, NY: UNDP.")

#text("World Bank (2015) PovcalNet (March). Washington, DC: World Bank.")

#text("Zucman, G. (2013) ‘The missing wealth of nations: Are Europe and the US net debtors or net creditors?’, Quarterly Journal of Economics, 128 (3), pp. 1321–1364.")
]

= 作者简介

Alex Cobham 是国际税收正义网络的研究主任，也是伦敦国王学院国际发展研究所的访问研究员。其学术、政策和非政府组织工作主要涉及税收、横向与纵向不平等，以及非法资金流动。

Lukas Schlögl 是伦敦国王学院国际发展研究所的博士生，研究兴趣包括新兴中产阶层、新兴经济体、数字数据与发展。

Andy Sumner 是伦敦国王学院国际发展学副教授、国际发展研究所联合主任，研究涉及全球贫困、不平等与经济发展，尤其关注东南亚。
