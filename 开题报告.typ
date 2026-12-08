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

收入分配不平等是经济学研究的重要议题，如何准确描述不同群体在总收入中的分配状况，并对总体间的收入分配差异进行统计比较，一直是收入分配研究的重要内容。传统研究通常采用 Gini 指数等综合性指标衡量收入不平等程度，但单一综合指标难以直接呈现收入分布不同位置的具体变化。相较之下，收入份额（Income Shares）能够直接反映特定收入群体所占有的总收入比例，为分析收入分配结构提供了更具针对性的统计信息。

Palma Ratio 是基于收入份额构造的收入不平等测度指标，其定义为最高收入 10% 人口的收入份额与最低收入 40% 人口的收入份额之比。Palma（2011）关于收入分布中间群体与两端群体差异的研究，以及 Cobham and Sumner（2013）对 Palma 指标的系统讨论，推动了该指标在收入分配研究中的应用。与综合性不平等指标相比，Palma Ratio 将关注点直接放在收入分布的顶部与底部，能够直观反映两端群体之间的相对收入差距。因此，Income Shares 不仅是描述收入分配结构的基础统计量，也是构造具有明确经济学解释的收入不平等指标的重要基础。

随着收入分配研究从描述性测度逐渐转向统计推断，如何准确估计收入份额及其函数，并对不同总体之间的差异进行统计检验，成为值得进一步研究的问题。Beach and Davidson（1983）对 Lorenz Curve 和 Income Shares 的统计推断进行了系统研究，推导了相关统计量的渐近方差—协方差结构。Beach and Davidson（2025）进一步研究了分位数均值和收入份额的标准误及其相关分布统计量，为收入分配指标的统计推断提供了新的工具。这些研究表明，收入份额不仅可以用于描述收入分配，也能够作为正式统计推断的研究对象。

在多个总体的联合统计推断方面，密度比模型（Density Ratio Model，DRM）提供了一种半参数建模思路。该模型通过刻画不同总体概率分布之间的密度比关系，在不完全指定各总体分布形式的情况下，利用多个总体的样本信息进行联合估计。Chen and Liu（2013）研究了 DRM 下多个总体的分位数及分位数函数估计，为基于多个样本开展分位数统计推断提供了理论基础。Yuan、Li and Wu（2023）进一步将 DRM 与最大经验似然估计（Maximum Empirical Likelihood Estimation，MELE）结合，研究两个总体 Gini 指数及其差值的半参数统计推断，建立了相应的渐近理论、置信区间和假设检验方法。

与此同时，Zhuang et al.（2026）已经研究了 DRM 下 Lorenz Curve 的估计及 Lorenz Dominance 检验，建立了相关估计过程的渐近理论。因此，本文不以整条 Lorenz Curve 的估计、过程推断或 Lorenz Dominance 检验为研究目标，而是聚焦于具有明确经济学含义的有限个指定收入份额及其构造的 Palma Ratio。需要注意的是，Income Shares 与 Lorenz Curve 在数学上存在直接联系，因此不能将固定分位点收入份额的渐近性质简单视为完全空白的研究领域。

基于上述研究背景，本文拟在两个独立正值连续收入总体的 DRM 框架下，利用 MELE 联合估计两个总体在指定分位点上的 Income Shares，研究其联合统计性质，并进一步将 Palma Ratio 表示为收入份额的函数，开展相应的区间估计与假设检验。通过与完全非参数估计方法进行比较，并结合 Monte Carlo 模拟和真实收入数据应用，考察 DRM 在收入份额及其函数统计推断中的适用性与实际效果。

== 意义和创新点（个人贡献）

本文研究具有一定的理论意义和实际应用价值。

从理论意义来看，本文将研究重点放在两个总体的 Income Shares 及其函数的联合统计推断上，在现有密度比模型半参数推断框架下，进一步考察多个指定收入份额的联合估计及其统计性质。通过研究 Income Shares 的联合渐近分布及其协方差结构，为利用多个总体样本信息开展收入分配指标推断提供理论参考。

从方法应用来看，本文以 Palma Ratio 为具体研究对象，将其表示为多个 Income Shares 的非线性函数，利用 Delta Method 建立相应的渐近推断方法，进一步构造置信区间和总体间差异的假设检验。该研究有助于将基础收入份额的统计推断拓展至具有明确经济学解释的收入不平等指标。

本文拟重点开展的工作及个人贡献体现在以下几个方面：

（1）将两样本 DRM-MELE 框架应用于多个指定 Income Shares 的联合估计，研究两个总体在底部 40% 和底部 90% 分位点对应的收入份额，并与分别基于各总体样本的非参数经验估计进行比较。

（2）研究多个 Income Shares 的联合统计性质，并将其推广至两个总体的 Palma Ratio 及其一般光滑函数，重点建立相应的渐近方差估计、置信区间和假设检验方法。

（3）通过 Monte Carlo 模拟和真实收入数据应用，系统评价 DRM-MELE 与 EMP 在点估计和统计推断方面的表现，分析模型设定、样本规模及总体分布差异对估计效果的影响。

需要说明的是，Zhuang et al.（2026）已经建立了 DRM 下 Lorenz Curve 的过程渐近理论，因此本文不会将固定 Income Shares 的渐近正态性本身直接宣称为全新的理论突破。研究的具体贡献仍需结合已有过程理论与 Palma Ratio 相关推断文献进一步核对，重点落实在目标函数的统计推断、可实施的方差估计、效率比较及有限样本表现上。

= 文献综述

== 收入不平等测度与帕尔马比率

收入不平等是收入分配研究中的核心问题。如何准确刻画不同收入群体之间的分配差异，不仅关系到对社会经济结构的描述，也关系到收入分配政策的制定与评价。现有研究已经发展出多种收入不平等测度方法，其中，Gini 指数和 Lorenz Curve 是应用最为广泛的分析工具。

Lorenz Curve 最初由 Lorenz（1905）提出，用于描述人口累计占比与其所占有的累计收入份额之间的关系。设随机变量 $X$ 表示个体收入，$F(x)$ 为其累积分布函数，$mu = E(X)$ 为总体平均收入，则 Lorenz Curve 定义为：

$
  L(p) = frac(1, mu) integral_0^(F^(-1)(p)) x dif F(x), quad p in [0,1].
$

其中，$L(p)$ 表示收入最低的 $p$ 比例人口所占有的总收入份额。Lorenz Curve 通过比较实际收入分配与完全平等状态下的分配关系，能够直观展示收入在不同人口群体之间的分布情况。在此基础上，Gini 指数进一步将 Lorenz Curve 与完全平等线之间的面积关系转化为一个综合性不平等指标，广泛应用于国家、地区及不同社会群体之间的收入不平等比较。

然而，综合性指标虽然便于进行总体比较，却难以直接呈现收入差异具体集中在哪些群体。特别是在收入分布两端发生变化时，仅依靠一个总体不平等指标，可能无法充分揭示高收入群体与低收入群体之间的分配差异。因此，部分研究开始更加关注收入分布的尾部特征，并尝试通过特定分位组的收入份额构建具有明确经济含义的分配指标。

Palma（2011，2014）基于跨国收入分配数据提出了一个重要的经验观察：在不同国家和地区之间，收入分布中间50%人口所获得的收入份额通常相对稳定，而不同国家之间的收入分配差异更多体现在最高收入10%和最低收入40%人口之间。基于这一观察，Palma Ratio 被提出为一种直接刻画收入分布两端相对差距的指标，其定义为最高收入10%人口的收入份额与最低收入40%人口的收入份额之比：

$
  "PR" = frac(S_("90–100"), S_("0–40")),
$

其中，$S_("90–100")$ 表示最高收入10%人口的收入份额，$S_("0–40")$ 表示最低收入40%人口的收入份额。与 Gini 指数相比，Palma Ratio 的优势在于其经济含义更加直接，能够清晰反映收入分布顶部与底部之间的相对差距。

Cobham and Sumner（2014）在 _Is Inequality All About the Tails? The Palma Measure of Income Inequality_ 一文中进一步阐述了 Palma Ratio 的提出背景及其政策意义。作者指出，传统 Gini 指数虽然能够概括总体不平等程度，但对于收入分布两端的变化，其反映能力相对有限。相比之下，Palma Ratio 直接关注最高收入10%和最低收入40%人口的收入份额，能够将收入集中程度转化为更容易理解和解释的经济指标。例如，当一个国家的 Palma Ratio 上升时，意味着最高收入群体相对于最低收入群体获得了更高比例的总收入。作者据此认为，Palma Ratio 不仅能够补充传统不平等测度，也有助于将收入分配讨论集中到政策制定者能够直接识别的高收入与低收入群体。

在此基础上，Cobham、Schlögl and Sumner（2016）在 _Inequality and the Tails: The Palma Proposition and Ratio_ 一文中进一步检验了 Palma Proposition 的经验依据。作者利用扩展后的跨国收入与消费数据，重新考察中间50%人口收入份额的稳定性，并从不同国家、不同时间及不同收入群体等维度进行比较。研究结果总体支持 Palma Proposition，并发现中间50%人口收入份额的相对稳定性随时间有所增强。这为 Palma Ratio 作为收入分配比较指标提供了进一步的经验支持。

不过，作者也指出，Palma Ratio 并不能完全替代 Gini 指数。由于其只关注最高10%与最低40%人口的收入份额，因此无法反映各收入群体内部的收入变化，也难以捕捉中间50%人口内部的分配差异。因此，Palma Ratio 更适合被理解为一种聚焦收入分布两端的收入集中度指标，而不是对整个收入分布特征的完整概括。其使用价值取决于研究者希望回答的是总体不平等问题，还是收入分布两端的相对集中问题。

总体而言，现有研究从收入分配的描述性测度出发，逐渐形成了以收入份额为基础、以特定分位组比较为重点的分析思路。Palma Ratio 为这一思路提供了具有明确经济学解释的具体指标。然而，作为由多个收入份额构造的比率统计量，其估计精度及统计推断仍然依赖于组成部分的估计性质。因此，如何准确估计不同收入群体的收入份额，并进一步对由此构造的 Palma Ratio 进行统计推断，构成了值得研究的统计学问题。

== 收入份额的统计估计与推断

Income Shares 是收入分配研究中刻画不同收入群体收入占有情况的重要统计量。与 Gini 指数等综合性指标不同，Income Shares 直接考察特定人口分位组所获得的总收入份额，能够反映收入分布内部不同位置的分配结构。其数学基础与 Lorenz Curve 密切相关，实际上，Lorenz Curve 在指定人口比例位置上的取值就是对应的累计收入份额。

对于总体 $i$，设其收入分布函数为 $F_i(x)$，总体平均收入为 $mu_i = E(X_i)$，第 $p$ 分位数为 $F_i^(-1)(p)$，则收入最低 $p$ 比例人口所占有的总收入份额定义为：

$
  S_i(p) = frac(integral_0^(F_i^(-1)(p)) x dif F_i(x), E(X_i)).
$

利用分位数函数，还可以等价地表示为：

$
  S_i(p) = frac(integral_0^p F_i^(-1)(u) dif u, integral_0^1 F_i^(-1)(u) dif u).
$

由此可见，Income Shares 的估计不仅涉及总体均值，还涉及收入分布的分位数及其积分。因此，其统计不确定性同时受到分位数估计误差、截尾收入积分误差以及总体均值估计误差的影响。

Beach and Davidson（1983）在 _Distribution-Free Statistical Inference with Lorenz Curves and Income Shares_ 一文中，较早系统研究了 Lorenz Curve 和 Income Shares 的统计推断问题。该文的主要贡献在于推导多个 Lorenz Curve 取值构成的向量的渐近正态分布，并建立其完整的渐近方差—协方差结构。作者进一步指出，相关渐近方差与协方差可以表示为条件一阶矩和二阶矩的函数，而这些矩能够在不预先指定总体收入分布形式的情况下进行一致估计。

这一研究的重要意义在于，Lorenz Curve 和 Income Shares 不再仅仅是用于描述收入分配状况的统计工具，而能够进一步用于正式的统计推断。通过建立多个收入份额估计量之间的联合协方差结构，研究者可以对不同分位点上的收入份额进行联合比较，并据此开展相应的假设检验。该研究为后续收入份额的分布自由估计与推断奠定了重要基础。

在此基础上，Beach and Davidson（2025）在 _Quantile Means and Quantile Share Standard Errors and a Toolbox of Distributional Statistics_ 一文中进一步研究了分位数均值（Quantile Means）和分位数收入份额（Quantile Shares）的统计性质。作者推导了相关统计量的渐近方差与协方差，并给出显式、分布自由且便于计算的标准误公式。在此基础上，研究进一步构建了一套基于分位数的收入分配分析工具，使研究者能够在统一框架下对不同收入分位组的收入均值及其份额变化进行更加细致的统计分析。

该文将相关方法应用于加拿大2000年和2005年人口普查的劳动者收入数据，考察不同收入分位组之间的收入变化。实证结果不仅展示了不同分位组收入增长的差异，还进一步揭示了中间收入群体与高收入群体之间的收入变化趋势，以及男女劳动者在不同收入分位上的收入增长差异。相较于仅关注总体不平等指标的研究，该文将收入分配分析进一步推进到分位组层面，并为不同收入群体之间的统计比较提供了相应的推断工具。

上述研究主要采用分布自由或非参数方法，利用各总体自身的样本信息构造收入份额估计量。这类方法具有较强的灵活性，不需要对总体收入分布施加严格的参数假设。然而，当研究涉及多个具有一定分布联系的总体时，分别利用各自样本进行估计，可能无法充分利用总体之间存在的共同分布信息。特别是在样本量有限的情况下，如果不同总体的收入分布具有一定的结构相似性，仅依赖各自样本进行非参数估计，可能造成有效信息利用不足，从而影响估计精度。

因此，在不完全指定总体收入分布形式的前提下，如何利用不同总体之间的分布关系，进一步改善 Income Shares 的估计表现，构成了从传统非参数估计向半参数联合估计拓展的一个重要方向。

这一问题也直接关系到 Palma Ratio 的统计推断。对于总体 $i$，最高收入10%人口的收入份额可以表示为 $1-S_i(0.9)$，最低收入40%人口的收入份额为 $S_i(0.4)$，因此：

$
  "PR"_i = frac(1 - S_i(0.9), S_i(0.4)).
$

可以看出，Palma Ratio 并不是独立于 Income Shares 的另一个基础统计量，而是由两个指定分位点上的收入份额构成的非线性比率。其估计精度不仅取决于两个组成部分各自的估计误差，还受到二者联合协方差结构的影响。因此，仅分别获得两个 Income Shares 的点估计，并不足以完整解决 Palma Ratio 的统计推断问题。

特别是在两个总体的比较中，如果分别估计各自的 Palma Ratio，还需要进一步考虑不同总体 Income Shares 之间的联合统计性质。如何建立多个收入份额估计量的联合统计推断，并将其用于 Palma Ratio 及其总体间差异的估计和检验，是 Income Shares 统计研究向具体收入分配指标拓展时需要解决的问题。

总体来看，已有研究已经从非参数角度建立了 Income Shares 的统计推断基础，并进一步发展了分位数组收入均值和收入份额的统计分析工具。然而，对于两个总体之间存在密度比关系的情形，如何利用总体间的分布信息提高收入份额估计效率，以及如何进一步建立 Palma Ratio 的联合统计推断方法，仍值得在半参数框架下深入研究。

== 密度比模型下的多总体半参数统计推断

在多总体统计研究中，不同总体的概率分布往往具有一定的结构联系。例如，不同地区、不同群体或不同时期的收入分布，可能具有相似的偏态特征和分布形态。如果完全忽略这种联系，分别利用各总体样本进行非参数估计，虽然能够避免对总体分布作出过强的参数假设，但也可能无法充分利用不同总体之间存在的共同信息。因此，如何在保持总体分布灵活性的同时，利用多个总体之间的结构关系改善统计估计效率，成为多总体半参数统计推断的重要研究方向。

密度比模型（Density Ratio Model，DRM）为这一问题提供了相应的建模框架。其基本思想是以一个总体的未知分布作为基准，通过有限维参数描述其他总体相对于基准总体的密度变化。对于两个总体，DRM 可以表示为：

$
  dif F_1(x) = exp(bold(theta)^T Q(x)) dif F_0(x),
$

其中：

$
  Q(x) = (1, bold(q)(x)^T)^T,
$

$F_0$ 为未知基准分布，$bold(theta)$ 为待估参数，$bold(q)(x)$ 为预先指定的基函数向量。

与完全参数化的分布模型不同，DRM 不需要预先指定基准分布的具体参数形式，而是通过指数倾斜结构刻画不同总体之间的密度比关系。这样既保留了基准分布的非参数灵活性，又利用有限维参数描述总体间的分布联系，为多个总体的联合统计推断提供了半参数基础。

DRM 在多总体统计推断中的应用首先体现在分位数及分位数函数估计方面。Chen and Liu（2013）在 _Quantile and Quantile-Function Estimations under Density Ratio Model_ 一文中，研究了多个独立总体满足密度比模型时的分位数统计推断问题。作者利用经验似然（Empirical Likelihood，EL）方法联合利用多个总体的样本信息，构造分位数及分位数函数的估计量，并建立相应的渐近理论。

具体而言，作者证明了基于多个总体样本构造的经验似然分位数估计量具有 Bahadur 表示，并利用相关结果建立函数型分位数参数的渐近置信区间。更重要的是，该文从理论上证明，在密度比模型成立的条件下，联合利用多个总体样本得到的分位数估计量，相较于分别使用各总体样本构造的经验分位数估计量具有渐近效率优势。模拟研究进一步表明，在模型设定正确以及轻微偏离模型设定的情况下，所提出的方法均具有较好的有限样本表现。

该研究说明，DRM 不仅能够描述多个总体之间的分布关系，还能够将这种关系转化为实际的统计效率收益。由于 Income Shares 的计算涉及收入分位数及分位数积分，因此，DRM 下分位数估计的相关理论为进一步研究收入份额的半参数统计推断提供了重要的方法基础。

随着相关研究的发展，DRM 的应用进一步从分位数估计拓展至更一般的统计泛函。Yuan、Wang、Lin and Li（2022）在 _Semiparametric Inference on General Functionals of Two Semicontinuous Populations_ 一文中，研究了两个半连续总体的线性泛函及其函数的半参数统计推断问题。

该文首先利用零值点质量与正值连续分布的混合结构描述半连续总体，再通过密度比模型建立两个总体正值部分之间的分布关系。在此基础上，作者采用最大经验似然估计（Maximum Empirical Likelihood Estimation，MELE）联合利用两个总体的样本信息，构造线性泛函及其函数的估计量，并建立相应的渐近正态性。进一步地，作者利用渐近理论构造置信区域和假设检验，并证明所提出的半参数估计量相较于完全非参数估计具有统计效率优势。

这一研究的重要意义在于，将 DRM-MELE 从分位数等特定分布特征的估计拓展到更一般的统计泛函，为多个总体之间复杂统计量的联合估计与推断提供了理论基础。虽然该文主要针对包含零值点质量的半连续总体，但其关于 DRM-MELE 的模型构建、联合估计及渐近推断方法，对于研究正值连续总体中的收入分配统计量同样具有参考价值。

在收入不平等测度方面，Yuan、Li and Wu（2023）进一步将 DRM-MELE 应用于两个总体的 Gini 指数估计与统计推断。该文以两个半连续总体为研究对象，利用零值点质量与正值连续部分的混合分布描述总体特征，并通过密度比模型建立两个总体正值部分之间的分布关系。

在估计方法上，作者提出两个总体 Gini 指数及其差值的最大经验似然估计量，并进一步推导相关估计量的渐近正态性。在此基础上，研究建立了两个 Gini 指数及其差值的渐近方差—协方差结构，进而构造置信区间和 Wald 型假设检验。与完全非参数估计相比，该文从理论和数值模拟两个方面证明了 DRM-MELE 在适当模型条件下的效率优势。

这一研究具有直接的方法论参考价值。首先，它将 DRM-MELE 应用于具有明确经济学含义的收入不平等统计量，而不再局限于分位数等基础分布特征。其次，它建立了两个总体目标统计量的联合渐近推断框架，并进一步将其推广至一般光滑函数，为不同收入分配指标之间的函数关系及其统计比较提供了理论基础。最后，文章的模拟实验和实际数据分析也展示了联合利用多个总体信息的实际价值。

需要指出的是，该文虽然以半连续总体为主要研究背景，但作者明确说明，其方法也适用于不存在大量零值的情形。因此，该研究不仅为半连续数据提供了统计推断工具，也为两个正值连续收入总体之间的半参数统计推断提供了直接参考。

在此基础上，Zhuang、Yang、Liao and Liu（2026）在 _Semiparametric Tests for Lorenz Dominance Based on Density Ratio Model_ 一文中，进一步将密度比模型应用于两个总体的 Lorenz Curve 比较问题。作者利用 DRM 建立多个总体收入分布之间的联系，在此基础上构造 Lorenz Curve 的半参数估计量，并研究相应的渐近统计性质。

具体而言，该文将 Lorenz Curve 作为函数型统计对象，研究其估计过程的渐近正态性及弱收敛性质。在此基础上，作者进一步提出 DRM 下的 Lorenz Dominance 检验方法，通过构造基于两条 Lorenz Curve 差异的检验统计量，建立其在原假设下的极限分布。由于检验统计量的极限分布涉及高斯过程的上确界，作者进一步设计 Bootstrap 方法计算检验的 P 值，并证明相应检验程序具有渐近有效性。模拟实验和俄亥俄州高校教职工2011—2015年工资数据的实证分析，进一步展示了所提出方法在 Lorenz Dominance 比较中的应用价值。

上述研究进一步丰富了 DRM 在收入分配统计中的应用，表明其不仅可以用于特定分位数和不平等指标的估计，也可以用于收入分配结构的函数型比较。不同于仅依赖单个总体样本的非参数方法，DRM 通过建立多个总体之间的分布联系，实现样本信息的联合利用，为收入分配指标的统计估计与推断提供了新的研究思路。

综合来看，现有研究已经形成了较为清晰的多总体半参数统计推断发展脉络：Chen and Liu（2013）将 DRM 应用于分位数及分位数函数估计；Yuan、Wang、Lin and Li（2022）将其拓展至一般统计泛函；Yuan、Li and Wu（2023）进一步研究了两个总体 Gini 指数及其差值的统计推断；Zhuang et al.（2026）则将其应用于 Lorenz Curve 及 Lorenz Dominance 检验。这些研究共同表明，在合理的密度比模型设定下，利用多个总体之间的分布关系进行联合估计，可以为统计推断带来潜在的效率优势。

== 文献评述与研究定位

通过上述文献梳理可以发现，收入分配统计研究已经从传统的总体不平等测度，逐渐拓展至收入份额、分位数组收入特征及其统计推断。Palma Ratio 的提出进一步强化了对收入分布两端的关注，使特定收入群体的收入份额成为具有明确经济学意义的研究对象。与此同时，Beach and Davidson（1983，2025）从分布自由方法出发，建立了 Income Shares 及分位数收入份额的统计推断基础，为收入分配的分位组分析提供了相应的估计和标准误计算工具。

另一方面，密度比模型为多个总体的联合统计推断提供了半参数方法基础。现有研究已经将 DRM 应用于分位数、一般统计泛函、Gini 指数以及 Lorenz Dominance 等问题，并逐步形成了从分布特征估计到复杂收入分配指标推断的研究体系。

然而，不同统计对象具有不同的数学结构，已有方法不能仅通过更换目标统计量便直接完成迁移。Income Shares 的估计涉及分位数、分位点以下的收入积分以及总体均值，而 Palma Ratio 则进一步包含两个收入份额之间的非线性比值关系。因此，如何在两个总体的密度比模型下构造收入份额估计量，研究其统计性质，并将相关结果应用于 Palma Ratio 的推断，仍需要针对具体估计对象进行系统研究。

基于此，本文拟考虑两个相互关联但分别独立抽样的正值连续收入总体，在密度比模型框架下利用最大经验似然估计联合估计两个总体的收入分布，重点研究多个指定分位点对应的 Income Shares 及其函数的统计推断问题。在此基础上，以 Palma Ratio 为具体研究对象，进一步研究两个总体 Palma Ratio 及其一般光滑函数的估计与统计性质，并通过模拟实验比较半参数估计与完全非参数估计的有限样本表现。

本文的研究重点在于将已有 DRM-MELE 框架应用于 Income Shares 及 Palma Ratio 这一具体统计问题，并针对收入份额的分位数结构及其非线性函数关系开展相应的估计与推断研究，为不同总体之间的收入分配比较提供统计方法支持。

= 研究方案

== 研究目标

本文拟研究密度比模型（Density Ratio Model，DRM）下两个独立正值连续总体的收入份额（Income Shares）及其函数的半参数统计推断问题。传统非参数方法通常分别利用各总体的样本信息进行估计，而 DRM 能够通过刻画总体间的密度比关系，实现多个总体样本信息的联合利用。本文拟基于最大经验似然估计（Maximum Empirical Likelihood Estimation，MELE），建立多个指定分位点下 Income Shares 的联合估计与统计推断框架。

在此基础上，研究 Income Shares 的联合渐近性质及其函数推广，以 Palma Ratio 为重点应用对象，利用 Delta Method 建立相关函数统计量的渐近推断方法，进一步实现标准误估计、置信区间构造和假设检验。通过 Monte Carlo 模拟实验，将 DRM-MELE 与独立经验分布估计（EMP）进行比较，考察两种方法在点估计、区间估计和假设检验方面的有限样本表现，分析利用总体间密度比关系进行联合估计的实际效果及其适用条件。

== 研究内容和研究框架

本文以两个满足密度比模型的独立正值连续总体为研究对象，以指定分位点下的 Income Shares 为基础统计对象，以 Palma Ratio 为重点应用对象，围绕收入份额的联合估计、函数统计推断和有限样本表现开展研究。

针对两个总体之间存在密度比关系的情形，利用 MELE 联合估计总体收入分布，构造指定分位点下的 Income Shares 估计量。重点考察两个总体在 $p=0.4$ 和 $p=0.9$ 处的四个收入份额，研究其点估计、联合渐近分布及方差—协方差结构，并据此构造标准误和置信区间。

在收入份额联合统计推断的基础上，将 Palma Ratio 表示为 Income Shares 的函数：

$
  "PR"_i = frac(1 - S_i(0.9), S_i(0.4)), quad i = 0, 1.
$

利用 Delta Method 推导两个总体 Palma Ratio 及其函数的渐近分布，进一步研究其标准误、置信区间，以及两个总体 Palma Ratio 差异的假设检验。

通过 Monte Carlo 模拟比较 DRM-MELE 与 EMP 的有限样本表现，评价 Income Shares、Palma Ratio 及相关函数统计量的点估计精度、置信区间表现和假设检验效果，考察不同分布设定和样本规模下方法表现的变化。

== 研究思路

本文采用半参数建模、最大经验似然估计、渐近统计推断与 Monte Carlo 模拟相结合的研究思路。

设两个独立抽样的总体收入分布分别为 $F_0$ 和 $F_1$，假设其满足密度比模型：

$
  dif F_1(x) = exp(alpha + bold(beta)^T bold(q)(x)) dif F_0(x),
$

其中，$F_0$ 为未知基准分布，$bold(q)(x)$ 为预先指定的基函数向量。利用两个总体的联合样本，通过 MELE 估计密度比参数及基准分布，进而得到两个总体的收入分布估计量。

基于联合估计的收入分布，构造指定分位点下的 Income Shares，推导其渐近线性表示和联合渐近分布，并研究相应方差—协方差矩阵的一致估计方法，为标准误及置信区间构造提供依据。

将 Palma Ratio 及其相关函数表示为 Income Shares 的光滑函数，利用多元 Delta Method 推导其渐近分布，构造相应的置信区间及 Wald 型假设检验方法。

在数值验证方面，采用满足 DRM 的数据生成机制开展 Monte Carlo 模拟，通过重复抽样比较 DRM-MELE 与 EMP 在不同样本规模和分布设定下的表现，并结合 Bias、Standard Deviation（SD）、Mean Squared Error（MSE）、Coverage Probability（CP）、Average Length（AL）及检验功效等指标评价估计与推断效果。

== 研究的重点和难点及拟采取的措施

Income Shares 同时依赖分位数、收入积分和总体均值，多个分位点下的估计量之间也存在相关性。如何推导多个收入份额估计量的联合渐近表示，并建立相应的方差—协方差结构，是本文的核心理论问题。拟结合 DRM-MELE 的渐近理论与 Income Shares 的统计结构，推导联合渐近分布及协方差矩阵的一致估计方法。

Palma Ratio 是由两个收入份额构成的非线性比率，其估计精度受到分子、分母及二者协方差的共同影响。如何利用 Income Shares 的联合渐近性质建立 Palma Ratio 及其函数的统计推断，是研究中的另一项重点。拟通过 Delta Method 建立相应的函数渐近理论，并据此构造置信区间和假设检验。

DRM-MELE 的估计效果依赖于密度比模型设定的合理性，且渐近理论的有限样本表现可能受到样本规模和分布形态的影响。拟优先采用理论上严格满足 DRM 的分布组合开展基准模拟，并通过不同样本规模下的重复实验，分析模型设定与有限样本因素对估计结果的影响，避免将模型失配造成的结果与方法本身的统计性质混为一谈。

== 可行性分析

本文研究具有一定的理论基础、方法参考和前期计算积累，整体研究具备可行性。

理论方面，已有研究为本文提供了较为充分的方法参考。Beach and Davidson（1983，2025）建立了 Lorenz Curve、Income Shares 及分位数收入份额的分布自由统计推断基础；Chen and Liu（2013）研究了 DRM 下多总体分位数估计；Yuan、Wang、Lin and Li（2022）以及 Yuan、Li and Wu（2023）进一步将 DRM-MELE 应用于一般统计泛函和 Gini 指数；Zhuang et al.（2026）则将 DRM 拓展至 Lorenz Dominance 检验。这些研究为本文开展多总体收入份额估计及其函数推断提供了理论参考。

方法方面，本文拟在已有 DRM 和 MELE 理论框架下，将研究对象拓展至指定分位点的 Income Shares，并利用 Delta Method 研究 Palma Ratio 及其函数。相关模型、估计方法和渐近推断工具均有现有文献可以借鉴，研究路径较为明确。

前期工作方面，已经围绕两个正值连续总体建立初步模拟框架，采用满足密度比模型的分布组合，开展不同样本规模下 DRM-MELE 与 EMP 的初步比较，并对 Income Shares 和 Palma Ratio 的点估计表现进行了考察。后续将在完善点估计模拟的基础上，进一步开展联合渐近理论推导及区间估计、假设检验的模拟验证。

计算方面，DRM-MELE 估计、分位数计算、Income Shares 构造及 Delta Method 均可通过数值计算实现。Monte Carlo 模拟能够在总体分布已知的条件下获得真实参数，为 Bias、MSE、Coverage Probability 和检验功效等指标的计算提供基础。通过模块化编程，可以实现数据生成、模型估计、统计量计算及结果汇总，提高模拟实验的可重复性。

实际应用方面，Income Shares 和 Palma Ratio 均是收入分配研究中具有直接经济含义的统计指标，能够用于比较不同总体的收入分布结构及其两端差异。后续可结合具有可比收入定义的公开微观收入数据，开展示例性应用，进一步展示 DRM-MELE 在实际收入分配统计中的使用价值。具体数据来源、收入变量口径及总体划分方式将结合研究需要进一步确定。

= 论文提纲

本文拟围绕密度比模型下两个总体的 Income Shares 及 Palma Ratio 的半参数统计推断展开研究，全文拟分为七章。

第一章 绪论。介绍收入分配测度的研究背景与意义，梳理相关研究的发展脉络，明确本文的研究问题、研究目标、研究方法及可能贡献。

第二章 文献综述与理论基础。梳理 Income Shares、Palma Ratio、收入分配统计推断及密度比模型相关研究，介绍 DRM 与 MELE 的基本理论，为后续估计方法和统计推断提供理论依据。

第三章 密度比模型下 Income Shares 的联合估计。建立两个独立正值连续总体的密度比模型，介绍最大经验似然估计方法，构造两个总体在指定分位点下的 Income Shares 估计量，并与非参数经验估计方法进行比较。

第四章 Income Shares 与 Palma Ratio 的联合统计推断。研究多个 Income Shares 估计量的联合渐近性质及方差—协方差结构，利用 Delta Method 推导两个总体 Palma Ratio 及其一般光滑函数的渐近分布，构造相应的置信区间和假设检验方法，并考察相关估计量的渐近效率。

第五章 Monte Carlo 模拟实验。设计满足密度比模型的数据生成过程，在不同分布设定和样本规模下开展模拟实验，比较 DRM-MELE 与 EMP 在点估计、区间估计和假设检验方面的表现，并进行必要的稳健性分析。

第六章 真实数据实证应用。搜集具有可比性的实际收入数据，介绍数据来源、样本特征及变量处理过程，应用 DRM-MELE 估计两个总体的 Income Shares 和 Palma Ratios，并与非参数估计结果进行比较，分析总体间收入分配结构及其两端差异，开展相应的统计推断和模型适用性分析。

第七章 结论与展望。总结本文的主要理论结果、模拟实验发现和实证分析结论，讨论研究方法的适用条件与局限，并提出后续研究方向。

= 预期进度

本文预计于2028年6月完成学位论文，拟按照理论研究、模拟实验、实际数据应用和论文撰写的顺序推进。

#block[
  #set text(size: 10.5pt)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  #table(
    columns: (58pt, 99pt, 1fr),
    align: (center + horizon, center + horizon, left + horizon),
    inset: (x: 6pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*阶段*], [*时间*], [*主要工作*]),
    [第一阶段], [2026.12—2027.03], [完善 DRM-MELE 估计方法，推进 Income Shares 点估计性质及联合渐近理论推导，完善现有点估计模拟实验。],
    [第二阶段], [2027.03—2027.06], [完成 Income Shares 联合统计推断及 Palma Ratio 函数推断的理论分析，研究方差估计、置信区间和假设检验方法。],
    [第三阶段], [2027.06—2027.09], [完善 Monte Carlo 模拟实验，比较 DRM-MELE 与 EMP 的点估计、区间估计和假设检验表现，开展稳健性分析。],
    [第四阶段], [2027.07—2027.10], [搜集和筛选实际收入数据，核查数据可比性、收入变量定义及 DRM 模型适用条件，完成数据整理。],
    [第五阶段], [2027.10—2028.03], [开展真实数据实证应用，完成论文主体章节初稿，整合理论推导、模拟结果和实证分析。],
    [第六阶段], [2028.03—2028.06], [根据导师意见修改论文，完善理论证明和实证分析，完成学位论文定稿及答辩准备。],
  )
]

#pagebreak()
= 参考文献

+ PALMA J G. Homogeneous Middles vs. Heterogeneous Tails, and the End of the ‘Inverted-U’: It's All About the Share of the Rich[J]. Development and Change, 2011, 42(1): 87-153. DOI: 10.1111/j.1467-7660.2011.01694.x.

+ COBHAM A, SUMNER A. Is It All About the Tails? The Palma Measure of Income Inequality[R]. Center for Global Development Working Paper No. 343, 2013.

+ COBHAM A, SCHLÖGL L, SUMNER A. Inequality and the Tails: The Palma Proposition and Ratio[J]. Global Policy, 2016, 7(1): 25-36. DOI: 10.1111/1758-5899.12320.

+ BEACH C M, DAVIDSON R. Distribution-Free Statistical Inference with Lorenz Curves and Income Shares[J]. The Review of Economic Studies, 1983, 50(4): 723-735. DOI: 10.2307/2297772.

+ BEACH C M, DAVIDSON R. Quantile Means and Quantile Share Standard Errors and a Toolbox of Distributional Statistics[J]. Econometric Reviews, 2025, 44(8): 1166-1185. DOI: 10.1080/07474938.2025.2486993.

+ CHEN J, LIU Y. Quantile and Quantile-Function Estimations under Density Ratio Model[J]. The Annals of Statistics, 2013, 41(3): 1669-1692. DOI: 10.1214/13-AOS1129.

+ YUAN M, LI P, WU C. Semi-parametric Inference on Gini Indices of Two Semi-continuous Populations under Density Ratio Models[J]. The Econometrics Journal, 2023, 26(2): 174-188. DOI: 10.1093/ectj/utac028.

+ ZHUANG W, YANG W, LIAO W, et al. Semiparametric Tests for Lorenz Dominance Based on Density Ratio Model[J]. Journal of Statistical Planning and Inference, 2026, 242: 106361. DOI: 10.1016/j.jspi.2025.106361.

+ Cobham, A., & Sumner, A. (2014). Is Inequality All About the Tails? The Palma Measure of Income Inequality. _Significance_, 11(1).

+ Lorenz, M. O. (1905). Methods of Measuring the Concentration of Wealth. _Publications of the American Statistical Association_, 9(70), 209–219.

+ Yuan, M., Wang, C., Lin, B., & Li, P. (2022). Semiparametric Inference on General Functionals of Two Semicontinuous Populations. _Annals of the Institute of Statistical Mathematics_, 74, 451–472. #link("https://doi.org/10.1007/s10463-021-00804-4")[DOI]
