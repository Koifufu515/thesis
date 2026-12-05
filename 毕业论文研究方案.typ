// 复用《厦大毕业论文模板.typ》的正文版心、字体、段落及标题样式。
#set document(title: "密度比模型下两总体收入份额与帕尔马比率的半参数统计推断")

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
#show math.equation.where(block: true): set block(breakable: false)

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

= 密度比模型下两总体收入份额与帕尔马比率的半参数统计推断

== 1. 研究背景与问题

本文研究两个相关总体的收入份额（Income Share）与帕尔马比率（Palma Ratio）。帕尔马比率等于最高收入 10% 人群的收入份额除以最低收入 40% 人群的收入份额，反映收入分布两端的相对集中程度。

Yuan、Li 和 Wu（2023）利用密度比模型和最大经验似然估计，共同拟合两个总体的分布，再对两个基尼系数及其一般光滑函数进行推断。

本文从两组独立样本出发，重点推导最低 40% 和最低 90% 的累计收入份额如何共同波动，再据此建立两个总体的帕尔马比率及其光滑函数的推断方法。

== 2. 密度比模型

设 $F_0$ 与 $F_1$ 分别为两个总体的收入分布函数。第 $i$ 组内观测 $X_(i j)$ 独立同分布于 $F_i$，其中 $i=0,1$，$j=1,dots,n_i$，两组样本相互独立。本文考虑正值收入，即 $X_(i j)>0$，总样本量为 $n=n_0+n_1$。假设两个总体满足
$
  dif F_1 (x)=exp(bold(theta)^top Q(x)) dif F_0 (x),
  quad Q(x)=(1,q(x)^top)^top.
$
其中，$q(x)$ 为预先指定的基函数，$bold(theta)$ 为未知参数，$F_0$ 为未知基准分布。通过密度比关系，两组样本可以共享分布信息。

== 3. 收入份额的定义与估计

总体 $i$ 中最低收入 $p$ 比例人群的累计收入份额为
$
  S_i (p)=frac(integral_0^p F_i^(-1)(u) dif u, mu_i),
  quad mu_i=integral x dif F_i (x), quad 0<p<1.
$
其中，$F_i^(-1)(u)$ 为总体分位数，$mu_i$ 为总体平均收入。最低 40%、中间 50% 和最高 10% 人群的收入份额分别为 $S_i (0.4)$、$S_i (0.9)-S_i (0.4)$ 和 $1-S_i (0.9)$。

估计时，先合并两组样本，在各观测点 $X_(k j)$ 上赋予基准概率质量 $p_(k j)>=0$，并满足两组概率归一化约束：
$
  sum_(k=0)^1 sum_(j=1)^(n_k) p_(k j)=1, quad
  sum_(k=0)^1 sum_(j=1)^(n_k) p_(k j)
  exp(bold(theta)^top Q(X_(k j)))=1.
$
在上述约束下最大化经验似然，*共同估计密度比参数和基准概率质量*。由同一次拟合得到
$
  hat(F)_0 (x) &= sum_(k=0)^1 sum_(j=1)^(n_k) hat(p)_(k j) I(X_(k j)<=x), \
  hat(F)_1 (x) &= sum_(k=0)^1 sum_(j=1)^(n_k) hat(p)_(k j)
  exp(hat(bold(theta))^top Q(X_(k j))) I(X_(k j)<=x),
$
其中，$I(dot)$ 为示性函数。将两个估计分布分别代入收入份额公式，得到
$
  hat(S)_i (p)=frac(integral_0^p hat(F)_i^(-1)(u) dif u, integral x dif hat(F)_i (x)).
$
四个份额逐项计算，均由同一次拟合得到的两个分布估计导出。

== 4. 收入份额的联合渐近分布

记 $bold(S)=(S_0 (0.4),S_0 (0.9),S_1 (0.4),S_1 (0.9))^top$，$hat(bold(S))$ 由四个对应的估计量组成。在密度比模型正确设定及适当正则条件下，拟建立
$
  sqrt(n)(hat(bold(S))-bold(S)) arrow.r^d N_4(bold(0),Sigma_S).
$
将结合密度比模型下分布估计量的渐近展开，推导固定分位点处收入份额的线性表示，并建立可计算的协方差估计。$Sigma_S$ 包含*同一总体不同分位点之间的协方差*，以及*两个总体因共享样本信息产生的交叉协方差*。

== 5. 帕尔马比率及其光滑函数的推断

对第 $i$ 个总体，帕尔马比率及其估计量分别为
$
  "PR"_i=frac(1-S_i (0.9),S_i (0.4)), quad
  hat("PR")_i=frac(1-hat(S)_i (0.9),hat(S)_i (0.4)), quad i=0,1.
$
记 $bold("PR")=("PR"_0,"PR"_1)^top=g(bold(S))$。当两组最低 40% 的收入份额均为正时，$g$ 连续可微。根据四个收入份额的联合渐近分布，拟用多元德尔塔方法得到
$
  sqrt(n)(hat(bold("PR"))-bold("PR")) arrow.r^d N_2(bold(0),Sigma_"PR"), quad
  Sigma_"PR"=J_g Sigma_S J_g^top,
$
其中，$J_g$ 是 $g$ 在 $bold(S)$ 处的雅可比矩阵。进一步，对任意在真值处连续可微的二元标量函数 $phi$，有
$
  sqrt(n)[phi(hat("PR")_0,hat("PR")_1)-phi("PR"_0,"PR"_1)]
  arrow.r^d N(0,sigma_phi^2), quad
  sigma_phi^2=nabla phi^top Sigma_"PR" nabla phi,
$
其中，梯度在 $( "PR"_0,"PR"_1 )$ 处计算。渐近方差为正且可一致估计时，可构造相应的沃尔德型置信区间和检验。

例如，取 $phi(a,b)=b-a$，即可对总体间差值 $Delta_"PR"="PR"_1-"PR"_0$ 构造置信区间，并检验 $H_0:"PR"_0="PR"_1$。
