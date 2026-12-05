#set document(title: "密度比模型下两个半连续总体基尼系数的半参数推断", author: ("Meng Yuan", "Pengfei Li", "Changbao Wu"))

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


#heading(outlined: false, bookmarked: false)[学习目录] <reading-toc>

#outline(title: none, depth: 2, indent: auto)

#pagebreak()

#set par(justify: true, first-line-indent: (amount: 2em, all: true))
#show heading: set par(first-line-indent: 0pt, justify: false)
#show figure.caption: set par(first-line-indent: 0pt, justify: false)
#show list: set par(first-line-indent: 0pt)
#show enum: set par(first-line-indent: 0pt)


#let eq(id, body) = {
  show math.equation: set math.equation(numbering: _ => "(" + id + ")")
  body
}
#let original = "参考资料/参考文献/Semi-parametric inference on Gini indices of two semi-continuous populations under density ratio models.pdf"
#let appendix = "参考资料/参考文献/utac028_online_appendix.pdf"

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 20pt, weight: "bold", fill: accent)[密度比模型下两个半连续总体基尼系数的半参数推断]
  
  Meng Yuan、Pengfei Li、Changbao Wu
  
  _The Econometrics Journal_（2023），26 卷，174–188 页
  
  DOI：#link("https://doi.org/10.1093/ectj/utac028")[10.1093/ectj/utac028]
]

#block[
  #set par(first-line-indent: 0pt)
  作者通信地址：加拿大安大略省滑铁卢市 University Avenue West 200 号，N2L 3G1。通信邮箱：#link("mailto:pengfei.li@uwaterloo.ca", "pengfei.li@uwaterloo.ca")。2022 年 2 月 2 日收到初稿，2022 年 5 月 18 日接受终稿。
  
  阅读用中文译稿。原文中的 $G_i (x)$ 表示正值成分的分布函数，$cal(G)_i$ 表示整个总体的基尼系数。#link(original)[英文原文] · #link(appendix)[在线附录]
]

= 摘要

基尼系数是一种常用的不平等度量，广泛应用于社会与经济研究。本文研究两个半连续总体基尼系数的半参数推断。每个总体的分布由两部分混合而成：零点处的离散概率质量，以及连续而偏斜的正值成分。我们用半参数密度比模型连接两个分布的正值成分，提出两个基尼系数及其差的最大经验似然估计量，并研究其渐近性质。借助这些渐近结果，可以为两个基尼系数及其差构造置信区间、进行假设检验。该方法也适用于没有大量零值的情形。理论分析和数值研究表明，所提方法优于若干已有方法。文中用两组真实数据说明方法的应用。

*关键词*　置信区间、经验似然、相等性检验、不平等度量、零值过多的数据。

*JEL 分类号*　C12、C13、C14。

= 1 引言

基尼系数由 Gini（1912）首次提出，常用来衡量总体内部的不平等程度。在经济研究中，它是度量特定总体中个人或家庭的收入或财富不平等的重要指标（Peng，2011；Wang 等，2016）。在预期寿命研究中，它可用于描述生存时间的集中程度，并评估目标人群内部的不平等（Bonetti 等，2009；Lv 等，2017）。基尼系数与洛伦兹曲线（Lorenz，1905）密切相关，后者常用来刻画收入或财富的规模分布。基尼系数等于洛伦兹曲线与 45 度线之间的面积除以 45 度线下方的面积，因此取值在 0 到 1 之间，0 表示完全平等，1 表示极端不平等。

收入和生存时间等研究变量通常用正值连续分布建模。一种重要的应用情形是，存在两个相关的总体，且两个总体中的研究变量都有相当比例的零值。研究者可能希望分别对各总体的基尼系数进行推断，也可能关心两个基尼系数之差。这种情形在实践中相当常见，但已有文献缺少有效率的推断方法。

本文提出两个半连续总体基尼系数的半参数推断方法。具体而言，设从两个相关总体中分别获得独立样本，研究变量 $X$ 服从以下混合模型：
#eq("1.1")[$
  (X_(i 1), ..., X_(i n_i)) tilde F_i (x)
  = nu_i I(x >= 0) + (1-nu_i) I(x > 0) G_i (x), quad i=0,1.
$]
其中，$nu_i$ 是总体 $i$ 中零值的比例，$n_i$ 是第 $i$ 组的样本量，$I(dot)$ 是示性函数，$G_i (dot)$ 是第 $i$ 组正值观测所对应的累积分布函数。对于总体 $i=0,1$，基尼系数等价地定义为（David，1968）
#eq("1.2")[$ cal(G)_i = D_i / (2 mu_i). $]
这里，$D_i = E[abs(X_(i 1)-X_(i 2))]$ 是从总体 $i$ 随机抽取两个单位时，研究变量的绝对差的期望，$mu_i = E[X_(i 1)]$ 是总体均值。本文关心 $cal(G)_0$、$cal(G)_1$ 以及 $cal(G)_0-cal(G)_1$ 的推断。尽管文中以两个总体有大量零值的情形介绍结果，所提方法和理论也适用于没有大量零值的情形，即模型（1.1）中的 $nu_i=0$。同时还可以对两个基尼系数的一般函数进行推断，详见第 2 节。

在家庭收入、财富或国家国内生产总值研究中，只有正值的样本十分常见（Gastwirth，1972；Cowell，2011）。例如，菲律宾统计局 1997 年家庭收入与支出调查中的家庭收入全部为正，详见第 4 节。零值较多、正值成分偏斜的样本则常见于支出和医疗费用研究（Zhou 和 Tu，1999、2000；Zhou 和 Cheng，2008a）。例如，Zhou 和 Cheng（2008a）提供了一组用于评估住院费用的数据，其中多数单纯性高血压患者没有住院，住院费用为零。本文用模型（1.1）统一研究 $nu_i=0$ 和 $nu_i>0$ 两种情形。

许多基尼系数研究使用非参数方法。Hoeffding（1948）、Anand（1983）、Yitzhaki（1991）、Karagiannis 和 Kovacevic（2000）、Ogwang（2000）、Giles（2004）、Modarres 和 Gastwirth（2006）以及 Davidson（2009）等研究了两个基尼系数及其差的点估计和渐近方差估计，详细综述见 Wang 和 Zhao（2016）。Qin 等（2010）与 Peng（2011）用经验似然（EL；Owen，2001）构造置信区间。Wang 等（2016）进一步提出刀切经验似然（JEL）。Peng（2011）与 Wang 和 Zhao（2016）分别用经验似然和刀切经验似然比较独立或相关总体的基尼系数。

完全非参数方法对 $F_i$ 的潜在模型误设具有稳健性，但它们忽略了两组样本的共同特征或两个总体间的联系。已有研究表明，这些信息有助于提高统计推断效率。例如，可以参见对加拿大不同年份生产的木材强度的研究（Chen 和 Liu，2013；Cai 等，2017；Cai 和 Chen，2018），以及利用病例组和对照组的生物标志物进行疾病诊断的研究（Yuan 等，2021）。

为了结合两组样本的信息，同时避免对总体分布施加强参数假设，我们对模型（1.1）中正值观测的分布函数 $G_0$ 和 $G_1$ 建立密度比模型（DRM；Anderson，1979；Qin，2017）。设 $dif G_i$ 为 $G_i$ 的概率密度，密度比模型规定
#eq("1.3")[$
  dif G_1 (x) = exp(alpha + beta^top q(x)) dif G_0 (x)
  = exp(theta^top Q(x)) dif G_0 (x).
$]
其中，$theta=(alpha,beta^top)^top$ 是未知参数向量，$Q(x)=(1,q(x)^top)^top$，$q(x)$ 是预先给定的 $d$ 维非平凡基函数。基准分布 $G_0$ 完全不设定，因此密度比模型可以涵盖基尼系数研究中常用的许多分布（Moothathu，1985、1989、1990）。例如，取 $q(x)=log(x)$ 时，可以涵盖对数尺度上方差相同的两个对数正态分布、尺度参数相同的两个帕累托分布，以及自由度不同的两个卡方分布。取 $q(x)=x$ 时，可以涵盖速率参数不同的两个指数分布。密度比模型与逻辑回归密切相关（Qin 和 Zhang，1997），适用范围比 Cox 比例风险模型更广（Jiang 和 Tu，2012）。

密度比模型已用于许多统计问题，包括分位数和分位数函数估计（Chen 和 Liu，2013；Chen 等，2021；Yuan 等，2021）、受试者工作特征曲线分析（Qin 和 Zhang，2003；Chen 等，2016；Yuan 等，2021）、假设检验（Fokianos 等，2001；Li 和 Qin，2011；Cai 等，2017）以及数据整合（Qin 等，2015；Yuan 等，2021）。近期，这一模型也用于半连续数据。Wang 等（2017、2018）分别构造了检验分布同质性和总体均值相等性的经验似然比（ELR）统计量。Yuan 等（2022）提出了两个半连续总体线性泛函的估计量。据作者所知，已有研究尚未在混合模型（1.1）和密度比模型（1.3）下探讨两个基尼系数及其差的推断。本文旨在弥补这一空缺。

本文首先在模型（1.1）和（1.3）下提出 $cal(G)_0$、$cal(G)_1$ 及其差的最大经验似然估计量（MELE）。利用 U 统计量和 V 统计量的技术，我们推导这些估计量的渐近正态性，并证明其渐近方差小于或等于非参数估计量的渐近方差。由此可构造三个目标量的 Wald 型置信区间，以及检验 $H_0: cal(G)_0=cal(G)_1$ 的 Wald 型统计量。方法和渐近结果适用于 $nu_i=0$ 和 $nu_i>0$ 两种情形。模拟研究和两组真实数据的应用显示了所提方法相对于已有方法的优势。作者用 R 实现了所提方法，以及 Qin 和 Zhang（1997）针对模型（1.3）的拟合优度检验。

第 2 节提出估计量，研究渐近性质，并据此进行区间估计和假设检验。第 3 节总结模拟结果，第 4 节给出两组真实数据的应用，第 5 节讨论结论。详细证明和模拟结果见在线附录。

= 2 主要结果

设 $n_(i 0)$ 和 $n_(i 1)$ 分别表示第 $i$ 组零值和正值观测的随机个数，$n_i=n_(i 0)+n_(i 1)$。不失一般性，假设第 $i$ 组的前 $n_(i 1)$ 个观测 $X_(i 1),...,X_(i n_(i 1))$ 为正值，其余观测为零。总样本量 $n=n_0+n_1$ 是固定的。

== 2.1 两个基尼系数的最大经验似然估计

基于模型（1.1）中的两组样本，完整似然函数为
#eq("2.1")[$
  L_n = product_(i=0)^1 [nu_i^(n_(i 0)) (1-nu_i)^(n_(i 1))
  product_(j=1)^(n_(i 1)) dif G_i (X_(i j))].
$]
其中一部分来自零值观测的计数，另一部分来自正值观测。

根据经验似然原理（Owen，2001），结合密度比模型（1.3），用合并后的正值样本对 $G_0$ 建模：
#eq("2.2")[$
  G_0 (x)=sum_(i=0)^1 sum_(j=1)^(n_(i 1)) p_(i j) I(X_(i j) <= x).
$]
其中，$p_(i j)=dif G_0 (X_(i j))$，$i=0,1$ 且 $j=1,...,n_(i 1)$。结合（1.3），可得
#eq("2.3")[$
  G_1 (x)=sum_(i=0)^1 sum_(j=1)^(n_(i 1)) p_(i j) exp(theta^top Q(X_(i j))) I(X_(i j) <= x).
$]
为保证 $G_0$ 和 $G_1$ 都是分布函数，令 $P$ 为全部 $p_(i j)$ 的集合，要求 $(theta,P) in cal(C)$，其中 $cal(C)$ 由以下约束定义：
$
  p_(i j)>0, quad sum_(i,j) p_(i j)=1, quad
  sum_(i,j) p_(i j) exp(theta^top Q(X_(i j)))=1.
$

令 $nu=(nu_0,nu_1)^top$。将（2.2）和（2.3）代入（2.1）并取对数，得到经验对数似然
#eq("2.4")[$
  tilde(ell)(nu,theta,P)=ell_0 (nu)+tilde(ell)_1 (theta,P),
$]
其中
$
  ell_0 (nu)=sum_(i=0)^1 log[nu_i^(n_(i 0))(1-nu_i)^(n_(i 1))], \
  tilde(ell)_1 (theta,P)=sum_(i=0)^1 sum_(j=1)^(n_(i 1)) log p_(i j)
  +sum_(j=1)^(n_(1 1)) theta^top Q(X_(1 j)).
$
$ell_0 (nu)$ 是零值计数对应的二项对数似然，$tilde(ell)_1 (theta,P)$ 是正值观测对应的经验对数似然。$(nu,theta,P)$ 的最大经验似然估计由在 $cal(C)$ 的约束下最大化 $tilde(ell)$ 得到。

根据（2.4），$nu$ 的估计有显式形式 $hat(nu)=(n_(0 0)/n_0,n_(1 0)/n_1)^top$。$(hat(theta),hat(P))$ 通过在 $cal(C)$ 内最大化 $tilde(ell)_1 (theta,P)$ 得到。按照 Cai 等（2017），$hat(theta)$ 也可通过无约束最大化下列对偶经验对数似然求得：
#eq("2.5")[$
  ell_1 (theta)=-sum_(i=0)^1 sum_(j=1)^(n_(i 1))
  log[1+hat(rho)(exp(theta^top Q(X_(i j)))-1)]
  +sum_(j=1)^(n_(1 1)) theta^top Q(X_(1 j)).
$]
其中，$hat(rho)=n_(1 1)/(n_(0 1)+n_(1 1))$ 是随机变量。求得 $hat(theta)$ 后，各概率质量的估计为
#eq("2.6")[$
  hat(p)_(i j) = 1 / ((n_(0 1)+n_(1 1))[1+hat(rho)(exp(hat(theta)^top Q(X_(i j)))-1)]).
$]
对于 $x>0$，两个正值成分分布函数的估计为
#eq("2.7")[$
  hat(G)_0 (x)=sum_(i,j) hat(p)_(i j) I(X_(i j)<=x), \
  hat(G)_1 (x)=sum_(i,j) hat(p)_(i j) exp(hat(theta)^top Q(X_(i j))) I(X_(i j)<=x).
$]

接下来考虑基尼系数的点估计。在线附录 S.1.1 证明，（1.2）可等价写成
#eq("2.8")[$ cal(G)_i=(2nu_i-1)+(1-nu_i) psi_i/m_i, $]
其中，$m_i=integral_0^infinity x dif G_i (x)$，$psi_i=integral_0^infinity 2 x G_i (x) dif G_i (x)$。利用这一表达式可得
#eq("2.9")[$
  hat(cal(G))_i=(2hat(nu)_i-1)+(1-hat(nu)_i) hat(psi)_i/hat(m)_i, quad i=0,1,
$]
其中，$hat(m)_i=integral_0^infinity x dif hat(G)_i (x)$，$hat(psi)_i=integral_0^infinity 2 x hat(G)_i (x) dif hat(G)_i (x)$。

*注 2.1.* 估计量（2.9）也适用于没有大量零值的情形。此时 $nu=(0,0)$、$n_(i 1)=n_i$，令 $hat(nu)_i=0$，以 $hat(rho)=n_1/(n_0+n_1)$ 代入（2.5）求 $hat(theta)$，即可直接使用（2.6）至（2.9）。

== 2.2 最大经验似然估计量的渐近性质

本节研究 $(hat(cal(G))_0,hat(cal(G))_1)$ 的渐近性质。以 $nu^(ast)$、$theta^(ast)$ 和 $(cal(G)_0^(ast),cal(G)_1^(ast))$ 表示对应的真值。设 $w_i=n_i/n$，定义
$
  Delta^(ast) = sum_(i=0)^1 w_i (1-nu_i^(ast)), quad
  rho^(ast) = w_1 (1-nu_1^(ast)) / Delta^(ast), quad
  omega(x) = exp((theta^(ast))^top Q(x)), \
  h(x)=1+rho^(ast)(omega(x)-1), quad h_1 (x)=rho^(ast) omega(x)/h(x), \
  u_i (x)=(2nu_i^(ast)-1)x+(1-nu_i^(ast))[2(x G_i (x)+integral_x^infinity y dif G_i (y))-psi_i], quad i=0,1, \
  J=mat(-cal(G)_0^(ast)/m_0, 1/m_0, 0, 0; 0, 0, -cal(G)_1^(ast)/m_1, 1/m_1), \
  A_theta=Delta^(ast)(1-rho^(ast)) E_0[h_1 (X) Q(X) Q(X)^top].
$
这里，$E_0$ 表示在 $G_0$ 下取期望，$X$ 是服从 $G_0$ 的随机变量。

本节的渐近结论建立在以下假设上。

*假设 2.1.* 当总样本量 $n$ 趋于无穷时，$n_0/n arrow.r w_0$，其中 $w_0 in (0,1)$ 为某个常数。

*假设 2.2.* $G_0$ 和 $G_1$ 满足真参数为 $theta^(ast)$ 的密度比模型（1.3），且对于 $theta^(ast)$ 某个邻域内的所有 $theta$，有 $integral_0^infinity exp(theta^top Q(x)) dif G_0 (x)<infinity$。

*假设 2.3.* $Q(x)$ 的各分量连续，且在随机意义下线性无关。

*假设 2.4.* 对于 $theta^(ast)$ 某个邻域内的所有 $theta$，$integral_0^infinity x^2 dif G_0 (x)$ 和 $integral_0^infinity x^2 exp(theta^top Q(x)) dif G_0 (x)$ 均存在且有限。

假设 2.1 表示 $n_0$ 和 $n_1$ 以相同的速率趋于无穷。为简化表述，作者用 $w_0=n_0/n$，并将其视为常数。这不影响理论推导。假设 2.2 保证 $Q(X)$ 的矩母函数在所需的邻域存在，从而其各阶矩有限。假设 2.3 是可识别性条件。假设 2.2 至 2.3 蕴含 $A_theta$ 正定，并允许对偶经验对数似然 $ell_1 (theta)$ 作二次近似。假设 2.1 至 2.4 保证可以对两个基尼系数的估计量作线性近似。

*定理 2.1.* 假定 $nu_i^(ast) in (0,1)$（$i=0,1$），且假设 2.1 至 2.4 成立。$n arrow.r infinity$ 时，
$
  sqrt(n) vec(hat(cal(G))_0-cal(G)_0^(ast), hat(cal(G))_1-cal(G)_1^(ast))
  arrow.r N(bold(0),Sigma)
$
依分布收敛。渐近方差–协方差矩阵为
#eq("2.10")[$
  Sigma &= 1/Delta^(ast) J (E_0[(u(X)u(X)^top)/h(X)]+ B/(rho^(ast))^2) J^top \
  &quad + "diag"((nu_0^(ast)(1-cal(G)_0^(ast))^2)/(Delta^(ast)(1-rho^(ast))),
    (nu_1^(ast)(1-cal(G)_1^(ast))^2)/(Delta^(ast) rho^(ast))).
$]
其中
$
  u(x)=(x,u_0 (x),omega(x)x,omega(x)u_0 (x))^top,   tilde(u)_0 (x)=-rho^(ast)(x,u_0 (x))^top,
  quad tilde(u)_1 (x)=(1-rho^(ast))(x,u_1 (x))^top, \
  tilde(u)(x)=(tilde(u)_0 (x)^top,tilde(u)_1 (x)^top)^top, \
  B=E_0[h_1 (X) tilde(u)(X) Q(X)^top] A_theta^(-1)
    E_0[h_1 (X) Q(X) tilde(u)(X)^top].
$
*译注.* 期刊正文第 180 页的 $u(x)$ 第四分量印作 $omega(x)u_0 (x)$，上式照录。按在线附录对两组分量的展开，第四分量对应第 1 组的 $omega(x)u_1 (x)$。复现方差计算时应对照附录。

$nu_i^(ast)$ 位于 $(0,1)$ 内，保证二项对数似然 $ell_0 (nu)$ 具有常规性质，可以作二次近似。沿用定理 2.1 的证明步骤，可对两组都没有过多零值的情形得到类似结论。

*定理 2.2.* 假定假设 2.1 至 2.4 成立。当两组都没有过多零值，即 $nu_i^(ast)=0$（$i=0,1$）时，$sqrt(n)(hat(cal(G))_0-cal(G)_0^(ast))$ 和 $sqrt(n)(hat(cal(G))_1-cal(G)_1^(ast))$ 渐近服从均值为零的二元正态分布，协方差矩阵由（2.10）令 $nu_i^(ast)=0$ 得到。

由于最大经验似然估计利用了更多信息，作者预期它比完全非参数估计更有效。根据基尼系数的表达式（2.8），第 $i$ 组完全非参数估计量为
#eq("2.11")[$
  tilde(cal(G))_i=(2hat(nu)_i-1)+(1-hat(nu)_i) tilde(psi)_i/tilde(m)_i, quad i=0,1,
$]
其中
$
  tilde(m)_i=1/n_(i 1) sum_(j=1)^(n_(i 1)) X_(i j), quad
  tilde(psi)_i=integral_0^infinity 2 x tilde(G)_i (x) dif tilde(G)_i (x).
$
$tilde(G)_i (x)=n_(i 1)^(-1) sum_(j=1)^(n_(i 1)) I(X_(i j)<=x)$ 是第 $i$ 组正值观测的经验分布函数。下面比较两种估计量的渐近方差–协方差矩阵。$Sigma$ 是定理 2.1 给出的最大经验似然估计量的渐近协方差矩阵。

*定理 2.3.* 假定假设 2.1 至 2.4 成立。

(a) 当 $n arrow.r infinity$ 时，非参数估计量满足
$
  sqrt(n) vec(tilde(cal(G))_0-cal(G)_0^(ast),tilde(cal(G))_1-cal(G)_1^(ast))
  arrow.r N(bold(0), Sigma_"non")
$
依分布收敛，其中渐近协方差矩阵为
$
  Sigma_"non" &= J "diag"(
    (E_0[tilde(u)_0 (X) tilde(u)_0 (X)^top])/(Delta^(ast)(rho^(ast))^2 (1-rho^(ast))),
    (E_0[omega(X) tilde(u)_1 (X) tilde(u)_1 (X)^top])/(Delta^(ast) rho^(ast) (1-rho^(ast))^2)
  ) J^top \
  &quad + "diag"(
    (nu_0^(ast)(1-cal(G)_0^(ast))^2)/(Delta^(ast)(1-rho^(ast))),
    (nu_1^(ast)(1-cal(G)_1^(ast))^2)/(Delta^(ast) rho^(ast))
  ).
$
此处将印刷版分母中两处省略星号的 $rho$ 统一写为其极限量 $rho^(ast)$。

(b) 两个渐近协方差矩阵满足
$
  Sigma_"non"-Sigma =
  (J E_0[h_1 (X) D(X) D(X)^top] J^top)/(Delta^(ast)(rho^(ast))^2(1-rho^(ast))) >= 0,
$
其中，对 $x>0$，$D(x)=(D_0 (x)^top,D_1 (x)^top)^top$，且
$
  D_i (x)=tilde(u)_i (x)
  -Delta^(ast)(1-rho^(ast)) E_0[h_1 (X) tilde(u)_i (X) Q(X)^top] A_theta^(-1) Q(x),
  quad i=0,1.
$
$Sigma_"non"-Sigma$ 为半正定矩阵，意味着所提最大经验似然估计量至少与非参数估计量一样有效。模拟结果也印证了这一结论。无论两组是否有过多零值，定理都适用。

== 2.3 基尼系数函数的统计推断

在双样本设定下，可以仅对某一组的基尼系数进行推断，也可以对两组基尼系数的函数（例如二者之差）进行推断。利用定理 2.1 和 2.2，可以得到下面关于一般函数的结论。

*定理 2.4.* 假定定理 2.3 的条件成立。设 $phi$ 为二元光滑函数。当 $n arrow.r infinity$ 时，
$
  sqrt(n)[phi(hat(cal(G))_0,hat(cal(G))_1)-phi(cal(G)_0^(ast),cal(G)_1^(ast))]
  arrow.r N(0,sigma_phi^2)
$
依分布收敛，其中
$
  sigma_phi^2 = g_phi Sigma g_phi^top, quad
  g_phi = ((partial phi(cal(G)_0^(ast),cal(G)_1^(ast)))/(partial cal(G)_0),
  (partial phi(cal(G)_0^(ast),cal(G)_1^(ast)))/(partial cal(G)_1)).
$

由定理 2.3 和 2.4 可知，$sigma_phi^2$ 不大于完全非参数估计量 $phi(tilde(cal(G))_0,tilde(cal(G))_1)$ 的渐近方差。通过密度比模型（1.3）利用两组样本的信息，可以提高对 $phi(cal(G)_0,cal(G)_1)$ 的估计效率或检验功效。

$phi$ 可以表示许多目标量。取 $phi(x_1,x_2)="logit"(x_1)=log(x_1/(1-x_1))$ 时，目标是第一个基尼系数的 logit 变换。取 $phi(x_1,x_2)=x_1-x_2$ 时，目标是两个基尼系数之差。

$sigma_phi^2$ 可以依赖两个基尼系数的真值及 $(nu,theta,P)$。用对应的最大经验似然估计代入，可得一致估计量 $hat(sigma)_phi^2$。结合定理 2.4，有
$
  (sqrt(n)[phi(hat(cal(G))_0,hat(cal(G))_1)-phi(cal(G)_0^(ast),cal(G)_1^(ast))])/hat(sigma)_phi
  arrow.r N(0,1)
$
依分布收敛。该统计量渐近上为枢轴量，可用来为 $phi(cal(G)_0,cal(G)_1)$ 构造置信区间并进行假设检验。

简记 $hat(phi)=phi(hat(cal(G))_0,hat(cal(G))_1)$、$phi=phi(cal(G)_0,cal(G)_1)$。$100(1-tau)$% 的 Wald 型置信区间为
$
  [hat(phi)-z_(tau/2) hat(sigma)_phi/sqrt(n), quad
   hat(phi)+z_(tau/2) hat(sigma)_phi/sqrt(n)].
$
其中，$z_(tau/2)$ 为标准正态分布的 $1-tau/2$ 分位数。以显著性水平 $tau$ 检验 $H_0: phi=0$ 时，若 $abs(sqrt(n) hat(phi)/hat(sigma)_phi)>z_(tau/2)$，则拒绝原假设。

= 3 模拟研究

本节总结模拟研究结果，对比本文半参数方法与已有方法的有限样本表现。研究聚焦三个问题：（a）两个基尼系数及其差的点估计；（b）这三个目标量的置信区间；（c）检验两个总体的基尼系数是否相等。

模拟采用两类分布设定：（i）$G_0$ 与 $G_1$ 是自由度不同的卡方分布；（ii）$G_0$ 与 $G_1$ 是速率参数不同的指数分布。本文的密度比方法用正确指定的基函数实施：卡方设定下取 $q(x)=log(x)$，指数设定下取 $q(x)=x$。

首先考察点估计。比较的方法有（2.11）的非参数估计量、Wang 等（2016）的刀切经验似然估计量和（2.9）的最大经验似然估计量。评价指标为偏差和均方误差（MSE）。在各场景下，三种方法对两个基尼系数的估计偏差均可接受。零值比例较大时，本文估计量在偏差方面有明显优势。非参数估计量与刀切经验似然估计量的均方误差相近，本文提出的估计量在各场景中均具有最小的均方误差，与定理 2.3 一致。估计基尼系数差时，这一优势更明显。本文估计量的偏差通常最小，其均方误差明显低于另外两种估计量。

接着考察置信区间。对比方法有 Qin 等（2010）的非参数置信区间和经验似然比置信区间，以及 Wang 等（2016）和 Wang 与 Zhao（2016）的刀切经验似然比置信区间。评价指标为覆盖概率（CP）和平均长度（AL）。非参数区间和经验似然比区间通常较窄，覆盖概率也较低，尤其在样本量小且零值比例较高时。自助法（bootstrap）校准有望改善这两类区间的覆盖表现。刀切经验似然比区间的平均长度始终最长，有时存在过度覆盖。本文区间在覆盖概率和平均长度两方面均表现稳定。

最后考察 $H_0: cal(G)_0=cal(G)_1$ 的检验，并与非参数方法（Qin 等，2010）和刀切经验似然比方法（Wang 和 Zhao，2016）比较。本文方法的第一类错误率稳定，在各场景下均接近名义显著性水平。样本量小且零值比例较高时，另外两种方法的第一类错误率可能偏高，也可能过于保守。增大样本量似乎能改善它们的表现。在备择假设下，本文检验始终有三种方法中最高的功效。当真实基尼系数差较大时，这一优势更明显。

= 4 真实数据应用

将本文方法用于两组真实数据。每组数据包含来自两个不同总体的样本，目标是估计两个总体的基尼系数及其差，并为这三个目标量构造 95% 置信区间。第一组数据的两个总体中都含有较高比例的零值，第二组数据的研究变量均严格为正。

#figure(
  align(center, block(width: 131mm, height: 69mm, clip: true)[
    #place(top + left, dx: -17mm, dy: -22mm, image(original, page: 10, width: 160mm, height: 230.2mm))
  ]),
  caption: [两组真实数据的总体分布拟合。（a）高血压数据，横轴为住院费用。（b）邦阿西楠省数据，横轴为家庭收入。纵轴均为累积分布函数。$hat(F)_0$ 和 $hat(F)_1$ 为密度比模型拟合的分布函数，$tilde(F)_0$ 和 $tilde(F)_1$ 为经验分布函数。],
)

第一组数据由 Zhou 和 Cheng（2008b）提供，源自 Murray 等（2004）对单纯性高血压患者开展的临床用药研究。数据记录了 483 名患者的住院费用，按性别划分。282 名男性患者为样本 0，201 名女性患者为样本 1。多数情况下，若患者遵照指导并规律服用降压药，单纯性高血压可以得到控制。无需住院治疗时，住院费用为零。样本 0 有 253 个零值（89.7%），样本 1 有 171 个零值（85.1%）。

应用本文方法之前，需要为密度比模型（1.3）选择合适的 $q(x)$。零值比例较高，且正值住院费用本身也呈右偏，导致整体数据高度右偏。为兼顾拟合效果与模型复杂度，作者选用 $q(x)=log(x)$。Qin 和 Zhang（1997）的拟合优度检验给出的 $p$ 值为 0.563，表明这一选择合适。图 1(a) 将该模型拟合出的 $hat(F)_0$、$hat(F)_1$ 与经验分布函数 $tilde(F)_0$、$tilde(F)_1$ 对照，显示拟合较好。

#let three-line(headers, rows) = {
  set text(size: 9pt)
  set par(first-line-indent: 0pt, leading: 0.38em, spacing: 0.4em)
  table(
    columns: headers.len(),
    align: center,
    inset: (x: 4pt, y: 4.5pt),
    stroke: none,
    table.header(table.hline(stroke: 0.85pt), ..headers.map(strong), table.hline(stroke: 0.5pt)),
    ..rows.flatten(),
    table.hline(stroke: 0.85pt),
  )
}
#show figure.where(kind: table): set figure.caption(position: top)
#let ci-headers = ([方法], [组 0 下限], [上限], [长度], [组 1 下限], [上限], [长度], [差值下限], [上限], [长度])

分别用非参数方法（EMP）、刀切经验似然方法（JEL）和本文方法（DRM）估计两组基尼系数及其差，结果见表 1。表中的数值取到小数点后三位。三种方法的估计值十分接近，尤其是 EMP 与 JEL 几乎相同。两组基尼系数估计均超过 0.93，表明单纯性高血压患者的住院费用具有很高的不平等程度。高比例的零值是原因之一。

#figure(three-line(
  ([方法], [男性 $cal(G)_0$], [女性 $cal(G)_1$], [$cal(G)_0-cal(G)_1$]),
  (("EMP","0.959","0.933","0.026"),("JEL","0.959","0.933","0.026"),("DRM","0.956","0.934","0.022")),
), kind: table, caption: [高血压数据的基尼系数及其差的点估计。])

作者还用八种方法构造 95% 置信区间：（a）非参数 Wald 型区间（NA-EMP）；（b）非参数自助 $t$ 区间（BT-EMP）；（c）非参数经验似然比区间（EL）；（d）非参数自助经验似然比区间（BT-EL）；（e）刀切经验似然比区间（JEL）；（f）调整刀切经验似然比区间（AJEL）；（g）密度比模型下的 Wald 型区间（NA-DRM）；（h）密度比模型下的自助 $t$ 区间（BT-DRM）。表 2 给出各区间的下限、上限和长度。所有方法给出的男性基尼系数区间都较为接近。女性基尼系数及两组差值的区间中，NA-DRM 与 BT-DRM 给出的区间最短。差值的所有区间都包含零，说明在 95% 置信水平下，没有证据表明男性与女性患者的住院费用不平等程度存在显著差异。

#figure(three-line(ci-headers, (
  ("NA-EMP", "0.942","0.977","0.035", "0.902","0.964","0.062", "−0.009","0.062","0.071"),
  ("BT-EMP", "0.936","0.975","0.038", "0.889","0.963","0.073", "−0.008","0.064","0.073"),
  ("EL",     "0.941","0.975","0.034", "0.903","0.961","0.058", "–","–","–"),
  ("BT-EL",  "0.939","0.976","0.038", "0.900","0.963","0.063", "–","–","–"),
  ("JEL",    "0.942","0.980","0.038", "0.904","0.967","0.063", "−0.017","0.069","0.086"),
  ("AJEL",   "0.942","0.981","0.039", "0.904","0.967","0.064", "−0.018","0.069","0.087"),
  ("NA-DRM", "0.938","0.974","0.036", "0.906","0.961","0.056", "−0.009","0.054","0.063"),
  ("BT-DRM", "0.936","0.971","0.036", "0.902","0.957","0.055", "−0.007","0.050","0.057"),
)), kind: table, caption: [高血压数据的两个基尼系数及其差的 95% 置信区间。组 0 为男性，组 1 为女性。])

第二组数据来自菲律宾统计局 1997 年的家庭收入与支出调查。相关元数据可以在 R 软件包 `ineq` 中找到（Zeileis 和 Kleiber，2014）。邦阿西楠省位于吕宋岛的伊罗戈地区。数据记录了该省不同地区的家庭收入，城市家庭为样本 0，共 245 个观测，农村家庭为样本 1，共 138 个观测。所有家庭收入均为正。

根据数据的偏斜特征，作者在模型（1.3）中选用 $q(x)=log(x)$。Qin 和 Zhang（1997）的拟合优度检验给出 $p$ 值 0.579，因此没有充分证据拒绝这一选择。图 1(b) 也显示该密度比模型与数据拟合较好。

#figure(three-line(
  ([方法], [城市 $cal(G)_0$], [农村 $cal(G)_1$], [$cal(G)_0-cal(G)_1$]),
  (("EMP","0.393","0.394","0.000"),("JEL","0.391","0.389","0.001"),("DRM","0.399","0.371","0.028")),
), kind: table, caption: [邦阿西楠省数据的基尼系数及其差的点估计。])

#figure(three-line(ci-headers, (
  ("NA-EMP", "0.354","0.433","0.079", "0.332","0.455","0.123", "−0.074","0.073","0.146"),
  ("BT-EMP", "0.356","0.440","0.084", "0.338","0.485","0.148", "−0.085","0.074","0.159"),
  ("EL",     "0.354","0.433","0.079", "0.333","0.456","0.123", "–","–","–"),
  ("BT-EL",  "0.354","0.433","0.080", "0.333","0.457","0.124", "–","–","–"),
  ("JEL",    "0.356","0.436","0.081", "0.339","0.466","0.127", "−0.083","0.070","0.153"),
  ("AJEL",   "0.355","0.437","0.081", "0.338","0.467","0.129", "−0.084","0.071","0.154"),
  ("NA-DRM", "0.361","0.436","0.075", "0.343","0.399","0.055", "−0.003","0.059","0.062"),
  ("BT-DRM", "0.363","0.442","0.079", "0.343","0.397","0.054", "−0.008","0.056","0.065"),
)), kind: table, caption: [邦阿西楠省数据的两个基尼系数及其差的 95% 置信区间。组 0 为城市，组 1 为农村。])

点估计和 95% 置信区间分别见表 3 和表 4。EMP 与 JEL 对两个基尼系数及其差的估计相近。DRM 对城市基尼系数的估计与其他方法相近，对农村基尼系数的估计较低，因此对两组差值的估计更大。各方法对城市基尼系数给出的 95% 置信区间相近。对农村基尼系数及其与城市的差值，NA-DRM 和 BT-DRM 的区间明显更短。结果表明，在样本量较小或中等时，利用两组样本的信息能有效改善推断。由于差值的所有 95% 置信区间都包含零，不能拒绝城乡家庭收入不平等程度相同的假设。

= 5 结论

本文提出两个半连续总体基尼系数的半参数推断方法。在混合模型（1.1）和密度比模型（1.3）下，提出两个基尼系数的最大经验似然估计量并建立其渐近正态性。无论是否存在过多零值，方法均适用。理论和数值结果均表明，最大经验似然估计比完全非参数估计更有效。作者还研究了两个基尼系数一般函数的渐近性质，并以两者之差为例。利用渐近结果，可以对两个基尼系数及其差进行区间估计和假设检验。模拟显示，密度比模型区间在覆盖准确性和平均长度方面表现优良，所提检验也比已有检验具有更高功效。

基于经验似然比的区间能够保持参数的值域。在密度比模型下构造基尼系数的经验似然比区间值得研究，不过其理论推导可能有技术难度。Qin 等（2010）研究了分层随机抽样下的总体基尼系数推断。可以考虑先用密度比模型连接不同层的子总体分布，再对整个总体的基尼系数建立推断方法。相关数据也是值得研究的方向。Peng（2011）及 Wang 和 Zhao（2016）比较了配对数据的基尼系数。密度比模型可以用于描述配对数据的边际分布，提高基尼系数的估计效率。作者将这些问题留作后续研究。

= 致谢

本研究由加拿大自然科学与工程研究理事会资助，项目编号为 RGPIN-2020-04964 和 RGPIN-2020-04345。

= 参考文献

#block[
#set text(size: 9.5pt, lang: "en")
#set par(first-line-indent: 0pt, hanging-indent: 1em, justify: false, leading: 0.73em, spacing: 0.55em)
#text("Anand, S. (1983). Inequality and poverty in Malaysia: Measurement and decomposition. Report 9268, World Bank.")

#text("Anderson, J. A. (1979). Multivariate logistic compounds. Biometrika 66, 17–26.")

#text("Bonetti, M., C. Gigliarano and P. Muliere (2009). The Gini concentration test for survival data. Lifetime Data Analysis 15, 493–518.")

#text("Cai, S. and J. Chen (2018). Empirical likelihood inference for multiple censored samples.Canadian Journal of Statistics 46, 212–32.")

#text("Cai, S., J. Chen and J. V. Zidek (2017). Hypothesis testing in the presence of multiple samples under density ratio models. Statistica Sinica 27, 761–83.")

#text("Chen, B., P. Li, J. Qin and T. Yu (2016). Using a monotonic density ratio model to find the asymptotically optimal combination of multiple diagnostic tests. Journal of the American Statistical Association 111, 861–74.")

#text("Chen, J., P. Li, Y. Liu and J. V. Zidek (2021). Composite empirical likelihood for multisample clustered data. Journal of Nonparametric Statistics 33, 60–81.")

#text("Chen, J. and Y. Liu (2013). Quantile and quantile-function estimations under density ratio model.Annals of Statistics 41, 1669–92.")

#text("Cowell, F. (2011). Measuring Inequality. Oxford: Oxford University Press.")

#text("David, H. (1968). Miscellanea: Gini’s mean difference rediscovered. Biometrika 55, 573–5.")

#text("Davidson, R. (2009). Reliable inference for the Gini index. Journal of Econometrics 150, 30–40.")

#text("Fokianos, K., B. Kedem, J. Qin and D. A. Short (2001). A semiparametric approach to the one-way layout. Technometrics 43, 56–65.")

#text("Gastwirth, J. L. (1972). The estimation of the Lorenz curve and Gini index. Review of Economics and Statistics 54, 306–16.")

#text("Giles, D. E. (2004). Calculating a standard error for the Gini coefficient: Some further results. Oxford Bulletin of Economics and Statistics 66, 425–33.")

#text("Gini, C. (1912). Variabilità e mutabilità: Contributo allo studio delle distribuzioni e delle relazioni statistiche. Bologna: Tipogr. di P. Cuppini.")

#text("Hoeffding, W. (1948). A class of statistics with asymptotically normal distribution.Annals of Mathematical Statistics 19, 293–325.")

#text("Jiang, S. and D. Tu (2012). Inference on the probability P (T1 <T 2) as a measurement of treatment effect under a density ratio model and random censoring. Computational Statistics and Data Analysis 56, 1069–78.")

#text("Karagiannis, E. and M. Kovacevic (2000). A method to calculate the jackknife variance estimator for the Gini coefficient. Oxford Bulletin of Economics and Statistics 62, 119–22.")

#text("Li, P. and J. Qin (2011). A new nuisance parameter elimination method with application to unordered homologous chromosome pairs problem. Journal of the American Statistical Association 106, 1476–84.")

#text("Lorenz, M. O. (1905). Methods of measuring the concentration of wealth. Publications of the American Statistical Association 9, 209–19.")

#text("Lv, X., G. Zhang and G. Ren (2017). Gini index estimation for lifetime data. Lifetime Data Analysis 23, 275–304.")

#text("Modarres, R. and J. L. Gastwirth (2006). A cautionary note on estimating the standard error of the Gini index of inequality. Oxford Bulletin of Economics and Statistics 68, 385–90.")

#text("Moothathu, T. (1985). Distributions of maximum likelihood estimators of Lorenz curve and Gini index of exponential distribution. Annals of the Institute of Statistical Mathematics 37, 473–9.")

#text("Moothathu, T. (1989). On unbiased estimation of Gini index and Yntema-Pietra index of lognormal distribution and their variances. Communications in Statistics—Theory and Methods 18, 661–72.")

#text("Moothathu, T. (1990). The best estimator and a strongly consistent asymptotically normal unbiased estimator of Lorenz curve Gini index and Theil entropy index of Pareto distribution. Sankhy¯a: Indian Journal of Statistics, Series B 52, 115–27.")

#text("Murray, M. D., L. E. Harris, J. M. Overhage, X.-H. Zhou, G. J. Eckert, F. E. Smith, N. N. Buchanan, F. D. Wolinsky, C. J. McDonald and W. M. Tierney (2004). Failure of computerized treatment suggestions to improve health outcomes of outpatients with uncomplicated hypertension: Results of a randomized controlled trial. Pharmacotherapy: Journal of Human Pharmacology and Drug Therapy 24, 324–37.")

#text("Ogwang, T. (2000). A convenient method of computing the Gini index and its standard error.Oxford Bulletin of Economics and Statistics 62, 123–9.")

#text("Owen, A. (2001). Empirical Likelihood. New York: CRC Press.")

#text("Peng, L. (2011). Empirical likelihood methods for the Gini index. Australian and New Zealand Journal of Statistics 53, 131–9.")

#text("Qin, J. (2017). Biased Sampling, Over-identified Parameter Problems and Beyond. Singapore: Springer.")

#text("Qin, J. and B. Zhang (1997). A goodness-of-fit test for logistic regression models based on case-control data. Biometrika 84, 609–18.")

#text("Qin, J. and B. Zhang (2003). Using logistic regression procedures for estimating receiver operating characteristic curves. Biometrika 90, 585–96.")

#text("Qin, J., H. Zhang, P. Li, D. Albanes and K. Yu (2015). Using covariate-specific disease prevalence information to increase the power of case-control studies. Biometrika 102, 169–80.")

#text("Qin, Y., J. Rao and C. Wu (2010). Empirical likelihood confidence intervals for the Gini measure of income inequality. Economic Modelling 27, 1429–35.")

#text("Wang, C., P. Marriott and P. Li (2017). Testing homogeneity for multiple nonnegative distributions with excess zero observations. Computational Statistics and Data Analysis 114, 146–57.")

#text("Wang, C., P. Marriott and P. Li (2018). Semiparametric inference on the means of multiple nonnegative distributions with excess zero observations. Journal of Multivariate Analysis 166, 182–97.")

#text("Wang, D. and Y. Zhao (2016). Jackknife empirical likelihood for comparing two Gini indices. Canadian Journal of Statistics 44, 102–19.")

#text("Wang, D., Y. Zhao and D. W. Gilmore (2016). Jackknife empirical likelihood confidence interval for the Gini index. Statistics and Probability Letters 110, 289–95.")

#text("Yitzhaki, S. (1991). Calculating jackknife variance estimators for parameters of the Gini method. Journal of Business and Economic Statistics 9, 235–9.")

#text("Yuan, M., P. Li and C. Wu (2021). Semiparametric inference of the Youden index and the optimal cut-off point under density ratio models. Canadian Journal of Statistics 49, 965–86.")

#text("Yuan, M., C. Wang, B. Lin and P. Li (2022). Semiparametric inference on general functionals of two semicontinuous populations. Annals of the Institute of Statistical Mathematics 74, 451–72.")

#text("Zeileis, A. and C. Kleiber (2014). R package ‘ineq’: Measuring inequality, concentration, and poverty [software]. https://cran.r-project.org/web/packages/ineq/index.html.")

#text("Zhou, X.-H. and H. Cheng (2008a). A computer program for estimating the re-transformed mean in heteroscedastic two-part models. Computer Methods and Programs in Biomedicine 90, 210–16.")

#text("Zhou, X.-H. and H. Cheng (2008b). Supplementary material of ‘A computer program for estimating the retransformed mean in heteroscedastic two-part models’.Computer Methods and Programs in Biomedicine 90, data deposited at:http://faculty.washington.edu/azhou/Heter/example.dat. (last accessed: 27 September 2022).")

#text("Zhou, X.-H. and W. Tu (1999). Comparison of several independent population means when their samples contain log-normal and possibly zero observations. Biometrics 55, 645–51.")

#text("Zhou, X.-H. and W. Tu (2000). Interval estimation for the ratio in means of log-normally distributed medical costs with zero values. Computational Statistics and Data Analysis 35, 201–10.")

]

= 补充材料

期刊网页版提供在线附录和复现材料包。本文的证明和详细模拟结果见 #link(appendix)[在线附录]。本文由共同编辑 Michael Jansson 经手。
