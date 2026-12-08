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
#set document(title: "学位论文开题报告（草稿）")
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

== 收入份额与收入分配结构的测度

收入分配研究不仅关注总体收入不平等程度，也关注不同收入群体在社会总收入中的相对占有状况。传统研究通常采用基尼系数、洛伦兹曲线等指标描述收入分配差异。其中，基尼系数能够将收入分布的整体差异概括为单一数值，但难以直接反映特定收入群体所占有的总收入份额，也不容易识别收入分布不同位置的变化。因此，基于收入分位点构造的收入份额（Income Shares）逐渐成为分析收入分配结构的重要工具。

洛伦兹曲线为收入份额提供了标准的数学表达。设随机变量 $X$ 表示正值收入，$Q(p) = F^(-1)(p)$ 为收入分布的分位数函数，$mu = E(X)$ 为总体平均收入，则洛伦兹曲线可以表示为：

$
  L(p) = frac(1, mu) integral_0^p Q(u) dif u, quad 0 <= p <= 1.
$

其中，$L(p)$ 表示收入最低的 $p$ 比例人口所占有的总收入份额。例如，$L(0.4)$ 表示收入最低 40%人口的收入份额，而 $1 - L(0.9)$ 则表示收入最高 10%人口的收入份额。与总体性的不平等指标相比，收入份额 能够直接描述收入分布不同位置的收入占有状况，为不同群体和总体之间的收入分配结构比较提供更加具体的统计信息。

Beach and Davidson（1983）较早系统研究了洛伦兹曲线及收入份额的统计推断问题，指出洛伦兹曲线和收入份额不仅具有描述性意义，也可以作为正式统计推断的对象。该研究从分布自由的角度出发，建立了多个洛伦兹曲线取值的渐近分布及其方差—协方差结构，为不同分位点收入份额的统计比较提供了理论基础。这一研究推动了收入份额从描述性测度向统计推断工具的发展。

在经济学应用方面，Palma（2011）从收入分布两端的差异出发，提出了一个重要的经验观察：不同国家之间的收入分配差异，在很大程度上表现为最高收入群体与最低收入群体之间的收入份额差异，而中间收入群体所占有的收入份额在跨国比较中相对稳定。这一观察为关注收入分布两端的收入份额提供了经济学动机。

Cobham and Sumner（2013）进一步推广了 帕尔马比率 的应用，将帕尔马比率（Palma Ratio）定义为最高收入 10%人口的总收入份额与最低收入 40%人口的总收入份额之比：

$
  "PR" = frac(1 - L(0.9), L(0.4)).
$

该指标通过比较收入分布顶部与底部群体的收入占有状况，提供了具有明确经济含义的分配差异测度。Cobham、Schlögl and Sumner（2016）进一步利用跨国及国内收入分配数据考察 Palma Proposition，讨论中间 50%人口收入份额的相对稳定性及 帕尔马比率 在收入分配分析中的应用价值。需要指出的是，Palma Proposition 是基于经验观察形成的研究命题，并不意味着中间群体的收入份额在所有国家和时期都严格保持不变。

总体而言，收入份额 为描述收入分配结构提供了基础性统计量，而 帕尔马比率 则通过组合不同分位点的收入份额，进一步形成具有明确经济解释的比率指标。两者在数学结构上具有直接联系：对 收入份额 的准确估计构成 帕尔马比率 估计的基础，而对 帕尔马比率 估计精度的分析，也需要考虑其分子和分母所对应收入份额的估计表现。

== 收入份额的统计估计与推断

收入份额 的统计估计同时涉及收入分布的分位数、分位点以下的收入积分以及总体收入均值。与一般样本均值不同，收入份额的计算依赖于未知分位点，因此其估计过程不仅受到收入观测值波动的影响，还受到分位数估计误差的影响。当研究涉及多个指定分位点时，不同收入份额之间还存在一定的统计相关性。因此，如何准确估计收入份额并分析其统计不确定性，是收入分配统计研究的重要内容。

Beach and Davidson（1983）从非参数角度研究了多个洛伦兹曲线取值的联合统计性质。该文推导了不同分位点对应的洛伦兹曲线估计量的渐近分布，并建立了相应的方差—协方差结构。其重要贡献在于，不仅能够对单个收入份额进行统计推断，还能够考虑多个收入份额之间的相关关系，为不同分位组收入占有状况的联合比较提供理论依据。这一研究奠定了收入份额分布自由统计推断的基础。

Beach and Davidson（2025）进一步研究了 Quantile Means 和 Quantile Shares 的统计性质，推导了相关统计量的渐近标准误和协方差表达式，并构建了一套基于分位数的分配统计分析工具。与仅关注总体不平等程度的综合性指标不同，该研究强调利用多个收入分位组的均值和收入份额，刻画收入分布不同部分的变化。作者还将相关方法应用于加拿大人口普查收入数据，对不同分位组的收入变化进行分析。该研究进一步丰富了 收入份额 的统计测度与应用方法，体现了从单一收入份额估计向多个分位组联合分析的发展方向。

上述研究主要从分布自由和非参数方法出发，利用各总体自身的样本信息估计收入份额。这类方法具有较好的分布适应性，不需要对总体收入分布作出较强的参数假设。然而，当研究对象涉及多个总体时，如果各总体之间存在一定的分布联系，仅分别使用各自样本进行估计，可能无法充分利用总体之间的共同信息。因此，在保留总体分布灵活性的基础上，进一步利用多个总体之间的结构关系改善收入份额估计精度，成为值得研究的方向。

此外，多个 收入份额 的估计表现还直接关系到比率指标的估计精度。以 帕尔马比率 为例，其分子和分母分别对应最高收入 10%和最低收入 40%人口的收入份额。两个收入份额具有不同的分位点和收入积分结构，其估计误差也可能存在相关性。因此，帕尔马比率 的估计精度不仅取决于两个收入份额各自的估计表现，还取决于二者共同估计时的信息利用方式。对收入份额进行联合估计，有助于进一步研究比率指标的估计表现。

== 分位组收入份额比与帕尔马比率

收入份额除了作为独立的分配统计量，还可以通过比率形式构造收入不平等指标。分位组收入份额比（QSR）是其中具有代表性的一类指标，其基本思想是比较收入分布中两个指定人口分位组的收入份额。与直接比较两个分位数的 分位数比 不同，QSR 比较的是不同人口群体在总体收入中所占有的份额，因而能够反映收入分布不同位置之间的相对收入占有关系。

Langel and Tillé（2011）研究了 五分位组收入份额比 的统计估计与推断问题，关注最高收入 20%人口与最低收入 20%人口的收入份额之比，并讨论了复杂抽样设计下该比率的估计及方差计算方法。该研究将收入份额比率从描述性指标进一步拓展为可以进行正式统计推断的统计量，为其他分位点收入份额比率的研究提供了方法参考。

帕尔马比率 可以视为具有特定分位点选择的收入份额比率，其分子对应最高收入 10%人口的收入份额，分母对应最低收入 40%人口的收入份额。与 五分位组收入份额比 相比，两者的基本构造方式一致，但所采用的分位点不同，具有不同的经济解释。因此，已有 QSR 研究能够为 帕尔马比率 的统计估计提供参考，但具体方法仍需要结合其分位点设置和研究对象进行分析。

近年来，相关研究进一步从总体收入份额比率拓展到条件收入份额比率。Farcomeni（2026）提出 分位组收入份额比回归 方法，研究给定协变量条件下的收入份额比率及其与解释变量之间的关系。该方法通过条件分布估计构造不同分位区域的收入份额比率，并进一步建立回归模型，讨论相应参数的统计推断。作者将该方法应用于欧洲多个国家和年份的家庭收入数据，拓展了 QSR 在条件收入分配分析中的应用。

上述研究表明，收入份额比率已经从传统的收入分配描述指标逐渐发展为具有独立统计估计和推断方法的研究对象。对于本文而言，QSR 及 帕尔马比率 相关研究提供了重要的统计背景，但本文关注的并非条件收入份额比率的回归关系，而是两个总体之间的边际收入分布关系，以及如何利用总体间的分布信息改善 收入份额 和 帕尔马比率 的估计表现。

== 密度比模型下的多总体半参数统计推断

在多总体统计研究中，不同总体的概率分布可能存在一定的结构联系。如果完全忽略这种联系，分别利用各总体样本进行非参数估计，虽然能够避免对总体分布作出较强的参数假设，但也可能无法充分利用不同总体之间的共同信息。如何在保留总体分布灵活性的同时，通过合理的模型结构整合多个总体的样本信息，是多总体半参数统计推断的重要研究方向。

密度比模型（Density Ratio Model，DRM）为这一问题提供了相应的建模框架。其基本思想是以一个总体的未知分布作为基准，通过有限维参数描述其他总体相对于基准总体的密度变化。对于两个总体，DRM 可以表示为：

$
  f_1(x) = exp(alpha + bold(beta)^top bold(q)(x)) f_0(x).
$

其中，$f_0(x)$ 和 $f_1(x)$ 分别表示两个总体的概率密度函数，$bold(q)(x)$ 为预先指定的基函数向量，$alpha$ 和 $bold(beta)$ 为未知参数。该模型不需要完全指定基准分布的参数形式，而是通过密度比结构刻画总体间的分布差异。因此，DRM 兼具分布灵活性与有限维结构约束，为多总体样本信息整合提供了方法基础。

Chen and Liu（2013）研究了密度比模型下多个总体的分位数及分位数函数估计问题。作者构造了基于经验似然的分位数估计量，建立相应的渐近理论，并分析利用多个总体样本进行联合估计的效率表现。研究表明，在密度比模型成立的条件下，利用多个总体的合并样本信息进行估计，相较于仅使用单个总体样本的经验分位数估计，可以获得渐近效率优势。该研究将 DRM 的应用拓展至分位数及其函数估计，为进一步研究依赖分位点的收入分配统计量提供了方法基础。

在一般统计泛函方面，Yuan、Wang、Lin and Li（2022）研究了密度比模型下两个半连续总体的一般线性泛函估计问题。该文利用两个总体之间的密度比结构，构造最大经验似然估计量（Maximum Empirical Likelihood Estimator，MELE），并建立相应的统计性质和推断方法。其研究表明，通过密度比模型整合两个总体的信息，可以在适当模型条件下提高统计泛函的估计效率。该研究将 DRM 的应用从分位数估计进一步拓展至一般统计泛函，为收入分配指标的半参数估计提供了重要的方法论参考。

在收入不平等测度方面，Yuan、Li and Wu（2023）进一步研究了 DRM 下两个半连续总体的 基尼系数估计与统计推断。作者利用两个总体之间的密度比关系，构造相应的最大经验似然估计量，并研究两个总体 基尼系数及其差值的统计性质，通过理论分析和模拟实验考察半参数估计与非参数估计的表现。该研究将 DRM-MELE 应用于具体的收入不平等指标，说明利用多个总体的分布关系进行信息整合，不仅可以用于分位数和一般统计泛函，也能够拓展到具有经济解释的收入分配指标。

与上述研究相联系，Zhuang、Yang、Liao and Liu（2026）研究了密度比模型下两个总体的 洛伦兹占优 问题。该文利用 DRM 构造两个总体的洛伦兹曲线估计量，并进一步研究两条洛伦兹曲线之间的整体占优关系。其核心问题是判断一个总体的洛伦兹曲线是否在整个定义区间内支配另一个总体的洛伦兹曲线。作者在此基础上构造相应的统计检验方法，并通过渐近理论、Bootstrap 和模拟实验考察检验表现。该研究将 DRM 应用于两个总体收入分配结构的比较，为密度比模型在收入分配统计研究中的应用提供了进一步拓展。

上述研究体现了 DRM 多总体半参数统计推断的发展脉络：从分位数估计，到一般统计泛函，再到 基尼系数及 洛伦兹占优 等收入分配问题。其共同特点是利用不同总体之间的密度比结构，将多个总体的样本信息纳入统一估计框架，从而在模型条件成立时提高信息利用效率。这些研究为本文采用 DRM-MELE 估计 收入份额 和 帕尔马比率 提供了重要的方法基础。

== 现有研究评述与本文的研究切入点

综合上述文献可以发现，收入份额、帕尔马比率 与 DRM 半参数统计推断已经形成了相互关联的研究脉络。在收入份额统计研究方面，Beach and Davidson（1983、2025）从非参数角度研究了多个收入份额的估计及其统计性质，为 收入份额 的统计分析提供了基础。在收入份额比率方面，Langel and Tillé（2011）以及 Farcomeni（2026）从总体 QSR 和条件 QSR 回归等角度拓展了相关统计方法。在多总体半参数推断方面，Chen and Liu（2013）、Yuan et al.（2022）以及 Yuan、Li and Wu（2023）分别从分位数、一般统计泛函和 基尼系数等对象出发，展示了 DRM 在多总体信息整合和效率改善方面的应用。Zhuang et al.（2026）则进一步将 DRM 应用于两个总体的 洛伦兹占优 检验。

现有研究为本文提供了两个方面的基础：一方面，收入份额 及其比率指标具有明确的经济学含义，已有研究已经建立了相应的统计估计方法；另一方面，DRM 能够利用多个总体之间的分布关系整合样本信息，并在已有研究中表现出一定的估计效率优势。因此，将 DRM-MELE 应用于两个总体的 收入份额 和 帕尔马比率，具有明确的方法论依据和研究价值。

基于此，本文拟以两个正值连续收入总体为研究对象，从中分别抽取独立样本，重点考察密度比模型下多个指定 收入份额 及 帕尔马比率 的点估计问题。具体而言，首先构造两个总体的 DRM-MELE 估计量，并与分别利用各总体经验分布构造的非参数经验估计（EMP）进行比较；其次，围绕不同分位点的收入份额及其构造的 帕尔马比率，分析总体间信息整合对估计精度的影响；最后，通过 蒙特卡洛模拟，在不同分布设定和样本规模下比较两种估计方法的偏差、标准差和均方误差，考察 DRM-MELE 的有限样本表现及其适用条件。

通过上述研究，本文希望从具体收入分配统计量出发，进一步考察密度比模型在 收入份额 及 帕尔马比率 点估计中的应用价值，为多总体收入分配指标的半参数估计提供补充。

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

#pagebreak()
= 参考文献

// 替换下列填写项。使用 BibTeX 时，可改为 #bibliography("references.bib", title: none)。
+ Beach, C. M., & Davidson, R. (1983). Distribution-free statistical inference with Lorenz curves and income shares. _The Review of Economic Studies_, 50(4), 723–735.
+ Beach, C. M., & Davidson, R. (2025). Quantile means and quantile share standard errors and a toolbox of distributional statistics. _Econometric Reviews_, 44(8), 1166–1185.
+ Chen, J., & Liu, Y. (2013). Quantile and quantile-function estimations under density ratio model. _The Annals of Statistics_, 41(3), 1669–1692.
+ Cobham, A., & Sumner, A. (2013). _Is It All About the Tails? The Palma Measure of Income Inequality_. Center for Global Development.
+ Cobham, A., Schlögl, L., & Sumner, A. (2016). Inequality and the tails: The Palma proposition and ratio. _Global Policy_, 7(1), 25–36. #link("https://doi.org/10.1111/1758-5899.12320")[DOI]
+ Farcomeni, A. (2026). Quantile share ratio regression for the study of economic inequality. _Statistical Papers_, 67, Article 52. #link("https://doi.org/10.1007/s00362-026-01802-5")[DOI]
+ Langel, M., & Tillé, Y. (2011). Statistical inference for the quintile share ratio. _Journal of Statistical Planning and Inference_, 141(8), 2976–2985.
+ Palma, J. G. (2011). Homogeneous middles vs. heterogeneous tails, and the end of the ‘inverted-U’: It's all about the share of the rich. _Development and Change_, 42(1), 87–153.
+ Yuan, M., Wang, C., Lin, B., & Li, P. (2022). Semiparametric inference on general functionals of two semicontinuous populations. _Annals of the Institute of Statistical Mathematics_, 74, 451–472.
+ Yuan, M., Li, P., & Wu, C. (2023). Semiparametric inference on Gini indices of two semicontinuous populations under density ratio models. _The Econometrics Journal_, 26(2), 174–188.
+ Zhuang, W., Yang, W., Liao, W., & Liu, Y. (2026). Semiparametric tests for Lorenz dominance based on density ratio model. _Journal of Statistical Planning and Inference_, 242, Article 106361. #link("https://www.sciencedirect.com/science/article/pii/S0378375825000990")[出版页]
