// 复用《厦大毕业论文模板.typ》的正文版心、字体、段落及标题样式。
#set document(title: "密度比模型下的收入份额与帕尔马比率点估计")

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

#let tbl(widths, ..cells) = align(center, block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(size: 10.5pt)
  #table(columns: widths, inset: (x: 5pt, y: 6pt), align: center + horizon,
    stroke: none, table.hline(stroke: 0.85pt),
    ..cells.pos(), table.hline(stroke: 0.85pt))
])
#let chart(path, label) = block(breakable: false, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(path, width: 98%))
  #align(center, text(size: 10.5pt, label))
]

= 密度比模型下的收入份额与帕尔马比率点估计

== 一、研究问题与估计对象

本文从两个总体分别抽取独立样本，比较经验分布估计（EMP）与密度比模型下的最大经验似然估计（DRM-MELE）。EMP 分别估计两个总体的分布，DRM-MELE 利用两个总体之间的分布关系，在合并样本上为两个总体拟合各自的经验分布。本阶段的问题是：*密度比模型正确设定时，共享分布信息能否提高收入份额与帕尔马比率的有限样本点估计精度？*

设 $Q_g(u)$ 为总体 $g$ 的收入分位数函数。收入最低的 $p$ 比例人口的累计收入份额为
$
  S_g(p)=frac(integral_0^p Q_g(u) dif u, integral_0^1 Q_g(u) dif u),
  quad g in {0,1}, quad p in {0.4,0.9}.
$
分母为总体平均收入。$S_g(0.4)$ 和 $S_g(0.9)$ 分别表示最低收入 40% 和 90% 人口的收入份额，因此最高收入 10% 的份额为 $1-S_g(0.9)$。两组的帕尔马比率分别为
$
  "PR"_g=frac(1-S_g(0.9), S_g(0.4)), quad g in {0,1}.
$

== 二、模型与数据生成机制

对正值收入，假设 $f_1(x)/f_0(x)=exp(alpha+beta q(x))$。实验采用 Yuan、Li 和 Wu（2023）在线附录第 S.6 节中的两种无零值设定。
#tbl((1fr, 1fr, 1fr, 1fr),
  [*场景*], [*总体 0*], [*总体 1*], [*基函数*],
  table.hline(stroke: 0.5pt),
  [卡方], [$chi^2(3)$], [$chi^2(4)$], [$log x$],
  [指数], [Exp(0.5)], [Exp(1)], [$x$],
)
卡方密度的公共指数项相消，指数密度的参数采用率参数。两种解析密度比分别为
$
  frac(Gamma(3/2), sqrt(2) Gamma(2)) x^(1/2),
  quad 2 exp(-0.5x).
$
取对数可见，卡方场景的 $log x$ 系数为 $0.5$，指数场景的 $x$ 系数为 $-0.5$。两个生成机制都满足指定的密度比模型。

#pagebreak()
== 三、估计步骤与模拟设计

EMP 在各自样本上构造等权经验分布。DRM-MELE 合并两个样本，记第 $j$ 个合并观测的对数密度比为 $eta_j=alpha+beta q(x_j)$，$d_j$ 为总体 1 的指示量。对数经验似然的正值部分为 $sum_j log p_j+sum_j d_j eta_j$，其中基准质量和倾斜质量满足 $sum_j p_j=1$ 与 $sum_j p_j exp(eta_j)=1$。令 $rho=n_1/(n_0+n_1)$，$h_j=1-rho+rho exp(eta_j)$。最大化对偶对数似然 $sum_j (d_j eta_j-log h_j)$ 后，两组经验分布的概率权重为
$
  hat(w)_(0j)=frac(1,(n_0+n_1)hat(h)_j),
  quad hat(w)_(1j)=exp(hat(eta)_j)hat(w)_(0j).
$
两种方法使用相同的收入指标计算。将收入按升序排列，分位点 $p$ 若落在某条观测的权重区间内，只计入达到 $p$ 所需的那部分权重。由此积分得到四个收入份额，再代入各自总体的帕尔马比率公式。

每种分布各取 $(n_0,n_1)=(100,100)$ 和 $(300,300)$，每个场景重复 2,000 次，共 *8,000 次有效比较*。每次生成两组独立样本，EMP 与 DRM-MELE 共用该次样本。评价指标为有符号偏差（Bias）、蒙特卡洛标准差（SD）、均方误差（MSE）和相对效率（RE）。记重复次数为 $R$。用 $R-1$ 作 SD 的方差分母时，有
$
  "MSE"="Bias"^2+frac(R-1,R)"SD"^2,
  quad "RE"=frac("MSE"("EMP"),"MSE"("DRM-MELE")).
$
当 RE 大于 1 时，DRM-MELE 的 MSE 更小。

== 四、数值核验

*基础估计。* 以李老师论文的无零值 Gini 场景复现为独立检查。原文和复现的 MSE 排序一致，部分表格数值有差异。在共同样本上，独立求解器与现有实现的逐点权重最大差约为 $2.18 times 10^(-14)$，Gini 估计最大差约为 $9.73 times 10^(-13)$。

*收入指标与边界。* 两种分位数积分实现、三种理论真值算法以及两组比率公式均已交叉核对。统一权重归一化后，40 项固定样本与输入检查全部通过。原 CSV 保存逐次估计值，未保存逐次收入及完整权重。依据保存的份额重算比率与汇总指标，结果一致。归一化容差的影响上界也小于本轮各项方法排序差距。

#pagebreak()
== 五、点估计结果

*全部 24 项比较中，DRM-MELE 的 SD 与 MSE 都更小*，RE 介于 1.064–3.168。卡方场景中，$S_0(0.9)$ 的 MSE 降幅最大，两个样本量下均约下降 58%。指数场景中，$S_1(0.9)$ 的 MSE 约下降 66%–68%，而 $S_0(0.9)$ 约下降 6%。

绝对偏差在 *16 项下降、8 项上升*。两种方法的全部比较见图 1 至图 4。表中列出绝对偏差上升的对象。
#tbl((1.1fr, 0.8fr, 2.5fr),
  [*场景*], [*每组样本量*], [*DRM-MELE 绝对偏差较大的对象*],
  table.hline(stroke: 0.5pt),
  [卡方], [100], [无],
  [卡方], [300], [$S_0(0.4)$、$"PR"_0$],
  [指数], [100], [$S_0(0.4)$、$S_0(0.9)$、$"PR"_0$],
  [指数], [300], [$S_0(0.9)$、$"PR"_0$、$"PR"_1$],
)

=== 指数场景每组 100 时的帕尔马比率

该场景总体 0 的帕尔马比率真值为 3.532002。在 DRM-MELE 下，底部 40% 与底部 90% 的份额均值偏高更多，分别抬高分母与压低分子。同时，逐次取比率带来的正向补偿较小，使最终估计的负偏差更大。
#tbl((1.2fr, 1fr, 1fr, 1fr),
  [*方法*], [*Bias*], [*SD*], [*MSE*],
  table.hline(stroke: 0.5pt),
  [EMP], [−0.02972], [0.71445], [0.51107],
  [DRM-MELE], [−0.07750], [0.59792], [0.36333],
)
偏差平方增加 0.00512，经验方差下降 0.15286，净 MSE 下降约 28.9%。这说明该项的精度收益来自*估计波动下降*。

== 六、阶段结论与讨论事项

在本轮两个正确设定的模型和两个样本量下，DRM-MELE 改善了六个收入指标的均方误差表现，同时部分指标的绝对偏差有所增大。后续拟与导师讨论理论推导、模拟扩展和实证应用的安排。

#pagebreak()
== 比较图表

#chart("../../模拟实验/results/bias_comparison.png", [图 1　四个场景的有符号偏差])
#v(8pt)
#chart("../../模拟实验/results/sd_comparison.png", [图 2　四个场景的蒙特卡洛标准差])

#pagebreak()
== 比较图表

#chart("../../模拟实验/results/mse_comparison.png", [图 3　四个场景的均方误差])
#v(8pt)
#chart("../../模拟实验/results/relative_efficiency.png", [图 4　相对效率，虚线为 RE = 1])

#align(center, text(size: 9.5pt)[数据来源　冻结的第一轮点估计模拟，正式汇总 point_summary.csv])
