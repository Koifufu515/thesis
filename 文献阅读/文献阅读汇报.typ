// 复用《厦大毕业论文模板.typ》的正文版心、字体、段落及标题样式。
#set document(title: "文献阅读汇报：密度比模型下半连续总体不平等指数的统计推断")

#let song = ("Times New Roman", "SimSun", "Songti SC")
#let hei = ("Arial", "SimHei", "Heiti SC")
#let kai = ("Times New Roman", "KaiTi", "Kaiti SC")
#let margins = (top: 30mm, bottom: 25.4mm, x: 31.7mm)

#set text(font: song, size: 12pt, lang: "zh", region: "CN")
#set page(paper: "a4", margin: margins, numbering: "1", number-align: center + bottom)
#set par(justify: true, leading: 0.5em, spacing: 0.75em,
  first-line-indent: (amount: 2em, all: true))
#show par: set text(top-edge: 0.8em, bottom-edge: -0.2em)
#show strong: set text(font: ("Times New Roman", "SimHei", "Heiti SC"))
#show list: set par(first-line-indent: 0pt)
#show enum: set par(first-line-indent: 0pt)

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

= 一、Semi-parametric inference on Gini indices of two semi-continuous populations under density ratio models

== 1. 研究背景与问题

Gini 指数广泛用于衡量收入、财富和医疗支出等变量的不平等程度。现有非参数方法能够分别估计两个总体的 Gini 指数及其差值，但没有充分利用两个总体之间可能存在的分布联系，因而可能损失统计效率。

同时，实际数据经常具有半连续特征：一部分观测值集中在零点，其余观测值服从右偏的正值连续分布。例如，部分患者没有住院费用，其余患者的医疗支出则呈现明显的右偏分布。

针对上述问题，文章研究在两个总体分别抽取独立样本的条件下，如何通过密度比模型（DRM）刻画两个总体正值分布之间的关系，进而*联合估计各自的 Gini 指数及其差值*，并建立相应的统计推断方法。

== 2. 模型设定与估计方法

作者首先使用*零值点质量与正值连续分布的混合模型*刻画半连续总体：
$
  F_i (x) = nu_i I(x >= 0) + (1 - nu_i) I(x > 0) G_i (x).
$
其中，$nu_i$ 表示总体 $i$ 的零值比例，$G_i (x)$ 表示正值部分的条件分布函数。

随后，作者引入*密度比模型（Density Ratio Model, DRM）*，建立两个总体正值分布之间的关系：
$
  dif G_1 (x) = exp(theta^top Q(x)) dif G_0 (x).
$
其中，$G_0$ 为未知基准分布，$theta$ 为待估参数，$Q(x)$ 为预先指定的基函数。该模型允许基准分布保持完全未知，通过两个总体之间的密度比关系实现信息共享。

例如，$q(x)=log(x)$ 时，DRM 可以涵盖不同自由度的卡方分布；$q(x)=x$ 时，可以涵盖不同率参数的指数分布。

在估计方面，作者采用*最大经验似然估计*（Maximum Empirical Likelihood Estimation, MELE）。首先，根据各总体中零值观测的样本比例，分别估计混合分布中的零值概率。对于正值部分，将两个总体的观测合并，以合并样本上的经验概率质量构造基准分布 $G_0$，并根据 DRM 将另一总体的分布 $G_1$ 表示为基准分布经过指数倾斜后的形式。在此基础上，通过最大化满足 DRM 约束的经验似然函数，*联合估计密度比参数和基准分布的经验概率质量*，进而得到两个总体的分布估计。最后，将估计得到的零值比例和正值分布代入 Gini 指数的等价表达式，得到两个总体的 Gini 指数及其差值的估计量。

== 3. 渐近理论与统计推断

文章通过 U-statistics 和 V-statistics 的相关理论推导估计量的渐近性质。

定理 2.1 证明了存在零值时，两个 Gini 指数的 MELE 具有*联合渐近正态性*。

定理 2.2 将这一结果推广到不存在零值的情况。

定理 2.3 进一步比较 DRM 估计与完全非参数估计的渐近方差，证明：
$
  Sigma_"non" - Sigma succ.eq 0.
$
即在模型及正则条件成立时，DRM 估计量的*渐近方差矩阵不大于非参数估计量*，说明联合利用两个总体的信息能够提高估计效率。

定理 2.4 将推断对象推广到*两个 Gini 指数的一般光滑函数*：
$
  phi(G_0, G_1).
$
通过 Delta Method，作者进一步构造 Wald 型置信区间和假设检验，实现对单个总体 Gini 指数及两个总体 Gini 指数差值的统计推断。

== 4. 模拟实验

模拟实验设置两类数据生成过程：两个总体分别服从不同自由度的卡方分布，以及不同率参数的指数分布。对应地，选择 $q(x)=log(x)$ 和 $q(x)=x$，保证 DRM 正确设定。作者将 MELE 与非参数估计（EMP）及 Jackknife Empirical Likelihood（JEL）进行比较。

结果显示，MELE 在各模拟情形下均取得较小的均方误差，尤其在*两个 Gini 指数差值的估计中优势更加明显*；其置信区间在覆盖率与平均长度方面表现较好，假设检验的第一类错误率接近设定显著性水平，检验功效也优于对比方法。

== 5. 文章贡献与主要认识

文章建立了两个半连续总体 Gini 指数及其差值的*半参数统计推断框架*，将零值混合分布、密度比模型和最大经验似然估计结合起来。在理论推导方面，作者利用 U-statistics 和 V-statistics 的相关理论，处理 Gini 指数中涉及的成对观测及二重积分结构，证明 MELE 具有联合渐近正态性，并进一步推导其渐近方差。通过与完全非参数估计进行比较，作者证明了 DRM 估计量具有*渐近效率优势*，并据此构造 Wald 型置信区间和假设检验。

阅读后对该方法的核心认识是：DRM 通过建立两个总体正值分布之间的联系，使两个样本能够*共享分布信息*；MELE 利用这一结构完成*联合估计*；U-statistics 和 V-statistics 则为估计量的*渐近性质推导*提供理论工具。

= 二、Is inequality all about the tails? The Palma measure of income inequality

文章讨论传统 Gini 指数在收入不平等政策分析中的局限。Gini 能够概括总体收入分布的不平等程度，但难以直接判断收入差异主要发生在分布的哪个位置。作者引用 Palma 的经验观察：不同国家中间 50% 人口（第 5 至第 9 收入十分位组）获得的国民收入份额相对稳定，约为 50%，*国家间收入分配差异主要体现在顶部 10% 与底部 40% 之间*。

据此，作者介绍 Palma Ratio：
$
  upright(P R) = S_(90-100) / S_(0-40).
$
该指标直接衡量*最高收入 10% 人口与最低收入 40% 人口的收入份额之比*。文章通过洪都拉斯和摩洛哥的案例说明，即使两个国家的中间 50% 收入份额相近，两端的收入分配仍可能存在明显差异。

作者强调，Palma 的主要优势在于直观性和政策可解释性，能够直接反映收入分配两端的集中程度。但该指标*无法反映各收入组内部的分配变化*，因此更适合作为收入集中度指标，与 Gini 等指标结合使用。

= 三、Inequality and the Tails: The Palma Proposition and Ratio

文章进一步检验 Palma Proposition 的经验稳健性，重点考察中间 50% 人口的收入份额是否在不同国家和不同时期具有相对稳定性。

作者使用世界银行和 PovcalNet 的收入及消费分布数据，选取接近 1990 年和 2012 年的观测，覆盖 141 个国家，并分别考察跨国家差异和国家内部的时间变化。

研究发现，在 1990 年和 2012 年的合并样本中，中间 50% 人口的*平均收入份额为 52%，变异系数（CV）仅为 0.08*；顶部 10% 和底部 40% 的变异系数分别为 0.26 和 0.27。在国家内部的时间比较中，中间 50% 的收入份额*平均变化仅为 0.27 个百分点*，表现出更强的时间稳定性。
