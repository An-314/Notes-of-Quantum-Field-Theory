#import "@preview/scripst:1.1.2": *

= 自由量子场，粒子与反粒子

上一章主要研究单粒子态怎样在 Poincaré 变换下变化，得到质量、自旋、螺旋度与内部荷等分类标签。这一章开始研究多粒子态怎样构成，粒子如何产生、湮灭及相互作用，以及怎样从粒子态过渡到量子场。

可以将其分成三个递进阶段：
- 第一阶段：从单粒子走向多粒子与散射

  多粒子态、玻色子与费米子、进态与出态、$S$矩阵及其微扰展开、反应率与碰撞截面。
- 第二阶段：建立量子场

  引入产生算符与湮灭算符，并将它们在坐标空间中表示，研究平移、boost 和旋转。
- 第三阶段：研究不同自旋的量子场

  标量场、旋量场、矢量场及任意自旋场；研究反粒子、统计规律、Lorentz 变换性质、场方程、哈密顿量、作用量与正则对易关系。

#note[
  如果前面已经能够用 Hilbert 空间和群表示描述粒子，为什么还需要引入“场”？

  在相对论物理中，粒子数不一定守恒。
  $
    e^- + e^+ -> gamma + gamma
  $
  过程中，初态有电子和正电子，末态有两个光子。

  更一般地，初态和末态的粒子数可以不同。我们需要一套能够同时描述不同粒子数的 Hilbert 空间及其动力学的框架。
]

#block(breakable: false)[
  == 自由粒子的多粒子态

  === 从单粒子态到自由粒子的多粒子态

  我们前面给出了单粒子态的表示
  $
    U(Lambda, a) Psi_(p, sigma, n) = e^(i a_mu (Lambda p)^mu) sqrt((Lambda p)^0 / p^0) sum_(sigma') D_(sigma' sigma)(W(Lambda, p)) Psi_((Lambda p), sigma', n)
  $
]
其中
$
  W(Lambda, p) = L^(-1)(Lambda p) Lambda L(p)
$
这里出现了一个比上一章更显式的标签$n$来标记粒子所属的种类。我们将讨论不同种类的粒子，$n$是一个分立的指标。
- 对于自旋为$j, sigma = -j, ..., j$的有质量粒子
  $
    D_(sigma' sigma)(W(Lambda, p)) = D^((j))_(sigma' sigma)(W(Lambda, p)) = (e^(i/2 Theta_(i k) (Lambda, p) J^((j))_(i k)))_(sigma' sigma)
  $
  是$p$转成$Lambda(p - k/alpha)$的转动
- 对于固定螺旋度为$sigma$的无质量粒子
  $
    D_(sigma' sigma)(W(Lambda, p)) = delta_(sigma' sigma) e^(i theta sigma)
  $
  是和$p$垂直矢量在$Lambda$空间中转动后和$Lambda p$垂直矢量之间的转动

无相互作用的多粒子态定义为*单粒子态的直乘*：讨论不同种类的粒子，引入分立的指标$n$来代表粒子所属的种类；每个粒子用其*能动量和参考动量系角动量的第三分量及粒子的种类*来标记。不能仅从本征值鉴别一个态究竟是单粒子态还是多粒子态。

一个一般的*无相互作用的多粒子态*可以写为
$
  Phi_(p_1, sigma_1, n_1; p_2, sigma_2, n_2; ...; p_N, sigma_N, n_N) = times.o.big_i Psi_(p_i, sigma_i, n_i)
$
总状态空间为
$
  cal(H) = times.o.big_i cal(H)_(n_i), dim cal(H)_(n_i) = product_i dim cal(H)_(n_i)
$
张量积态构成联合空间的一组基。它的能动量、自旋的第三分量(只对基本参考动量)和可能的$"U"(1)$本征值为：
$
  P_0^mu Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N p_i^mu) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
  J_0^3 Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N sigma_i) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
  (Q_0)_a Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N q_(a i)) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
$
为什么？整体运动

下标$0$表示无相互作用的多粒子态的能动量、自旋和内部对称性算符。我们后面会用
$
  H = H_0 + V
$
区分自由 Hamiltonian 和相互作用 Hamiltonian。

可以得到多粒子态的 Lorentz 变换公式。在时空平移和转动Lorentz变换下，多个粒子态的变换是每个粒子态的变换的乘积：
$
  U_0(Lambda, a) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &\
  = &e^(i a_mu (sum_(i=1)^N (Lambda p_i)^mu)) sqrt((product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^N p_i^0)) \
  & times sum_(sigma'_1 ... sigma'_N) product_(i=1)^N D_(sigma'_i sigma_i)(W(Lambda, p_i)) Phi_(Lambda p_1, sigma'_1, n_1; ...; Lambda p_N, sigma'_N, n_N)\
$
而在相互独立的内部$"U"_0(1)$变换下：
$
  U_0(T(theta)) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= e^(i (sum_(i=1)^N q_(a i)) theta^a) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)
$

#theorem(subname: [自由多粒子态])[
  无相互作用的多粒子态可以由单粒子态的直乘构造而成
  $
    Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) = times.o.big_i Psi_(p_i, sigma_i, n_i)
  $
  其能动量、自旋的第三分量和内部$"U"(1)$本征值为
  $
    P_0^mu Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N p_i^mu) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
    J_0^3 Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N sigma_i) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
    (Q_0)_a Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) &= (sum_(i=1)^N q_(a i)) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)\
  $
  其Lorentz变换以及内部$"U"(1)$变换为
  $
    &U_0(Lambda, a) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) \
    =& e^(i a_mu (sum_(i=1)^N (Lambda p_i)^mu)) sqrt((product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^N p_i^0)) \
    & times sum_(sigma'_1 ... sigma'_N) product_(i=1)^N D_(sigma'_i sigma_i)(W(Lambda, p_i)) Phi_(Lambda p_1, sigma'_1, n_1; ...; Lambda p_N, sigma'_N, n_N)\
    &U_0(T(theta)) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) \
    =& e^(i (sum_(i=1)^N q_(a i)) theta^a) Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)
  $
]

同时制备两个粒子要同时指定两组量子数，联合态属于张量积空间。一次反应可能有不同的末态粒子数，于是又要把各个粒子数的空间作直和。

=== Fermion与Boson

在量子力学中有*排序问题*。

如果所有的粒子都各属于不同的种类，它们之间可以区分，原则上可以规定一种标准的排序方式，例如第一种粒子排在第一位，第二种粒子排在第二位，等等。例如一个电子和一个光子的联合态，我们可以规定总把电子写在前面：
$
  Phi_(e^-, gamma) = ket(e^-) times.o ket(gamma)
$
这种排序只是数学记号的约定，电子与光子有不同的质量、自旋和内部量子数，可以在物理上区分。因此，可以按照粒子种类安排张量积因子的次序。

但如果在一个多粒子态中有某两个粒子的种类相同
$
  Phi_(...;p,sigma,n;...;p',sigma',n';...)
$
交换两个粒子态
$
  Phi_(...;p',sigma',n';...;p,sigma,n;...)
$
与原来的态是无法区分的，需要对同类粒子的排序进行详细的讨论。全同粒子不可区分性是基本原则；宏观上的可追踪、可区分性通常只是有效近似。

交换两个同类粒子无法区分，交换前后的态之间只能*相差一个相角*
$
  Psi_(...;p',sigma',n';...;p,sigma,n;...) = alpha_n (p, sigma; p', sigma') Psi_(...;p,sigma,n;...;p',sigma',n';...)
$
相角$alpha_n (p, sigma; p', sigma')$与其它粒子的$p,sigma,n$无关。我们讨论的是自由粒子的多粒子态，如果交换其中的某两个粒子还要受到其它粒子的影响，意味着其它粒子对这两个参与交换的粒子有相互作用，就不是*自由粒子态*了。

两边实施Lorentz变换有
$
  &sum_(overline(sigma) overline(sigma)' ...) D_(overline(sigma) sigma)(W(Lambda, p)) D_(overline(sigma)' sigma')(W(Lambda, p')) \
  & quad times Phi_(...; (Lambda p), overline(sigma), n; ...; (Lambda p'), overline(sigma)', n'; ...)\
  =& alpha_n (p, sigma; p', sigma') sum_(overline(sigma) overline(sigma)' ...) D_(overline(sigma) sigma)(W(Lambda, p)) D_(overline(sigma)' sigma')(W(Lambda, p')) \
  & quad times Phi_(...; (Lambda p), overline(sigma), n; ...; (Lambda p'), overline(sigma)', n'; ...)
$
这里
$
  Phi_(...; (Lambda p'), overline(sigma)', n'; ...; (Lambda p), overline(sigma), n; ...) = alpha_n (p, sigma; p', sigma') Phi_(...; (Lambda p), overline(sigma), n; ...; (Lambda p'), overline(sigma)', n'; ...;)
$
从而
$
  alpha_n (Lambda p, overline(sigma); Lambda p', overline(sigma)') = alpha_n (p, sigma; p', sigma')
$
$alpha_n (p,sigma; p', sigma')$是交换相位，是 Lorentz 不变量，且不应依赖自旋基的任意选择，和$sigma, sigma'$无关，只与$p, p'$有关。由于$alpha_n (p, sigma; p', sigma')$是一个相角，且交换两次粒子态应当得到原来的态，所以
$
  alpha_n (p, sigma; p', sigma') = alpha_n (p, p') = alpha_n (Lambda p, Lambda p')
$
在$1+3$维时空由$p,p'$构造的时空转动不变量只能是$p^2, p'^2, p dot p'$，而$p^2 = p'^2 = M^2$，并且$p^mu p'_mu = p'^mu p_mu$，对交换$p, p'$是对称的。意味着
$
  alpha_n (p, p') = alpha_n (p', p)
$
#newpara()

2+1维时空中同类粒子交换可以出现任意相角
- 交换粒子可以等价绕两粒子中点转角$pi$转动，产生相角$e^(i 2 pi sigma)$
- 1+2维时空只有一个$J$，所以不再有三维角动量的升降链量子化条件，$sigma$可以取连续值
- 这样的粒子称为 Abelian anyons（任意子）

拓扑非平凡可转一圈不回归

3+1维时空中同类粒子交换只可能出现两种情况：变号或不变号
- $alpha_n (p, sigma; p', sigma') = +1$的粒子称为*Boson*，对同类粒子交换不变号
- $alpha_n (p, sigma; p', sigma') = -1$的粒子称为*Fermion*，对同类粒子交换会变号
进一步对不同类粒子之间的排序在标准的排序方式基础上作如下的安排：
- 最近邻的Fermion与Fermion之间交换一次出一负号
- 最近邻的Boson与Boson之间交换，Boson与Fermion之间交换不变号

要证明整数自旋对应Boson，半整数自旋对应Fermion，需要相对论量子场论中的自旋—统计定理。它还要使用适当的局域性、正能量条件、Hilbert 空间正定性和 Lorentz 协变性等结构，将在后面给出。

#theorem(subname: [Fermion与Boson])[
  在$1+3$维时空中，同类粒子交换只可能出现两种情况：变号或不变号
  - $alpha_n (p, sigma; p', sigma') = +1$的粒子称为*Boson*，对同类粒子交换不变号
  - $alpha_n (p, sigma; p', sigma') = -1$的粒子称为*Fermion*，对同类粒子交换会变号
]
#newpara()

下面讨论多粒子态的*归一化*，记
$
  Phi_(p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N) = Phi_(p_1, ..., p_N)
$
对于真空态$Phi_0$和单粒子态$Phi_q$有
$
  braket(Phi_0) = 1\
  braket(Phi_q', Phi_q) = delta(q' - q) = delta^3(vb(q)' - vb(q)) delta_(sigma' sigma) delta_(n' n)
$
是非Lorentz不变的。对二粒子态
$
  braket(Phi_(q'_1 q'_2), Phi_(q_1 q_2)) = 1/(2!) [delta(q'_1 - q_1) delta(q'_2 - q_2) plus.minus delta(q'_1 - q_2) delta(q'_2 - q_1)]
$
负号对两个粒子都是Fermion的情形，正号对其它情形（两个粒子都是Boson或一个Boson一个Fermion）。

我们的量子场论是建筑在粒子具有全同性的要求基础上的，因此对于$N$个同种粒子，我们不能把$cal(H)_1^(times.o N)$中的所有态都当成独立的物理态，而需要选择其中具有正确交换性质的子空间
- $cal(H)_N^"B" = "Sym"^N cal(H)_1$
- $cal(H)_N^"F" = and.big^N cal(H)_1$
前者是对称张量空间，后者是反对称张量空间。一旦选择以Boson或Fermion为基本粒子构造量子场论，它们的交换性质就必须内置在多粒子态空间里。

单粒子态的定义本身，不足以推导多粒子交换统计。全同性不能仅从单粒子的 Poincaré 表示自动推出，但一旦把局域性、相对论性、正能量、Hilbert 空间正定性等适当条件加入完整场论，交换统计就会受到非常强的限制。核心是要建立粒子态的完备描述，当粒子态的完备描述不再被需要时，全同性就丧失了。

对全同性丧失的临界尺度的研究还很少。

我们目前涉猎的物理理论居然要跨越全同性有无的边界，十分匪夷所思！

=== 多粒子态的归一化与完备性

对于一般的情况
$
  braket(Phi_(q'_1 ... q'_M), Phi_(q_1 ... q_N)) = delta_(M N)/(N!) sum_(cal(P)) delta_(cal(P)) product_i delta(q'_i - q_(cal(P)(i)))
$
其中$cal(P)$是所有可能的对指标$1,2,...,N$的交换排序。交换排序$cal(P)$对多粒子态的符号因子记为$delta_(cal(P))$，对交换排序中涉及奇数次Fermion交换时,$delta_(cal(P)) = -1$，其它情况的交换排序$delta_(cal(P)) = 1$。

约定
$
  braket(Phi_alpha', Phi_alpha) = delta_(alpha' - alpha)
$
有
$
  integral dd(alpha) ... = sum_(n_1 sigma_1) sum_(n_2 sigma_2) ... sum_(n_N sigma_N) integral dd(vb(p_1), 3) ... integral dd(vb(p_N), 3) ...
$
多粒子态构成完备集；只对厄米、有下界无上界的 $H$
$
  Phi & = integral dd(alpha) Phi_alpha braket(Phi_alpha, Phi) \
    1 & = integral dd(alpha) ketbra(Phi_alpha, Phi_alpha)
$

#block(breakable: false)[
  #note[
    这实际上已经开始构造 Fock 空间，将所有粒子数扇区组织起来，便得到
    $
      cal(F) = plus.o.big_(N=0)^N cal(H)_N
    $
    其中
    $
      cal(H)_0 = CC ket(0)
    $
    是真空扇区。
    - 对于单一种类Boson
      $
        cal(F)_"B" = plus.o.big_(N=0)^N "Sym"^N cal(H)_1
      $
    - 对于单一种类Fermion
      $
        cal(F)_"F" = plus.o.big_(N=0)^N and.big^N cal(H)_1
      $
    这套构造的重要之处是：它使我们能够描述不同粒子数的态，并为后面的产生算符、湮灭算符提供作用空间。
  ]
]

#block(breakable: false)[
  #theorem(subname: [多粒子态的归一化与完备性])[
    对 $N$ 个粒子，交换排序 $cal(P)$ 的符号记为 $delta_(cal(P))$，则
    $
      braket(Phi_(q'_1 ... q'_M), Phi_(q_1 ... q_N))
      = delta_(M N)/(N!) sum_(cal(P)) delta_(cal(P)) product_i delta(q'_i - q_(cal(P)(i)))
    $
    记 $braket(Phi_alpha', Phi_alpha) = delta(alpha' - alpha)$，多粒子态构成完备集
    $
      Phi = integral dd(alpha) Phi_alpha braket(Phi_alpha, Phi),
      1 = integral dd(alpha) ketbra(Phi_alpha, Phi_alpha)
    $
  ]
]

// 全本教案第 9 页
#block(breakable: false)[
  #definition(subname: [全本教案的归一化约定])[
    对两粒子态，
    $
      braket(Phi_(q'_1 q'_2),Phi_(q_1 q_2))
        = delta(q'_1-q_1)delta(q'_2-q_2) plus.minus delta(q'_2-q_1)delta(q'_1-q_2).
    $
    $N$ 只针对同种粒子。一般情况为
    $
      braket(Phi_(q'_1 ... q'_M),Phi_(q_1 ... q_N))
        = delta_(M N) sum_(cal(P)) delta_(cal(P)) product_i delta(q_i-q'_(cal(P) i)).
    $
    约定 $braket(Phi_alpha',Phi_alpha)=delta(alpha'-alpha)$，其中
    $
      integral dd(alpha) ... equiv 1/(N!) sum_(n_1 sigma_1 n_2 sigma_2 ...)
        integral dd(vb(p_1)) integral dd(vb(p_2)) ... .
    $
  ]
]

从波包 $a,b$ 出发，在 $L,R$ 两个探测器各记录一次。只要无法分辨各次记录来自哪个粒子，就要先将两种指派的振幅相加或相减，再取模方。完备性关系中的 $1/N!$ 消除重复计数，交换符号则决定干涉项。

== 进态、出态与S矩阵

=== 进态和出态

*散射问题*是研究粒子在相互作用下的入射态和出射态之间的关系。

我们认为散射是一组在宏观上相距很远的相互之间没有相互作用的粒子逐渐相互接近到微观上很小的区域发生相互作用，再逐渐互相分离到宏观上相距很远相互之间不再有相互作用的区域。

相互作用发生在粒子逐渐相互接近到微观上很小的区域。记一个有相互作用体系的总体时间平移生成元算符为$H$，被称为体系的Hamiltonian，是体系总四动量的零分量。

把这个体系的相互作用撤除得到的无相互作用的自由粒子体系的Hamiltonian记为$H_0$。将两个Hamiltonian的差定义为体系的相互作用$V$：
$
  H = H_0 + V
$
其中
- $H_0$是无相互作用的自由粒子体系的Hamiltonian
- $V$是体系的相互作用
- $H$是有相互作用的体系的Hamiltonian
将体系中粒子相距很远，相互之间没有相互作用的初始和末了状态分别称为进态和出态，记为$Psi^+_alpha$和$Psi^-_alpha$。

*进态(in-state)和出态(out-state)*分别构成完备集，且相互之间无相互作用，所以进态和出态分别可被看成一组*自由多粒子态*。进态和出态满足与自由多粒子态同样的Lorentz和内部对称性变换关系。整个散射过程的持续可以理解为：
#text(size: 11.5pt)[$
  "无相互作用的无穷将来" <- "发生相互作用的现在" <- "无相互作用的无穷过去"
$]
#newpara()
相互作用应当在粒子彼此远离时足够弱，能让我们建立渐近的自由粒子描述。对于短程相互作用，这是很自然的；对于 Coulomb 势等长程相互作用，则需要更细致地处理渐近态。

进态和出态满足的Lorentz变换关系，满足与自由多粒子态同样的有相互作用系统的Lorentz变换关系
$
  U(Lambda,a) Psi^plus.minus_(p_1,sigma_1,n_1; ...; p_N, sigma_N, n_N) &\
  = &e^(i a_mu (sum_(i=1)^N (Lambda p_i)^mu)) sqrt((product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^N p_i^0)) \
  & times sum_(sigma'_1 ... sigma'_N) product_(i=1)^N D_(sigma'_i sigma_i)(W(Lambda, p_i)) Psi^plus.minus_(Lambda p_1, sigma'_1, n_1; ...; Lambda p_N, sigma'_N, n_N)\
  = U(Lambda,a) Psi^plus.minus_alpha &= integral dd(alpha') (U_0)_(alpha' alpha) Psi^plus.minus_(alpha')
$
其中
- $U(Lambda,a)$：完整相互作用体系的对称变换
- $U_0(Lambda,a)$：自由多粒子态空间中的对应表示
$
  alpha = (p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N)
$
以及$"U"(1)$对称性
$
  U(T(theta)) Psi^plus.minus_(p_1,sigma_1,n_1; ...; p_N, sigma_N, n_N) &= e^(i (q_(a 1) + ... + q_(a N)) theta^a) Psi^plus.minus_(p_1,sigma_1,n_1; ...; p_N, sigma_N, n_N)
$
#newpara()
在只做时间平移的条件下，即
$
  Lambda = 1, a = (epsilon, vb(0))
$
根据Lorentz变换关系
$
  U(1, a) = e^(i a^mu P_mu) = e^(i epsilon H)
$
就有
$
  U(1, (epsilon, vb(0))) Psi^plus.minus_(p, sigma) = e^(i epsilon p^0) Psi^plus.minus_(p, sigma)
$
进态和出态是携带入射渐近边界条件的完整散射态
$
  e^(i epsilon H) Psi^plus.minus_alpha & = e^(i epsilon E_alpha) Psi^plus.minus_alpha \
                H Psi^plus.minus_alpha & = E_alpha Psi^plus.minus_alpha
$
其中
$
  E_alpha = sum_(i=1)^N p_i^0
$
将$H_0$选择的使其与$H$完全一样的本征值谱，即
$
  H_0 Phi_alpha = E_alpha Phi_alpha
$
以及
$
  braket(Phi_alpha', Phi_alpha) = delta(alpha' - alpha)
$
用相同的$E_alpha$和粒子标签来对应自由态与散射态
$
  H Psi^plus.minus_alpha & = E_alpha Psi^plus.minus_alpha \
           H_0 Phi_alpha & = E_alpha Phi_alpha \
$
#newpara()
过程的持续是量子态随时间的*演化*。我们目前主要使用群表示和能量本征态分类散射态，尚未明确建立自由态与相互作用态随时间演化时如何对应的散射理论构造。单个精确能量本征态是定态；要描述具有有限碰撞时间的物理过程，需要构造包含不同能量、不同动量的波包
$
      ket(psi_"in") & = integral dd(alpha) f(alpha) ket(Psi^+_alpha) \
  ket(psi_"in" (t)) & = e^(-i H t) ket(psi_"in") = integral dd(alpha) f(alpha) e^(-i E_alpha t) ket(Psi^+_alpha) \
$
由于不同$alpha$的能量不同，各项积累不同的相位，因而可以形成随时间移动、重叠、分离的波包。

我们希望找到进态$Psi^+_alpha$，使它在遥远过去按照完整 Hamiltonian 演化时，与相应自由态的演化越来越接近：
$
  e^(-i H t) Psi^+_alpha -> e^(-i H_0 t) Phi_alpha, t -> -oo
$
以及出态$Psi^-_alpha$，使它在遥远未来按照完整 Hamiltonian 演化时，与相应自由态的演化越来越接近：
$
  e^(-i H t) Psi^-_alpha -> e^(-i H_0 t) Phi_alpha, t -> +oo
$
#newpara()

#figure(
  three-line-table[
    | \ | 自由多粒子态$Phi_alpha$ | 进态、出态$Psi^plus.minus_alpha$ |
    | --- | --- | --- |
    | Hamiltonian | $H_0$ | $H = H_0 + V$ |
    | 本征方程 | $H_0 Phi_alpha = E_alpha Phi_alpha$ | $H Psi^plus.minus_alpha = E_alpha Psi^plus.minus_alpha$ |
    | Lorentz变换 | $U_0(Lambda, a)$ | $U(Lambda, a)$ |
    | 边界条件 | 自由演化 | 在过去或未来渐近于自由演化 |
  ],
  caption: [进态、出态以及自由多粒子态的关系],
)
其中$Psi_alpha^plus.minus$都是完整相互作用 Hamiltonian $H$ 的广义能量本征态，但分别由无穷过去和无穷未来的自由粒子条件来选定。

什么是时间的演化？绝对的、真实的和数学的时间：由其特性决定，自身均匀地流逝，与一切外在事务无关，又名绵续。而相对的、表象的和普通的时间：可以感知、具有外在测量手段，是运动持续的量度，例如一小时、一天、一个月、一年。我们强调时间平移均匀性（time-translation homogeneity）。

#note(subname: [时间的演化是均匀流逝])[
  绝对的、真实的和数学的时间，由其特性决定，自身均匀地流逝，  与一切外在事务无关，又名延续；相对的、表象的和普通的时间是可感知和外在的（不论是精确的或是不均匀的）对运动之延续的量度，它常被用以代替真实的时间，如一小时、一天、一个月、一年。 _—— Newton, 《自然哲学的数学原理》_
]

#newpara()

《自然哲学之数学原理—宇宙体系》，伊萨克·牛顿，1686年5月8日。时间的演化是：均匀流逝。

E. Wigner, Ann. Math. 40, 149 (1939)，《非齐次 Lorentz 群的幺正表示》：

#block(breakable: true)[
  如果我们知道，例如，对应于在时刻 $t = 0$ 测量某个物理量的算符 $K$，就可以追踪这个物理量随时间的变化。为了得到它在时刻 $t = t_1$ 的值，我们可以用 $D(l',l)$ 将原来的波函数 $phi_l$ 变换到坐标系 $l'$；这个坐标系的时间标度比原坐标系晚 $t_1$ 开始。

  在这个坐标系中，对所讨论物理量在时刻 $0$ 的测量，与在原坐标系中一样，由算符 $K$ 给出。不过，这个测量与在原坐标系中时刻 $t_1 = t$ 对该物理量的测量相同。$dots$
]
$
  t' = t - t_1, t >= t_1; quad t' = 0
$

将态的演化时间翻译为两观测者的观测时间差：一个观察者 $O$ 知道某物理量在 $t=0$ 时对应的算符 $K$。如果要研究它在 $t=t_1$ 时的结果，可以引入另一个观察者 $O_tau$，让其时间坐标的零点比 $O$ 晚 $t_1$。
- 观测者$O$的时钟标记$t$，观测到的为理论原始假设中的态$Psi$
- 观测者$O_tau$的时钟标记$t' = t - tau$，感受*态的演化*，观测到的态为$Psi(tau)$
与其说系统在时间中变化，也可以说我们利用时间平移变换，将同一个物理过程重新表达在不同时间原点的坐标系中
$
  Psi(tau) = U(1, -tau) Psi = e^(-i H tau) Psi
$
可以得到
$
  i pdv(, tau) Psi(tau) = H Psi(tau)
$
这正是Schrödinger方程。

#block(breakable: true)[
  假设一个标准观测者 $cal(O)$ 将时钟设置为碰撞过程中的某一时刻 $t = 0$，而另一个相对于前者静止的观测者 $cal(O)'$ 将时钟设置为在 $t = tau$ 时有 $t' = 0$；也就是说，两位观测者的时间坐标满足 $t' = t - tau$。如果 $cal(O)$ 看到体系处于态 $Psi$，那么 $cal(O)'$ 就会看到体系处于态 $U(1,-tau) Psi = exp(-i H tau) Psi$。因此，不论 $cal(O)$ 使用什么基，碰撞很久以前或很久以后态的表现，都可分别通过施加时间平移算符 $exp(-i H tau)$ 并令 $tau -> -oo$ 或 $tau -> +oo$ 得到。当然，如果态确实……
]

时间的均匀流逝体现为一系列观测者之间的均匀的时间观测间隔！

#note[
  从数学上说，我们已经知道时间平移由$e^(- i H t)$描述表示，所以求导得到 Schrödinger 方程，是一个直接结果。
  $
    "假定时间平移有强连续幺正表示" \
    -> "存在自伴生成元"H \
    -> U(tau)=e^(-i H tau) \
    -> i pdv(, tau) Psi(tau) = H Psi(tau)
  $
  具体的$H$是什么，仍然属于动力学问题，需要根据物理体系确定。
]

#newpara()

下面我们正式建立进态、出态与自由态的渐近关系。

进态要求在无穷过去$O_(-oo)$观测的进态与自由粒子态完全相同
$
  Psi^+ (-oo) = Phi(-oo)
$
更具体地写成时间演化算符
$
  evaluated(U(1,-tau))_(tau = -oo) Psi^+ = evaluated(U_0 (1, -tau))_(tau = -oo) Phi
$
公式应在波包（即不同本征态的叠加）意义下理解，否则带入本征值将导致$Psi^+_alpha = Phi_alpha$。从而
$
  e^(-i H tau) evaluated(Psi^+_alpha)_(tau = -oo) = e^(-i H_0 tau) evaluated(Phi_alpha)_(tau = -oo)
$
我们可以将进态定义为
$
  Psi^+_alpha = Omega(-oo) Phi_alpha
$
其中
$
  Omega(tau) = U^dagger (1, -tau) U_0 (1, -tau) = U(1, tau) U^dagger_0 (1, tau) = e^(i H tau) e^(-i H_0 tau)
$
#newpara()
而出态要求在无穷未来$O_(oo)$观测的出态与自由粒子态完全相同
$
  Psi^- (+oo) = Phi(+oo)
$
时间演化算符给出
$
  evaluated(U(1,-tau))_(tau = +oo) Psi^- = evaluated(U_0 (1, -tau))_(tau = +oo) Phi
$
同样
$
  e^(-i H tau) evaluated(Psi^-_alpha)_(tau = +oo)
  = e^(-i H_0 tau) evaluated(Phi_alpha)_(tau = +oo)
$
或者
$
  Psi^-_alpha = Omega(+oo) Phi_alpha
$
对出态，先把自由态演化到无穷远的未来，再用完整的哈密顿量反向演化回现在。

#theorem(subname: [进态、出态与自由粒子态的渐近关系])[
  进态和出态与自由粒子态的渐近关系为
  $
    Psi^+_alpha = Omega(-oo) Phi_alpha\
    Psi^-_alpha = Omega(+oo) Phi_alpha
  $ <text.maroon>
]

#block(breakable: false)[
  #note[
    我们定义
    $
      Omega(t) = e^(i H t) e^(-i H_0 t)
    $
    考虑一个固定时间间隔$s$
    $
      e^(-i H s) Omega(t) = e^(-i H s) e^(i H t) e^(-i H_0 t) = e^(i H (t - s)) e^(-i H_0 t) = Omega(t - s) e^(-i H_0 s)
    $
    当$t->oo$有
    $
      e^(-i H s) Omega(plus.minus oo) = Omega(plus.minus oo) e^(-i H_0 s)\
    $
    在$s=0$附近求导
    $
      H Omega(plus.minus oo) = Omega(plus.minus oo) H_0
    $
    这正是两个 Hamiltonian 的交织关系。从而
    $
        Psi^+_alpha & = Omega(-oo) Phi_alpha \
      H Psi^+_alpha & = Omega(-oo) H_0 Phi_alpha = E_alpha Omega(-oo) Phi_alpha = E_alpha Psi^+_alpha \
    $
    进态、出态由波算符从自由态构造，但它们确实属于完整$H$的散射谱。
  ]
]

#block(breakable: false)[
  #note[
    *为什么$H$与$H_0$使用相同的质量和能量标签？*
    - 因为自由参照态要描述的是相互作用理论中真正能够在远处观测到的渐近粒子。
    - 例如在相互作用量子场论中，粒子的可测质量可能已经包含自能修正。构造用于散射的$H_0$时，我们通常希望它对应物理的渐近粒子质量，而不是未经修正的裸质量参数。
    *为什么不显含时间的$Psi_alpha^plus.minus$能包含散射过程？*
    $
      H Psi_alpha^plus.minus = E_alpha Psi_alpha^plus.minus
    $
    表示它们是完整 Hamiltonian 的广义能量本征态。它们在时间演化下只获得相位：
    $
      e^(-i H t) Psi_alpha^plus.minus = e^(-i E_alpha t) Psi_alpha^plus.minus
    $
    但它们并不因为是定态就失去散射信息。完整散射信息已经包含在态的空间结构及其渐近边界条件中。若要描述粒子逐渐接近、碰撞、离开的实际时间过程，需要把不同能量的散射态叠加为波包：
    $
      ket(psi_"in" (t)) = integral dd(alpha) f(alpha) e^(- i E_alpha t) ket(Psi^+_alpha)
    $
    因此散射定态负责描述边界条件与散射振幅；散射波包负责描述碰撞如何在时间中发生。
  ]
]

进态由远过去的自由波包演化到某一共同时间，出态由远未来的自由波包反向演化到同一时间。改变这个共同时间时，两边的幺正演化在内积中相消。能量分母中的 $plus.minus i 0^+$ 保留了两种渐近条件的区别。

取 $H=H_0+V$，$V^dagger=V$，$H_0 Phi_alpha=E_alpha Phi_alpha$。记 $integral dd(gamma)$ 包含连续标签的积分和离散标签的求和。以下等式按波包意义理解，假定所讨论的散射通道有通常的渐近态。$+$ 标记进态，$-$ 标记出态。

#exercise(count: false, subname: [2.1])[
  证明进、出态满足
  $
    Psi^±_alpha=Phi_alpha+integral dd(beta)
       (T^±_(beta alpha) Phi_beta)/(E_alpha-E_beta plus.minus i epsilon),
    quad T^±_(beta alpha)=braket(Phi_beta,V Psi^±_alpha).
  $
]
#solution[
  由 $H Psi^±_alpha=E_alpha Psi^±_alpha$ 得
  $
    (E_alpha-H_0)Psi^±_alpha=V Psi^±_alpha.
  $
  $E_alpha$ 恰在 $H_0$ 的谱上。直接相除既没有选定边界条件，也会丢掉齐次解 $Phi_alpha$。为把进、出态区分开，令
  $
    F(t)&=e^(i H_0 t)e^(-i H t) Psi^±_alpha, \
    dot(F)(t)&=-i e^(-i(E_alpha-H_0)t)V Psi^±_alpha .
  $
  在 $t=0$ 有 $F(0)=Psi^±_alpha$，在指定的远过去或远未来有 $F(minus.plus infinity)=Phi_alpha$。把导数从这个边界积到零，并对振荡积分取 Abel 极限。记 $x=E_alpha-E_beta$，
  $
    -i integral_(-infinity)^0 dd(t) e^(-i x t+epsilon t)
         &=(-i)/(epsilon-i x)=1/(x+i epsilon), \
    -i integral_(+infinity)^0 dd(t) e^(-i x t-epsilon t)
         &=i/(epsilon+i x)=1/(x-i epsilon).
  $
  在 $V$ 左边插入 $1=integral dd(beta) ket(Phi_beta) bra(Phi_beta)$，指数在每个分量上都成了上面的数。以 $epsilon -> 0^+$ 表示边界值，得到
  $
    Psi^±_alpha &=Phi_alpha+(E_alpha-H_0 plus.minus i 0^+)^(-1) V Psi^±_alpha \
      &=Phi_alpha+integral dd(beta)
       (T^±_(beta alpha) Phi_beta)/(E_alpha-E_beta plus.minus i 0^+).
  $
  两个解满足同一能量本征方程，差别全在自由波包要在哪个时间方向恢复。
]

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.2])[
    用上题证明
    #text(size: 11.5pt)[$
      (T^±_(alpha beta))^*-T^±_(beta alpha)
      =-integral dd(gamma) (T^±_(gamma beta))^* T^±_(gamma alpha)
         [1/(E_alpha-E_gamma plus.minus i epsilon)-1/(E_beta-E_gamma minus.plus i epsilon)].
    $]
  ]
]
#solution[
  令 $s=+1$ 或 $-1$，上标 $s$ 指相应的边界条件。为避免把两个不同的能量混为一谈，记
  $
    A_gamma=E_alpha-E_gamma+i s epsilon, quad
    B_gamma=E_beta-E_gamma-i s epsilon, quad
    C_gamma=(T^s_(gamma beta))^* T^s_(gamma alpha).
  $
  同一矩阵元 $X=braket(Psi^s_beta,V Psi^s_alpha)$ 有两种展开。先只展开左态，共轭把 $+i s epsilon$ 变为 $-i s epsilon$，
  $
    X&=braket(Phi_beta,V Psi^s_alpha)
     +integral dd(gamma) ((T^s_(gamma beta))^*)/(B_gamma)
                braket(Phi_gamma,V Psi^s_alpha) \
     &=T^s_(beta alpha)+integral dd(gamma) C_gamma/B_gamma .
  $
  改为只展开右态，利用 $V^dagger=V$，
  $
    X&=braket(Psi^s_beta,V Phi_alpha)
     +integral dd(gamma) T^s_(gamma alpha)/A_gamma
                braket(Psi^s_beta,V Phi_gamma) \
     &=(T^s_(alpha beta))^*+integral dd(gamma) C_gamma/A_gamma .
  $
  两式相等，移项后就是
  $
    (T^s_(alpha beta))^*-T^s_(beta alpha)
       =-integral dd(gamma) C_gamma (1/A_gamma-1/B_gamma).
  $
  此时尚未令 $E_beta=E_alpha$。只有第 5 题中总能量守恒的 $delta$ 函数才允许把这两个实能量取为同一个值。
]

#exercise(count: false, subname: [2.3])[
  利用前两题证明 $braket(Psi^±_beta,Psi^±_alpha)=delta(beta-alpha)$。这里两边同取正号，或同取负号。
]
#solution[
  令 $x=E_alpha-E_beta$，$D=x+i s epsilon$，沿用第 2 题的 $A_gamma,B_gamma,C_gamma$。把第 1 题分别代入内积的两端，得到四项，
  $
    braket(Psi^s_beta,Psi^s_alpha)
       &=delta(beta-alpha)+T^s_(beta alpha)/D
        -(T^s_(alpha beta))^(*) / D+I_epsilon, \
    I_epsilon&=integral dd(gamma) C_gamma/(A_gamma B_gamma).
  $
  第三个负号来自 $B_alpha=-D$。第 2 题的括号通分时，
  $
    1/A_gamma-1/B_gamma=(B_gamma-A_gamma)/(A_gamma B_gamma)
       =-(x+2i s epsilon)/(A_gamma B_gamma).
  $
  所以 $R=T^s_(beta alpha)-(T^s_(alpha beta))^*=-(x+2i s epsilon) I_epsilon$。代回去，后三项合为
  $
    R/D+I_epsilon
    =R [1/(x+i s epsilon)-1/(x+2i s epsilon)] .
  $
  两项取自同一半平面，在平滑的散射波包上有相同的边界值，差趋于零。这里的 $T$ 也按同一正则化求解，最后才取极限。不能在 $x=0$ 处逐项把无穷小量删掉。

  直接用波包还可以不依赖在壳点的除法来检查。设 $f,g$ 是自由波包，$Omega(t)=e^(i H t)e^(-i H_0 t)$。有限 $t$ 时 $Omega(t)$ 幺正，若同一方向的强极限存在，
  $
    braket(Omega_± g,Omega_± f)
      =lim_(t->minus.plus infinity) braket(Omega(t)g,Omega(t)f)=braket(g,f).
  $
  因此同号核就是 $delta(beta-alpha)$。异号极限没有这样的相消，所得内积恰为下一题的 $S$ 矩阵。
]

关于进态和出态：
- 引入系统的演化：时间演化 $equiv$ 时间平移！
- 自由粒子态与相互作用的混合体？
- 相互作用暧昧地引入？含糊不清和撤除？绝热近似。
- 与自由粒子同样的质量谱？
- $e^(-i H tau) evaluated(Psi^plus.minus_alpha)_(tau -> minus.plus oo) = e^(-i H_0 tau) evaluated(Phi_alpha)_(tau -> minus.plus oo)$？
- 不含时间的 $Psi^plus.minus_alpha$ 囊括了全部的系统演化！

#block(breakable: false)[
  === S矩阵

  #block(breakable: false)[
    #definition(subname: [S矩阵])[
      进态和出态的内积定义为$S$矩阵
      $
        S_(beta alpha) = braket(Psi^-_beta, Psi^+_alpha)
      $ <text.maroon>
      是$alpha -> beta$的跃迁几率幅，其中
      $
        alpha = (p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N), beta = (p'_1, sigma'_1, n'_1; ...; p'_M, sigma'_M, n'_M)
      $
    ]
  ]
]
#newpara()

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.4])[
    证明 $S_(beta alpha)=delta(beta-alpha)-2 pi i delta(E_alpha-E_beta)T^+_(beta alpha)$。
  ]
]
#solution[
  同时把内积两端演化到很晚的时刻。此时出态趋近自由末态，进态仍用完整哈密顿量的能量本征值演化。令 $x=E_alpha-E_beta$，
  $
    S_(beta alpha)
     &=lim_(t->+infinity) braket(e^(-i H_0 t)Phi_beta,e^(-i H t) Psi^+_alpha) \
     &=lim_(t->+infinity) e^(-i x t)
       [delta(beta-alpha)+T^+_(beta alpha)/(x+i 0^+)] .
  $
  第一项的相位在 $beta=alpha$ 上为一。第二项用第 1 题的积分表达，换元 $u=t+t'$，
  $
    e^(-i x t)/(x+i 0^+)
      &=-i integral_(-infinity)^0 dd(t')e^(-i x (t+t'))
       =-i integral_(-infinity)^t dd(u)e^(-i x u) \
      &arrow.r^(t->+infinity) -2 pi i delta(x).
  $
  上式先按分布理解 $i 0^+$ 边界值，再取远未来的弱极限。于是
  $
    S_(beta alpha)=delta(beta-alpha)-2 pi i delta(E_alpha-E_beta)T^+_(beta alpha).
  $
  两项的意义不同。第一项保持初态的全部标签，第二项只要求总能量守恒，允许各种通道之间发生跃迁。
]

#exercise(count: false, subname: [2.5])[
  使用第 2、4 题证明 $integral dd(gamma) S_(gamma beta)^* S_(gamma alpha)=delta(beta-alpha)$。
]
#solution[
  简写 $T=T^+$，$d_(a b)=delta(E_a-E_b)$。用第 4 题相乘，保留两项交叉项，
  $
    (S^dagger S)_(beta alpha)
    &=delta(beta-alpha)+2 pi i d_(alpha beta)
        (T_(alpha beta)^*-T_(beta alpha)) \
    &quad +4 pi^2 integral dd(gamma) d_(gamma beta) d_(gamma alpha)
                    T_(gamma beta)^* T_(gamma alpha).
  $
  由 $d_(gamma beta)d_(gamma alpha)=d_(alpha beta)d_(gamma alpha)$ 可在交叉项中取 $E_alpha=E_beta=E$。分母的跳跃为
  $
    1/(x+i 0^+)-1/(x-i 0^+)
       =lim_(epsilon->0^+) (-2i epsilon)/(x^2+epsilon^2)=-2 pi i delta(x).
  $
  将它用于第 2 题，
  $
    T_(alpha beta)^*-T_(beta alpha)
       =2 pi i integral dd(gamma) delta(E-E_gamma) T_(gamma beta)^* T_(gamma alpha).
  $
  交叉项因此带 $(2 pi i)^2=-4 pi^2$，正好消去上式中的正二次项，只剩 $delta(beta-alpha)$。若进、出波算符的值域是同一个完整散射子空间，交换两组基还给出 $S S^dagger=1$。

  令 $beta=alpha$ 可看见前向振幅的虚部与全部开放通道的跃迁概率相联系。按这里 $S=1-2 pi i delta(E_f-E_i) T$ 的符号，等式左端是 $-2i op("Im") T_(alpha alpha)$。换用第三章常见的 $S=1+i cal(T)$ 时须连同振幅定义一起换号。
]

可以证明，$S$矩阵有性质
$
  S_(beta alpha) = delta(beta - alpha) - 2 pi i delta(E_beta - E_alpha) T^+_(beta alpha)
$
可以分解为单位矩阵部分以及散射贡献；跃迁信息在$T$矩阵中。
#newpara()
$T$矩阵的定义为
$
  T^+_(beta alpha) = braket(Phi_beta, V, Psi^+_alpha)
$
#newpara()
利用进出态的完备性
$
  Psi^+_alpha = integral dd(beta) Psi^-_beta braket(Psi^-_beta, Psi^+_alpha) = integral dd(beta) S_(beta alpha) Psi^-_beta\
  Psi^-_alpha = integral dd(beta) Psi^+_beta braket(Psi^+_beta, Psi^-_alpha) = integral dd(beta) S^*_(alpha beta) Psi^+_beta
$
幺正性质给出
$
  integral dd(beta) S^*_(beta gamma) S_(beta alpha) &= integral dd(beta) braket(Psi^+_gamma, Psi^-_beta) braket(Psi^-_beta, Psi^+_alpha) \
  &= braket(Psi^+_gamma, Psi^+_alpha) = delta(gamma - alpha)
$
即
$
  S^dagger S = I
$
将$S$矩阵建立在自由粒子基上，引入$S$矩阵算符
$
  Psi^plus.minus_alpha = Omega(minus.plus) Phi_alpha
$
有矩阵元
$
  S_(beta alpha) = braket(Phi_beta, S, Phi_alpha)\
  S = Omega^dagger (oo) Omega(-oo) = U(+oo,-oo)
$
其中
$
  U(tau, tau_0) & = Omega^dagger (tau) Omega(tau_0) =^("如果"[H,H_0] = 0) e^(i H_0 tau) e^(-i H (tau - tau_0)) e^(-i H_0 tau_0) \
  & = U_0(1,tau) U^dagger (1, tau-tau_0) U_0^dagger (1, tau_0) \
  Omega(tau) & = U(1, tau) U^dagger_0 (1, tau) = e^(i H tau) e^(-i H_0 tau)
$
$U(tau, tau_0)$是有限时间算符，先用自由演化建立初始时刻的对应$e^(-i H_0 tau_0)$，再由完整 Hamiltonian 描述真实动力学$e^(-i H (tau - tau_0))$，最后去掉出射端的自由传播相位$e^(i H_0 tau)$。所以$U(tau,tau_0)$描述的不是单纯的 Schrödinger 完整时间演化，而是相对于自由演化定义的相互作用绘景演化算符。

#theorem(subname: [S矩阵与$U$算符])[
  S矩阵算符为
  $
    S = Omega^dagger (+oo) Omega(-oo) = U(+oo,-oo)
  $
  其中
  $
    U(tau, tau_0) = Omega^dagger (tau) Omega(tau_0) = e^(i H_0 tau) e^(-i H (tau - tau_0)) e^(-i H_0 tau_0)\
  $
  为有限时间算符，描述相对于自由演化的相互作用绘景演化
  $
    Omega(tau) = U(1, tau) U^dagger_0 (1, tau) = e^(i H tau) e^(-i H_0 tau)
  $
  而这里的$U$是Lorentz变换算符，$U(1,tau)$描述完整 Hamiltonian 的时间演化，$U_0(1,tau)$描述自由 Hamiltonian 的时间演化。
]

#newpara()

下面我们利用Lorentz变换和内部对称性变换算符的幺正性质说明$S$矩阵在Lorentz变换和内部对称性变换下是不变的。

先考虑自由粒子的Lorentz变换和内部对称性变换
$
  U_0 (Lambda, a) Phi_alpha = integral dd(alpha') (U_0)_(alpha' alpha) Phi_(alpha')\
  S_(beta alpha) = braket(Phi_beta, S, Phi_alpha) \
  S = integral dd(beta, alpha) Phi_beta S_(beta alpha) Phi_alpha
$
变换有
$
  S_(beta alpha) = braket(U Psi^-_beta, U Psi^+_alpha) = integral dd(overline(beta), overline(alpha)) (U^*_0)_(overline(beta) beta) (U_0)_(overline(alpha) alpha) S_(overline(beta) overline(alpha)) \
$
从而
$
  S = integral dd(beta, alpha) Phi_beta S_(beta alpha) Phi_alpha &= integral dd(overline(beta), overline(alpha), beta, alpha) Phi_(overline(beta)) (U^*_0)_(overline(beta) beta) (U_0)_(overline(alpha) alpha) S_(overline(beta) overline(alpha)) Phi_(overline(alpha))\
  &= integral dd(overline(beta), overline(alpha), beta, alpha) Phi_(beta) (U^*_0)_(overline(beta) beta) braket(Phi_(overline(beta)), S, Phi_(overline(alpha))) (U_0)_(overline(alpha) alpha) Phi_(alpha)\
  &= integral dd(overline(beta), overline(alpha), beta, alpha) Phi_(beta)braket(Phi_(overline(beta)), U^dagger_0 S U_0, Phi_(overline(alpha))) Phi_(alpha)\
  &= integral dd(beta, alpha) Phi_(beta) braket(Phi_(beta), U^dagger_0 S U_0, Phi_(alpha)) Phi_(alpha) = U_0^(-1) S U_0
$
$
  [S, U_0] = 0
$
其中$U_0$是任意一个幺正算符。$S$矩阵算符是在Lorentz变换和内部对称性变换下不变的算符。

从而
$
  S_(beta alpha) = braket(Psi^-_beta, Psi^+_alpha) = braket(U(Lambda,a) Psi^-_beta, U(Lambda,a) Psi^+_alpha) = braket(Psi^-_(Lambda beta), Psi^+_(Lambda alpha)) = S_(Lambda beta, Lambda alpha)
$
这是因为Lorentz变换和内部对称性变换算符$U(Lambda,a)$是幺正的，且进态和出态在Lorentz变换下仍然是进态和出态。而
$
  S_(beta alpha) =& integral dd(overline(beta), overline(alpha)) (U^*_0)_(overline(beta) beta) (U_0)_(overline(alpha) alpha) S_(overline(beta) overline(alpha)) \
  =& q^(i a_mu (sum_(i=1)^M (Lambda p'_i)^mu - sum_(i=1)^N (Lambda p_i)^mu)) sqrt((product_(i=1)^M (Lambda p'_i)^0 product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^M p'^0_i product_(i=1)^N p^0_i))\
  & sum_(overline(sigma)'_1 ... overline(sigma)'_M) sum_(overline(sigma)_1 ... overline(sigma)_N) product_(i=1)^M D^*_(overline(sigma)'_i sigma'_i)(W(Lambda, p'_i)) product_(j=1)^N D_(overline(sigma)_j sigma_j)(W(Lambda, p_j)) S_((Lambda overline(beta)), (Lambda overline(alpha))) \
$
左边与平移参量$a$无关，从而有动量守恒
$
  sum_(i=1)^M (Lambda p'_i)^mu - sum_(i=1)^N (Lambda p_i)^mu = 0
$
记$p_alpha = p_beta$，四动量是连续变量，动量守恒意味着$S$矩阵元含有因子$delta(vb(p)_beta - vb(p)_alpha)$。结合第 4 题得到的能量守恒因子，便有
$
  S_(beta alpha) - delta(beta - alpha) = - 2 pi i delta(E_beta - E_alpha) T^+_(beta alpha) = - 2 pi i M_(beta alpha) delta^4(p_beta - p_alpha)
$ <text.maroon>
减去自由传播项 $delta(beta-alpha)$ 后，四维 $delta$ 函数给出能量动量守恒的限制，反应的动力学包含在 $M_(beta alpha)$ 中。
#newpara()
以及有$S$矩阵元的内部对称性交换不变
$
  S_(beta alpha) = braket(Psi^-_beta, Psi^+_alpha) = braket(U(T(theta)) Psi^-_beta, U(T(theta)) Psi^+_alpha) = braket(Psi^-_(T(theta) beta), Psi^+_(T(theta) alpha)) \
  = S_(T(theta) beta, T(theta) alpha)
$
有
$
  S_(beta alpha) &= integral dd(overline(beta), overline(alpha)) (U^*_0)_(overline(beta) beta) (U_0)_(overline(alpha) alpha) S_(overline(beta) overline(alpha))\
  &= e^(i (sum_(i=1)^M q_(a i) - sum_(i=1)^N q_(a i)) theta^a) S_((T(theta) overline(beta)), (T(theta) overline(alpha))) \
$
左边与平移参量$theta$无关，从而有内部对称性守恒
$
  sum_(i=1)^M q_(a i) - sum_(i=1)^N q_(a i) = 0
$
记
$
  q_alpha = q_beta
$

#theorem(subname: [S矩阵的Lorentz变换性与内部对称性])[
  S矩阵在Lorentz变换和内部对称性变换下是不变的算符
  $
    S = U_0^(-1) S U_0
  $
  从而有动量守恒和内部对称性守恒
  $
    p_alpha = p_beta\
    q_alpha = q_beta
  $
]

对归一化入射波包 $ket(i)$，写 $S=I+i cal(T)$。幺正性给出
$
  2 Im braket(i,cal(T),i)=sum_f abs(braket(f,cal(T),i))^2.
$
前向振幅的虚部包含向所有允许末态散射的总概率。这里的 $cal(T)$ 已包含前面 $S=I-2pi i delta(E_f-E_i)T^+$ 中的能量守恒因子和负号。

=== $S$矩阵的微扰展开

我们知道
$
  S & = U(+oo,-oo) = Omega^dagger (+oo) Omega(-oo)
$
其中
$
  U(tau, tau_0) = Omega^dagger (tau) Omega(tau_0) = e^(i H_0 tau) e^(-i H (tau - tau_0)) e^(-i H_0 tau_0)
$
注意到
$
  i dv(, tau) U(tau, tau_0) = e^(i H_0 tau) (H - H_0) e^(-i H (tau - tau_0)) e^(-i H_0 tau_0) = V(tau) U(tau, tau_0)
$
其中
$
  V(tau) = e^(i H_0 tau) V e^(-i H_0 tau), V = H - H_0
$
事实上这是Schrödinger方程在相互作用绘景下的形式。

#newpara()
从而可以得到积分方程
$
  U(tau, tau_0) = 1 - i integral_(tau_0)^tau dd(tau') V(tau') U(tau', tau_0)
$
迭代得到Dyson级数展开
$
  U(tau, tau_0) &= 1 - i integral_(tau_0)^tau dd(tau') V(tau') + (-i)^2 integral_(tau_0)^tau dd(tau') integral_(tau_0)^(tau') dd(tau'') V(tau') V(tau'') + ...\
  &= 1 + sum_(n=1)^oo (-i)^n integral_(tau_0)^tau dd(tau_1) integral_(tau_0)^(tau_1) dd(tau_2) ... integral_(tau_0)^(tau_(n-1)) dd(tau_n) \
  & quad times V(tau_1) V(tau_2) ... V(tau_n)\
  &= "T" exp(-i integral_(tau_0)^tau dd(tau') V(tau'))
$
其中$"T"$是编时乘积，它将事件按照时间顺序排列，时间靠前的算符放在右边，时间靠后的算符放在左边。

#exercise(count: false, subname: [2.6])[
  从逐次积分展开式
  $
    U(tau,tau_0)&=1-i integral_(tau_0)^tau dd(t_1) V(t_1) \
      &quad +(-i)^2 integral_(tau_0)^tau dd(t_1) integral_(tau_0)^(t_1) dd(t_2)
        V(t_1)V(t_2)+dots
  $
  推导 $U(tau,tau_0)="T" exp(-i integral_(tau_0)^tau dd(t) V(t))$。
]
#solution[
  令 $tau>tau_0$，$V_j=V(t_j)$。$V$ 是偶算符。先将二阶积分域画成正方形，沿对角线分为两个三角形，
  $
    &integral_(tau_0)^tau dd(t_1) integral_(tau_0)^tau dd(t_2) "T"(V_1 V_2) \
    &quad = integral_(t_1>t_2) dd(t_1) dd(t_2) V_1 V_2
          +integral_(t_2>t_1) dd(t_1) dd(t_2) V_2 V_1 \
    &quad =2 integral_(tau_0)^tau dd(t_1) integral_(tau_0)^(t_1) dd(t_2) V_1 V_2 .
  $
  第二个三角形交换积分变量后等于第一个。这里没有假定两个时刻的 $V$ 对易。三阶情形有 $3! = 6$ 个区域，每个经重命名都给出 $t_1>t_2>t_3$ 的累次积分。

  一般地，$n$ 维立方体按 $n$ 个时间的排列分成 $n!$ 个等价区域。故
  $
    & integral_(tau_0)^tau dd(t_1) integral_(tau_0)^(t_1) dd(t_2)
      dots integral_(tau_0)^(t_(n-1)) dd(t_n) V_1 dots V_n \
    &quad= 1/(n!) integral_(tau_0)^tau dd(t_1) dots
       integral_(tau_0)^tau dd(t_n) "T"(V_1 dots V_n) .
  $
  乘 $(-i)^n$ 后加上零阶项并求和，
  $
    U(tau,tau_0)
      &=sum_(n=0)^infinity ((-i)^n)/(n!)
      "T"(integral_(tau_0)^tau dd(t) V(t))^n \
      &="T" exp(-i integral_(tau_0)^tau dd(t) V(t)).
  $
  编时符号保留了演化次序，阶乘则补偿扩大积分域时引入的重复。
]

#exercise(count: false, subname: [2.7])[
  导出 $S_(beta alpha)$ 的传统微扰展开，显式写至 $V$ 的三阶，并解释每个中间态的 $E_alpha-E_gamma+i 0^+$ 分母。
]
#solution[
  令 $V_(beta alpha)=braket(Phi_beta,V Phi_alpha)$。用 $bra(Phi_beta)V$ 左乘第 1 题的进态方程，得到
  $
    T^+_(beta alpha)
       =V_(beta alpha)+integral dd(gamma)
          (V_(beta gamma)T^+_(gamma alpha))/(E_alpha-E_gamma+i 0^+).
  $
  第一次代回时令右端的 $T^+$ 取 $V$，第二次代回再插入一个自由态完备集。记 $d_gamma=E_alpha-E_gamma+i 0^+$，得到
  $
    T^+_(beta alpha)&=V_(beta alpha)
        +integral dd(gamma)(V_(beta gamma)V_(gamma alpha))/d_gamma \
      &quad +integral dd(gamma) dd(gamma')
        (V_(beta gamma)V_(gamma gamma')V_(gamma' alpha))/(d_gamma d_(gamma'))
        +O(V^4), \
    S_(beta alpha)&=delta(beta-alpha)-2 pi i delta(E_beta-E_alpha) T^+_(beta alpha).
  $
  *从时间间隔再算一次二阶项*

  在第 6 题的 $V(t_1)V(t_2)$ 中间插入 $Phi_gamma$。由 $V(t)=e^(i H_0 t)V e^(-i H_0 t)$，相位是
  $
     e^(i (E_beta-E_gamma)t_1+i(E_gamma-E_alpha)t_2)
       =e^(i(E_beta-E_alpha)t_1) e^(i(E_alpha-E_gamma)u),
       quad u=t_1-t_2>=0.
  $
  整体时间 $t_1$ 给出 $2 pi delta(E_beta-E_alpha)$，相邻两点的间隔给出
  $
    integral_0^infinity dd(u)e^(i(E_alpha-E_gamma)u-epsilon u)
      =i/(E_alpha-E_gamma+i epsilon).
  $
  与 $(-i)^2$ 相乘，正好留下 $-i$。三阶有两个间隔 $t_1-t_2$、$t_2-t_3$，分别给 $i/d_gamma$ 和 $i/d_(gamma')$。第 $n$ 阶有 $n-1$ 个间隔，$(-i)^n i^(n-1)=-i$。这说明总能量守恒和中间态分母来自不同的时间积分。
]

时间排序依赖于观察者的时间坐标，不同惯性系甚至可能对两个事件的先后顺序有不同判断。那么这样定义的$S$矩阵，为什么还能满足 Lorentz 对称性？这是引入*局域性（locality）和微因果性（microcausality）*的重要动机。
$
  V_"I" (t) = integral dd(vb(x), 3) tilde(cal(H))_"I" (t, vb(x))\
$
$tilde(cal(H))_"I" (t, vb(x))$是相互作用绘景中的局域相互作用 Hamiltonian 密度。因而

生成元开始直接和时空坐标发生关系！
$
  S & = "T" exp(-i integral dd(t) V_"I" (t)) = "T" exp(-i integral dd(t) integral dd(vb(x), 3) tilde(cal(H))_"I" (t, vb(x))) \
  & = "T" exp(-i integral dd(x, 4) tilde(cal(H))_"I" (x))
$
这个写法将时间积分与空间积分结合成四维时空积分。这种局域密度与*Cluster Decomposition Principle（集团分解原理）*联系起来。其物理要求是：相距极远、相互独立的实验，不应产生不可解释的远距离关联；连接不同实验区域的散射贡献在适当分离极限中应该消失。

由于$V$是$H$中的相互作用部分，不是Lorentz协变的，如此引入相互作用Hamiltonian密度$tilde(cal(H))_"I" (x)$，就可以保证$S$矩阵在Lorentz变换下不变。猜测
$
  U_0 (Lambda, a) tilde(cal(H))_"I" (x) U_0^dagger (Lambda, a) = tilde(cal(H))_"I" (Lambda x + a)\
  U_0 (T(theta)) tilde(cal(H))_"I" (x) U_0^dagger (T(theta)) = tilde(cal(H))_"I" (x)
$
要求类空间隔的相互作用密度对易
$
  [tilde(cal(H))_"I" (x), tilde(cal(H))_"I" (y)] = 0 "for" (x-y)^2 < 0
$
类时、类光间隔保时序，类空不保，因而要可对易。

#note(subname: [相互作用绘景中的局域相互作用 Hamiltonian 密度算符])[
  我们说$cal(tilde(H))_"I"$是相互作用绘景中的局域相互作用 Hamiltonian 密度算符
  - *Hamiltonian 密度：*对整个空间积分得到相互作用 Hamiltonian，$tilde$标记密度
  - *局域：*由时空点$x$处的量子场及适当的局域导数构造
  - *算符：*作用于 Fock 空间，可以在不同粒子数的状态之间产生跃迁
  - *相互作用绘景：*它的时间依赖由$H_0$产生，而完整的相互作用效应由 Dyson 展开组织

  *局域性（locality）*是一个时空区域内的基本相互作用，由该区域中的局域场变量构造，而不是直接依赖任意远处同时刻的独立场变量。例如
  $
    cal(tilde(H))_"I" (x) = lambda/4! phi(x)^4
  $
  狭义相对论告诉我们，具有类空间隔的事件不能通过光速以下的信号直接建立因果联系。如果两个很远的区域之间能够存在真正瞬时的可控作用，那么在某些惯性参考系中，作用顺序就会出现与相对论因果结构不相容的问题。因此，我们希望建立一种理论，使相互作用能够通过局域场在时空中传播，同时不允许可控影响超出光锥。

  *因果性（causality）*：考虑两个事件$x,y$，定义时空间隔
  $
    (x-y)^2 = (t_x - t_y)^2 - (vb(x) - vb(y))^2
  $
  如果
  - $(x-y)^2 > 0$，则$x,y$类时隔，存在惯性参考系使得$x,y$同时发生，存在可能的因果传播关系
  - $(x-y)^2 = 0$，则$x,y$类光隔，光信号可以沿光锥连接二者
  - $(x-y)^2 < 0$，则$x,y$类空隔，没有光速或低于光速的信号能够从一个传播到另一个
  所以要求*微因果性（microcausality）*：要求类空隔的局域算符对易
  $
    [cal(tilde(H))_"I" (x), cal(tilde(H))_"I" (y)] = 0 "for" (x-y)^2 < 0
  $
]

#theorem(subname: [$S$矩阵的微扰展开])[
  $S$矩阵的微扰展开为
  $
       S & = U(+oo, -oo) = "T" exp(-i integral_(-oo)^(+oo) dd(t) V(t)) \
    V(t) & = e^(i H_0 t) V e^(-i H_0 t)
  $ <text.maroon>
  $"T"$ 为编时乘积，将时间早的算符排在右边。局域的相互作用 Hamiltonian 密度满足
  $
    V(t) = integral dd(vb(x), 3) tilde(cal(H))_"I" (x),
    quad [tilde(cal(H))_"I" (x), tilde(cal(H))_"I" (x')] = 0,
    quad (x-x')^2 < 0
  $
]

两个类空分离的相互作用点在不同惯性系中的时间次序可能相反。若这两点的相互作用密度对易，交换它们就不改变编时乘积，散射振幅也不依赖于哪一个点先发生。

=== 反应率与反应截面

前面已经得到了
$
  S_(beta alpha) = delta(beta - alpha) - 2 pi i delta^4(p_beta - p_alpha) M_(beta alpha)
$
对于真正发生跃迁的部分，振幅包含
$
  delta^4(p_beta - p_alpha)
$
引入两个正则化手段求概率：有限体积$V$和有限时间间隔$T$，即箱归一化。

先将系统放进边长为$L$的盒子
$
  V = L^3
$
并施加周期性边界条件
$
  psi(x + L) = psi(x)
$
对自由平面波
$
  psi(vb(x)) prop e^(i vb(p) dot vb(x))
$
要求
$
  e^(i p_i L) = 1
$
所以
$
  vb(p) = (2 pi) / L vb(n), vb(n) in ZZ^3
$
因此每一个动量态在动量空间中占有体积
$
  Delta^3 vb(p) = (2 pi)^3 / V
$
在$V$很大时，动量空间中每个动量态的密度为
$
  sum_vb(p) -> V / (2 pi)^3 integral dd(vb(p), 3)
$
这就是后面末态密度因子的来源。

而Dirac delta 会变成 Kronecker delta
$
  delta_V^3(vb(p) - vb(p)') = 1/(2pi)^3 integral dd(vb(x), 3) e^(i (vb(p) - vb(p)') dot vb(x)) = V/(2 pi)^3 delta_(vb(p)', vb(p))
$
重新归一化多粒子态
$
  braket(vb(p'), vb(p)) = delta^3(vb(p') - vb(p))
$
归一化为
$
  ""_"box"braket(Psi_beta, Psi_alpha)_"box" = delta_(beta, alpha)
$
从而定义箱归一化的态为
$
  Psi_alpha^"box" = ((2 pi)^3/V)^(N_alpha/2) Psi_alpha
$
$S$矩阵元就会变成
$
  S_(beta alpha)^"box" = braket(Psi_beta^"box", S, Psi_alpha^"box") = ((2 pi)^3/V)^((N_alpha + N_beta)/2) S_(beta alpha)
$
这只是态归一化约定改变导致的系数变化。

空间体积的正则化处理了动量 delta，但是散射振幅还包含能量守恒 delta：
$
  delta_T (E_beta - E_alpha) = 1/(2 pi) integral_(-T/2)^(T/2) dd(t) e^(i (E_beta - E_alpha) t)
$
令$omega = E_alpha - E_beta$，直接计算积分
$
  delta_T (omega) = 1/(2 pi) integral_(-T/2)^(T/2) dd(t) e^(-i omega t) = (sin((omega T)/ 2)) / (pi omega)
$
$omega->0$得到
$
  delta_T (omega) -> T / (2 pi)
$
这正是有限观测时间与能量分辨率之间的联系。

==== 反应率

采用
$
  S_(beta alpha) = delta(beta - alpha) - 2 pi i delta^3(vb(p)_beta - vb(p)_alpha) delta_T (E_beta - E_alpha) M_(beta alpha)
$
考虑散射跃迁部分。对箱归一化的某一个离散末态
$
  P(alpha -> beta) = abs(S_(beta alpha)^"box")^2 = ((2 pi)^3/V)^(N_alpha + N_beta) abs(S_(beta alpha))^2
$
对于固定末态粒子种类和自旋等离散标签，该范围内的末态数目
$
  dd(N_beta) = (V/(2 pi)^3)^(N_beta) dd(beta), dd(beta) = dd(vb(p)'_1, 3) ... dd(vb(p)'_M, 3)
$
因此
$
  dd(P(alpha -> beta)) = ((2 pi)^3/V)^(N_alpha + N_beta) abs(S_(beta alpha))^2 dd(N_beta) = ((2 pi)^3/V)^(N_alpha) abs(S_(beta alpha))^2 dd(beta)
$
这就是$alpha -> beta + dd(beta)$区域内态的概率。
#note[
  末态的体积因子能够抵消？

  这是一个很重要的物理检验。盒子越大，某个特定归一化末态的跃迁概率通常越小。但盒子越大，在同一个连续动量区间里的可用末态数目也越多。两者必须正确抵消。否则一个散射实验的物理概率就会依赖我们人为选择的盒子大小，这显然不合理。
]
#newpara()
对有偏转的部分
$
  S_(beta alpha) = - 2 pi i delta^3(vb(p)_beta - vb(p)_alpha) delta_T (E_beta - E_alpha) M_(beta alpha) \
  ->(V, T -> oo) - 2 pi i delta^4(p_beta - p_alpha) M_(beta alpha)
$
有
$
  dd(P(alpha -> beta)) &= ((2 pi)^3/V)^(N_alpha) abs(S_(beta alpha))^2 dd(beta)\
  &= ((2 pi)^3/V)^(N_alpha) (2 pi)^2 (delta^3(vb(p)_beta - vb(p)_alpha))^2 (delta_T (E_beta - E_alpha))^2 abs(M_(beta alpha))^2 dd(beta)\
  &= ((2 pi)^3/V)^(N_alpha) (2 pi)^2 (V/(2 pi)^3 delta^3(vb(p)_beta - vb(p)_alpha)) (T/(2 pi) delta_T (E_beta - E_alpha)) abs(M_(beta alpha))^2 dd(beta)\
  &=(2pi)^2 ((2 pi)^3/V)^(N_alpha - 1) T/(2pi) delta^3(vb(p)_beta - vb(p)_alpha) delta_T (E_beta - E_alpha) abs(M_(beta alpha))^2 dd(beta)
$
以及反应率
$
  dd(Gamma(alpha -> beta)) &= dd(P(alpha -> beta)) / T \
  &= (2 pi)^(3N_alpha - 2) V^(1-N_alpha) delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta)
$

==== 碰撞截面

碰撞截面进一步考虑$N_alpha$的情况。由于$dd(Gamma) prop V^(1-N_alpha)$，所以我们考虑$N_alpha$较小的情况，对于一个入射粒子和一个目标粒子，反应率会随体积减小而增大，这符合物理直觉：在更小的体积中，两个粒子更容易相遇。

$N_alpha = 1$ 一个入射粒子发生衰变
$
  dd(Gamma(alpha -> beta)) = 2 pi delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta)
$
它可以用于描述
$
  A -> B + C + ...
$
等单粒子衰变过程。整个衰变率需要对所有允许的末态动量、自旋等量积分或求和：
$
  Gamma_"total" = sum_beta integral dd(Gamma(alpha -> beta))
$
若粒子静止，其平均寿命与总衰变率满足
$
  tau = 1 / Gamma_"total"
$
#newpara()
$N_alpha = 2$ 两个入射粒子发生碰撞
$
  dd(Gamma(alpha -> beta)) = (2 pi)^4 V^(-1) delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta)
$
反应率不能直接作为两个粒子碰撞强度的普遍衡量标准，因为它还依赖入射粒子有多密集、运动得多快，因此需要定义碰撞截面。定义入射通量密度
$
  Phi_alpha = u_alpha/V
$
其中 $u_alpha$ 是用于定义入射流强度的速度因子，从而截面
$
  dd(sigma(alpha -> beta)) &= dd(Gamma(alpha -> beta)) / Phi_alpha = (2 pi)^4 V^(-1) delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta) / (u_alpha/V)\
  & = (2 pi)^4 u_alpha^(-1) delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta)
$
进一步反应概率为
$
  dd(P)(alpha -> beta) & = dd(sigma(alpha -> beta)) Phi_alpha T \
                       & = (2 pi)^4 u_alpha^(-1) delta^4(p_beta - p_alpha) abs(M_(beta alpha))^2 dd(beta) \
                       & quad times Phi_alpha T
$
#newpara()

#align(center, image("pic/chap2-collision.png", width: 45%))

#theorem(subname: [反应率与碰撞截面])[
  $
    dd(Gamma(alpha -> beta))
    = (2 pi)^(3 N_alpha - 2) V^(1-N_alpha) abs(M_(beta alpha))^2 delta^4(p_beta-p_alpha) dd(beta)
  $
  $N_alpha = 1$ 时，衰变率为
  $
    dd(Gamma(alpha -> beta)) = 2 pi abs(M_(beta alpha))^2 delta^4(p_beta-p_alpha) dd(beta)
  $
  $N_alpha = 2$ 时，$Phi_alpha = u_alpha/V$，碰撞截面为
  $
    dd(sigma(alpha -> beta)) = (2 pi)^4 u_alpha^(-1) abs(M_(beta alpha))^2 delta^4(p_beta-p_alpha) dd(beta)
  $ <text.maroon>
]

==== Lorentz变换性质

但这里尚有两个问题：
- 第一，这些表达式显然含有与参考系有关的量，如能量$E$和三维动量体积元$dd(vb(p), 3)$。为什么算出的物理结果可以符合狭义相对论？
- 第二，公式中的$delta^4(p_beta - p_alpha) dd(beta)$到底怎样积分？为什么两体末态和三体末态会有完全不同的运动学性质？

考虑$S$矩阵的 Lorentz 变换
$
  S_(beta, alpha) = &e^(i a_mu (sum_(i=1)^M (Lambda p'_i)^mu - sum_(i=1)^N (Lambda p_i)^mu)) sqrt((product_(i=1)^M (Lambda p'_i)^0 product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^M p'^0_i product_(i=1)^N p^0_i)) \
  &sum_(overline(sigma)'_1 ... overline(sigma)'_M) sum_(overline(sigma)_1 ... overline(sigma)_N) product_(i=1)^M D^*_(overline(sigma)'_i sigma'_i)(W(Lambda, p'_i)) product_(j=1)^N D_(overline(sigma)_j sigma_j)(W(Lambda, p_j)) S_((Lambda overline(beta)), (Lambda overline(alpha)))\
  = &e^(i a dot (Lambda P_alpha - Lambda P_beta)) sqrt((product_(i=1)^M (Lambda p'_i)^0 product_(i=1)^N (Lambda p_i)^0) / (product_(i=1)^M p'^0_i product_(i=1)^N p^0_i)) \
  & times sum_("spins after" \ "Lorentz transformation") (product_alpha D_"in") (product_beta D_"out") S_((Lambda beta), (Lambda alpha))
$
以及
$
  S_(beta alpha) - delta(beta - alpha) = - 2 pi i delta^4(p_beta - p_alpha) M_(beta alpha)
$
事实上$M_(beta alpha)$本不一般是Lorentz标量：每个有质量粒子的自旋分量都可能受到 Wigner 旋转，因此固定自旋投影的振幅在改变惯性系后，可能和其他自旋投影的振幅混合。

我们寻找一个Lorentz不变量。对$sigma,sigma'$求和以分别消掉$D,D^*$矩阵，考虑
$
  R_(beta alpha) = sum_"spins" abs(M_(beta alpha))^2 product_beta p'^0 product_alpha p^0
$
这里的自旋求和包含相应的入射、出射自旋标签。若入射束未极化，为得到未极化的实验结果，通常还需除以初态的自旋态数进行平均。我们证明其是Lorentz不变量。为了简化记号，定义全部外腿能量的乘积
$
  cal(E)(p) = product_(i=1)^M p'^0_i product_(j=1)^N p^0_j
$
Lorentz变换的归一化系数平方为
$
  K^2 = (cal(E)(Lambda p)) / (cal(E)(p))
$
因此约化振幅的变换可概括为
$
  M(p) = K sum_("spins after" \ "Lorentz transformation") (product_alpha D_"in") (product_beta D_"out") M(Lambda p)
$
现在对所有相关自旋取模平方并求和
$
  sum_(overline(sigma)) D_(overline(sigma) sigma)(W(Lambda, p)) D^*_(overline(sigma) sigma')(W(Lambda, p)) = delta_(sigma sigma')
$
就有
$
  R_(beta alpha) = sum_"spins" abs(M_(beta alpha))^2 cal(E)(p) = sum_"spins" abs(M_(Lambda beta, Lambda alpha))^2 cal(E)(Lambda p) = R_(Lambda beta, Lambda alpha)
$
从而$R_(beta alpha)$是Lorentz不变量。某一个自旋分量的概率幅可能因为换参考系而发生混合，但当我们正确地求和并考虑态的归一化后，能够得到 Lorentz 不变的散射强度组合。

用$R_(beta alpha)$重写反应率公式。则有$N_alpha = 1$时
$
  sum_"spins" dd(Gamma(alpha -> beta)) = 2 pi R_(beta alpha) delta^4(p_beta - p_alpha) 1/p^0 dd(beta)/(product_beta p'^0)
$
$N_alpha = 2$时，类似地可以得到
$
  sum_"spins" dd(sigma(alpha -> beta)) = (2 pi)^4 u_alpha^(-1) R_(beta alpha) delta^4(p_beta - p_alpha) 1/(p_1^0 p_2^0) dd(beta)/(product_beta p'^0)
$
我们先证明末态相空间测度 Lorentz 不变，对于一个质量为$m$的正能粒子，考虑四维积分：
$
  integral dd(p, 4) delta(p^2 - m^2) theta(p^0) f(p) &= integral dd(p, 4) delta(p^0 - sqrt(vb(p)^2 + m^2)) / (2 sqrt(vb(p)^2 + m^2)) f(sqrt(vb(p)^2 + m^2), vb(p)) \
  &= integral dd(vb(p), 3) / (2 E_p) f(E_p, vb(p))
$
左边由 Lorentz 标量及不变四维测度构成，因此
$
  dd(beta) / (product_beta p'^0) = product_(i=1)^M dd(vb(p)'_i, 3) / (2 E'_i)
$
是 Lorentz 不变的。于是
- 单粒子衰变率并不是 Lorentz 标量，除$E_alpha^(-1)$之外，其他因子都可组成 Lorentz 不变的相空间表达式。
- 双粒子通量因子$u_alpha$被定义为
  $
    u_alpha = sqrt((p_1 dot p_2)^2 - m_1^2 m_2^2) / (E_1 E_2)
  $
  这个定义能保证截面的 Lorentz 不变性
  - $vb(p)_1 = 0$，有
    $
      u_alpha = abs(vb(p)_2)/E_2
    $
  - $p_1 = (vb(p), E_1)$, $p_2 = (-vb(p), E_2)$，有
    $
      u_alpha = (abs(vb(p)) E) / (E_1 E_2) = abs(vb(p)_1/E_1 - vb(p)_2/E_2)
    $
  $u_(alpha beta)$通常称为 Møller velocity factor（Møller 速度因子），用于构造碰撞通量。它并不总等于狭义相对论速度合成公式给出的一个粒子相对于另一个粒子的物理速度。
  #note[
    两个有质量粒子之间真正的相对速率是
    $
      v_"rel" & = sqrt((p_1 dot p_2)^2 - m_1^2 m_2^2) / (p_1 dot p_2) \
        u_"M" & = (1 - vb(v)_1 dot vb(v)_2) v_"rel"
    $
    虽然$v_"rel"$是Lorentz不变的，但是$dv(N, t) = n_2 sigma v_"rel"$的$n_2$不是Lorentz不变的。Møller 因子把这些因素包含进实验室系的碰撞通量。
  ]

教案中的推导还用到
$
  vb(p)_1 = 0 arrow.r E_1 = m_1 arrow.r p_1 dot p_2 = m_1 E_2 \
  vb(p) = (m_0 vb(v))/sqrt(1-v^2), quad E = m_0/sqrt(1-v^2)
$
以及
$
  (abs(vb(p))^2 + E_1 E_2)^2 - (E_1^2 - abs(vb(p))^2)(E_2^2-abs(vb(p))^2)
  \
  = abs(vb(p))^2(E_1+E_2)^2
$

#theorem(subname: [反应率与截面的Lorentz变换性质])[
  $
    R_(beta alpha) = sum_"spins" abs(M_(beta alpha))^2 product_beta E product_alpha E
  $
  是 Lorentz 不变量。单粒子衰变率按 $1/E_alpha$ 变换；两粒子碰撞截面不变，其中
  $
    u_alpha = sqrt((p_1 dot p_2)^2-m_1^2 m_2^2)/(E_1 E_2)
  $
]

==== 末态相空间积分

前面已经将衰变率写成
$
  sum_"spins" dd(Gamma(alpha -> beta)) = 2 pi R_(beta alpha) delta^4(p_beta - p_alpha) 1/p^0 dd(beta)/(product_beta p'^0)
$
$
  sum_"spins" dd(sigma(alpha -> beta)) = (2 pi)^4 u_alpha^(-1) R_(beta alpha) delta^4(p_beta - p_alpha) 1/(p_1^0 p_2^0) dd(beta)/(product_beta p'^0)
$
但这仍然是一个形式上的表达式，真正计算衰变率时，必须对末态粒子的动量积分。
- $N_alpha=1$时，令母粒子的三动量为零$vb(p)_alpha = 0$
  $
    delta^4(p_beta - p_alpha) dd(beta) = delta^3(sum vb(p)'_i) delta(sum E'_i - E) product dd(vb(p)'_i, 3)
  $
- $N_beta=2$时，令初态的三动量为零$vb(p)_alpha = 0$
  $
    delta^4(p_beta - p_alpha) dd(beta) & = delta(E'_1 + E'_2 - E) dd(vb(p)'_1, 3) \
                                       & = delta(sqrt(abs(vb(p)'_1)^2 + m'^2_1) + sqrt(abs(vb(p)'_1)^2 + m'^2_2) - E) \
                                       & quad times abs(vb(p)'_1)^2 dd(abs(vb(p)'_1)) dd(Omega) \
                                       & = (abs(vb(p)'_1) E'_1 E'_2) / E dd(Omega)
  $
  利用
  $
    delta(f(x)) = sum_i delta(x - x_i) / abs(f'(x_i))\
    f(p') = E'_1(p') + E'_2(p') - E, f'(p') = p' (1/E'_1 + 1/E'_2)
  $
  这表明两体末态的能量、动量大小都已经被四动量守恒确定，剩下的只有飞出方向。

  末态两体
  $
    E'_1 + E'_2 = E, vb(p)'_1 + vb(p)'_2 = 0
  $
  有
  $
    E'_1 = (E^2 + m'^2_1 - m'^2_2) / (2 E), E'_2 = (E^2 + m'^2_2 - m'^2_1) / (2 E)\
    abs(vb(p)'_1) = abs(vb(p)'_2) = sqrt(lambda(E^2, m'^2_1, m'^2_2)) / (2 E)
  $
  其中
  $
    lambda(a, b, c) = a^2 + b^2 + c^2 - 2 a b - 2 b c - 2 c a\
    lambda(E^2, m'^2_1, m'^2_2) = (E^2 - (m'_1 + m'_2)^2)(E^2 - (m'_1 - m'_2)^2)
  $
- 代回衰变率$N_alpha = 1, N_beta = 2$，得到
  $
    dv(Gamma(alpha -> beta), Omega) = 2 pi (abs(vb(p)'_1) E'_1 E'_2) / (E) abs(M_(beta alpha))^2
  $
  代入不变量则在母粒子静止系
  $
    sum_"spins" dv(Gamma(alpha -> beta), Omega) = 2 pi (abs(vb(p)'_1)) / (E^2) R_(beta alpha)
  $
- $N_alpha = 2, N_beta = 2$
  $
    dv(sigma(alpha -> beta), Omega) & = (2 pi)^4 (abs(vb(p)'_1) E'_1 E'_2) / (E u_alpha) abs(M_(beta alpha))^2 \
    & = ((2 pi)^4 abs(vb(p)'_1) E'_1 E'_2 E_1 E_2) / (E^2 abs(vb(p)_1)) abs(M_(beta alpha))^2
  $
  对于自旋求和后的
  $
    sum_"spins" dv(sigma(alpha -> beta), Omega) = (2 pi)^4 abs(vb(p)')/(abs(vb(p)_1)) R_(beta alpha)/E^2
  $
- $N_alpha = 2, N_beta = 3$
  $
    delta^4(p_beta - p_alpha) dd(beta) &= delta(sqrt(abs(vb(p)'_2 + vb(p)'_3)^2 + m'^2_1) + sqrt(abs(vb(p)'_2)^2 + m'^2_2) + sqrt(abs(vb(p)'_3)^2 + m'^2_3) - E) \
    & quad times dd(vb(p)'_2, 3) dd(vb(p)'_3, 3)\
    dd(vb(p)'_2, 3) dd(vb(p)'_3, 3) & = abs(vb(p)'_2)^2 dd(abs(vb(p)'_2)) abs(vb(p)'_3)^2 dd(abs(vb(p)'_3)) dd(Omega_3, phi_23, cos theta_23)
  $
  而
  $
    pdv(E'_1, cos theta_23) = (abs(vb(p)'_2) abs(vb(p)'_3)) / E'_1
  $
  就有
  $
    delta^4(p_beta - p_alpha) dd(beta) &= abs(vb(p)'_2) dd(abs(vb(p)'_2)) abs(vb(p)'_3) dd(abs(vb(p)'_3)) E'_1 dd(Omega_3, phi_23) \
    &= E'_1 E'_2 E'_3 dd(E'_2, E'_3, Omega_3, phi_23)
  $
  在总动量静止系中，三体末态相空间可以选择用两个末态能量和三个角变量描述。实验中用Dalitz plot来表示三体末态的分布。

#theorem(subname: [两体末态的相空间])[
  在总三动量为零的参考系，两体末态满足
  $
    vb(p)'_1 = -vb(p)'_2,
    quad delta^4(p_beta-p_alpha) dd(beta) = (abs(vb(p)'_1) E'_1 E'_2)/E dd(Omega)
  $
  其中
  $
    E'_1 = (E^2-m'^2_2+m'^2_1)/(2 E),
    quad E'_2 = (E^2-m'^2_1+m'^2_2)/(2 E)
  $
]

两束能量为 $E_1,E_2$ 的光子以夹角 $theta$ 相遇，能用于产生正负电子对的质心能量由
$
  s=(k_1+k_2)^2=2 E_1 E_2(1-cos theta), quad
  abs(vb(p)^*)=sqrt(s/4-m_e^2)
$
决定。同向时 $s=0$，迎头时 $s=4E_1 E_2$。刚达到阈值，末态相空间中的 $abs(vb(p)^*)$ 仍为零。入射流强和末态相空间由运动学给出，振幅还要从相互作用算出。

== 量子场

关于量子场理论，目前我们已经：
- 建立了自由粒子态，包括具有正确交换统计的多粒子态
- 引入了时空平移、Lorentz 变换和内部对称性的生成元算符
- 用$H$建立了$S$矩阵理论直接描述散射实验
  - 相互作用通过$e^(-i H t)$演化引入
  - 只需知道$V(t)$对自由粒子态的作用
    $
      S_(alpha beta) = braket(Phi_alpha, S, Phi_beta) = delta(beta - alpha) - 2 pi i M_(alpha beta) delta^4(p_beta - p_alpha)
    $
  以及一些结论
  $
    S &= "T" e^(- i integral dd(t) V(t))\
    V(t) &= e^(i H_0 t) V e^(-i H_0 t) = integral dd(vb(x)) tilde(H)_"I" (vb(x)) \
    [tilde(H)_"I" (vb(x)), tilde(H)_"I" (vb(y))]_"类空" &= 0\
    H &= H_0 + V
  $
虽然我们已经有了$S$矩阵的计算框架，但真正计算$braket(Phi_alpha, S, Phi_beta)$需要知道$tilde(H)_"I"$究竟怎样作用于自由多粒子态。而我们以前只讨论过作用于固定粒子数态的关系，尚未建立方便描述粒子产生、湮灭的统一算符语言。

下一阶段的两个任务：
- 引入联系不同粒子态的产生算符、湮灭算符
- 将 $H_0,V$ 和其他对称性生成元，用产生、湮灭算符局域地表达出来
我们不只希望写出某个任意的粒子数改变算符，还希望它能够由同一时空点上的局域量子场构造。

建立完整的计算体系：下章 Wick 定理；约化公式；路径积分。

=== 产生算符和湮灭算符

*产生算符*作用在某个多粒子态上定义为在此态上多加入一个粒子
$
  a^dagger (q) Phi_(q_1, ..., q_N) = Phi_(q, q_1, ..., q_N)
$
则有
$
  Phi_(q_1, ..., q_N) = a^dagger (q_1) a^dagger (q_2) ... a^dagger (q_N) Phi_0
$
产生算符的厄米共轭算符：
$
    & braket(Phi_(q'_1 ... q'_M), a(q) Phi_(q_1 ... q_N)) \
  = & braket(a^dagger (q) Phi_(q'_1 ... q'_M), Phi_(q_1 ... q_N)) \
  = & braket(Phi_(q q'_1 ... q'_M), Phi_(q_1 ... q_N))
$
对指标 $1,2,...,N$ 交换 $cal(P)$ 的求和可写成对一特殊的要被置换到首位（$cal(P) r = 1$）的指标 $r$ 的求和，再加上对剩余的指标 $1,...,r-1,r+1,...,N$ 的所有置换 $overline(cal(P))$ 求和
$
  sum_(cal(P)) = sum_(r=1)^N sum_(overline(cal(P)))
$
利用 $delta_(cal(P)) = delta_(r 1) delta_(overline(cal(P)))$（$delta_(r 1)$ 是将 $r$ 换到首位所贡献的 $delta_(cal(P))$），
$
  &braket(Phi_(q'_1 ... q'_M), a(q) Phi_(q_1 ... q_N)) \
  =& delta_(N,M+1)/(N!) sum_(r=1)^N sum_(overline(cal(P))) delta_(r 1) delta_(overline(cal(P))) delta(q-q_r) product_(i=1)^M delta(q'_i-q_(overline(cal(P)) i)) \
  =& cases(
    sum_(r=1)^N delta_(r 1) delta(q-q_r) braket(Phi_(q'_1 ... q'_M), Phi_(q_1 ... q_(r-1) q_(r+1) ... q_N)) & N >= 1,
    0 & N = 0
  )
$
这就给出*湮灭算符*
$
  a(q) Phi_(q_1 ... q_N) & = sum_(r=1)^N delta_(r 1) delta(q-q_r) Phi_(q_1 ... q_(r-1) q_(r+1) ... q_N), quad N >= 1 \
              a(q) Phi_0 & = 0
$
// 全本教案第 30 页
按全本教案的归一化约定，产生算符的厄米共轭算符满足
$
  &braket(Phi_(q'_1 ... q'_M), a(q) Phi_(q_1 ... q_N)) \\
  &= delta_(N,M+1) sum_(r=1)^N sum_(overline(cal(P))) delta_(r 1)
       delta_(overline(cal(P))) delta(q-q_r)
       product_(i=1)^M delta(q'_i-q_(overline(cal(P)) i)).
$

#block(breakable: false)[
#note[
  产生算符与湮灭算符互为Hermite共轭：正向时间中的产生过程，可以联系到反向时间中的湮灭过程；时间演化算符的幺正性使正、反向演化互为Hermite共轭。数学上
  $
    a(q) = (a^dagger (q))^dagger
  $
  首先是 Hilbert 空间内积及跃迁振幅的关系，例如
  $
    braket(q, a^dagger (q), 0)^* = braket(0, a(q), q)
  $
  真空产生一个粒子的矩阵元复共轭与将该粒子湮灭回真空的矩阵元相同。
]
]
#newpara()

产生、湮灭算符的对易与反对易关系如下
$
  [a(q'), a^dagger (q)] & = delta(q' - q) \
          [a(q'), a(q)] & = [a^dagger (q'), a^dagger (q)] = 0
$
这里$[]$
- 是对易子：对应两个都是Boson，或者一个是Boson，一个是Fermion
- 是反对易子：对应两个都是Fermion
Boson同一个模式可以被反复占据；而Fermion的$(a^dagger)^2 = 0$正是 Pauli 不相容原理在产生、湮灭算符语言中的体现。

#exercise(count: false, subname: [2.8])[
  设 $a(q)Phi_0=0$，
  $
    a(q) Phi_(q_1 dots q_N)
       =sum_(r=1)^N delta_(r 1) delta(q-q_r)
           Phi_(q_1 dots q_(r-1) q_(r+1) dots q_N).
  $
  证明 $a(q')a^dagger (q) minus.plus a^dagger (q)a(q')=delta(q'-q)$，以及两个湮灭算符、两个产生算符间的相应关系。
]
#solution[
  题中的 $delta_(r 1)$ 是把第 $r$ 个粒子移到首位的*置换符号*。对一种粒子记交换因子为 $eta$，玻色取 $+1$，费米取 $-1$，于是该符号为 $eta^(r-1)$。混合种类时只数跨过的费米子。以 $Phi_(hat(r))$ 表示从原序列中删去第 $r$ 个粒子的态。

  先在首位放上 $q$，再删去一个 $q'$。删去的可以是刚加入的粒子，也可以来自原序列，
  $
    a(q')a^dagger (q) Phi_N
      &=delta(q'-q) Phi_N
       +sum_(r=1)^N eta^r delta(q'-q_r)a^dagger (q) Phi_(hat(r)) \
      &=delta(q'-q) Phi_N+eta a^dagger (q) a(q')Phi_N .
  $
  原序列中的每个粒子都要多跨过一个位置，故多出 $eta$。两次产生则直接由态的交换性质得到
  $
    a^dagger (q')a^dagger (q)Phi_N=Phi_(q' q q_1 dots q_N)
       =eta a^dagger (q)a^dagger (q')Phi_N.
  $
  取厄米共轭得到两个湮灭算符的关系。等式对真空和每个有限粒子态成立，故
  $
    a(q')a^dagger (q)-eta a^dagger (q)a(q')&=delta(q'-q), \
    a(q')a(q)-eta a(q)a(q')&=0, \
    a^dagger (q')a^dagger (q)-eta a^dagger (q)a^dagger (q')&=0 .
  $
  费米子取同一个归一化模式时，最后一式给出 $(a^dagger)^2=0$。这就是同一单粒子模式不能重复占据。
]

可以定义*粒子数算符*表示占据数

$
  N = integral dd(vb(q)) a^dagger (q) a(q)
$
这里的 $dd(vb(q))$ 概括对全部单粒子模式的求和或积分，包括动量积分以及自旋、种类等离散标签求和。就有
$
  [N, a^dagger (q)] & = a^dagger (q) \
          [N, a(q)] & = - a(q)
$

#exercise(count: false, subname: [2.9])[
  设 $N=integral dd(q') a^dagger (q')a(q')$，计算 $[N,a^dagger (q)]$ 与 $[N,a(q)]$。题单将两式的右端都写为正号。
]
#solution[
  $N$ 含偶数个费米算符，即使对费米子也用普通对易子。把第 8 题代入，
  $
    N a^dagger (q)
      &=integral dd(q') a^dagger (q') [delta(q'-q)+eta a^dagger (q)a(q')] \
      &=a^dagger (q)+eta^2 a^dagger (q)integral dd(q') a^dagger (q')a(q') \
      &=a^dagger (q)+a^dagger (q)N .
  $
  于是 $[N,a^dagger (q)]=a^dagger (q)$。取共轭时算符次序颠倒，$[a(q),N]=a(q)$，所以
  $
    [N,a^dagger (q)]=a^dagger (q), quad [N,a(q)]=-a(q).
  $
  对 $n$ 粒子态做一次检验，$N a(q)Phi_n=(n-1)a(q)Phi_n$，而 $a(q)N Phi_n=n a(q)Phi_n$，相减必须得到负号。题单第二式漏了这个负号。
]

#newpara()

#definition(subname: [产生算符、湮灭算符与粒子数算符])[
  产生算符、湮灭算符及粒子数算符的定义为
  $
    a^dagger (q) Phi_(q_1 ... q_N) = Phi_(q q_1 ... q_N),
    quad a(q) Phi_0 = 0
  $
  当 $N >= 1$，
  $
    a(q) Phi_(q_1 ... q_N)
    = sum_(r=1)^N delta_(r 1) delta(q-q_r) Phi_(q_1 ... q_(r-1) q_(r+1) ... q_N)
  $
  满足对易关系
  $
    [a(q'), a^dagger (q)] = delta(q' - q),
    quad [a(q'), a(q)] = [a^dagger (q'), a^dagger (q)] = 0
  $
  粒子数算符及其对易关系为
  $
    N = integral dd(q) a^dagger (q) a(q),
    quad [N,a^dagger (q)] = a^dagger (q),
    quad [N,a(q)] = -a(q)
  $
]

对归一化单粒子模式 $f$，玻色产生算符满足 $a_f^dagger ket(n)=sqrt(n+1) ket(n+1)$。费米模式则因 $(a_f^dagger)^2=0$ 只能占据零次或一次。交换统计已经包含在算符代数中。

#newpara()
既然产生算符可以产生一个确定动量、自旋的粒子，那么更换惯性参考系以后，这个产生算符应该怎样变化？空间反射、时间反演和内部对称性又会怎样作用于它？我们把上一章的单粒子表示理论，完整地搬到 Fock 空间的算符语言中。

==== Lorentz变换

下面我们考虑产生湮灭算符在Lorentz变换下的行为，回忆多粒子态
$
  & U_0 (Lambda, b) Phi_(p,sigma,n;p_1,sigma_1,n_1; ...;p_N, sigma_N,n_N) \
  = & e^(i b_mu ((Lambda p)^mu + sum_(i=1)^N (Lambda p_i)^mu))
  sqrt(((Lambda p)^0 product_(i=1)^N (Lambda p_i)^0) / (p^0 product_(i=1)^N p_i^0)) sum_(overline(sigma) overline(sigma)_1 ... overline(sigma)_N) \
  &quad D_(overline(sigma) sigma) (W(Lambda,p)) product_(i=1)^N D_(overline(sigma)_i sigma_i) (W(Lambda,p_i)) Phi_(Lambda p,overline(sigma),n; Lambda p_1,overline(sigma)_1,n_1; ...; Lambda p_N,overline(sigma)_N,n_N)
$
而
$
  & U_0 (Lambda,b) Phi_(p,sigma,n;p_1,sigma_1,n_1;...;p_N,sigma_N,n_N) \
  = & U_0 (Lambda,b) a^dagger (vb(p),sigma,n) U_0^(-1) (Lambda,b) U_0 (Lambda,b) Phi_(p_1,sigma_1,n_1;...;p_N,sigma_N,n_N)
$
对比两侧可以得到$a^dagger$的Lorentz变换性质
$
  U_0 (Lambda,b) a^dagger (vb(p),sigma,n) U_0^(-1) (Lambda,b) &= e^(i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D_(overline(sigma) sigma) (W (Lambda,p)) a^dagger (vb(p)_Lambda,overline(sigma),n) \
  &= e^(i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D^*_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a^dagger (vb(p)_Lambda,overline(sigma),n)
$
类似地可以得到$a$的Lorentz变换性质
$
  U_0 (Lambda,b) a (vb(p),sigma,n) U_0^(-1) (Lambda,b)
  &= e^(-i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D^dagger_(overline(sigma) sigma) (W (Lambda,p)) a (vb(p)_Lambda,overline(sigma),n) \
  &= e^(-i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a (vb(p)_Lambda,overline(sigma),n)
$

==== 空间反射变换

下面讨论产生湮灭算符在空间反射变换下的行为。

回忆在空间反射变换下的单粒子态
- 有质量正能：
  $
    P Psi_(p,sigma) = eta Psi_(cal(P) p,sigma)
  $
- 无质量正能：
  $
    P Psi_(p,sigma) = eta_sigma e^(minus.plus i pi sigma) Psi_(cal(P) p,-sigma)
  $
  负号：$0 <= phi < pi$，正号：$pi <= phi < 2 pi$，$phi$是$vb(p)$在$x y$平面上投影与$x$轴的夹角。

由此可以得到，产生湮灭*有质量*的粒子算符在空间反射变换下的行为：
$
  P a^dagger (vb(p),sigma,n) P^(-1) & = eta a^dagger (cal(P) vb(p),sigma,n) \
         P a (vb(p),sigma,n) P^(-1) & = eta^* a (cal(P) vb(p),sigma,n)
$
#newpara()
以及产生湮灭*无质量*的粒子算符在空间反射变换下的行为：
$
  P a^dagger (vb(p),sigma,n) P^(-1) & = eta_sigma e^(minus.plus i pi sigma) a^dagger (cal(P) vb(p),-sigma,n) \
         P a (vb(p),sigma,n) P^(-1) & = eta_sigma^* e^(plus.minus i pi sigma) a (cal(P) vb(p),-sigma,n)
$
其中负号：$0 <= phi < pi$，正号：$pi <= phi < 2 pi$（$phi$是$vb(p)$在$"xy"$平面上的投影与$x$轴的夹角）。

#note[
  只有在相关态和相互作用都允许这一变换时，宇称才能真正成为整个理论的对称性。例如弱相互作用中的手征结构通常不具有单独的宇称对称性。
]

==== 时间反演变换

下面讨论产生湮灭算符在时间反演变换下的行为。

回忆在时间反演变换下的单粒子态

- 有质量正能：
  $
    T Psi_(p,sigma) = (-1)^(j-sigma) Psi_(cal(P) p,-sigma)
  $
- 无质量正能：
  $
    T Psi_(p,sigma) = zeta_sigma e^(plus.minus i pi sigma) Psi_(cal(P) p,sigma)
  $
  $hat(p) = (sin theta cos phi,sin theta sin phi,cos theta)$中：正号$0 <= phi < pi$，负号对应$pi <= phi < 2 pi$。

由此可以得到，产生湮灭*有质量*的粒子算符在时间反演变换下的行为
$
  T a^dagger (vb(p),sigma,n) T^(-1) & = (-1)^(j-sigma) a^dagger (cal(P) vb(p),-sigma,n) \
         T a (vb(p),sigma,n) T^(-1) & = (-1)^(j-sigma) a (cal(P) vb(p),-sigma,n)
$
#newpara()以及产生湮灭*无质量*的粒子算符在时间反演变换下的行为
$
  T a^dagger (vb(p),sigma,n) T^(-1) & = zeta_sigma e^(plus.minus i pi sigma) a^dagger (cal(P) vb(p),sigma,n) \
         T a (vb(p),sigma,n) T^(-1) & = zeta_sigma^* e^(minus.plus i pi sigma) a (cal(P) vb(p),sigma,n)
$
$hat(p) = (sin theta cos phi,sin theta sin phi,cos theta)$中正号$0 <= phi < pi$，负号对应$pi <= phi < 2 pi$。

时间反演保持粒子数的创建与消除性质，但改变动量、自旋标签，并对复系数取共轭。

==== 内部对称性变换

最后讨论产生湮灭算符在内部对称性变换下的行为。

回忆到$U_0$和其内部荷
$
  U_0 (T (theta)) Psi_(q,sigma) = e^(i q_a theta^a) Psi_(q,sigma), quad Q_a Psi_(q,sigma) = q_a Psi_(q,sigma)
$
产生湮灭粒子算符在内部对称性$"U"(1)$生成元$Q_a$变换下的行为
$
  [Q_a,a^dagger (vb(q))] Phi_(q_1 q_2 ... q_n)
  &= Q_a Phi_(q q_1 q_2 ... q_n) - a^dagger (vb(q)) (q_(a 1)+q_(a 2)+...) Phi_(q_1 q_2 ... q_n) \
  &= q_a Phi_(q q_1 q_2 ... q_n) = q_a a^dagger (vb(q)) Phi_(q_1 q_2 ... q_n)
$
$
  [Q_a,a^dagger (vb(q))] = q_a a^dagger (vb(q)), quad [Q_a,a (vb(q))] = -q_a a (vb(q))
$
物理上意味着产生一个内部荷为$q_a$的粒子，总内部荷就增加$q_a$
$
                   Q_a ket(Psi) & = Q_"old" ket(Psi) \
  Q_a a^dagger (vb(q)) ket(Psi) & = (a^dagger Q_a + [Q_a,a^dagger]) ket(Psi) = (Q_"old" + q_a) a^dagger (vb(q)) ket(Psi)
$
这与粒子数生成元完全平行。

#theorem(subname: [产生、湮灭算符的变换])[
  产生、湮灭算符的Lorentz变换为
  $
    U_0 (Lambda,b) a^dagger (vb(p),sigma,n) U_0^(-1) (Lambda,b)
    &= e^(i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D^*_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a^dagger (vb(p)_Lambda,overline(sigma),n) \
    U_0 (Lambda,b) a (vb(p),sigma,n) U_0^(-1) (Lambda,b)
    &= e^(-i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a (vb(p)_Lambda,overline(sigma),n)
  $
  在空间反射变换下的行为为
  $
    P a^dagger (vb(p),sigma,n) P^(-1) & = cases(
                                          eta a^dagger (cal(P) vb(p),sigma,n) & "有质量",
                                          eta_sigma e^(minus.plus i pi sigma) a^dagger (cal(P) vb(p),-sigma,n) & "无质量"
                                        ) \
           P a (vb(p),sigma,n) P^(-1) & = cases(
                                          eta^* a (cal(P) vb(p),sigma,n) & "有质量",
                                          eta_sigma^* e^(plus.minus i pi sigma) a (cal(P) vb(p),-sigma,n) & "无质量"
                                        )
  $
  在时间反演变换下的行为为
  $
    T a^dagger (vb(p),sigma,n) T^(-1) & = cases(
                                          (-1)^(j-sigma) a^dagger (cal(P) vb(p),-sigma,n) & "有质量",
                                          zeta_sigma e^(plus.minus i pi sigma) a^dagger (cal(P) vb(p),sigma,n) & "无质量"
                                        ) \
           T a (vb(p),sigma,n) T^(-1) & = cases(
                                          (-1)^(j-sigma) a (cal(P) vb(p),-sigma,n) & "有质量",
                                          zeta_sigma^* e^(minus.plus i pi sigma) a (cal(P) vb(p),sigma,n) & "无质量"
                                        )
  $
  在内部$U(1)$对称性变换下的行为为
  $
    U_0 (T (theta)) a^dagger (vb(q)) U_0^(-1) (T (theta)) = e^(i q_a theta^a) a^dagger (vb(q)) \
    U_0 (T (theta)) a (vb(q)) U_0^(-1) (T (theta)) = e^(-i q_a theta^a) a (vb(q))
  $
  与内部对称性生成元的对易关系为
  $
    [Q_a,a^dagger (vb(q))] = q_a a^dagger (vb(q)), quad [Q_a,a (vb(q))] = -q_a a (vb(q))
  $
]

#block(sticky: true)[
=== 量子场
]

现在我们拥有产生湮灭算符$a^dagger, a$，它们能够增加或减少确定动量的粒子。

但它们还不是局域的场算符。例如$a^dagger$创建的是一个具有确定动量$vb(p)$的模式，而不是局域在某个时空点$x$的激发。我们前面讨论相互作用时却希望构造局域密度$tilde(cal(H))_"I"$并要求其满足 Lorentz 协变性和微因果性。

下面我们完成场算符的引入、场的 Lorentz 变换和无穷小生成元；再推导系数函数 $u_l,v_l$ 应满足的具体条件。

#block(sticky:true)[
==== 产生和湮灭算符在坐标空间的表达

回到相互作用 Hamiltonian 密度，首先尝试用产生、湮灭算符表示它
]
$
  tilde(cal(H)) (x) & = sum_(N M) integral product_(i=1)^N product_(j=1)^M dd(p_i)dd(p'_j) tilde(c) (x,p_1,...,p_N,p'_1,...,p'_M) product_(i=1)^N product_(j=i)^M a (p_i) a^dagger (p'_j)\
  & = sum_(N M) c_(N M) psi_l^(+,N) (x) psi_l^(-,M) (x)
$
这里为了简洁，把动量、自旋和粒子种类统一写进 $p_i$ 这个集合式标签中；积分符号代表对连续动量积分及必要离散标签求和。这个表达式的意思是：将相互作用分解成许多不同的粒子数改变过程。更有结构的写法是
$
  tilde(cal(H)) (x) & = sum_(N,M) c_(N M) psi_l^(+,N) (x) psi_l^(-,M) (x)
$
定义两类场算符
$
  psi_l^+ (x) & = sum_(sigma,n) integral dd(vb(p), 3) u_l (x;vb(p),sigma,n) a (vb(p),sigma,n) \
  psi_l^- (x) & = sum_(sigma,n) integral dd(vb(p), 3) v_l (x;vb(p),sigma,n) a^dagger (vb(p),sigma,n)
$
其中$l$是场所属 Lorentz 表示的分量指标，是我们准备构造的协变场的分量指标，和物理粒子的自旋态数并不必然相等。
- 局域相互作用Hamiltonian的表达需要满足 Poincaré 协变性
  $
    S & = "T"e^(-i integral_(tau_0)^tau dd(t) V (t)) \
    V (t) & = e^(i H_0 t) V e^(-i H_0 t) = integral dd(vb(x)) tilde(cal(H)) (vb(r),t) \
    U_0 (Lambda,a) tilde(cal(H)) (x) U_0^(-1) (Lambda,a) & = tilde(cal(H)) (Lambda x+a)
  $
- 态空间的产生与湮灭直接与坐标空间联系。*量子场：产生湮灭算符的集合！*
- 用有限个坐标空间的“场”（将形成洛伦兹群的有限维表示）来完成任务！
- 满足局域性，它导致的结果可满足cluster decomposition原理，相距极远的独立散射过程不应通过不受控制的非局域相互作用产生关联
  但反过来呢？
- 以及因果性
  $
    [tilde(cal(H)) (x),tilde(cal(H)) (x')] = 0, quad x-x' "类空间隔"
  $

#definition(subname: [坐标空间的产生、湮灭算符])[
  量子场是产生、湮灭算符的集合
  $
    psi_l^+ (x) & = sum_(sigma,n) integral dd(vb(p), 3) u_l (x;vb(p),sigma,n) a (vb(p),sigma,n) \
    psi_l^- (x) & = sum_(sigma,n) integral dd(vb(p), 3) v_l (x;vb(p),sigma,n) a^dagger (vb(p),sigma,n)
  $
]
#newpara()

现在考虑场算符的性质。由
$
  [Q_a,a^dagger (vb(q))] = q_a a^dagger (vb(q)), quad [Q_a,a (vb(q))] = -q_a a (vb(q))
$
得到
$
  [Q_a,psi_l^plus.minus (x)] = minus.plus q_a psi_l^plus.minus (x)
$
#newpara()
Lorentz 变换要求$u_l (x;vb(p),sigma,n)$和$v_l (x;vb(p),sigma,n)$满足
$
  U_0 (Lambda,a) tilde(cal(H)) (x) U_0^(-1) (Lambda,a) = tilde(cal(H)) (Lambda x+a)
$
有
$
  U_0 (Lambda,a) psi_l^+ (x) U_0^(-1) (Lambda,a) &= sum_(overline(l)) D^+_(l overline(l)) (Lambda^(-1)) psi_(overline(l))^+ (Lambda x+a) \
  U_0 (Lambda,a) psi_l^- (x) U_0^(-1) (Lambda,a) &= sum_(overline(l)) D^-_(l overline(l)) (Lambda^(-1)) psi_(overline(l))^- (Lambda x+a)
$
其中$D^plus.minus (Lambda)$是场的Lorentz表示矩阵，不是上一章的 Wigner 小群矩阵$D(W)$，作用对象是场算符的$l$分量。这里$Lambda^(-1)$，仅仅是主动被动选择。其满足

全本教案将 $D^plus.minus (Lambda^(-1))$ 标为有限维表示。
$
  D^plus.minus (Lambda^(-1)) D^plus.minus (overline(Lambda)^(-1)) & = D^plus.minus ((overline(Lambda) Lambda)^(-1)) \
                  D^plus.minus (Lambda_1) D^plus.minus (Lambda_2) & = D^plus.minus (Lambda_1 Lambda_2)
$

==== 生成元

下面从有限 Lorentz 变换推导场的无穷小生成元
$
  U_0 (e^omega,epsilon) = e^(i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho), quad D^plus.minus (e^omega) = e^(i/2 omega_(rho sigma) cal(J)^(rho sigma))
$
算$D^plus.minus$等价于算$cal(J)^(sigma rho)$的矩阵元，并且场表示没幺正性要求。有限维 Lorentz 表示不必幺正，特别是 boost 方向的有限维矩阵通常不幺正。它与物理 Hilbert 空间上的幺正 Poincaré 表示并不矛盾。

$cal(J)^(rho sigma)$ 满足 Lorentz 李代数，即
$
  i [cal(J)^(mu nu),cal(J)^(rho sigma)] = g^(nu rho) cal(J)^(mu sigma) - g^(mu rho) cal(J)^(nu sigma) - g^(sigma mu) cal(J)^(rho nu) + g^(sigma nu) cal(J)^(rho mu)
$
对场的有限变换做一阶展开
#text(size: 0.8em)[$
  U_0 (e^omega,epsilon) psi_l^plus.minus (x) U_0^(-1) (e^omega,epsilon) &= psi_l^plus.minus (x) + [i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho,psi_l^plus.minus (x)] + O(omega^2,epsilon^2)\
  &= D^plus.minus_(l overline(l)) (e^(-omega)) psi_(overline(l))^plus.minus (e^(-omega) x-epsilon)\
  & = (I - i/2 omega_(rho sigma) cal(J)^(rho sigma) + O(omega^2,epsilon^2)) (psi_l^plus.minus (x) + (omega_(rho sigma) x^sigma + epsilon_rho) partial^rho psi_l^plus.minus (x) + O(omega^2,epsilon^2))
$]
比较得到
#text(size: 11.5pt)[$
  [i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho,psi_l^plus.minus (x)] &= -i/2 omega_(rho sigma) cal(J)_(l overline(l))^(rho sigma) psi_(overline(l))^plus.minus (x) + [omega_(rho sigma) x^sigma + epsilon_rho] partial^rho psi_l^plus.minus (x)
$]
#newpara()
进一步取$rho=0$比较平移参数
$
  [P^rho,psi_l^plus.minus (x)] & = -i partial^rho psi_l^plus.minus (x) \
      [x^sigma,-i partial^rho] & = i g^(sigma rho)
$
时空平移体现为对 $x$ 的微分：$H tilde -i partial_t, vb(P) tilde i nabla$，注意作用算符上与通常作用态上相差一个负号。
#newpara()
取$epsilon=0$再比较 Lorentz 参数
$
  [J^(rho sigma),psi_l^plus.minus (x)] &= -cal(J)_(l overline(l))^(rho sigma) psi_(overline(l))^plus.minus (x) + i (x^rho partial^sigma - x^sigma partial^rho) psi_l^plus.minus (x) \
$
场的内部分量$l$发生混合，这与场本身携带的 Lorentz 表示有关；场的时空参数发生变换，这类似经典力学的轨道角动量算符。

定义轨道 Lorentz 生成元
$
  L^(rho sigma) & equiv -i (x^rho partial^sigma - x^sigma partial^rho)
$
轨道生成元满足 Lorentz 李代数
$
  i [L^(mu nu),L^(rho sigma)] &= g^(nu rho) L^(mu sigma) - g^(mu rho) L^(nu sigma) - g^(sigma mu) L^(rho nu) + g^(sigma nu) L^(rho mu), quad [cal(J)^(mu nu),L^(rho sigma)] = 0 \
  i [i partial^mu,L^(rho sigma)] &= g^(mu rho) i partial^sigma - g^(mu sigma) i partial^rho, quad [i partial^mu,cal(J)^(rho sigma)] = 0, quad [i partial^mu,i partial^rho] = 0
$
可以写成
$
  [J^(rho sigma),psi_l^plus.minus (x)] = -(L^(rho sigma) delta_(l overline(l)) + (cal(J)^(rho sigma))_(l overline(l))) psi_(overline(l))^plus.minus (x)
$
这一页实际上得到了场的总 Lorentz 生成元结构
$
  scr(J)^(rho sigma) = L^(rho sigma) + cal(J)^(rho sigma)
$
$L$是对时空坐标起作用的微分算符，$cal(J)$是对场分量起作用的矩阵。
#figure(
  three-line-table[
    | 场类型 | 场分量的 $J^(rho sigma)$ | 物理含义 |
    | --- | --- | --- |
    | 标量场 | $0$ | 场分量本身不随 Lorentz 变换混合 |
    | 旋量场 | 旋量表示矩阵 | 场的旋量分量相互混合 |
    | 矢量场 | 四矢量表示矩阵 | 场的四个 Lorentz 分量相互混合 |
  ],
)
场空间的Pauli-Lubanski算符：
$
  W^mu equiv -1/2 epsilon^(mu nu rho sigma) i partial_nu (L_(rho sigma)+cal(J)_(rho sigma)) = -1/2 epsilon^(mu nu rho sigma) i partial_nu cal(J)_(rho sigma)
$
粒子的自旋分类来自场分量的内禀 Lorentz 表示结构，而不是某个粒子波包相对于坐标原点的轨道角动量。

#theorem(subname: [场的对称性变换与生成元])[
  场的对称性变换为
  $
    [Q_a,psi_l^plus.minus (x)] &= minus.plus q_a psi_l^plus.minus (x) \
    U_0 (Lambda,a) psi_l^plus.minus (x) U_0^(-1) (Lambda,a) &= sum_(overline(l)) D^plus.minus_(l overline(l)) (Lambda^(-1)) psi_(overline(l))^plus.minus (Lambda x+a) \
  $
  其生成元满足
  $
    [P^rho,psi_l^plus.minus (x)] &= -i partial^rho psi_l^plus.minus (x) \
    [J^(rho sigma),psi_l^plus.minus (x)] &= -cal(J)_(l overline(l))^(rho sigma) psi_(overline(l))^plus.minus (x) - L^(rho sigma) psi_l^plus.minus (x)
  $
  其中$L^(rho sigma) = -i (x^rho partial^sigma-x^sigma partial^rho)$。
]

==== 系数函数的变换关系

全本教案将 $D_(sigma overline(sigma))(W^(-1)(Lambda,p))$ 标为无穷维表示。

由场的Lorentz变换以及产生、湮灭算符的变换关系
$
  U_0 (Lambda,a) psi_l^plus.minus (x) U_0^(-1) (Lambda,a) &= sum_(overline(l)) D^plus.minus_(l overline(l)) (Lambda^(-1)) psi_(overline(l))^plus.minus (Lambda x+a)\
  psi_l^+ (x) & = sum_(sigma,n) integral dd(vb(p), 3) u_l (x;vb(p),sigma,n) a (vb(p),sigma,n) \
  psi_l^- (x) & = sum_(sigma,n) integral dd(vb(p), 3) v_l (x;vb(p),sigma,n) a^dagger (vb(p),sigma,n)\
  U_0 (Lambda,b) a^dagger (vb(p),sigma,n) U_0^(-1) (Lambda,b) &= e^(i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D^*_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a^dagger (vb(p)_Lambda,overline(sigma),n) \
  U_0 (Lambda,b) a (vb(p),sigma,n) U_0^(-1) (Lambda,b) &= e^(-i (Lambda p) dot b) sqrt((Lambda p)^0 / p^0) sum_(overline(sigma)) D_(sigma overline(sigma)) (W^(-1) (Lambda,p)) a (vb(p)_Lambda,overline(sigma),n)
$
得到$D^plus.minus$与$u_l,v_l$的关系
$
  sum_(overline(l)) D^+_(l overline(l)) (Lambda^(-1)) u_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n)
  &= sqrt(p^0 / (Lambda p)^0) sum_sigma D_(sigma overline(sigma)) (W^(-1) (Lambda,p)) e^(-i (Lambda p) dot b) u_l (x;vb(p),sigma,n) \
  sum_(overline(l)) D^-_(l overline(l)) (Lambda^(-1)) v_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n)
  &= sqrt(p^0 / (Lambda p)^0) sum_sigma D^*_(sigma overline(sigma)) (W^(-1) (Lambda,p)) e^(i (Lambda p) dot b) v_l (x;vb(p),sigma,n)
$
这里
$
  dd(vb(p), 3) sqrt((Lambda p)^0 / p^0) & = dd(vb(p), 3)/p^0 sqrt(p^0 (Lambda p)^0) = dd((Lambda p), 3)/(Lambda p)^0 sqrt(p^0 (Lambda p)^0) = dd((Lambda p), 3) sqrt(p^0 / (Lambda p)^0)
$
于是得到更容易比较场分量的 Lorentz 变换和粒子自旋的 Wigner 变换的形式
$
  sum_(overline(sigma)) u_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n) D_(overline(sigma) sigma) (W (Lambda,p))
  &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) e^(-i (Lambda p) dot b) u_l (x;vb(p),sigma,n) \
  sum_(overline(sigma)) v_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n) D^*_(overline(sigma) sigma) (W (Lambda,p))
  &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) e^(i (Lambda p) dot b) v_l (x;vb(p),sigma,n)
$
我们称之为交织关系
$
     u(Lambda p) D(W) & tilde D^+ (Lambda) u(p) \
  v(Lambda p) D^* (W) & tilde D^- (Lambda) v(p)
$
这两条关系的意思是：我们有两种不同的变换方式。
- 先让粒子的自旋标签按照 Wigner 小群变换，再把粒子态与场分量联系起来
- 先把粒子态转换成场分量，然后让场按照有限维 Lorentz 表示变换
两条路线必须给出相同的结果，$u,v$是连接两条变换路线的系数映射，使整个构造相容。

#theorem(subname: [系数函数的交织关系])[
  量子场的系数函数$u_l,v_l$满足交织关系，联系Lorentz表示$D^plus.minus (Lambda)$与Wigner小群表示$D(W)$
  $
    sum_(overline(sigma)) u_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n) D_(overline(sigma) sigma) (W (Lambda,p))
    &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) e^(-i (Lambda p) dot b) u_l (x;vb(p),sigma,n) \
    sum_(overline(sigma)) v_(overline(l)) (Lambda x+b;vb(p)_Lambda,overline(sigma),n) D^*_(overline(sigma) sigma) (W (Lambda,p))
    &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) e^(i (Lambda p) dot b) v_l (x;vb(p),sigma,n)
  $
]

=== 量子场的平移对称性

不做 boost 或空间旋转，只做时空平移$Lambda = I$。前面有
$
  psi_l^+ (x) & = sum_(sigma,n) integral dd(vb(p), 3) u_l (x; vb(p), sigma, n) a(vb(p), sigma, n) \
  psi_l^- (x) & = sum_(sigma,n) integral dd(vb(p), 3) v_l (x; vb(p), sigma, n) a^dagger (vb(p), sigma, n)
$
以及
$
  sum_(overline(sigma)) u_(overline(l)) (Lambda x + b; vb(p)_Lambda, overline(sigma), n) D_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) e^(-i (Lambda p) dot b) u_l (x; vb(p), sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (Lambda x + b; vb(p)_Lambda, overline(sigma), n) D^*_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) e^(i (Lambda p) dot b) v_l (x; vb(p), sigma, n)
$
取$Lambda = 1$，$b$任意，则$D^+ (Lambda) = D^- (Lambda) = 1$，从而
$
  u_l (x+b; vb(p), sigma, n) & = e^(-i p dot b) u_l (x; vb(p), sigma, n) \
  v_l (x+b; vb(p), sigma, n) & = e^(i p dot b) v_l (x; vb(p), sigma, n)
$
最终得到
$
  u_l (x; vb(p), sigma, n) & = e^(-i p dot x) / (2 pi)^(3/2) u_l (vb(p), sigma, n) \
  v_l (x; vb(p), sigma, n) & = e^(i p dot x) / (2 pi)^(3/2) v_l (vb(p), sigma, n)
$
这里要注意指数上的正负号。从而得到量子场的正式模式展开
$
  psi_l^+ (x) &= sum_(sigma,n) integral dd(vb(p), 3) / (2 pi)^(3/2) e^(-i p dot x) u_l (vb(p), sigma, n) a(vb(p), sigma, n) \
  psi_l^- (x) &= sum_(sigma,n) integral dd(vb(p), 3) / (2 pi)^(3/2) e^(i p dot x) v_l (vb(p), sigma, n) a^dagger (vb(p), sigma, n)
$
其中
#text(size: 11pt)[$
  braket(0, psi_l^- (x) p^rho, Psi) & tilde -i partial^rho braket(0, psi_l^- (x), Psi) = braket(0, [P^rho, psi_l^- (x)], Psi) = -braket(0, psi_l^- (x) P^rho, Psi)
$]
平移对称性只决定了$x$依赖，下一节会决定剩下的$vb(p),sigma,n$依赖。
#newpara()
代入交织关系，得到连接 Wigner 表示与场表示的公式
$
  sum_(overline(sigma)) u_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) u_l (vb(p), sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D^*_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) v_l (vb(p), sigma, n)
$
剩下的代数问题是：如何选择$u_l(vb(p),sigma,n)$和$v_l(vb(p),sigma,n)$，使交织关系成立；这正是以后构造 Dirac 旋量、矢量场偏振矢量等对象的共同方法。

全本教案将 $D_(overline(sigma) sigma)(W(Lambda,p))$ 标为无限维表示，将 $D^+_(overline(l) l)(Lambda)$ 标为有限维表示。

#block(breakable: false)[
#theorem(subname: [平移确定系数函数的时空依赖])[
  量子场的系数函数$u_l,v_l$的时空依赖由平移对称性决定
  $
    u_l (x; vb(p), sigma, n) & = e^(-i p dot x) / (2 pi)^(3/2) u_l (vb(p), sigma, n) \
    v_l (x; vb(p), sigma, n) & = e^(i p dot x) / (2 pi)^(3/2) v_l (vb(p), sigma, n)
  $
  交织关系进一步写为
  $
    sum_(overline(sigma)) u_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) u_l (vb(p), sigma, n) \
    sum_(overline(sigma)) v_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D^*_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) v_l (vb(p), sigma, n)
  $
]
]
#newpara()

平移不改变真空。$braket(0,psi_l (x),p)$ 从右侧单粒子态取走四动量 $p$，因而带 $e^(-i p dot x)$。$braket(p,psi_l (x),0)$ 向左侧交出四动量 $p$，带 $e^(i p dot x)$。两边的粒子都在正能量壳上。

#block(sticky: true)[
=== 推进与转动
]

我们下面的任务是求出任意$vb(p)$下的$u_l(vb(p),sigma,n)$和$v_l(vb(p),sigma,n)$，从而完成量子场的模式展开。

==== 有质量情况

我们考虑参考动量的情况。Wigner 分类时，我们引入标准 Lorentz 变换
$
  L(p) k = p, k = (M,0,0,0)
$
#newpara()

对于纯*推进*：$q = Lambda p$，取$p = k = (M,0,0,0)$。$Lambda = L(q)$，$L(q)$由第一章给出，是沿$vb(q)$方向的boost
$
  q = L(q)(M,0,0,0) = Lambda p
$
则$L(p) = 1$，Wigner 小群元素
$
  W(Lambda,p) equiv L^(-1)(Lambda p) Lambda L(p) = L^(-1)(q) L(q) = 1
$
所以
$
  D_(overline(sigma) sigma) (W(Lambda,p)) = D^*_(overline(sigma) sigma) (W(Lambda,p)) = delta_(overline(sigma) sigma)
$
于是交织关系直接变成场表示矩阵作用于参考动量系的系数
$
  u_(overline(l)) (vb(q), sigma, n) & = sqrt(M/q^0) sum_l D^+_(overline(l) l) (L(q)) u_l (0, sigma, n) \
  v_(overline(l)) (vb(q), sigma, n) & = sqrt(M/q^0) sum_l D^-_(overline(l) l) (L(q)) v_l (0, sigma, n)
$
复杂的 Wigner 自旋混合完全消失了。只要知道参考动量系的系数$u_l(0,sigma,n)$和$v_l(0,sigma,n)$，就可以通过 boost 得到任意动量下的系数。

#note[
  上一章单粒子态的构造
  $
    ket(p\, sigma) = sqrt(M/p^0) U_0 (L(p)) ket(k\, sigma)
  $
  现在场系数的构造是
  $
    u_l (vb(p), sigma, n) = sqrt(M/p^0) sum_(overline(l)) D^+_(l overline(l)) (L(p)) u_(overline(l)) (0, sigma, n)
  $
  两者形式非常相似，但作用对象不同
  #three-line-table[
    | \ | 单粒子态 | 场的系数 |
    | -- | -- | -- |
    | 起点| 静止单粒子态 $ket(k\,sigma)$ | 静止场系数 $u(vb(0),sigma)$ |
    | 变换算符| Hilbert 空间上的 $U(L(p))$ | 有限维场表示 $D(L(p))$ |
    | 结果| $ket(p\,sigma)$ | $u(vb(p),sigma)$ |
  ]
  这正是交织映射的意义：两种不同表示，能够以相容的方式描述同一种物理粒子。
]
#newpara()

对于纯*转动*：取$p = k = (M,0,0,0)$，$Lambda = R in "SO"(3)$，导致$vb(p)_Lambda = 0$：$q = Lambda p = p$。

则上章给出的$L(p) = 1$，导致
$
  W(Lambda,p) equiv L^(-1)(Lambda p) Lambda L(p) = L^(-1)(p) R = R
$
从而
$
  sum_(overline(sigma)) u_(overline(l)) (0, overline(sigma), n) D_(overline(sigma) sigma) (R) &= sum_l D^+_(overline(l) l) (R) u_l (0, sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (0, overline(sigma), n) D^*_(overline(sigma) sigma) (R) &= sum_l D^-_(overline(l) l) (R) v_l (0, sigma, n)
$
为了后续将粒子、反粒子的两部分构造为统一协变场，可以选择它们采用同一种场表示
$
  D^+ (Lambda) = D^- (Lambda) = D(Lambda)
$
这是一种构造选择，并不是说所有场理论的正、负频系数一开始就必须完全相同。前面有指数约定
$
  D^((j)) (R) = I + i theta_i J^((j)i) + O(theta^2)\
  D(R) = I + i theta_i cal(J)^i + O(theta^2)
$
比较一阶系数有角动量生成元的关系
$
  sum_(overline(sigma)) u_(overline(l)) (0, overline(sigma), n) vb(J)^((j_n))_(overline(sigma) sigma) &= sum_l vb(cal(J))_(overline(l) l) u_l (0, sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (0, overline(sigma), n) vb(J)^((j_n)*)_(overline(sigma) sigma) &= -sum_l vb(cal(J))_(overline(l) l) v_l (0, sigma, n)
$
写成矩阵
$
  "U"_0 D^((j)) (R) & = D(R) "U"_0 \
     "U"_0 J^((j)i) & = cal(J)^i "U"_0
$
其中
$
  "U"_0 = (u_l (0, sigma, n))_(l,sigma) in CC^(d times (2 j_n+1))
$
是将粒子的自旋空间映射到场的分量空间的线性映射。而交织关系是：先旋转粒子再映射，与先映射再旋转场，完全等价。

// 非平庸（平庸是恒等式）的条件为
// 它们是可以构造出来的！对固定$j'_n$的$vb(cal(J))_(overline(l) l)$选择$j_n <= j'_n$的$vb(J)^((j_n))$进行求解。
这能对$j$施加限制：设某个 Lorentz 场表示在空间旋转群 SU(2) 下分解为
$
  D_("SU"(2)) = D^((j_1)) plus.o D^((j_2)) plus.o ...
$
那么只有当其中至少存在一份自旋 $j_i = j$ 表示时，才可能有非零的交织矩阵 $"U"_0$ 满足式。否则，根据不可约表示之间的交织映射性质，只有零解：
$
  "U"_0 = 0
$
这表示我们选择的场表示根本无法通过这种方式产生目标自旋 $j$ 的粒子。
- 标量场：
  $
    D(R) = 1
  $
  它在旋转群下只有 $j=0$，因此自然用于描述自旋0粒子。
- 四矢量场：对于空间旋转，时间分量不混合，而三个空间分量构成一个三维矢量：
  $
    4_("SO"(3)) = 1 plus.o 3
  $
  即
  $
    j = 0 plus.o j=1
  $
  所以四矢量表示包含自旋0和自旋1的旋转结构。不过真正描述哪种物理粒子，还需额外的场方程与约束。
- Dirac 旋量场：四个分量在旋转群下可分成两个二维自旋 $1/2$ 表示：
  $
    4_("SU"(2)) = 2 plus.o 2
  $
  因此它可以用来描述自旋 $1/2$ 粒子。
这里也能理解为什么：场分量数不等于物理自旋自由度数并不矛盾。场表示可以比它所描述的单粒子不可约表示更大；系数矩阵$u_l$负责将物理自旋态嵌入场的分量结构中。

==== 无质量情况

回顾在无质量情况下，Wigner 小群是 ISO(2) 群。有
$
    D_(overline(sigma) sigma) (W(Lambda,p)) & = e^(i theta(Lambda, p) sigma) delta_(overline(sigma) sigma) \
  D^*_(overline(sigma) sigma) (W(Lambda,p)) & = e^(-i theta(Lambda, p) sigma) delta_(overline(sigma) sigma)
$
#newpara()
类似地，考虑标准 Lorentz 变换：选择无质量参考动量$k = (kappa,0,0,kappa)$，取$p = k$，$Lambda = L(q)$，有
$
  q = L(q)(kappa,0,0,kappa) = Lambda p
$
则$L(p) = 1$，导致
$
  W(Lambda,p) equiv L^(-1)(Lambda p) Lambda L(p) = L^(-1)(q) L(q) = 1
$
从而
$
  u_(overline(l)) (vb(q), sigma, n) & = sqrt(k^0/q^0) sum_l D^+_(overline(l) l) (L(q)) u_l (vb(k), sigma, n) \
  v_(overline(l)) (vb(q), sigma, n) & = sqrt(k^0/q^0) sum_l D^-_(overline(l) l) (L(q)) v_l (vb(k), sigma, n)
$
#newpara()
以及考虑*小群变换*，取$p = k = (kappa,0,0,kappa)$，$Lambda = W$，$q = Lambda p = k$：
$
   u_(overline(l)) (vb(k), sigma, n) e^(i theta(W, k) sigma) & = sum_l D^+_(overline(l) l) (W) u_l (vb(k), sigma, n) \
  v_(overline(l)) (vb(k), sigma, n) e^(-i theta(W, k) sigma) & = sum_l D^-_(overline(l) l) (W) v_l (vb(k), sigma, n)
$
在参考光状动量处，场的有限维 Lorentz 表示，必须能够实现粒子的一维螺旋度表示。上一章我们讨论了$W(theta,alpha,beta) = S(alpha,beta) R(theta)$；分别应用$S,R$得到：绕动量方向的旋转
$
   u_(overline(l)) (vb(k), sigma, n) e^(i theta sigma) & = sum_l D^+_(overline(l) l) (R(theta)) u_l (vb(k), sigma, n) \
  v_(overline(l)) (vb(k), sigma, n) e^(-i theta sigma) & = sum_l D^-_(overline(l) l) (R(theta)) v_l (vb(k), sigma, n) \
$
其生成元
$
  D(R(theta)) = e^(i theta cal(J)^3)
$
取无穷小$theta$，有
$
  cal(J)^3 u(vb(k), sigma) & = sigma u(vb(k), sigma) \
  cal(J)^3 v(vb(k), sigma) & = -sigma v(vb(k), sigma)
$
这说明在当前的场分量表示约定下
- $u(vb(k),sigma)$应处于场表示中$cal(J)^3$的本征态$sigma$的子空间
- $v(vb(k),sigma)$应处于场表示中$cal(J)^3$的本征态$-sigma$的子空间
以及小群中的平移型变换
$
  u_(overline(l)) (vb(k), sigma, n) & = sum_l D^+_(overline(l) l) (S(alpha,beta)) u_l (vb(k), sigma, n) \
  v_(overline(l)) (vb(k), sigma, n) & = sum_l D^-_(overline(l) l) (S(alpha,beta)) v_l (vb(k), sigma, n)
$
也就是说，场系数必须对小群中的 null rotations 保持不变。因为我们选择的物理单粒子不可约表示中，这两个生成元已经满足
$
  A ket(k\, sigma) = B ket(k\, sigma) = 0
$
如果场要描述这一份物理表示，系数函数就必须与这种平凡作用相容。设在场分量空间中，相应的两个生成矩阵为
$
  D(S(alpha,beta)) = e^(i alpha cal(A) + i beta cal(B))
$
于是我们得到无质量粒子在参考动量处的完整交织条件
$
  cal(J)^3 u(vb(k), sigma) = sigma u(vb(k), sigma), cal(J)^3 v(vb(k), sigma) = -sigma v(vb(k), sigma) \
  cal(A) u(vb(k), sigma) = cal(B) u(vb(k), sigma) = 0, cal(A) v(vb(k), sigma) = cal(B) v(vb(k), sigma) = 0
$
这里的矩阵均作用于场分量空间。这就是有质量粒子与无质量粒子在场构造上最大的数学区别。
- 有质量时，我们要求参考系中的系数与整个 SO(3) 自旋表示相容。
- 无质量时，我们要求它同时满足确定螺旋度和 null rotations 平凡作用的条件。
// 它们是可以构造出来的！

如果$D^+ = D^- =$实矩阵，$v_l (vb(p), sigma, n) = u_l^* (vb(p), sigma, n)$。

#theorem(subname: [有质量与无质量粒子的场构造])[
  有质量粒子
  - 通过标准 boost 得到任意动量
    $
      u_(overline(l)) (vb(q), sigma, n) & = sqrt(M/q^0) sum_l D^+_(overline(l) l) (L(q)) u_l (0, sigma, n) \
      v_(overline(l)) (vb(q), sigma, n) & = sqrt(M/q^0) sum_l D^-_(overline(l) l) (L(q)) v_l (0, sigma, n) \
    $
  - 其中静止系系数必须满足
    $
      sum_(overline(sigma)) u_(overline(l)) (0, overline(sigma), n) vb(J)^((j_n))_(overline(sigma) sigma) &= sum_l vb(cal(J))_(overline(l) l) u_l (0, sigma, n) \
      sum_(overline(sigma)) v_(overline(l)) (0, overline(sigma), n) vb(J)^((j_n)*)_(overline(sigma) sigma) &= -sum_l vb(cal(J))_(overline(l) l) v_l (0, sigma, n)
    $
    即
    $
       "U"_0 D^((j)) (R) & = D^+(R) "U"_0 \
      "V"_0 D^((j)*) (R) & = D^-(R) "V"_0
    $

  无质量粒子满足
  - 通过标准 boost 得到任意动量
    $
      u_(overline(l)) (vb(q), sigma, n) & = sqrt(k^0/q^0) sum_l D^+_(overline(l) l) (L(q)) u_l (vb(k), sigma, n) \
      v_(overline(l)) (vb(q), sigma, n) & = sqrt(k^0/q^0) sum_l D^-_(overline(l) l) (L(q)) v_l (vb(k), sigma, n) \
    $
  - 但参考动量处必须满足
    $
       u_(overline(l)) (vb(k), sigma, n) e^(i theta sigma) & = sum_l D^+_(overline(l) l) (R(theta)) u_l (vb(k), sigma, n) \
      v_(overline(l)) (vb(k), sigma, n) e^(-i theta sigma) & = sum_l D^-_(overline(l) l) (R(theta)) v_l (vb(k), sigma, n)
    $
    $
      u_(overline(l)) (vb(k), sigma, n) & = sum_l D^+_(overline(l) l) (S(alpha,beta)) u_l (vb(k), sigma, n) \
      v_(overline(l)) (vb(k), sigma, n) & = sum_l D^-_(overline(l) l) (S(alpha,beta)) v_l (vb(k), sigma, n)
    $
]

后面对自旋$0,1/2$的场只讨论有质量的情形（零质量取有质量的零质量极限，且无奇异），对自旋$1$及以上的单独讨论零质量情形。

对固定的动量，$u_l (p,sigma)$ 中 $l$ 标记场分量，$sigma$ 标记单粒子态。每个物理极化对应一列系数，场的分量数不一定等于粒子可独立制备的极化数。

== 标量量子场

=== 标量量子场

回顾场的模式展开
$
  psi^+_l (x) = sum_(sigma,n) integral dd(vb(p), 3)/(2pi)^(3/2) e^(-i p dot x) u_l (vb(p), sigma, n) a(vb(p), sigma, n) \
  psi^-_l (x) = sum_(sigma,n) integral dd(vb(p), 3)/(2pi)^(3/2) e^(i p dot x) v_l (vb(p), sigma, n) a^dagger (vb(p), sigma, n)
$
这两个场系数满足交织条件
$
  sum_(overline(sigma)) u_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) u_l (vb(p), sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D^*_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) v_l (vb(p), sigma, n)
$
#newpara()
下面特别研究$M>0,j=0$的情况。这时不存在非平凡的自旋投影多重态，因此可以省略$sigma$和场分量指标$l$。

对于标量量子场，取$D^plus.minus (Lambda) = 1$，$D(W) = 1$，由交织关系
$
  u_l (vb(p)_Lambda) sqrt((Lambda p)^0) & = u_l (vb(p)) sqrt(p^0) \
  v_l (vb(p)_Lambda) sqrt((Lambda p)^0) & = v_l (vb(p)) sqrt(p^0)
$
*只考虑有质量的标量场*
$
  u(vb(p)) = v(vb(p)) = 1/sqrt(2 p^0)
$
无质量可看作质量趋于$0$的极限。可以得到标量量子场的模式展开
$
  phi.alt^+ (x) & = integral dd(vb(p)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(-i p dot x) a(vb(p)) \
  phi.alt^- (x) & = integral dd(vb(p)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(i p dot x) a^dagger (vb(p)) = (phi.alt^+ (x))^dagger
$
其中同类场部分对易或反对易为零
$
  [phi.alt^+ (x), phi.alt^+ (y)]_minus.plus & = 0 \
  [phi.alt^- (x), phi.alt^- (y)]_minus.plus & = 0
$
其中对易子是Boson；反对易子是Fermion。定义正频两点函数（positive-frequency two-point function）表达自由场在两个时空点之间的真空关联
$
  Delta_+ (M,x-y) &equiv [phi.alt^+ (x), phi.alt^- (y)]_minus.plus \
  &= integral (dd(vb(p)) dd(vb(p)')) / ((2 pi)^3 (2 p^0 2 p'^0)^(1/2)) e^(-i p dot x) e^(i p' dot y) delta(vb(p) - vb(p)') \
  &= integral dd(vb(p)) / ((2 pi)^3 2 p^0) e^(-i p dot (x-y))
$

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.10])[
    令 $z=x-y$。在 $z^2<0$ 时，证明
    $
      Delta_+ (M,z)=integral (dd(p,3))/((2 pi)^3 2 E_p) e^(-i p dot z)
          =M/(4 pi^2 sqrt(-z^2)) K_1 (M sqrt(-z^2)).
    $
  ]
]
#solution[
  测度 $dd(p,3)/(2E_p)$ 不变。对类空 $z$，选一个系使 $z=(0,vb(r))$，$r=abs(vb(r))=sqrt(-z^2)>0$。取极轴沿 $vb(r)$，径向变量记为 $p=abs(vb(p))$，角积分为
  $
    integral dd(Omega) e^(i vb(p) dot vb(r))
       =2 pi integral_(-1)^1 dd(u)e^(i p r u)=4 pi (sin(p r))/(p r).
  $
  故
  $
    Delta_+ (M,z)=1/(4 pi^2 r) integral_0^infinity dd(p)
      (p sin(p r))/sqrt(p^2+M^2) .
  $
  这里分母是 $4 pi^2 r$。为直接算出振荡积分，回到角积分前，写成收敛因子的积分。由 $integral_0^infinity dd(u)u^(-1/2)e^(-u)=sqrt(pi)$ 得
  $
    1/(2E_p)=1/(2sqrt(pi)) integral_0^infinity dd(s) s^(-1/2) e^(-s(vb(p)^2+M^2)).
  $
  可先给原动量积分乘 $e^(-epsilon vb(p)^2)$，完成高斯积分后再令 $epsilon ->0^+$。三个方向分别配方，
  $
    integral (dd(p,3))/(2 pi)^3 e^(-s vb(p)^2+i vb(p) dot vb(r))
      &=(4 pi s)^(-3/2) e^(-r^2/(4s)), \
    Delta_+ (M,z)&=1/(16 pi^2) integral_0^infinity (dd(s))/(s^2)
            e^(-M^2s-r^2/(4s)) \
      &=M^2/(16 pi^2) integral_0^infinity (dd(t))/(t^2)
            e^(-t-(M r)^2/(4t)) .
  $
  最后一步用了 $t=M^2 s$。利用第二类修正 Bessel 函数的积分表示
  $
    K_1 (w)=w/4 integral_0^infinity (dd(t))/(t^2)e^(-t-w^2/(4t)),
  $
  立即得到
  $
    Delta_+ (M,z)=M/(4 pi^2 r) K_1 (M r).
  $
  题单称其为汉克尔函数，右式的 $K_1$ 是一阶第二类修正 Bessel 函数。$M ->0$ 时 $K_1 (w) tilde 1/w$，结果为 $1/(4 pi^2 r^2)$。当 $M r$ 很大时关联指数衰减，但有限类空间隔处仍不为零。下一题要取正、负频之差才得到因果对易子。
]

#definition(subname: [标量量子场的产生、湮灭部分])[
  标量量子场的产生湮灭部分是产生湮灭算符的坐标空间展开
  $
    phi.alt^+ (x) & = integral dd(vb(p)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(-i p dot x) a(vb(p)) \
    phi.alt^- (x) & = integral dd(vb(p)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(i p dot x) a^dagger (vb(p)) = (phi.alt^+ (x))^dagger \
    Delta_+ (M,x-y) & = [phi.alt^+ (x), phi.alt^- (y)]_minus.plus = integral dd(vb(p)) / ((2 pi)^3 2 p^0) e^(-i p dot (x-y))
  $
]

==== 动量空间与坐标空间的产生与湮灭算符

考虑*动量空间的产生与湮灭算符*，前面分析了动量空间的结果
$
  [a(q), a^dagger (q')]_∓ & = delta(vb(q) - vb(q')) \
          [a(q), a(q')]_∓ & = [a^dagger (q), a^dagger (q')]_∓ = 0, space.quad a(q) Phi_0 = 0
$
以及粒子数算符
$
                     N & equiv integral dd(vb(p)) N(p), space.quad N(p) equiv a^dagger (p) a(p) \
  [N(p), a^dagger (q)] & = delta(vb(p) - vb(q)) a^dagger (q), space.quad [N, a^dagger (q)] = a^dagger (q) \
          [N(p), a(q)] & = -delta(vb(p) - vb(q)) a(q), space.quad [N, a(q)] = -a(q)
$
#newpara()
尝试在坐标空间做同样的事情，*坐标空间的产生与湮灭算符*满足
$
  [phi.alt^+ (x), phi.alt^- (x')]_∓ & = Delta_+ (M, x - x') \
  [phi.alt^+ (x), phi.alt^- (x')]_∓ & = [phi.alt^- (x), phi.alt^- (x')]_∓ = 0, space.quad phi.alt^+ (x) Phi_0 = 0
$
类似定义$tilde(N)$
$
  tilde(N)(t) & equiv integral dd(vb(x)) phi.alt^- (x) phi.alt^+ (x)
$
可以计算对易关系
$
  [tilde(N)(t), phi.alt^- (vb(x), t)] & = integral dd(vb(x)') phi.alt^- (vb(x)', t) Delta_+ (M, vb(x)' - vb(x), 0) \
  [tilde(N)(t), phi.alt^+ (vb(x), t)] & = -integral dd(vb(x)') phi.alt^+ (vb(x)', t) Delta_+ (M, vb(x) - vb(x)', 0)
$
比粒子数算符$[N, a^dagger] = a^dagger$多了对所有空间位置的积分。
#note[
  事实上
  $
    tilde(N)(t) &= integral dd(vb(x)) integral (dd(vb(p), vb(q)))/((2pi)^3 sqrt(2 p^0 2 q^0)) e^(i (p-q) dot x) a^dagger (vb(p)) a(vb(q)) \
    &= integral (dd(vb(p), vb(q)))/(sqrt(2 p^0 2 q^0)) delta(vb(p) - vb(q)) a^dagger (vb(p)) a(vb(q)) \
    &= integral dd(vb(p)) (a^dagger (vb(p)) a(vb(p)))/(2 p^0)
  $
  比较真正的总粒子数
  $
    N = integral dd(vb(p)) a^dagger (vb(p)) a(vb(p))
  $
  相差一个依赖动量的权重。问题不在于 Fourier 变换破坏了物理，而在于标量场的模式展开具有 Lorentz 协变性所要求的 $1/sqrt(2E_vb(p))$ 权重。这个权重使得 $phi.alt^-(x)$ 不能直接当作一个具有标准局域粒子数代数的“位置产生算符”。
]

#newpara()
单个坐标空间场算符 $phi^plus.minus (x)$ 的对易关系不是严格局域的，那么能否通过对空间进行适当加权，构造一个近似具有产生、湮灭意义的算符？

引入一个空间函数$rho(x)$作为*波包*的权重。定义
$
  tilde(phi.alt)^- (t) equiv integral dd(vb(x)) rho(vb(x)) phi.alt^- (vb(x), t)
$
其中$rho(x)$的作用是选择一个空间波包，而不是一个无限尖锐的空间点。则有
$
  [tilde(N)(t), tilde(phi.alt)^- (t)] &= integral dd(vb(x), vb(x)') rho(vb(x)') Delta_+ (M, vb(x)' - vb(x), 0) phi.alt^- (vb(x), t) = tilde(phi.alt)^- (t) \
  [tilde(N)(t), tilde(phi.alt)^+ (t)] &= -integral dd(vb(x), vb(x)') rho(vb(x)') Delta_+ (M, vb(x)' - vb(x), 0) phi.alt^+ (vb(x), t) = -tilde(phi.alt)^+ (t)
$
若存在下面的关系，最后一个等号就能成立
$
  rho(vb(x)) = 2 M integral dd(vb(x)') rho(vb(x)') Delta_+ (M, vb(x)' - vb(x), 0)
$
#note[
  但是事实上，对$rho$的定义式做Fourier变换，得到
  $
    tilde(rho)(vb(p)) = (2 M) / (2 p^0) tilde(rho)(vb(p))
  $
  这一般是不成立的，除非$tilde(rho)(vb(p)) = 0$，即$rho(x) = 0$。也就是说，严格来说，无法构造一个局域的坐标空间算符，使得它与粒子数算符具有标准的对易关系。但如果波包主要包含低动量：
  $
    abs(vb(p)) << M
  $
  非相对论近似下就有可以认为存在这样的波包算符。

  也就是说，严格的局域性与严格的粒子数代数是无法兼容的，但在非相对论近似下，它们可以近似兼容。
]
#newpara()

现在考虑$Delta_+$的空间分布
$
  Delta_+ (M, x) & = integral (dd(vb(p))) / ((2 pi)^3 2 p^0) e^(-i p dot x) \
$
类空间隔总可以选择一个参考系，使
$
  x = (0, vb(r))
$
此时
$
  sqrt(-x^2) = sqrt(vb(r)^2) = r
$
在类空间隔下的解析表达式
$
  Delta_+ (M, 0, vb(r)) & = integral (dd(vb(p), 3)) / ((2 pi)^3 2 sqrt(p^2 + M^2)) e^(i vb(p) dot vb(r)) \
                        & = 1/(4pi r^2) integral_0^oo dd(p) (p sin(p r)) / sqrt(p^2 + M^2) \
                        & = M / (4 pi^2 sqrt(-x^2)) K_1 (M sqrt(-x^2)) space.quad (x "类空", x^2<0)
$
其中 $K_1$ 是第一类修正 Bessel 函数（modified Bessel function of the second kind，阶数为1）
$
  K_1 (x) = integral_0^infinity dd(t) (t sin x t) / sqrt(1 + t^2)
$
#align(center, image("pic/chap2-k1.png", width: 65%))
- 在$x->0$有
  $
    K_1 (x) & = 1/x + O(x ln x)
  $
- 在$x->infinity$有
  $
    K_1 (x) & = sqrt(pi/(2 x)) e^(-x) (1 + O(1/x))
  $
因此对于较大的空间间隔$M R >> 1$
$
  Delta_+ (M, x) & approx 1/(2 M) integral (dd(vb(p)))/(2pi)^3 e^(i vb(p) dot vb(r)) \
                 & =^(M -> infinity, t=0) 1 / (2 M) delta(vb(x))
$
所以在非相对论低动量近似下
$
  2 M Delta_+ (M, x) & approx delta(vb(x)) \
        2 M tilde(N) & approx N
$
这意味着低能、长波长条件下，可以重新获得近似局域的粒子产生与湮灭图像。

#note(subname: [为什么不能同时要求严格位置局域与简单 Lorentz 协变性])[
  在动量空间中
  $
    [a(vb(p)), a^dagger (vb(p'))] = delta(vb(p) - vb(p')) \
  $
  如果只是想得到一个等时空间 delta 函数，我们可以定义另一种 Fourier 模式算符
  $
    b(t,vb(x)) = integral dd(vb(p)) / (2 pi)^(3/2) e^(- i E_p t + i vb(p) dot vb(x)) a(vb(p))
  $
  那么直接计算得到
  $
    [b(t,vb(x)), b^dagger (t,vb(x'))] = delta(vb(x) - vb(x')) \
  $
  它看起来非常符合普通量子力学中位置模式的直觉。但它与前面的 Lorentz 标量场
  $
    phi.alt^+ (x) = integral dd(vb(p)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(-i p dot x) a(vb(p))
  $
  缺少那个关键的$1/sqrt(2E_p)$因此它不按同样简单的局域 Lorentz 标量规律变换。而场算符 $phi(x)$ 的目标并不是实现严格的单粒子位置本征态，而是满足局域可观测量的相对论因果结构。
]

#theorem(subname: [坐标空间产生与湮灭算符的对易关系])[
  坐标空间产生与湮灭算符满足
  $
    [phi^+ (x), phi^- (x')]_∓ = Delta_+ (M, x - x'), space.quad phi^+ (x) Phi_0 = 0
  $
  其中
  $
    Delta_+ (M, x) = integral (dd(vb(p))) / ((2 pi)^3 2 p^0) e^(-i p dot x)
  $
  #three-line-table[
    | 对象 | 动量空间| 坐标空间正频／负频部分|
    | --- | --- | --- |
    | 基本算符 | $a(vb(p)),a^dagger(vb(p))$| $phi.alt^+(x),phi.alt^-(x)$|
    | 混合对易关系 | $delta^(3)(vb(p)-vb(p'))$| $Delta_+(M,x-x')$|
    | 粒子数表达式 | $N = integral dd(vb(p)) a^dagger(vb(p)) a(vb(p))$| $tilde(N) = integral dd(vb(x)) phi.alt^-(x) phi.alt^+(x)$|
    | 局域性 | 动量模式正交 | 正频部分单独具有非局域的空间核|
    | 低动量极限 | 无需近似 | $2 M Delta_+(M,x) approx delta^(3)(vb(x))$|
  ]
]

真空在类空分离的两点仍可有关联。若在 $A$ 处作局域操作 $U_A=e^(-i epsilon A)$，在类空分离处测量 $B$，则 $[A,B]=0$ 保证 $U_A^dagger B U_A=B$。因此不能用这种关联传递信号。对标量场，类空时 $Delta_+(z)$ 和 $Delta_+(-z)$ 相等，它们的差恰好为零。

=== 反粒子的引入

$phi^+$和$phi^-$场之间的不对易（或不反对易）将对构造$tilde(H)(x)$产生很大的困难。

如果$tilde(H)(x)$是由$phi^+$和$phi^-$场构造的，$tilde(H)(x)$在类空区对易要求$phi^+$和$phi^-$场之间必须是对易或反对易的，否则$phi^+$场与$phi^-$场之间必须达成某种平衡，以使$phi^+$场和$phi^-$场之间的不对易（或不反对易）的影响能够以某种形式被消掉。

为了寻找这种能够消除这种不对易性对$tilde(H)(x)$在类空区的对易性的影响的规律，将$phi^+$场和$phi^-$场进行一个线性组合
$
  phi(x) equiv kappa phi^+ (x) + lambda phi^- (x)
$
看是否能够实现这个线性组合场在类空区间的对易或反对易性质
$
  [phi(x), phi^dagger (y)]_∓ & = abs(kappa)^2 Delta_+ (M, x - y) ∓ abs(lambda)^2 Delta_+ (M, y - x) \
          [phi(x), phi(y)]_∓ & = kappa lambda {Delta_+ (M, x - y) ∓ Delta_+ (M, y - x)}
$
$Delta_+ (M, x - y)$是洛伦兹不变量，类空间隔可实现$x - y -> y - x$
$
  => Delta_+ (M, x - y) = Delta_+ (M, y - x)
$
选对易子和$abs(kappa) = abs(lambda)$。

产生和湮灭算符还有一个相角的任意性，$phi$前的一个整体常数是无关紧要的。可将$kappa$和$lambda$的值选择为$1$，即：
$
  phi(x) = phi^+ (x) + phi^- (x)
$
以这样一种组合的标量玻色子场$phi(x)$和其共轭$phi^dagger (x)$来构造$tilde(H)(x)$可以保证其类空区间相互对易。

#block(breakable: false)[
  #theorem(subname: [标量玻色子场在类空区间的对易性])[
    选择对易子和$abs(kappa) = abs(lambda)$，并将$kappa$和$lambda$的值选择为$1$，组合场
    $
      phi(x) = phi^+ (x) + phi^- (x)
    $
    在类空区间满足
    $
      [phi(x), phi^dagger (y)] = [phi(x), phi(y)] = 0
    $
  ]
]

引发问题：如$phi$场带某种守恒内部荷，$tilde(H)(x)$与生成此对称性的生成元对易，
$
  [Q^a, tilde(H)(x)] = 0
$
而
$
  [Q_a, phi^+ (x)]_- & = -q_a phi^+ (x) \
  [Q_a, phi^- (x)]_- & = q_a phi^- (x)
$
当荷$q_a != 0$时，若以$phi^+$和$phi^-$场为基本元素构造$tilde(H)(x)$，要保证$[Q^a, tilde(H)(x)] = 0$，每一项中含$phi^+$的数目和含$phi^-$的数目相等即可。

但若改用以$phi$和$phi^dagger$场作为基本元素来构造$tilde(H)(x)$，不管怎样构造，都不可能保证每一项中含$phi^+$的数目和含$phi^-$的数目相等。无法实现要求$[Q^a, tilde(H)(x)] = 0$。

以$phi$和$phi^dagger$场作为基本元素来构造$tilde(H)(x)$造成无法实现要求$[Q^a, tilde(H)(x)] = 0$的困难的根本原因是$phi$场不像$phi^+$那样有确定的荷，因为它是由带$-q_a$荷的$phi^+$部分和带$+q_a$荷的$phi^-$部分叠加而成的。

为了使$phi$场有确定的荷，将$phi$中的$phi^-$部分的粒子换为另外一种能使其带有$-q_a$荷但具有与原来粒子相同质量的标量玻色粒子，
$
  phi(x) = phi^+ (x) + phi^(+c dagger) (x)
$
$
            phi^+ (x) & = integral (dd(vb(p), 3)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(-i p dot x) a(vb(p)) \
  phi^(+c dagger) (x) & = integral (dd(vb(p), 3)) / ((2 pi)^(3/2) sqrt(2 p^0)) e^(i p dot x) a^(c dagger) (vb(p)) \
                      & = (phi^(+c) (x))^dagger
$
$
              [Q_a, phi^+ (x)]_- & = -q_a phi^+ (x) \
  [Q_a, (phi^(+c) (x))^dagger]_- & = -q_a (phi^(+c) (x))^dagger \
               [Q_a, a(vb(p))]_- & = -q_a a(vb(p)) \
            [Q_a, a^c (vb(p))]_- & = +q_a a^c (vb(p))
$
$a(vb(p))$和$a^c (vb(p))$是各带相反荷但具有相同质量的两种不同标量玻色子湮灭算符。

上标$c$用于指示电荷共轭，反映它是另一种具有同样质量但带相反荷的粒子。
$
  [phi(x), phi^dagger (y)] & = [phi^+ (x), phi^(+ dagger) (y)] - [phi^(+c) (x), phi^(+c dagger) (y)] \
                           & = Delta(M, x - y) =^"类空区间" 0 \
             [Q_a, phi(x)] & = -q_a phi(x)
$
$
  Delta(M, x) & = Delta_+ (M, x) - Delta_+ (M, -x) \
              & = integral (dd(vb(p))) / (2 p^0 (2 pi)^3) [e^(-i p dot x) - e^(i p dot x)]
$

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.11])[
    从 $Delta(M,z)=integral dd(p,3) (e^(-i p dot z)-e^(i p dot z))/[(2 pi)^3 2E_p]$ 出发，求 $dot(Delta)$，说明题单的 $-i cos(p^0 z^0)delta^3 (vb(z))$ 应怎样理解。
  ]
]
#solution[
  令 $t=z^0$。两项求导后同号，能量因子消掉分母的 $E_p$。在第二项作 $vb(p) -> -vb(p)$，
  $
    dot(Delta)(M,z)
      &=(-i)/2 integral (dd(p,3))/(2 pi)^3
        [e^(-i E_p t+i vb(p) dot vb(z))+e^(i E_p t-i vb(p) dot vb(z))] \
      &=-i integral (dd(p,3))/(2 pi)^3 e^(i vb(p) dot vb(z)) cos(E_p t) \
      &=-i cos(t sqrt(M^2-nabla^2)) delta^3 (vb(z)).
  $
  最后一行按傅里叶乘子定义，$sqrt(M^2-nabla^2)$ 在每个平面波上给 $E_p$。一般时刻不能把依赖积分变量的 $p^0$ 当作固定常数提出。类似地，$Delta$ 本身的傅里叶乘子为 $-i sin(E_p t)/E_p$，故
  $
    Delta(M,0,vb(z))=0, quad
    dot(Delta)(M,0,vb(z))=-i delta^3 (vb(z)), quad
    accent(Delta,dot.double)(M,0,vb(z))=0 .
  $
  这三条初值恰好用于等时正则关系。第 10 题还给出 $Delta_+ (M,z)=Delta_+ (M,-z)$（类空），所以其差 $Delta$ 在整个类空区消失。
]

第一式保证用以$phi$和$phi^dagger$场构造$tilde(H)(x)$可以使其在类空区间对易因而保证因果性。这只有两种粒子的质量相同才能达到！

第二式保证用以$phi$和$phi^dagger$场来构造$tilde(H)(x)$可以实现要求$[Q^a, tilde(H)(x)] = 0$。

如果$q_a != 0$，则$a^c (vb(p)) != a(vb(p))$。这时体系中具有两种带有相反荷但质量相同的玻色标量粒子。我们将这种质量相同但荷相反的粒子叫*反粒子*。

如果$q_a = 0$，则可以选择$a^c (vb(p)) = a(vb(p))$，此时，粒子本身就是它自己的反粒子，这样的粒子不带荷，相应的场是自共轭场$phi(x) = phi^dagger (x)$。

复数域为反粒子留出空间。

#block(breakable: false)[
  #definition(subname: [反粒子与自共轭场])[
    质量相同但荷相反的粒子叫反粒子。

    如果$q_a != 0$，则$a^c (vb(p)) != a(vb(p))$。如果$q_a = 0$，可以选择$a^c (vb(p)) = a(vb(p))$，此时粒子是它自己的反粒子，相应的场是自共轭场
    $
      phi(x) = phi^dagger (x)
    $
  ]
]

#block(breakable: false)[
  #theorem(subname: [引入反粒子后的标量场])[
    引入反粒子后，标量场
    $
      phi(x) = phi^+ (x) + phi^(+c dagger) (x)
    $ <text.maroon>
    满足
    $
      [phi(x), phi^dagger (y)] & = Delta(M, x - y) =^"类空区间" 0 \
                 [Q_a, phi(x)] & = -q_a phi(x)
    $ <text.maroon>
    $S$矩阵的相对论不变性和内部对称性不变性要求在体系中存在反粒子！
  ]
]

理论将粒子湮灭和反粒子产生等权重地分配在场的定义中，意味物理上把它们看成是“等价”的。从荷的角度，它意味着：
- 产生粒子“等价”于湮灭反粒子，或产生反粒子“等价”于湮灭粒子
- 粒子反粒子碰到一起将有发生*湮灭反应*的可能性！
这是狄拉克的空穴理论，空穴现在被反粒子所取代。

*关于反粒子的评注*：
- 我们生存在一个粒子的世界，所有反粒子都是不稳定的！
- 可理解为所有反粒子都碰上粒子而湮灭掉了！需要相互作用
- 但这要求现在世界中粒子的数目远大于反粒子的数目！
- 为什么会有这种*物质反物质的不对称性*？
- 它要求基本相互作用中有产生物质反物质不对称效应的项！
- $C$或$C P$破坏可望达到这个目的！

湮灭电荷为 $q$ 的粒子和产生电荷为 $-q$ 的反粒子都使总电荷减少 $q$。两项因而能有相同的荷变换性质，同时给出类空对易子所需的两种频率。

// 教案第 57 页
#block(breakable: false)[
=== 标量场的分立对称性变换性质

==== 空间反射变换

$
  P a^dagger (vb(p), sigma, n) P^(-1) &= eta a^dagger (cal(P) vb(p), sigma, n) \
  P a(vb(p), sigma, n) P^(-1) &= eta^* a(cal(P) vb(p), sigma, n) \
  P a(vb(p)) P^(-1) &= eta^* a(-vb(p)) \
  P a^c (vb(p)) P^(-1) &= eta^(c *) a^c (-vb(p))
$
]
$
  P phi^+ (x) P^(-1) &= eta^* phi^+ (cal(P) x) \
  P phi^(+c) (x) P^(-1) &= eta^(c *) phi^(+c) (cal(P) x)
$
空间反射变换后的场$phi_P = eta^* phi^+ + eta^c phi^(+c dagger)$及其共轭$phi_P^dagger$来构造$tilde(H)(x)$已能够使其在类空区间相互对易，并可以实现$[Q^a, tilde(H)(x)] = 0$！我们进一步可以通过选择$a$与$a^dagger$及$a^c$与$a^(c dagger)$之间的相对相角，使得在保证$phi = phi^+ + phi^(+c dagger)$的同时，还对称地有
$
  eta^c = eta^* => eta eta^c = 1
$

#exercise(count: false, subname: [2.12])[
  设 $phi=phi^+ + phi^(+c dagger)$，空间反射后的场为 $phi_P=eta^* phi^+ + eta^c phi^(+c dagger)$。由类空局域性和荷守恒讨论为何采用 $eta^c=eta^*$。
]
#solution[
  记 $A=phi^+$、$B=phi^(+c dagger)$，把已经反射的坐标重新标为 $x$。两个系数 $alpha=eta^*$、$beta=eta^c$ 都是单位模相位。$A$ 湮灭荷 $q$ 的粒子，$B$ 产生荷 $-q$ 的反粒子，所以 $[Q,A]=-q A$、$[Q,B]=-q B$。它们能够组成同一荷的场，荷守恒本身没有确定其相对相位。

  由独立模式的玻色对易关系，
  $
    [A(x),A^dagger (y)]&=Delta_+ (M,x-y), \
    [B(x),B^dagger (y)]&=-Delta_+ (M,y-x), \
    [A(x),B^dagger (y)]&=[B(x),A^dagger (y)]=0 .
  $
  要求反射后的场与原场能一起构造局域密度，检查二者的混合对易子。令 $z=x-y$，
  $
    [phi_P (x),phi^dagger (y)]
       &=alpha Delta_+ (M,z)-beta Delta_+ (M,-z) \
       & = (alpha-beta) Delta_+ (M,z) quad (z^2<0).
  $
  第 10 题说明这个正频函数一般非零。若原场和反射场相互局域，就必须 $alpha=beta$。此时 $P phi(x)P^(-1)=eta^* phi(cal(P)x)$，$eta eta^c=1$，由 $phi^dagger phi$ 等中性局域算符构造的密度具有所需性质。

  *条件的范围。* 若只要求 $phi_P$ 自身与 $phi_P^dagger$ 在类空区对易，系数变成 $abs(alpha)^2-abs(beta)^2=0$，任意两相位都会满足。仅此和荷守恒推不出题单的“必须”。上面明确用了与原场相互局域，或等价地在这组模式里要求宇称把同一个局域标量场映回自身乘整体相位。
]

无自旋的粒子和反粒子的联合宇称位相为偶。我们现在拥有统一的对$phi$场的空间反射变换：
$
  P phi(x) P^(-1) = eta^* phi(cal(P) x)
$
$eta^* = 1$为标量，$eta^* = -1$为赝标量。

// 教案第 58 页
#block(breakable: false)[
==== 时间反演变换

$
  T a^dagger (vb(p), sigma, n) T^(-1) &= (-1)^(j - sigma) a^dagger (cal(P) vb(p), -sigma, n) \
  T a(vb(p), sigma, n) T^(-1) &= (-1)^(j - sigma) a(cal(P) vb(p), -sigma, n) \
  T a(vb(p)) T^(-1) &= (-1)^(j - sigma) a(-vb(p)) \
  T a^c (vb(p)) T^(-1) &= (-1)^(j - sigma) a^c (-vb(p))
$
]
$
  T phi^+ (x) T^(-1) &= (-1)^(j - sigma) phi^+ (-cal(P) x) \
  T phi^(+c) (x) T^(-1) &= (-1)^(j - sigma) phi^(+c) (-cal(P) x)
$
无自旋的粒子和反粒子的联合时间宇称位相为偶。我们现在拥有统一的对$phi$场的时间反演变换：
$
  T phi(x) T^(-1) = (-1)^(j - sigma) phi(-cal(P) x)
$

// 教案第 59 页
==== 电荷共轭变换$C$

$
  C a(vb(p)) C^(-1) &= xi^* a^c (vb(p)) => C phi^+ (x) C^(-1) = xi^* phi^(+c) (plus.minus x) \
  C a^c (vb(p)) C^(-1) &= xi^(c *) a(vb(p)) => C phi^(+c) (x) C^(-1) = xi^(c *) phi^+ (plus.minus x)
$
不可以连续变形到单位变换的变换，需要判断它是幺正算符，还是反幺正算符。
$
  &C U_0 (Lambda, a) C^(-1) phi^(+,c) (x) C U_0^(-1) (Lambda, a) \
  &= C U_0 (Lambda, a) C^(-1) xi C phi^+ (plus.minus x) C^(-1) C U_0^(-1) (Lambda, a) \
  &= xi C U_0 (Lambda, a) phi^+ (plus.minus x) U_0^(-1) (Lambda, a) \
  &= xi C phi^+ (plus.minus Lambda x + a) \
  &= phi^(+,c) (Lambda x plus.minus a) C \
  &= U_0 (Lambda, plus.minus a) phi^(+,c) (x) U_0^(-1) (Lambda, plus.minus a) C
$
上式中$+$为幺正，$-$为反幺正。因此
$
  C U_0 (Lambda, a) C^(-1) = U_0 (Lambda, plus.minus a), quad
  U_0 (Lambda, plus.minus a) C = C U_0 (Lambda, a)
$
取$Lambda^mu _nu = g^mu _nu + omega^mu _nu$和$a^mu = epsilon^mu$，推到$omega$和$epsilon$一阶：
$
  U(1 + omega, epsilon) = 1 + i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho + ...
$
$
  C i J^(rho sigma) C^(-1) &= i J^(rho sigma) \
  C i P^rho C^(-1) &= plus.minus i P^rho => C P^rho C^(-1) = P^rho
$
$+$幺正，$-$反幺正。没有负能问题！

#block(breakable: false)[
对标量场：
$
  phi(x) = integral dd(vb(p), 3) / ((2 pi)^(3/2) sqrt(2 p^0))
    [e^(-i p dot x) a(vb(p)) + e^(i p dot x) a^(c dagger) (vb(p))]
$
]
$
  C phi(x) C^(-1) = integral dd(vb(p), 3) / ((2 pi)^(3/2) sqrt(2 p^0))
    [xi^* e^(minus.plus i p dot x) a^c (vb(p)) + xi^c e^(plus.minus i p dot x) a^dagger (vb(p))]
$
两项均在反幺正时发生时间倒流。应取$C$为幺正算符！
$
  C vb(J) C^(-1) &= vb(J), quad C vb(K) C^(-1) = vb(K) \
  C vb(P) C^(-1) &= vb(P), quad C H C^(-1) = H
$

// 教案第 60 页
#block(breakable: false)[
==== 电荷共轭变换$C$及$C P T$联合变换

$C$幺正算符：
$
  C phi^+ (x) C^(-1) &= xi^* phi^(+c) (x) \
  C phi^(+c) (x) C^(-1) &= xi^(c *) phi^+ (x)
$
]
电荷共轭变换后的场$phi_C = xi^* phi^(c+) + xi^c phi^(+dagger)$及其共轭$phi_C^dagger$来构造$tilde(H)(x)$已能够使其在类空区间相互对易，并可以实现$[Q^a, tilde(H)(x)] = 0$！我们进一步可以通过选择$a$与$a^dagger$、$a^c$与$a^(c dagger)$及$a$与$a^c$之间的相对相角，相角可以与$vb(p)$、$c$相关，使得在保证$phi = phi^+ + phi^(+c dagger)$和$phi_C = xi^* (phi^+ + phi^(+c dagger))$的同时，还对称地有
$
  xi^c = xi^* => xi xi^c = 1
$
无自旋的粒子和反粒子的联合电荷共轭宇称位相为偶。我们现在拥有统一的对$phi$场的电荷共轭变换：
$
  C phi(x) C^(-1) = xi^* phi^dagger (x)
$
对$C P T$联合变换：
$
  C P T phi(x) [C P T]^(-1) = xi^* (-1)^(j - sigma) eta^* phi^dagger (-x)
$

#block(breakable: false)[
  #theorem(subname: [标量场的分立对称性变换])[
    $
      P phi(x) P^(-1) &= eta^* phi(cal(P) x) \
      T phi(x) T^(-1) &= (-1)^(j - sigma) phi(-cal(P) x) \
      C phi(x) C^(-1) &= xi^* phi^dagger (x) \
      C P T phi(x) [C P T]^(-1) &= xi^* (-1)^(j - sigma) eta^* phi^dagger (-x)
    $
  ]
]

// 教案第 61 页
#block(breakable: false)[
=== 自由标量场的场方程、荷流矢量、哈密顿量和作用量、正则对易关系

==== 场方程、荷流矢量和荷

玻色统计，反粒子：
$
  phi(x) = integral dd(vb(p), 3) / ((2 pi)^(3/2) sqrt(2 p^0))
    [e^(-i p dot x) a(vb(p)) + e^(i p dot x) a^(c dagger) (vb(p))]
$
]
$
  U_0 (Lambda, a) phi(x) U_0^(-1) (Lambda, a) = phi(Lambda x + a)
$
$
  p^mu p_mu = M^2 => (partial^2 + M^2) phi(x) = 0
$
这是自由粒子场的*Klein–Gordon方程*！
$
  phi^* (x) (partial^2 + M^2) phi(x) - phi(x) (partial^2 + M^2) phi^* (x) = 0
$
流矢量：
$
  j_mu (x) equiv -i q { [partial_mu phi^* (x)] phi(x) - phi^* (x) [partial_mu phi(x)] },
  quad partial^mu j_mu (x) = 0
$
荷：
$
  integral dd(x, 3) j^0 (x,t)
  &= -i q integral dd(x, 3) { [partial^0 phi^* (x)] phi(x) - phi^* (x) partial^0 phi(x) } \
  &= q integral dd(p, 3) [a^dagger (vb(p)) a(vb(p)) - a^c (vb(p)) a^(c dagger) (vb(p))]
$
对中性粒子为零。
$
  [integral dd(x, 3) j^0 (x,t), a(vb(p))] &= -q a(vb(p)) \
  [integral dd(x, 3) j^0 (x,t), a^dagger (vb(p))] &= q a^dagger (vb(p)) \
  [integral dd(x, 3) j^0 (x,t), a^c (vb(p))] &= q a^c (vb(p)) \
  [integral dd(x, 3) j^0 (x,t), a^(c dagger) (vb(p))] &= -q a^(c dagger) (vb(p))
$
$
  Q(t) equiv integral dd(x, 3) j^0 (x,t) = Q^dagger (t)
$
$
  [Q, phi(x)] &= -q phi(x), quad [Q, phi^dagger (x)] = q phi^dagger (x) \
  dot(Q)(t) &= -integral dd(x, 3) nabla dot vb(j)(x,t) = 0 \
  C Q(t) C^(-1) &= q integral dd(p, 3) [a^(c dagger) (vb(p)) a^c (vb(p)) - a(vb(p)) a^dagger (vb(p))] \
  &= -Q(t)
$

#block(breakable: false)[
  #theorem(subname: [Klein–Gordon方程与守恒荷流])[
    $
      (partial^2 + M^2) phi(x) &= 0 \
      j_mu (x) &equiv -i q { [partial_mu phi^* (x)] phi(x) - phi^* (x) [partial_mu phi(x)] } \
      partial^mu j_mu (x) &= 0, quad Q(t) equiv integral dd(x, 3) j^0 (x,t), quad dot(Q)(t) = 0
    $ <text.maroon>
  ]
]

// 教案第 62 页
#block(breakable: false)[
==== 自共轭自由标量场的哈密顿量

自共轭自由标量场$phi = phi^+ + phi^(+dagger)$的哈密顿量就是体系的总能量算符：
$
  H'_0 &= integral dd(vb(p)) a^dagger (vb(p)) a(vb(p)) sqrt(vb(p)^2 + M^2) \
  &= integral dd(vb(p)) 1/2 sqrt(vb(p)^2 + M^2) : {a^dagger (vb(p)) a(vb(p)) + a(vb(p)) a^dagger (vb(p))} :
$
]
$:O:$代表对算符$O$的正规乘积，即将算符$O$中的湮灭算符排在右边。如果去掉正规乘积，将会导致真空的零点能。

验证哈密顿量算符确实是体系平移变换的生成元：
$
  a(q) Phi_(q_1 ... q_N) &= sum_(r=1)^N delta(q - q_r) Phi_(q_1 ... q_(r-1) q_(r+1) ... q_N) \
  H_0 Phi_(q_1 ... q_N) &= (sqrt(vb(q)_1^2 + M^2) + ... + sqrt(vb(q)_N^2 + M^2)) Phi_(q_1 ... q_N)
$
$
  H'_0 Phi_(q_1 ... q_N)
  &= integral dd(vb(p)) a^dagger (vb(p)) a(vb(p)) sqrt(vb(p)^2 + M^2) Phi_(q_1 ... q_N) \
  &= integral dd(vb(p)) a^dagger (vb(p)) sum_(r=1)^N delta(p - q_r) Phi_(q_1 ... q_(r-1) q_(r+1) ... q_N) sqrt(vb(p)^2 + M^2) \
  &= sum_(r=1)^N Phi_(q_1 ... q_(r-1) q_r q_(r+1) ... q_N) sqrt(vb(q)_r^2 + M^2) \
  &= H_0 Phi_(q_1 ... q_N) => H'_0 = H_0
$
可类似地讨论其它洛伦兹群生成元。

// 教案第 63 页
去掉正规乘积，将会导致真空的零点能，因常数的正规乘积为零：
$
  C equiv [a, a^dagger] => :C: := :[a, a^dagger]: = 0
$
哈密顿量的坐标空间表达：
$
  phi(x) = integral dd(vb(p)) / (2 pi)^(3/2) 1 / sqrt(2 p^0)
    [e^(-i p dot x) a(vb(p)) + e^(i p dot x) a^dagger (vb(p))]
$
$
  dot(phi)(x) &= i integral dd(vb(p)) / (2 pi)^(3/2) p^0 / sqrt(2 p^0)
    [-e^(-i p dot x) a(vb(p)) + e^(i p dot x) a^dagger (vb(p))] \
  nabla phi(x) &= i integral dd(vb(p)) / (2 pi)^(3/2) vb(p) / sqrt(2 p^0)
    [e^(-i p dot x) a(vb(p)) - e^(i p dot x) a^dagger (vb(p))]
$
#block(breakable: false)[
$dot(O)$是对$O$的时间依赖求导数。自共轭自由标量场哈密顿量还可表达为：
$
  H_0 = integral dd(vb(x)) 1/2 :[dot(phi)^2 (x) + (nabla phi(x))^2 + M^2 phi^2 (x)]:
$
]

#exercise(count: false, subname: [2.14])[
  对带电标量场，导出哈密顿量、作用量及正则对易关系。
]
#solution[
  取两套等质量且彼此对易的实标量场，定义
  $
    phi=(phi_1+i phi_2)/sqrt(2), quad
    phi^dagger=(phi_1-i phi_2)/sqrt(2).
  $
  两个实场作用量相加，交叉项相消，两个 $1/2$ 正好被复场的归一化吸收，
  $
    S_0&=1/2 sum_(r=1)^2 integral dd(x,4)
       [partial_mu phi_r partial^mu phi_r-M^2 phi_r^2] \
      &=integral dd(x,4)[partial_mu phi^dagger partial^mu phi-M^2 phi^dagger phi] .
  $
  作变分时把 $phi,phi^dagger$ 当作独立坐标。相应动量为
  $
    pi=(partial cal(L)_0)/(partial dot(phi))=dot(phi)^dagger, quad
    pi^dagger=(partial cal(L)_0)/(partial dot(phi)^dagger)=dot(phi).
  $
  Legendre 变换给出
  $
    H_0&=integral dd(x,3) : (pi dot(phi)+pi^dagger dot(phi)^dagger-cal(L)_0) : \
       &=integral dd(x,3) : [pi^dagger pi+nabla phi^dagger dot nabla phi
                       +M^2 phi^dagger phi] : .
  $
  实分量的正则关系为 $[phi_r (vb(x)),dot(phi)_s (vb(y))]=i delta_(r s) delta^3 (vb(x)-vb(y))$。由线性组合，
  $
    [phi(vb(x)),pi(vb(y))]
      &=1/2 (1+i(-i)) i delta^3 (vb(x)-vb(y))=i delta^3 (vb(x)-vb(y)), \
    [phi(vb(x)),pi^dagger (vb(y))]
      &=1/2 (1+i^2)i delta^3 (vb(x)-vb(y))=0.
  $
  另一对 $[phi^dagger (vb(x)),pi^dagger (vb(y))]=i delta^3 (vb(x)-vb(y))$。其余独立等时对易子全为零，包括 $[phi,phi^dagger]$ 和 $[pi,pi^dagger]$。

  在动量空间，令 $a=(a_1+i a_2)/sqrt(2)$、$b=(a_1-i a_2)/sqrt(2)$。于是 $phi$ 的正负频部分分别含 $a,b^dagger$，且
  $
    sum_(r=1)^2 a_(r p)^dagger a_(r p)
      &=a_p^dagger a_p+b_p^dagger b_p, \
    H_0&=integral dd(p,3) E_p (a_p^dagger a_p+b_p^dagger b_p).
  $
  两类激发的能量都为正，荷却相反。正规排序去掉了与粒子占据数无关的真空常数。
]

// 教案第 64 页
#block(breakable: false)[
==== 广义动量和作用量

第 14 题中，带电标量场有两个独立的实分量。先看其中一个实分量的正则动量和作用量。

将$phi(x)$取为体系的广义坐标，$H_0$在广义动量固定情形下对$phi(x)$的泛函微商定义了体系的广义动量对时间的导数的负值$-dot(pi)(x)$：
$
  -dot(pi)(x) equiv lr(frac(delta H_0, delta phi(x)) |)_("π固定")
    = (-nabla^2 + M^2) phi(x) = -accent(phi, dot.double)(x)
$
]
略去边界积分，在微商过程中将$dot(phi)$项固定。
$
  pi(x) = dot(phi)(x)
$
$
  S_0 &= integral dd(x, 4) :dot(phi)^2 (x): - integral dd(t) H_0 \
  &= integral dd(x, 4) 1/2 :[(partial_mu phi(x))^2 - M^2 phi^2 (x)]:
$
将作用量$S_0$取极值就得到场方程！

// 教案第 65 页
==== 等时对易关系与正则场方程

第 14 题中两个实分量彼此独立，各自满足等时对易关系
$
  [phi(vb(x),t), pi(vb(y),t)]_- &= i delta(vb(x) - vb(y)), quad pi(x) = dot(phi)(x) \
  [phi(vb(x),t), phi(vb(y),t)]_- &= [pi(vb(x),t), pi(vb(y),t)]_- = 0
$

#exercise(count: false, subname: [2.13])[
  由平面波展开和第 8、11 题证明 $[phi(vb(x),t),pi(vb(y),t)]=i delta^3 (vb(x)-vb(y))$，等时 $[phi,phi]=[pi,pi]=0$。
]
#solution[
  取 $[a_p,a_q^dagger]=delta^3 (vb(p)-vb(q))$，$pi=dot(phi)$，
  $
    phi(x)=integral (dd(p,3))/((2 pi)^(3/2)sqrt(2E_p))
     [a_p e^(-i p dot x)+a_p^dagger e^(i p dot x)] .
  $
  题单的展开写 $dd(p,3)/(2 pi)^3$。若用这个测度，须同时取 $[a_p,a_q^dagger]=(2 pi)^3 delta^3 (vb(p)-vb(q))$。两种配套选择给同一结果。

  第 8 题使两个湮灭项和两个产生项各自对易。余下的交叉项中，$[a_p^dagger,a_q]$ 多一个负号。用三维 $delta$ 做掉一重积分，
  $
    [phi(x),phi(y)]
      &=integral (dd(p,3))/((2 pi)^3 2E_p)
            [e^(-i p dot(x-y))-e^(i p dot(x-y))]=Delta(M,x-y), \
    [phi(x),pi(y)]&=partial_(y^0) Delta(M,x-y)=-dot(Delta)(M,x-y), \
    [pi(x),pi(y)]&=partial_(x^0) partial_(y^0) Delta(M,x-y)
          =-accent(Delta,dot.double)(M,x-y).
  $
  先求导再取 $x^0=y^0=t$。按第 11 题三条初值得
  $
    [phi(vb(x),t),pi(vb(y),t)]&=i delta^3 (vb(x)-vb(y)), \
    [phi(vb(x),t),phi(vb(y),t)]&=[pi(vb(x),t),pi(vb(y),t)]=0.
  $
]

$
  dot(phi)(vb(x),t) &= i [H_0, phi(vb(x),t)] = frac(delta H_0, delta pi(vb(x),t)) \
  dot(pi)(vb(x),t) &= i [H_0, pi(vb(x),t)] = -frac(delta H_0, delta phi(vb(x),t))
$

#exercise(count: false, subname: [2.15])[
  证明 $dot(phi)=i[H_0,phi]=(delta H_0)/(delta pi)$、$dot(pi)=i[H_0,pi]=-(delta H_0)/(delta phi)$。
]
#solution[
  先取实场，略去共同的时间标签和正规排序符号。
  $
    H_0=1/2 integral dd(y,3)[pi(vb(y))^2+(nabla phi(vb(y)))^2+M^2 phi(vb(y))^2].
  $
  对 $phi$ 变分时，$integral nabla phi dot nabla delta phi=-integral (nabla^2 phi)delta phi$，边界项按波包衰减舍去。因而
  $
    (delta H_0)/(delta pi)=pi, quad
    (delta H_0)/(delta phi)=(-nabla^2+M^2)phi .
  $
  再独立计算对易子。记 $delta_(y x)=delta^3 (vb(y)-vb(x))$。第一式中只有 $pi^2$ 贡献，第二式中只有梯度项和质量项贡献，
  $
    i[H_0,phi(vb(x))]
       &= i/2 integral dd(y,3)(-2i)pi(vb(y)) delta_(y x)=pi(vb(x)), \
    i[H_0,pi(vb(x))]
       &= -integral dd(y,3)[nabla_y phi(vb(y)) dot nabla_y delta_(y x)
                       +M^2 phi(vb(y)) delta_(y x)] \
       &=(nabla^2-M^2)phi(vb(x)).
  $
  两条路线一致。消去 $pi$ 得 $(partial_t^2-nabla^2+M^2)phi=0$。对第 14 题的复场，分别对两个实分量施行上述步骤，再合成 $dot(phi)=pi^dagger$、$dot(pi)=(nabla^2-M^2)phi^dagger$ 及其共轭。
]

#block(breakable: false)[
扣除作用量中的四度时空体积积分，我们就得到体系的拉格朗日量密度：
$
  S_0 &= integral dd(x, 4) cal(L)_0 \
  cal(L)_0 &= 1/2 :[(partial_mu phi(x))^2 - M^2 phi^2 (x)]: \
  pi(x) &= frac(partial cal(L)_0, partial dot(phi)(x)) = dot(phi)(x)
$
]

// 教案第 66 页
#block(breakable: false)[
#theorem(subname: [标量场结果集锦])[
  - 场及场方程：
    $
      phi(x) &= integral dd(vb(p), 3) / ((2 pi)^(3/2) sqrt(2 p^0))
        [e^(-i p dot x) a(vb(p)) + e^(i p dot x) a^(c dagger) (vb(p))] \
      (partial^2 + M^2) phi(x) &= 0
    $
  - #block(breakable: false)[
      哈密顿量、作用量与广义动量：
      $
        H_0 &= integral dd(vb(x)) 1/2 :[dot(phi)^2 (x) + (nabla phi(x))^2 + M^2 phi^2 (x)]: \
        S_0 &= integral dd(x, 4) cal(L)_0, quad cal(L)_0 = 1/2 :[(partial_mu phi(x))^2 - M^2 phi^2 (x)]: \
        pi(x) &= frac(partial cal(L)_0, partial dot(phi)(x)) = dot(phi)(x)
      $
    ]
  - 等时对易关系：
    $
      [phi(vb(x),t), pi(vb(y),t)]_- &= i delta(vb(x) - vb(y)) \
      [phi(vb(x),t), phi(vb(y),t)]_- &= [pi(vb(x),t), pi(vb(y),t)]_- = 0
    $
  - 正则场方程：
    $
      dot(phi)(vb(x),t) &= i [H_0, phi(vb(x),t)] = frac(delta H_0, delta pi(vb(x),t)) \
      dot(pi)(vb(x),t) &= i [H_0, pi(vb(x),t)] = -frac(delta H_0, delta phi(vb(x),t))
    $
  零质量标量场的结果可在有质量的标量场结果中将质量趋于零得到！
]
]

// 教案第 67 页
#block(breakable: false)[
*标量场的地位*：
- 是各种量子场中最简单、平庸的场！
- 总被拿来作为例子或玩具模型首先研究！
- 是公理化场论、构造性场论的研究对象！
- 但在现实世界刚刚发现其对应的基本粒子！Higgs？
- 是否它太简单了？
- 发现了很多它不好的性质！见第四章关于平庸性和不自然性的讨论。
]

自由标量场的每个空间 Fourier 模式都满足 $dot.double(phi)_vb(p)+E_p^2 phi_vb(p)=0$。用产生、湮灭算符计数时能量是各模式能量之和，用场和共轭动量表示时则能直接写出局域能量密度。

// 教案第 68 页
#block(breakable: false)[
== 旋量量子场

=== $gamma$矩阵

==== Clifford 代数与洛伦兹变换生成元

$
  sum_(overline(sigma)) u_(overline(l)) (0, overline(sigma), n) D_(overline(sigma) sigma)(R)
    = sum_l D^+_(overline(l) l)(R) u_l (0, sigma, n)
$
]
非平庸（平庸是恒等式）：
$
  sum_(overline(sigma)) u_(overline(l)) (0, overline(sigma), n) vb(J)^((j_n))_(overline(sigma) sigma)
    = sum_l vb(cal(J))_(overline(l) l) u_l (0, sigma, n)
$
$
  {gamma^mu, gamma^nu} = 2 g^(mu nu), quad
  cal(J)^(mu nu) equiv -i/4 [gamma^mu, gamma^nu] = -cal(J)^(nu mu)
$
$
  i [cal(J)^(mu nu), cal(J)^(rho sigma)]
  &= -i/16 [gamma^mu gamma^nu gamma^rho gamma^sigma - gamma^rho gamma^sigma gamma^mu gamma^nu
    - mu <=> nu - rho <=> sigma] \
  &= -i/16 [2 g^(nu rho) gamma^mu gamma^sigma - gamma^mu gamma^rho gamma^nu gamma^sigma
    - gamma^rho gamma^sigma gamma^mu gamma^nu \
  &quad - mu <=> nu - rho <=> sigma] \
  &= -i/16 [2 g^(nu rho) gamma^mu gamma^sigma - 2 g^(mu rho) gamma^nu gamma^sigma
    + gamma^rho gamma^mu gamma^nu gamma^sigma \
  &quad - gamma^rho gamma^sigma gamma^mu gamma^nu - mu <=> nu - rho <=> sigma] \
  &= -i/16 [2 g^(nu rho) gamma^mu gamma^sigma - 2 g^(mu rho) gamma^nu gamma^sigma
    + 2 gamma^rho gamma^mu g^(nu sigma) \
  &quad - gamma^rho gamma^mu gamma^sigma gamma^nu - gamma^rho gamma^sigma gamma^mu gamma^nu
    - mu <=> nu - rho <=> sigma] \
  &= -i/16 [2 g^(nu rho) gamma^mu gamma^sigma - 2 g^(mu rho) gamma^nu gamma^sigma
    + 2 gamma^rho gamma^mu g^(nu sigma) \
  &quad - 2 g^(mu sigma) gamma^rho gamma^nu - 2 g^(mu rho) gamma^nu gamma^sigma
    + 2 g^(nu rho) gamma^mu gamma^sigma \
  &quad - 2 gamma^rho gamma^nu g^(mu sigma) + 2 g^(nu sigma) gamma^rho gamma^mu
    - 2 g^(nu sigma) gamma^mu gamma^rho \
  &quad + 2 g^(mu sigma) gamma^nu gamma^rho - 2 gamma^sigma gamma^mu g^(nu rho)
    + 2 g^(mu rho) gamma^sigma gamma^nu \
  &quad + 2 g^(mu sigma) gamma^nu gamma^rho - 2 g^(nu sigma) gamma^mu gamma^rho
    + 2 gamma^sigma gamma^nu g^(mu rho) \
  &quad - 2 g^(nu rho) gamma^sigma gamma^mu] \
  &= g^(nu rho) cal(J)^(mu sigma) - g^(mu rho) cal(J)^(nu sigma)
    - g^(sigma mu) cal(J)^(rho nu) + g^(sigma nu) cal(J)^(rho mu)
$

// 教案第 69 页
#block(breakable: false)[
==== Clifford 代数的洛伦兹变换

$
  Lambda = 1 + omega, quad D(Lambda) = 1 + i/2 omega_(mu nu) cal(J)^(mu nu)
$
]
$
  [cal(J)^(mu nu), gamma^rho]
  &= -i/4 [gamma^mu gamma^nu gamma^rho - gamma^rho gamma^mu gamma^nu - mu <=> nu] \
  &= -i/4 [2 gamma^mu g^(nu rho) - gamma^mu gamma^rho gamma^nu - gamma^rho gamma^mu gamma^nu - mu <=> nu] \
  &= -i/4 [2 gamma^mu g^(nu rho) - 2 g^(mu rho) gamma^nu - mu <=> nu] \
  &= -i (gamma^mu g^(nu rho) - gamma^nu g^(mu rho))
$
$
  D(Lambda) gamma^rho D^(-1) (Lambda)
  &= gamma^rho + i/2 omega_(mu nu) [cal(J)^(mu nu), gamma^rho] \
  &= gamma^rho + 1/2 omega_(mu nu) (gamma^mu g^(nu rho) - gamma^nu g^(mu rho)) \
  &= gamma^rho + omega^rho _mu gamma^mu = (g^rho _mu + omega^rho _mu) gamma^mu \
  &= Lambda^rho _mu gamma^mu
$
$
  D(Lambda) 1 D^(-1) (Lambda) &= 1 \
  D(Lambda) cal(J)^(rho sigma) D^(-1) (Lambda) &= Lambda^rho _mu Lambda^sigma _nu cal(J)^(mu nu)
$

#block(breakable: false)[
  #theorem(subname: [Clifford 代数与洛伦兹变换])[
    $
      {gamma^mu, gamma^nu} &= 2 g^(mu nu) \
      cal(J)^(mu nu) &equiv -i/4 [gamma^mu, gamma^nu] \
      i [cal(J)^(mu nu), cal(J)^(rho sigma)]
      &= g^(nu rho) cal(J)^(mu sigma) - g^(mu rho) cal(J)^(nu sigma)
        - g^(sigma mu) cal(J)^(rho nu) + g^(sigma nu) cal(J)^(rho mu) \
      D(Lambda) gamma^rho D^(-1) (Lambda) &= Lambda^rho _mu gamma^mu \
      D(Lambda) cal(J)^(rho sigma) D^(-1) (Lambda) &= Lambda^rho _mu Lambda^sigma _nu cal(J)^(mu nu)
    $
  ]
]

// 教案第 70 页
==== Clifford 代数的完备性

任何多于4个的$gamma^mu$的乘积一定可用4个和4个以下的$gamma^mu$的乘积表达：
- 多于4个的$gamma^mu$的乘积至少有一对指标重复
- 将重复指标的这对$gamma^mu$可以去掉，相差$plus.minus 1$
- 剩下的$gamma^mu$的乘积如仍多于4个，重复上面过程
- 直到剩下的$gamma^mu$的乘积等于或少于4个

16个独立的$gamma^mu$：
$
  1, quad gamma^mu, quad cal(J)^(mu nu), quad gamma^mu gamma_5, quad gamma_5
$
$
  gamma_5 equiv i gamma^0 gamma^1 gamma^2 gamma^3,
  quad gamma_5^2 = 1, quad {gamma_5, gamma^mu} = 0
$
若用矩阵构造$gamma^mu$，16个独立自由度意味着至少需要在$sqrt(16) = 4$维空间才能实现！

// 教案第 71 页
==== Clifford 代数在 Minkowski 空间的非厄米性

$
  gamma^mu ket(a^mu) = a^mu ket(a^mu)
$
#block(breakable: false)[
不求和，从而
$
  2 g^(mu mu) ket(a^mu) = {gamma^mu, gamma^mu} ket(a^mu) = 2 a^mu a^mu ket(a^mu)
$
]
注：$gamma^mu$无共同本征态。
$
  (a^0)^2 = 1, quad (a^1)^2 = (a^2)^2 = (a^3)^2 = -1
$
- 若取$gamma^mu = gamma^(mu dagger)$，则$gamma^mu$的本征值是实的，$(a^0)^2 = (a^1)^2 = (a^2)^2 = (a^3)^2 = 1$。
- 若取$gamma^mu = -gamma^(mu dagger)$，则$gamma^mu$的本征值是虚的，$(a^0)^2 = (a^1)^2 = (a^2)^2 = (a^3)^2 = -1$。
- 只有取$gamma^0 = gamma^(0 dagger)$，$gamma^i = -gamma^(i dagger)$。
- 它导致$cal(J)^(sigma rho)$不全厄米，在场空间生成的表示不幺正！但不是在态空间。
- 但$cal(J)^(i j)$厄米，在场空间由纯转动生成的表示仍幺正！

#block(breakable: false)[
  #theorem(subname: [Clifford 代数的基与厄米性])[
    $
      1, quad gamma^mu, quad cal(J)^(mu nu), quad gamma^mu gamma_5, quad gamma_5
    $
    共16个独立的基。Minkowski空间中取
    $
      gamma^0 = gamma^(0 dagger), quad gamma^i = -gamma^(i dagger)
    $
    $cal(J)^(i j)$厄米，纯转动生成的场表示幺正。
  ]
]

// 教案第 72 页
==== Clifford 代数与时空转动的表示矩阵

厄米性的自洽取法：
$
  gamma^0 = gamma^(0 dagger), quad gamma^i = -gamma^(i dagger)
$
角动量的平方，$j = 1/2$：
$
  cal(J)^i = -1/2 epsilon_(i j k) cal(J)^(j k) = i/8 epsilon_(i j k) [gamma^j, gamma^k]
$
为什么要用Clifford代数构造的生成元来描述自旋$1/2$的场？存不存在其它的方式？
$
  cal(J)^i cal(J)^i
  &= -1/64 epsilon_(i j k) epsilon_(i j' k') [gamma^j, gamma^k] [gamma^(j'), gamma^(k')] \
  &= -1/32 [gamma^j, gamma^k] [gamma^j, gamma^k] \
  &= -1/32 [gamma^j gamma^k gamma^j gamma^k - gamma^j gamma^k gamma^k gamma^j \
  &quad - gamma^k gamma^j gamma^j gamma^k + gamma^k gamma^j gamma^k gamma^j] \
  &= -1/16 [gamma^j gamma^k gamma^j gamma^k - gamma^j gamma^k gamma^k gamma^j] \
  &= -1/16 [gamma^j (2 g^(k j) - gamma^j gamma^k) gamma^k - 9] \
  &= -1/16 [6 - 9 - 9] = 3/4 = 1/2 (1/2 + 1)
$

// 教案第 73 页
#block(sticky:true)[
==== Weyl 旋量表示与 Dirac 旋量表示
]

$
  psi_l^+ (x) &= sum_(sigma,n) integral dd(p,3) / (2 pi)^(3/2)
    e^(-i p dot x) u_l (vb(p),sigma,n) a(vb(p),sigma,n) \
  psi_l^- (x) &= sum_(sigma,n) integral dd(p,3) / (2 pi)^(3/2)
    e^(i p dot x) v_l (vb(p),sigma,n) a^dagger (vb(p),sigma,n)
$
$
  u(vb(p),sigma) &= sqrt(M/p^0) D(L(p)) u(0,sigma) \
  v(vb(p),sigma) &= sqrt(M/p^0) D(L(p)) v(0,sigma)
$
$
  sum_(overline(sigma)) u_(overline(l)) (0,overline(sigma),n) vb(J)^((j_n))_(overline(sigma) sigma)
  &= sum_l vb(cal(J))_(overline(l) l) u_l (0,sigma,n) \
  sum_(overline(sigma)) v_(overline(l)) (0,overline(sigma),n) vb(J)^((j_n) *)_(overline(sigma) sigma)
  &= -sum_l vb(cal(J))_(overline(l) l) v_l (0,sigma,n)
$
$
  [J^i, J^j] &= i epsilon_(i j k) J^k, quad J^i = -1/2 epsilon_(i j k) J^(j k) \
  [cal(J)^i, cal(J)^j] &= i epsilon_(i j k) cal(J)^k, quad cal(J)^i = -1/2 epsilon_(i j k) cal(J)^(j k)
$
旋量量子场：
$
  vb(cal(J)) = 1/2 vb(sigma) I, quad [sigma^i, sigma^j] = 2 i epsilon_(i j k) sigma^k
$
$
  cal(J)^2 = 1/4 vb(sigma) dot vb(sigma) I = 3/4 I = 1/2 (1/2 + 1) I
$
只考虑有质量的旋量场。无质量可以看作质量趋于零的极限。
- 非平庸的最低表示是$vb(J)^((1/2)) = 1/2 vb(sigma)$，即 *Weyl旋量表示*。
- $
    [sigma_2 sigma^i sigma_2, sigma_2 sigma^j sigma_2] = 2 i epsilon_(i j k) sigma_2 sigma^k sigma_2
  $
  $
    sigma_2 sigma^i sigma_2 = -sigma^(i *),
    quad vb(J)^((1/2) *) = 1/2 vb(sigma)^* = -1/2 sigma_2 vb(sigma) sigma_2
  $
  有两个互为共轭的Weyl旋量表示。
- $gamma$矩阵最低4维，考虑两个旋量表示的直和，$dim I = 2$，即 *Dirac旋量表示*。

// 教案第 74 页
#block(sticky:true)[
==== 静止旋量
]

$
  psi_l^+ (x) &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) u_l (vb(p),sigma) e^(-i p dot x) a(vb(p),sigma) \
  psi_l^(-c) (x) &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) v_l (vb(p),sigma) e^(i p dot x) a^(c dagger) (vb(p),sigma)
$
$
  sum_(overline(sigma)) u_(overline(m) overline(a)) (0,overline(sigma)) 1/2 vb(sigma)_(overline(sigma) sigma)
  &= sum_(m,a) underbrace(1/2 vb(sigma)_(overline(m) m) I_(overline(a) a), vb(cal(J))_(overline(l) l)) u_(m a) (0,sigma) \
  sum_(overline(sigma),overline(a)) v_(overline(m) overline(a)) (0,overline(sigma)) 1/2 (sigma_2 vb(sigma) sigma_2)_(overline(sigma) sigma)
  &= sum_(m,a) underbrace(1/2 vb(sigma)_(overline(m) m) I_(overline(a) a), vb(cal(J))_(overline(l) l)) v_(m a) (0,sigma)
$
$
  sum_(overline(sigma)) u_(overline(m) plus.minus) (0,overline(sigma)) 1/2 vb(sigma)_(overline(sigma) sigma)
  &= sum_m 1/2 vb(sigma)_(overline(m) m) u_(m plus.minus) (0,sigma) \
  sum_(overline(sigma)) v_(overline(m) plus.minus) (0,overline(sigma)) 1/2 (sigma_2 vb(sigma) sigma_2)_(overline(sigma) sigma)
  &= sum_m 1/2 vb(sigma)_(overline(m) m) v_(m plus.minus) (0,sigma)
$
$
  u_(m plus.minus) (0,sigma) = c_(plus.minus) delta_(m sigma), quad
  v_(m plus.minus) (0,sigma) = -i d_(plus.minus) (sigma_2)_(m sigma)
$
$plus.minus$代表$I$空间的分量，$-i$消去$sigma_2$中的$i$。

// 教案第 75 页
$
  sigma_2 = mat(0, -i; i, 0), quad
  cal(J)^i = -1/2 epsilon_(i j k) cal(J)^(j k) = mat(sigma^i / 2, 0; 0, sigma^i / 2)
$
原角标$l$现用$m = plus.minus 1/2, plus.minus$四个分量代表。选$c_+, d_+$或$c_-, d_-$为零，得到Weyl旋量。
#block(breakable: false)[
$
  mat(delim: "[", m = 1/2 "," +; m = -1/2 "," +; m = 1/2 "," -; m = -1/2 "," -)
$
$
  u(0,1/2) = mat(delim: "[", c_+; 0; c_-; 0), quad
  u(0,-1/2) = mat(delim: "[", 0; c_+; 0; c_-)
$
$
  v(0,1/2) = mat(delim: "[", 0; d_+; 0; d_-), quad
  v(0,-1/2) = -mat(delim: "[", d_+; 0; d_-; 0)
$
]

// 教案第 76 页
#block(sticky:true)[
==== 手征表象
]

$
  cal(J)^i = -1/2 epsilon_(i j k) cal(J)^(j k) = i/8 epsilon_(i j k) [gamma^j, gamma^k]
    = mat(sigma^i / 2, 0; 0, sigma^i / 2)
$
$
  e^(i phi cal(J)^3) = cos(phi/2) + i mat(sigma^3, 0; 0, sigma^3) sin(phi/2)
$
绕两圈回归。

Itzykson书中的手征表象：
$
  {gamma^mu, gamma^nu} = 2 g^(mu nu)
$
$
  [gamma^j, gamma^k] &= -2 i epsilon_(i j k) mat(sigma^i, 0; 0, sigma^i) \
  gamma^j &= mat(0, sigma^j; -sigma^j, 0) \
  gamma^j gamma^k &= mat(-sigma^j sigma^k, 0; 0, -sigma^j sigma^k) \
  gamma^0 &= mat(0, -I; -I, 0)
$

// 教案第 77 页
==== 空间反射对称性对 Dirac 旋量的要求

旋量量子场：
$
  D(Lambda) = e^(i/2 omega_(mu nu) cal(J)^(mu nu)), quad Lambda = e^omega
$
$
  cal(J)^(mu nu) = -i/4 [gamma^mu, gamma^nu], quad {gamma^mu, gamma^nu} = 2 g^(mu nu)
$
$
  beta = beta^(-1) = beta^dagger = gamma^0
$
$gamma^0$厄米，$gamma^i$反厄米。
$
  beta gamma^i beta^(-1) &= -gamma^i, quad beta gamma^0 beta^(-1) = gamma^0 \
  beta gamma^(mu dagger) beta &= gamma^mu \
  beta cal(J)^(i j) beta^(-1) &= cal(J)^(i j), quad beta cal(J)^(i 0) beta^(-1) = -cal(J)^(i 0) \
  &=> beta cal(J)^(rho sigma dagger) beta = cal(J)^(rho sigma)
$
$
  P vb(J) P^(-1) = vb(J), quad P vb(K) P^(-1) = -vb(K), quad L(p) equiv e^omega
$
$
  D(L(-vb(p))) &= D(cal(P) L(vb(p)) cal(P)^(-1)) \
  &= D(e^(cal(P) omega cal(P)^(-1))) = beta D(L(vb(p))) beta
$
$
  u(-vb(p),sigma) &= sqrt(m/p^0) beta D(L(p)) beta u(0,sigma) \
  v(-vb(p),sigma) &= sqrt(m/p^0) beta D(L(p)) beta v(0,sigma)
$
$
  P psi^plus.minus (x) P^(-1) prop psi^plus.minus (cal(P) x) \
  &=> beta u(0,sigma) = b_u u(0,sigma), quad beta v(0,sigma) = b_v v(0,sigma) \
  &=> b_u^2 = b_v^2 = 1
$

#block(breakable: false)[
  #theorem(subname: [空间反射对称性要求 Dirac 旋量])[
    $
      beta u(0,sigma) = b_u u(0,sigma), quad beta v(0,sigma) = b_v v(0,sigma), quad b_u^2 = b_v^2 = 1
    $
    $
      c_- = -b_u c_+, quad d_- = -b_v d_+
    $
  ]
]

// 教案第 78 页
$
  psi_l^+ (x) &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) u_l (vb(p),sigma) e^(-i p dot x) a(vb(p),sigma) \
  psi_l^(-c) (x) &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) v_l (vb(p),sigma) e^(i p dot x) a^(c dagger) (vb(p),sigma)
$
$
  u(vb(p),sigma) &= sqrt(M/p^0) D(L(p)) u(0,sigma) \
  v(vb(p),sigma) &= sqrt(M/p^0) D(L(p)) v(0,sigma)
$
$
  P a(vb(p),sigma,n) P^(-1) &= eta^* a(cal(P) vb(p),sigma,n) \
  P a^(c dagger) (vb(p),sigma,n) P^(-1) &= eta^c a^dagger (cal(P) vb(p),sigma,n)
$
$
  P psi_l^+ (x) P^(-1)
  &= eta^* (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) u_l (vb(p),sigma) e^(-i p dot x) a(-vb(p),sigma) \
  &= eta^* (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) u_l (-vb(p),sigma) e^(-i p dot cal(P) x) a(vb(p),sigma) \
  psi_l^+ (cal(P) x)
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) u_l (vb(p),sigma) e^(-i p dot cal(P) x) a(vb(p),sigma)
$
$
  P psi_l^(-c) (x) P^(-1)
  &= eta^c (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) v_l (vb(p),sigma) e^(i p dot x) a^(c dagger) (-vb(p),sigma) \
  &= eta^c (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) v_l (-vb(p),sigma) e^(i p dot cal(P) x) a^(c dagger) (vb(p),sigma) \
  psi_l^(-c) (cal(P) x)
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) v_l (vb(p),sigma) e^(i p dot cal(P) x) a^(c dagger) (vb(p),sigma)
$
$
  u(-vb(p),sigma) &= sqrt(m/p^0) beta D(L(p)) beta u(0,sigma) \
  v(-vb(p),sigma) &= sqrt(m/p^0) beta D(L(p)) beta v(0,sigma)
$
$
  P psi^plus.minus (x) P^(-1) prop psi^plus.minus (cal(P) x)
  &==> beta u(0,sigma) = b_u u(0,sigma), quad beta v(0,sigma) = b_v v(0,sigma) \
  &==> b_u^2 = b_v^2 = 1
$

// 教案第 79 页
旋量量子场：
$
  D(Lambda) = e^(i/2 omega_(mu nu) cal(J)^(mu nu)), quad Lambda = e^omega, quad
  cal(J)^(mu nu) = -i/4 [gamma^mu,gamma^nu], quad {gamma^mu,gamma^nu} = 2 g^(mu nu)
$
$
  gamma^j = mat(0, sigma^j; -sigma^j, 0), quad
  gamma^0 = mat(0, -I; -I, 0)
$
$
  u(0,1/2) &= 1/sqrt(2) vec(delim: "[", 1,0,-b_u,0), quad
  u(0,-1/2) = 1/sqrt(2) vec(delim: "[", 0,1,0,-b_u) \
  v(0,1/2) &= 1/sqrt(2) vec(delim: "[", 0,1,0,-b_v), quad
  v(0,-1/2) = 1/sqrt(2) vec(delim: "[", -1,0,b_v,0)
$
$
  beta = beta^(-1) = beta^dagger = gamma^0
$
$gamma^0$厄米，$gamma^i$反厄米：
$
  beta gamma^i beta^(-1) = -gamma^i, quad
  beta gamma^0 beta^(-1) = gamma^0, quad
  beta gamma^(mu dagger) beta = gamma^mu
$
$
  beta cal(J)^(i j) beta^(-1) = cal(J)^(i j), quad
  beta cal(J)^(i 0) beta^(-1) = -cal(J)^(i 0)
  ==> beta cal(J)^(rho sigma dagger) beta = cal(J)^(rho sigma)
$
$
  P vb(J) P^(-1) = vb(J), quad P vb(K) P^(-1) = -vb(K), quad L(p) equiv e^omega
$
$
  D(L(-vb(p))) &= D(cal(P) L(vb(p)) cal(P)^(-1)) \
  &= D(e^(cal(P) omega cal(P)^(-1))) = beta D(L(vb(p))) beta
$
#block(breakable: false)[
*空间反射对称性要求Dirac旋量*：
$
  c_- = -b_u c_+, quad d_- = -b_v d_+
$
]

#block(breakable: false)[
  #theorem(subname: [空间反射对Dirac旋量的约束])[
    $
      beta u(0,sigma) = b_u u(0,sigma), quad beta v(0,sigma) = b_v v(0,sigma), quad b_u^2 = b_v^2 = 1 \
      c_- = -b_u c_+, quad d_- = -b_v d_+
    $
  ]
]

要求一阶场方程的解满足质量壳条件，便需要
$
  (gamma^mu p_mu+M)(gamma^nu p_nu-M)=p^2-M^2.
$
由于 $p_mu p_nu$ 对称，左边只取决于两个 $gamma$ 矩阵的反对易子。这正是 Clifford 代数出现的原因。

// 教案第 80 页
=== 费米统计

将$psi_l^+ (x)$和$psi_l^(-c) (x)$进行线性组合来构造$tilde(H)(x)$以保证其在类空区间的对易性。
$
  psi(x) = kappa psi^+ (x) + lambda psi^(-c) (x)
$
$
  [psi_l (x),psi_(overline(l))^dagger (y)]_minus.plus
  = integral dd(vb(p)) [abs(kappa)^2 N_(l overline(l)) (vb(p)) e^(-i p dot (x-y))
  minus.plus abs(lambda)^2 M_(l overline(l)) (vb(p)) e^(i p dot (x-y))]
$
$
  N_(l overline(l)) (vb(p)) &equiv sum_sigma u_l (vb(p),sigma) u_(overline(l))^* (vb(p),sigma) \
  M_(l overline(l)) (vb(p)) &equiv sum_sigma v_l (vb(p),sigma) v_(overline(l))^* (vb(p),sigma)
$
$
  N(0) = 1/2 (1+b_u beta), quad M(0) = 1/2 (1+b_v beta)
$
$
  N(vb(p)) &= M/(2 p^0) D(L(p)) [1+b_u beta] D^dagger (L(p)) \
  M(vb(p)) &= M/(2 p^0) D(L(p)) [1+b_v beta] D^dagger (L(p))
$

// 教案第 81 页
$
  D(Lambda) gamma^rho D^(-1) (Lambda) = Lambda_sigma^rho gamma^sigma
$
$
  [e^(i/2 cal(J)^(mu nu dagger) omega_(mu nu))]
  = [e^(i/2 cal(J)^(mu nu) omega_(mu nu))]^(-1,dagger)
  ==> beta D(L(vb(p))) beta = D^(dagger -1) (L(vb(p)))
$
$
  D(L(vb(p))) beta D^(-1) (L(vb(p))) &= L_mu^0 (p) gamma^mu = p_mu gamma^mu/M \
  D(L(vb(p))) D^dagger (L(vb(p)))
  &= D(L(vb(p))) beta D^(-1) (L(vb(p))) beta = p_mu gamma^mu beta/M
$
$
  N(vb(p)) = 1/(2 p^0) [p^mu gamma_mu + b_u M] beta, quad
  M(vb(p)) = 1/(2 p^0) [p^mu gamma_mu + b_v M] beta
$
$
  [psi_l (x),psi_(overline(l))^dagger (y)]_minus.plus
  &= bracket.l abs(kappa)^2 (i gamma^mu partial_(x,mu) + b_u M) beta Delta_+ (x-y) \
  &quad minus.plus abs(lambda)^2 (-i gamma^mu partial_(x,mu) + b_v M) beta Delta_+ (y-x) bracket.r_(l overline(l))
$
$
  abs(kappa)^2 = minus.plus abs(lambda)^2, quad b_u abs(kappa)^2 = plus.minus b_v abs(lambda)^2
  attach(arrow.r.double, t: M != 0) kappa = lambda = 1, quad b_u = -b_v = 1
$
$-1$选择等价乘$gamma_5$，与Weinberg书符号相反。
$
  N(vb(p)) = 1/(2 p^0) [p^mu gamma_mu + M] beta, quad
  M(vb(p)) = 1/(2 p^0) [p^mu gamma_mu - M] beta
$

#block(breakable: false)[
  #theorem(subname: [旋量场的费米统计])[
    类空区间的条件要求取反对易子。系数取
    $
      kappa = lambda = 1, quad b_u = -b_v = 1
    $
  ]
]

// 教案第 82 页
$
  u(0,1/2) &= 1/sqrt(2) vec(delim: "[", 1,0,-1,0), quad
  u(0,-1/2) = 1/sqrt(2) vec(delim: "[", 0,1,0,-1) \
  v(0,1/2) &= 1/sqrt(2) vec(delim: "[", 0,1,0,1), quad
  v(0,-1/2) = 1/sqrt(2) vec(delim: "[", -1,0,-1,0)
$
$
  gamma_mu^T = -cal(C) gamma_mu cal(C)^(-1), quad
  cal(C) equiv i gamma^2 beta = -cal(C)^(-1) = mat(-i sigma^2,0;0,i sigma^2)
$
$
  gamma_mu^* = -beta cal(C) gamma_mu cal(C)^(-1) beta, quad
  cal(J)_(mu nu)^T = -cal(C) cal(J)_(mu nu) cal(C)^(-1)
$
$
  gamma_1^3 = cal(C) gamma_1^3 cal(C)^(-1), quad
  gamma_0^2 = -cal(C) gamma_0^2 cal(C)^(-1)
$
$
  [e^(i/2 cal(J)^(mu nu) omega_(mu nu))]^*
  &= beta cal(C) [e^(i/2 cal(J)^(mu nu) omega_(mu nu))] cal(C)^(-1) beta \
  D(L(vb(p)))^* &= beta cal(C) D(L(vb(p))) cal(C)^(-1) beta
$
$
  cal(C)^(-1) beta u(0,sigma) &= v(0,sigma), quad cal(C)^(-1) beta v(0,sigma) = u(0,sigma) \
  u_l^* (vb(p),sigma) &= beta cal(C) v_l (vb(p),sigma), quad
  v_l^* (vb(p),sigma) = beta cal(C) u_l (vb(p),sigma)
$
$beta cal(C)$的效果：$u$、$v$互换加共轭。
$
  beta gamma_5 beta^(-1) &= -gamma_5, quad cal(C) gamma_5 cal(C)^(-1) = gamma_5^T \
  beta cal(C) gamma_5 cal(C)^(-1) beta &= -gamma_5^*, quad [cal(J)^(mu nu),gamma_5] = 0 \
  gamma_5 &equiv i gamma^0 gamma^1 gamma^2 gamma^3, quad gamma_5^2 = 1, quad {gamma_5,gamma^mu} = 0
$

// 教案第 83 页
$
  gamma_5 = mat(I,0;0,-I), quad
  P_L equiv (1-gamma_5)/2 = mat(0,0;0,I), quad
  P_R equiv (1+gamma_5)/2 = mat(I,0;0,0)
$
$
  P_L + P_R = 1, quad
  u_mat(delim: #none, L; R) (vb(p),sigma) equiv P_mat(delim: #none, L; R) u(vb(p),sigma), quad
  v_mat(delim: #none, L; R) (vb(p),sigma) equiv P_mat(delim: #none, L; R) v(vb(p),sigma)
$
$
  [D(Lambda),P_mat(delim: #none, L; R)] &= 0 \
  u_mat(delim: #none, L; R) (vb(p),sigma) &= sqrt(M/p^0) D(L(p)) u_mat(delim: #none, L; R) (0,sigma) \
  v_mat(delim: #none, L; R) (vb(p),sigma) &= sqrt(M/p^0) D(L(p)) v_mat(delim: #none, L; R) (0,sigma)
$

#block(breakable: false)[
  #definition(subname: [左右手征投影])[
    $
      gamma_5 = i gamma^0 gamma^1 gamma^2 gamma^3, quad
      P_L = (1-gamma_5)/2, quad P_R = (1+gamma_5)/2
    $
    $P_L$、$P_R$与$D(Lambda)$对易。
  ]
]

// 教案第 84 页
*最后的$gamma$矩阵结果*：Itzykson-Zuber书中手征表象，可以相差一个实正交变换。
$
  gamma^0 = beta = mat(0,-I;-I,0), quad
  gamma^i = mat(0,sigma^i;-sigma^i,0), quad gamma_5 = mat(I,0;0,-I)
$
$
  sigma^1 = mat(0,1;1,0), quad sigma^2 = mat(0,-i;i,0), quad
  sigma^3 = mat(1,0;0,-1), quad cal(C) = mat(-i sigma^2,0;0,i sigma^2)
$
$
  u(0,1/2) &= 1/sqrt(2) vec(delim: "[", 1,0,-1,0), quad
  u(0,-1/2) = 1/sqrt(2) vec(delim: "[", 0,1,0,-1) \
  v(0,1/2) &= 1/sqrt(2) vec(delim: "[", 0,1,0,1), quad
  v(0,-1/2) = 1/sqrt(2) vec(delim: "[", -1,0,-1,0)
$
注：$gamma_5 u(vb(p),sigma)$、$gamma_5 v(vb(p),sigma)$对应$b_u = -b_v = -1$的选择！
$
  gamma_5 cal(C)^(-1) u(0,-sigma) &= (-1)^(1/2-sigma) u(0,sigma) \
  gamma_5 cal(C)^(-1) v(0,-sigma) &= (-1)^(1/2-sigma) v(0,sigma)
$
$
  beta = beta^*
  &==> D^* (L(-vb(p))) = beta D^* (L(vb(p))) beta \
  &= gamma_5 beta D^* (L(vb(p))) beta gamma_5
   = gamma_5 cal(C) D(L(vb(p))) gamma_5 cal(C)^(-1)
$
$
  (-1)^(1/2+sigma) u^* (-vb(p),-sigma) &= -gamma_5 cal(C) u(vb(p),sigma) \
  (-1)^(1/2+sigma) v^* (-vb(p),-sigma) &= -gamma_5 cal(C) v(vb(p),sigma)
$

// 教案第 85 页
==== 计算$D(L(p))$

证明$B(abs(vb(p)))$是推进变换：
$
  L(p) = R(hat(p)) B(abs(vb(p))) R^(-1) (hat(p)), quad gamma equiv sqrt(vb(p)^2+M^2)/M
$
$
  B(abs(vb(p)))
  &= mat(gamma,0,0,sqrt(gamma^2-1);0,1,0,0;0,0,1,0;sqrt(gamma^2-1),0,0,gamma) \
  &= exp mat(0,0,0,op("arc cosh")(gamma);0,0,0,0;0,0,0,0;op("arc cosh")(gamma),0,0,0)
$
$
  &mat(0,0,0,op("arc cosh")(gamma);0,0,0,0;0,0,0,0;op("arc cosh")(gamma),0,0,0)^(2 n) \
  &= mat(op("arc cosh")^(2 n)(gamma),0,0,0;0,0,0,0;0,0,0,0;0,0,0,op("arc cosh")^(2 n)(gamma))
$
$
  &mat(0,0,0,op("arc cosh")(gamma);0,0,0,0;0,0,0,0;op("arc cosh")(gamma),0,0,0)^(2 n + 1) \
  &= mat(0,0,0,op("arc cosh")^(2 n+1)(gamma);0,0,0,0;0,0,0,0;op("arc cosh")^(2 n+1)(gamma),0,0,0)
$
$
  sum_(n=0) 1/((2 n)!) op("arc cosh")^(2 n) (gamma) &= gamma \
  sum_(n=1) 1/((2 n+1)!) op("arc cosh")^(2 n+1) (gamma)
  &= sinh(op("arc cosh")^(2 n+1) (gamma)) = sqrt(gamma^2-1)
$
纯推进变换：
$
  omega_3^0 = omega_03 = -omega_30 = omega_0^3 = op("arc cosh")(gamma), quad
  omega_rho^sigma =^"其它" 0
$

// 教案第 86 页
$
  B(abs(vb(p))) = e^omega, quad
  D(L(vb(p))) = D(R(hat(p))) D(B(abs(vb(p)))) D(R^(-1) (hat(p)))
$
$
  D(B(abs(vb(p)))) &= e^(i omega_03 cal(J)^03) \
  &= mat(e^(1/2 omega_03 sigma^3),0;0,e^(-1/2 omega_03 sigma^3)) \
  &= cosh(1/2 omega_03) + mat(sigma^3, 0; 0, -sigma^3) sinh(1/2 omega_03)
$
$
  cal(J)^03 &= -i/4 [gamma^0,gamma^3] \
  &= -i/2 mat(0,-I;-I,0) mat(0,sigma^3;-sigma^3,0) = -i/2 mat(sigma^3, 0; 0, -sigma^3)
$
$
  hat(p) = (sin theta cos phi,sin theta sin phi,cos theta)
$
$
  cal(J)^i = -1/2 epsilon_(i j k) cal(J)^(j k)
  = i/8 epsilon_(i j k) [gamma^j,gamma^k] = mat(sigma^i/2,0;0,sigma^i/2)
$
$
  D(R(hat(p))) &= e^(-i phi cal(J)^3) e^(-i theta cal(J)^2) \
  &= [cos(phi/2) - i mat(sigma^3, 0; 0, sigma^3) sin(phi/2)]
     [cos(theta/2) - i mat(sigma^2, 0; 0, sigma^2) sin(theta/2)] \
  &= cos(phi/2) cos(theta/2) - i mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2) \
  &quad - i mat(sigma^3, 0; 0, sigma^3) sin(phi/2) cos(theta/2) + i mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2)
$
$
  D(R^(-1) (hat(p))) &= cos(phi/2) cos(theta/2) + i mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2) \
  &quad + i mat(sigma^3, 0; 0, sigma^3) sin(phi/2) cos(theta/2) - i mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2)
$

// 教案第 87 页
$
  D(B(abs(vb(p)))) &= cosh(1/2 op("arc cosh")(gamma)) \
  &quad + mat(sigma^3, 0; 0, -sigma^3) sinh(1/2 op("arc cosh")(gamma))
$
$
  &D(R(hat(p))) mat(sigma^3, 0; 0, -sigma^3) D(R^(-1) (hat(p))) \
  &= mat(sigma^3, 0; 0, -sigma^3) bracket.l
    cos(phi/2) cos(theta/2) + i mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2) \
  &quad - i mat(sigma^3, 0; 0, sigma^3) sin(phi/2) cos(theta/2) - i mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2)
    bracket.r \
  &quad times bracket.l cos(phi/2) cos(theta/2) + i mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2) \
  &quad + i mat(sigma^3, 0; 0, sigma^3) sin(phi/2) cos(theta/2) - i mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2)
    bracket.r \
  &= mat(sigma^3, 0; 0, -sigma^3) bracket.l bracket.l
    cos(phi/2) cos(theta/2) + i mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2) \
  &quad - i mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2) bracket.r^2 + sin^2 (phi/2) cos^2 (theta/2) \
  &quad -2 i bracket.l mat(sigma^1, 0; 0, sigma^1) cos(phi/2) sin(theta/2)
    + mat(sigma^2, 0; 0, sigma^2) sin(phi/2) sin(theta/2) bracket.r \
  &quad times sin(phi/2) cos(theta/2) bracket.r
$

// 教案第 88 页
$
  &D(R(hat(p))) mat(sigma^3, 0; 0, -sigma^3) D(R^(-1) (hat(p))) \
  &= mat(sigma^3, 0; 0, -sigma^3) bracket.l cos^2 (theta/2) - sin^2 (theta/2) \
  &quad - 2 i bracket.l -mat(sigma^2, 0; 0, sigma^2) cos(phi/2) sin(theta/2)
      + mat(sigma^1, 0; 0, sigma^1) sin(phi/2) sin(theta/2) bracket.r \
  &quad times cos(phi/2) cos(theta/2) \
  &quad - 2 i bracket.l mat(sigma^1, 0; 0, sigma^1) cos(phi/2) sin(theta/2)
      + mat(sigma^2, 0; 0, sigma^2) sin(phi/2) sin(theta/2) bracket.r \
  &quad times sin(phi/2) cos(theta/2) bracket.r
$

// 教案第 89 页
$
  &D(R(hat(p))) mat(sigma^3, 0; 0, -sigma^3) D(R^(-1) (hat(p))) \
  &= mat(sigma^3, 0; 0, -sigma^3) bracket.l
    cos theta - i bracket.l -mat(sigma^2, 0; 0, sigma^2) cos^2 (phi/2) sin theta \
  &quad + 1/2 mat(sigma^1, 0; 0, sigma^1) sin phi sin theta bracket.r \
  &quad - i/2 mat(sigma^1, 0; 0, sigma^1) sin phi sin theta - i mat(sigma^2, 0; 0, sigma^2) sin^2 (phi/2) sin theta
    bracket.r \
  &= mat(sigma^3, 0; 0, -sigma^3) bracket.l
    cos theta + i mat(sigma^2, 0; 0, sigma^2) cos phi sin theta - i mat(sigma^1, 0; 0, sigma^1) sin phi sin theta bracket.r \
  &= mat(sigma^3, 0; 0, -sigma^3) cos theta + mat(sigma^1, 0; 0, -sigma^1) cos phi sin theta
    + mat(sigma^2, 0; 0, -sigma^2) sin phi sin theta
$

// 教案第 90 页
$
  D(L(vb(p))) &= cosh(1/2 op("arc cosh")(gamma)) \
  &quad + mat(Theta(theta,phi),0;0,-Theta(theta,phi)) sinh(1/2 op("arc cosh")(gamma))
$
$
  Theta(theta,phi) &= sigma^3 cos theta + sigma^1 cos phi sin theta + sigma^2 sin phi sin theta \
  &= mat(cos theta, e^(-i phi) sin theta; e^(i phi) sin theta, -cos theta)
$

#block(breakable: false)[
  #theorem(subname: [旋量的推进变换])[
    $
      D(L(vb(p))) &= cosh(1/2 op("arc cosh")(gamma)) \
      &quad + mat(Theta(theta,phi),0;0,-Theta(theta,phi)) sinh(1/2 op("arc cosh")(gamma))
    $
    $
      Theta(theta,phi) = mat(cos theta,e^(-i phi) sin theta;e^(i phi) sin theta,-cos theta)
    $
  ]
]

// 教案第 91 页
==== 计算$u(vb(p),sigma)$、$v(vb(p),sigma)$
$
  Theta(theta,phi) vec(1,0) &= vec(cos theta, e^(i phi) sin theta) \
  Theta(theta,phi) vec(0,1) &= vec(e^(-i phi) sin theta, -cos theta)
$
#block(breakable: false)[
上下符号分别对应$u(vb(p),1/2)$与$v(vb(p),-1/2)$：
$
  1/sqrt(2 gamma) vec(delim: "[",
    plus.minus cosh(1/2 op("arc cosh")(gamma)) plus.minus cos theta sinh(1/2 op("arc cosh")(gamma)),
    plus.minus e^(i phi) sin theta sinh(1/2 op("arc cosh")(gamma)),
    -cosh(1/2 op("arc cosh")(gamma)) + cos theta sinh(1/2 op("arc cosh")(gamma)),
    e^(i phi) sin theta sinh(1/2 op("arc cosh")(gamma)))
$
]

#block(breakable: false)[
上下符号分别对应$u(vb(p),-1/2)$与$v(vb(p),1/2)$：
$
  1/sqrt(2 gamma) vec(delim: "[",
    e^(-i phi) sin theta sinh(1/2 op("arc cosh")(gamma)),
    cosh(1/2 op("arc cosh")(gamma)) - cos theta sinh(1/2 op("arc cosh")(gamma)),
    plus.minus e^(-i phi) sin theta sinh(1/2 op("arc cosh")(gamma)),
    minus.plus cosh(1/2 op("arc cosh")(gamma)) minus.plus cos theta sinh(1/2 op("arc cosh")(gamma)))
$
]

// 教案第 92 页
*$u(vb(p),sigma)$、$v(vb(p),sigma)$的显式表达*：
$
  cosh(1/2 op("arc cosh")(gamma)) = sqrt(gamma+1)/sqrt(2), quad
  sinh(1/2 op("arc cosh")(gamma)) = sqrt(gamma-1)/sqrt(2)
$
$
  u(vb(p),1/2) &= 1/(2 sqrt(gamma)) vec(delim: "[",
    sqrt(gamma+1)+sqrt(gamma-1) cos theta,
    sqrt(gamma-1) e^(i phi) sin theta,
    -sqrt(gamma+1)+sqrt(gamma-1) cos theta,
    sqrt(gamma-1) e^(i phi) sin theta) \
  u(vb(p),-1/2) &= 1/(2 sqrt(gamma)) vec(delim: "[",
    sqrt(gamma-1) e^(-i phi) sin theta,
    sqrt(gamma+1)-sqrt(gamma-1) cos theta,
    sqrt(gamma-1) e^(-i phi) sin theta,
    -sqrt(gamma+1)-sqrt(gamma-1) cos theta)
$
$
  v(vb(p),1/2) &= 1/(2 sqrt(gamma)) vec(delim: "[",
    sqrt(gamma-1) e^(-i phi) sin theta,
    sqrt(gamma+1)-sqrt(gamma-1) cos theta,
    -sqrt(gamma-1) e^(-i phi) sin theta,
    sqrt(gamma+1)+sqrt(gamma-1) cos theta) \
  v(vb(p),-1/2) &= 1/(2 sqrt(gamma)) vec(delim: "[",
    -sqrt(gamma+1)-sqrt(gamma-1) cos theta,
    -sqrt(gamma-1) e^(i phi) sin theta,
    -sqrt(gamma+1)+sqrt(gamma-1) cos theta,
    sqrt(gamma-1) e^(i phi) sin theta)
$

// 教案第 93 页
#block(breakable: false)[
==== $u(vb(p),sigma)$、$v(vb(p),sigma)$的显式表达的零质量极限
$
  u(vb(p),1/2)
  & =^"M=0" 1/2 vec(delim: "[",1+cos theta,e^(i phi) sin theta,-1+cos theta,e^(i phi) sin theta) \
  &= 1/(2 p^0) vec(delim: "[",p^0+p^3,p^1+i p^2,-p^0+p^3,p^1+i p^2)
   = -mat(I,0;0,-I) v(vb(p),-1/2)
$
]

$
  u(vb(p),-1/2)
  & =^"M=0" 1/2 vec(delim: "[",e^(-i phi) sin theta,1-cos theta,e^(-i phi) sin theta,-1-cos theta) \
  &= 1/(2 p^0) vec(delim: "[",p^1-i p^2,p^0-p^3,p^1-i p^2,-p^0-p^3)
   = mat(I,0;0,-I) v(vb(p),1/2)
$
$
  v(vb(p),1/2)
  & =^"M=0" 1/2 vec(delim: "[",e^(-i phi) sin theta,1-cos theta,-e^(-i phi) sin theta,1+cos theta) \
  &= 1/(2 p^0) vec(delim: "[",p^1-i p^2,p^0-p^3,-p^1+i p^2,p^0+p^3)
   = mat(I,0;0,-I) u(vb(p),-1/2)
$
$
  v(vb(p),-1/2)
  & =^"M=0" 1/2 vec(delim: "[",-1-cos theta,-e^(i phi) sin theta,-1+cos theta,e^(i phi) sin theta) \
  &= 1/(2 p^0) vec(delim: "[",-p^0-p^3,-p^1-i p^2,-p^0+p^3,p^1+i p^2)
   = -mat(I,0;0,-I) u(vb(p),1/2)
$
- $u$和$v$线性相关，且都不是螺旋度算符的本征态。
- 因为此时不再存在静止系，$sigma = plus.minus 1/2$已经没有意义。
- 需要用$sigma = plus.minus 1/2$的$u$（或$v$）态叠加出螺旋度的本征态。

// 教案第 94 页
#block(breakable: false)[
*用零质量$u(vb(p),sigma)$、$v(vb(p),sigma)$构造的螺旋度本征态*：
$
  hat(p) = (sin theta cos phi,sin theta sin phi,cos theta)
$
]

$
  cal(J)^i &= 1/2 mat(sigma^i,0;0,sigma^i) \
  Sigma &equiv (vb(cal(J)) dot vb(p))/p^0
   = 1/(2 p^0) mat(p^i sigma^i,0;0,p^i sigma^i) \
  p^i sigma^i &= mat(p^3,p^1-i p^2;p^1+i p^2,-p^3)
$

$
  v_+ (p) &equiv sqrt(1-cos theta)/sqrt(2)
    [u(vb(p),-1/2) + ((1+cos theta)e^(-i phi))/(sin theta) u(vb(p),1/2)] \
  &= 1/sqrt(2 p^0) vec(lr(| p bracket.r)_a,0) \
  &= sqrt(1-cos theta)/sqrt(2)
    [v(vb(p),1/2) - ((1+cos theta)e^(-i phi))/(sin theta) v(vb(p),-1/2)]
$
$
  lr(| p bracket.r)_a &equiv vec((p^1-i p^2)/sqrt(p^0-p^3),(p^0-p^3)/sqrt(p^0-p^3)) \
  (p^i sigma^i)/p^0 lr(| p bracket.r)_a &= lr(| p bracket.r)_a, quad Sigma v_+ (p) = 1/2 v_+ (p)
$
$
  v_- (p) &equiv sqrt(1+cos theta)/sqrt(2)
    [-u(vb(p),-1/2) + ((1-cos theta)e^(-i phi))/(sin theta) u(vb(p),1/2)] \
  &= 1/sqrt(2 p^0) vec(0,ket(p)^dot(a)) \
  &= sqrt(1+cos theta)/sqrt(2)
    [v(vb(p),1/2) + ((1-cos theta)e^(-i phi))/(sin theta) v(vb(p),-1/2)]
$
$
  ket(p)^dot(a) &equiv vec((-p^1+i p^2)/sqrt(p^0+p^3),(p^0+p^3)/sqrt(p^0+p^3)) \
  (p^i sigma^i)/p^0 ket(p)^dot(a) &= -ket(p)^dot(a), quad Sigma v_- (p) = -1/2 v_- (p)
$
$
  overline(u)_+ (p) &equiv (lr(bracket.l p |)^a,0), quad
  lr(bracket.l p |)^a equiv (ket(p)^dot(a))^dagger \
  overline(u)_- (p) &equiv (0,bra(p)_dot(a)), quad
  bra(p)_dot(a) equiv (lr(| p bracket.r)_a)^dagger
$
$
  chevron.l p q chevron.r equiv bra(p)_dot(a) ket(q)^dot(a), quad
  [p q] equiv lr(bracket.l p |)^a lr(| q bracket.r)_a
$
$
  p_(a dot(b)) &equiv -lr(| p bracket.r)_a bra(p)_dot(b)
     = -mat(p^0+p^3,p^1-i p^2;p^1+i p^2,p^0-p^3) \
  p^(dot(a) b) &equiv -ket(p)^dot(a) lr(bracket.l p |)^b
     = -mat(p^0-p^3,-p^1+i p^2;-p^1-i p^2,p^0+p^3)
$

#block(breakable: false)[
  #theorem(subname: [零质量旋量的螺旋度本征态])[
    由$u$或$v$的$sigma = plus.minus 1/2$态叠加出$v_+$、$v_-$，满足
    $
      Sigma v_+ (p) = 1/2 v_+ (p), quad Sigma v_- (p) = -1/2 v_- (p)
    $
  ]
]

若沿电子运动方向换到比它更快的参考系，电子的动量反向，而沿该轴的自旋投影不变，所以螺旋度翻转。无质量粒子无法这样被追过。

// 教案第 95 页
#block(breakable: false)[
=== 旋量场的分立对称性变换性质

==== 空间反射变换

$
  P a(vb(p),sigma) P^(-1) &= eta^* a(-vb(p),sigma) \
  P a^c (vb(p),sigma) P^(-1) &= eta^(c *) a^c (-vb(p),sigma)
$
]

$
  u_l (-vb(p),sigma) &= b_u beta u_l (vb(p),sigma) = beta u_l (vb(p),sigma) \
  v_l (-vb(p),sigma) &= b_v beta v_l (vb(p),sigma) = -beta v_l (vb(p),sigma)
$
$
  psi_l (x) &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    bracket.l u_l (vb(p),sigma) e^(-i p dot x) a(vb(p),sigma) \
    &quad + v_l (vb(p),sigma) e^(i p dot x) a^(c dagger) (vb(p),sigma) bracket.r
$
$
  P psi_l (x) P^(-1)
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    [eta^* u_l (-vb(p),sigma) e^(-i p dot cal(P) x) a(vb(p),sigma) \
  &quad + eta^c v_l (-vb(p),sigma) e^(i p dot cal(P) x) a^(c dagger) (vb(p),sigma)] \
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    [eta^* beta u_l (vb(p),sigma) e^(-i p dot cal(P) x) a(vb(p),sigma) \
  &quad - eta^c beta v_l (vb(p),sigma) e^(i p dot cal(P) x) a^(c dagger) (vb(p),sigma)]
$
为保证用空间反射态来构造$tilde(H)(x)$同样保证能够使其在类空区间相互对易，只能取
$
  eta^c = -eta^* ==> P psi(x) P^(-1) = eta^* beta psi(cal(P) x)
$

记 $B_Gamma (x)=: overline(psi) (x) Gamma psi(x) :$，所有场取同一点。题单的五个 $Gamma$ 顺次为
$
  1, quad gamma_5, quad gamma^mu, quad
  gamma^mu gamma_5, quad [gamma^mu,gamma^nu] .
$
用 $s_0=+1$、$s_1=s_2=s_3=-1$ 逐分量标记符号，写 $s_mu gamma^mu$ 时不求和。令 $x_P=(t,-vb(x))$、$x_T=(-t,vb(x))$。下文保留题面的 $gamma_5$ 和对易子，暂不额外乘 $i$。

#block(breakable: false)[
  #exercise(count: false, subname: [2.21])[
    求上述五个双线性型在空间反射 $P$ 下的变换。
  ]
  #solution[
    由 $P psi(x) P^(-1)=eta^* beta psi(x_P)$ 和 $beta^dagger=beta$、$beta^2=1$，
    $
      P overline(psi) (x) P^(-1)=eta overline(psi) (x_P) beta, quad
      P B_Gamma (x) P^(-1)=B_(beta Gamma beta) (x_P).
    $
    两个内禀相位相消。利用 $beta$ 与三个空间 $gamma^i$ 反对易，
    $
      beta gamma^mu beta &=s_mu gamma^mu, \
      beta gamma_5 beta &=i (beta gamma^0 beta)(beta gamma^1 beta)
          (beta gamma^2 beta)(beta gamma^3 beta)=-gamma_5, \
      beta gamma^mu gamma_5 beta &=(s_mu gamma^mu)(-gamma_5), \
      beta [gamma^mu,gamma^nu] beta &=s_mu s_nu [gamma^mu,gamma^nu].
    $
    加上 $beta I beta=I$，五个符号依次为 $(+1,-1,s_mu,-s_mu,s_mu s_nu)$，自变量都换成 $x_P$。例如普通空间电流随镜像反向，轴矢量的空间部分与自旋一样保持方向。
  ]
]

将空间反射作用在手征分量上，左、右手征互换，

$
  P psi_L (x) P^(-1) &= eta^* beta psi_R (cal(P) x) \
  P psi_R (x) P^(-1) &= eta^* beta psi_L (cal(P) x)
$

// 教案第 96 页
==== 时间反演变换
$
  T a(vb(p),sigma) T^(-1) &= (-1)^(1/2-sigma) a(-vb(p),-sigma) \
  T a^c (vb(p),sigma) T^(-1) &= (-1)^(1/2-sigma) a^c (-vb(p),-sigma)
$
$
  (-1)^(1/2+sigma) u^* (-vb(p),-sigma) &= -gamma_5 cal(C) u(vb(p),sigma) \
  (-1)^(1/2+sigma) v^* (-vb(p),-sigma) &= -gamma_5 cal(C) v(vb(p),sigma)
$
$
  T psi_l (x) T^(-1)
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) (-1)^(1/2-sigma) \
  &quad times [u_l^* (vb(p),sigma) e^(i p dot x) a(-vb(p),-sigma)
    + v_l^* (vb(p),sigma) e^(-i p dot x) a^(c dagger) (-vb(p),-sigma)] \
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) (-1)^(1/2+sigma) \
  &quad times [u_l^* (-vb(p),-sigma) e^(i p dot cal(P) x) a(vb(p),sigma)
    + v_l^* (-vb(p),-sigma) e^(-i p dot cal(P) x) a^(c dagger) (vb(p),sigma)] \
  &= -gamma_5 cal(C) (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) \
  &quad times [u_l (vb(p),sigma) e^(i p dot cal(P) x) a(vb(p),sigma)
    + v_l (vb(p),sigma) e^(-i p dot cal(P) x) a^(c dagger) (vb(p),sigma)]
$
$
  T psi(x) T^(-1) = -gamma_5 cal(C) psi(-cal(P) x)
$

#block(breakable: false)[
  #exercise(count: false, subname: [2.22])[
    求上述五个双线性型在时间反演 $T$ 下的变换。
  ]
  #solution[
    记 $B=-gamma_5 cal(C)$，$cal(C)=i gamma^2 beta$。由 $T psi(x) T^(-1)=B psi(x_T)$ 和反幺正性，
    $
      T B_Gamma (x)T^(-1)
         &= : psi^dagger (x_T) B^dagger beta^* Gamma^* B psi(x_T) : \
         &= B_(B^(-1) Gamma^* B) (x_T).
    $
    来验证第二行。教案手征表象中 $gamma^0,gamma^1,gamma^3$ 实，$gamma^2$ 纯虚。由 $gamma_5=i gamma^0 gamma^1 gamma^2 gamma^3$ 化简 $B$，得
    $
      B=gamma^1 gamma^3, quad B^dagger B=I, quad
      B^(-1) gamma^(mu *) B=s_mu gamma^mu .
    $
    $B$ 与 $gamma^0,gamma^2$ 对易，与 $gamma^1,gamma^3$ 反对易。$gamma^2$ 的负号由复共轭给出，且 $B^dagger beta^*=beta B^(-1)$。

    对 $gamma_5$ 必须同时复共轭定义中的 $i$，
    $
      B^(-1) gamma_5^* B=(-i)(s_0 s_1 s_2 s_3)
        gamma^0 gamma^1 gamma^2 gamma^3=+gamma_5 .
    $
    复共轭保持乘法顺序，故轴矢量得到 $s_mu$，对易子得到 $s_mu s_nu$。连同标量，共得 $(+1,+1,s_mu,s_mu,s_mu s_nu)$，自变量为 $x_T$。若用厄米的 $i gamma_5$ 或 $sigma^(mu nu)=i [gamma^mu,gamma^nu]/2$，两者的 $T$ 符号都要再翻一次。
  ]
]

// 教案第 97 页
#block(sticky:true)[
==== 电荷共轭与联合$C P T$变换
]
$
  C a(vb(p),sigma) C^(-1) &= xi^* a^c (vb(p),sigma) \
  C a^c (vb(p),sigma) C^(-1) &= xi^(c *) a(vb(p),sigma)
$
$
  beta cal(C) u_l^* (vb(p),sigma) = v_l (vb(p),sigma), quad
  beta cal(C) v_l^* (vb(p),sigma) = u_l (vb(p),sigma)
$
$
  C psi_l (x) C^(-1)
  &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    [xi^* u_l (vb(p),sigma) e^(-i p dot x) a^c (vb(p),sigma) \
  &quad + xi^c v_l (vb(p),sigma) e^(i p dot x) a^dagger (vb(p),sigma)] \
  &= beta cal(C) (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    [xi^* v_l^* (vb(p),sigma) e^(-i p dot x) a^c (vb(p),sigma) \
  &quad + xi^c u_l^* (vb(p),sigma) e^(i p dot x) a^dagger (vb(p),sigma)]
$
为保证用电荷共轭态来构造$tilde(H)(x)$同样保证能够使其在类空区间相互对易，只能取
$
  xi^c = xi^* ==> C psi(x) C^(-1) = xi^* beta cal(C) psi^* (x)
$
如果$a^c (vb(p),sigma) = a(vb(p),sigma)$，则$C psi(x) C^(-1) = xi^* psi(x)$，此种费米子叫Majorana费米子。

#block(breakable: false)[
  #definition(subname: [Majorana费米子])[
    $
      psi(x) = beta cal(C) psi^* (x)
    $
  ]
]

#block(breakable: false, sticky: true)[
#exercise(count: false, subname: [2.23])[
  求上述五个双线性型在电荷共轭 $C$ 下的变换。
]
]
#solution[
  相位在双线性型中相消。因 $beta cal(C)=-cal(C) beta^T$，把负号吸进相位，可写为
  $
    psi^c=cal(C) overline(psi)^T, quad
    overline(psi^c)=-psi^T cal(C)^(-1), quad
    cal(C) (gamma^mu)^T cal(C)^(-1)=-gamma^mu.
  $
  第二式由第一式取厄米共轭再乘 $beta$ 得到，其中用 $beta^T cal(C)^(-1) beta=-cal(C)^(-1)$。最后一式也可直接用 $cal(C)=i gamma^2 gamma^0$ 检查，在本表象中 $gamma^0,gamma^2$ 对称，$gamma^1,gamma^3$ 反对称。

  令 $X=cal(C)^(-1) Gamma cal(C)$。在正规序内把两个奇算符交换位置，
  $
    C B_Gamma (x) C^(-1)
        &=-: psi_a X_(a b) overline(psi)_b :
          = : overline(psi)_b (X^T)_(b a) psi_a : \
        &=B_(cal(C) Gamma^T cal(C)^(-1)) (x).
  $
  末步用 $cal(C)^T=-cal(C)$。令 $f(Gamma)=cal(C) Gamma^T cal(C)^(-1)$，则 $f(U V)=f(V)f(U)$。于是
  $
    f(1)&=1, quad f(gamma^mu)=-gamma^mu, \
    f(gamma_5)&=i (-gamma^3)(-gamma^2)(-gamma^1)(-gamma^0)=gamma_5, \
    f(gamma^mu gamma_5)&= -gamma_5 gamma^mu=gamma^mu gamma_5, \
    f([gamma^mu,gamma^nu])&=[-gamma^nu,-gamma^mu]=-[gamma^mu,gamma^nu].
  $
  这里 $C$ 幺正，$i$ 不变。四个不同的 $gamma$ 逆序需要六次交换。五个符号为 $(+1,+1,-1,+1,-1)$，坐标不变。矢量电流变号，符合粒子和反粒子带相反电荷的图景。
]

#block(breakable: false)[
  对$C P T$联合变换：
  $
    C P T psi(x) [C P T]^(-1) = xi^* eta^* gamma_5 psi^* (-x)
  $
]

#block(breakable: false)[
  #theorem(subname: [旋量场的分立对称性变换])[
    $
      P psi(x) P^(-1) &= eta^* beta psi(cal(P) x) \
      T psi(x) T^(-1) &= -gamma_5 cal(C) psi(-cal(P) x) \
      C psi(x) C^(-1) &= xi^* beta cal(C) psi^* (x) \
      C P T psi(x) [C P T]^(-1) &= xi^* eta^* gamma_5 psi^* (-x)
    $
  ]
]

#block(breakable: false)[
  #theorem(subname: [双线性型的分量符号])[
    #align(center)[
      #set text(size:10.3pt)
      #table(columns:(auto,auto,auto,auto,auto,auto,auto,auto,auto),
        align:center+horizon, inset:(x:5pt,y:3pt),
        stroke:(x:none,y:.4pt+luma(190)),
        [$Gamma$],[$1$],[$gamma_5$],[$gamma^0$],[$gamma^i$],
        [$gamma^0 gamma_5$],[$gamma^i gamma_5$],[$[gamma^0,gamma^i]$],[$[gamma^i,gamma^j]$],
        [$P$],[$+$],[$-$],[$+$],[$-$],[$-$],[$+$],[$-$],[$+$],
        [$T$],[$+$],[$+$],[$+$],[$-$],[$+$],[$-$],[$-$],[$+$],
        [$C$],[$+$],[$+$],[$-$],[$-$],[$+$],[$+$],[$-$],[$-$],
      )
    ]
    先按行反射坐标，再乘表中符号。$i,j$ 表示不同的空间分量。改写成带虚数单位的厄米型时，只有反幺正的 $T$ 行需要额外检查。
  ]
]

// 教案第 98 页
#block(sticky:true)[
=== 自由旋量场的场方程、哈密顿量和作用量、正则对易关系

==== Dirac方程
]
$
  D(L(p)) beta D^(-1) (L(vb(p))) = L_mu^0 (p) gamma^mu = p_mu gamma^mu/M
$
$
  1/M p_mu gamma^mu u(vb(p),sigma) &= 1/M p_mu gamma^mu sqrt(M/p^0) D(L(p)) u(0,sigma) \
  &= sqrt(M/p^0) D(L(p)) beta u(0,sigma) = u(vb(p),sigma) \
  1/M p_mu gamma^mu v(vb(p),sigma) &= 1/M p_mu gamma^mu sqrt(M/p^0) D(L(p)) v(0,sigma) \
  &= sqrt(M/p^0) D(L(p)) beta v(0,sigma) = -v(vb(p),sigma)
$
$
  (p^mu gamma_mu - M) u(vb(p),sigma) = 0, quad
  (p^mu gamma_mu + M) v(vb(p),sigma) = 0
$
注：$gamma_5 u(vb(p),sigma)$、$gamma_5 v(vb(p),sigma)$对应$b_u = -b_v = -1$的选择！

#block(breakable: false)[
由此得到*自由粒子场的Dirac方程*：
$
  (i gamma^mu partial_mu - M) psi(x) = 0, quad
  i gamma^mu partial_mu psi_mat(delim: #none, L; R) (x) - M psi_mat(delim: #none, R; L) (x) = 0
$
]

$M$前的符号依赖$b_u = -b_v$的约定！

#block(breakable: false)[
自由旋量场的哈密顿量是体系的总能量算符：
$
  H'_0 &= sum_sigma integral dd(vb(p))
    [a^dagger (vb(p),sigma) a(vb(p),sigma) + a^(c dagger) (vb(p),sigma) a^c (vb(p),sigma)]
    sqrt(vb(p)^2 + M^2) \
  &= H_0
$
]

#exercise(count: false, subname: [2.31])[
  证明 $H'_0=sum_s integral dd(p,3) E_p [a_(p s)^dagger a_(p s)+b_(p s)^dagger b_(p s)]$ 是自由旋量场的时间平移生成元，其中 $b=a^c$。
]
#solution[
  记 $r=(vb(p),s)$、$q=(vb(k),s')$。利用恒等式 $[A B,C]=A{B,C}-{A,C}B$，先算一种费米模式，
  $
    [a_r^dagger a_r,a_q]
       &=a_r^dagger {a_r,a_q}-{a_r^dagger,a_q}a_r
         =-delta_(r q) a_r, \
    [a_r^dagger a_r,a_q^dagger]
       &=a_r^dagger {a_r,a_q^dagger}-{a_r^dagger,a_q^dagger}a_r
         =delta_(r q) a_r^dagger .
  $
  这里 $delta_(r q)=delta_(s s') delta^3 (vb(p)-vb(k))$。两种模式间的反对易子为零，故 $a^dagger a$ 与 $b,b^dagger$ 对易。对 $b$ 重复同样的计算。乘 $E_p$ 后积分求和，取 $c=a,b$ 都有
  $
    [H'_0,c_q]=-E_k c_q, quad [H'_0,c_q^dagger]=+E_k c_q^dagger .
  $
  令 $U(tau)=e^(i H'_0 tau)$。对 $C(tau)=U(tau)c_q U^(-1)(tau)$ 求导，得到 $dot(C)=-i E_k C$，而 $C(0)=c_q$。于是
  $
    U(tau)c_q U^(-1)(tau)&=e^(-i E_k tau)c_q, \
    U(tau)c_q^dagger U^(-1)(tau)&=e^(+i E_k tau)c_q^dagger .
  $
  代入自由旋量场的平面波展开。记 $x'=(t+tau,vb(x))$，则
  $
    e^(-i p dot x)e^(-i E_p tau)=e^(-i p dot x'), quad
    e^(i p dot x)e^(i E_p tau)=e^(i p dot x').
  $
  故 $U(tau)psi(x)U^(-1)(tau)=psi(x')$。取 $tau=0$ 处的一阶导数得 $i[H'_0,psi]=partial_t psi$。正规序选定了 $H'_0 ket(0)=0$，加一个常数不会改变任何对易子。
]

// 教案第 99 页
#block(sticky: true)[
*检验Dirac方程*：
]
$
  (p^mu gamma_mu - M) u(vb(p),sigma) = 0, quad
  (p^mu gamma_mu + M) v(vb(p),sigma) = 0
$
上下符号分别对应$u(vb(p),1/2)$与$v(vb(p),-1/2)$：
$
  1/(2 sqrt(gamma)) vec(delim: "[",
    plus.minus sqrt(gamma+1) plus.minus sqrt(gamma-1) cos theta,
    plus.minus sqrt(gamma-1) e^(i phi) sin theta,
    -sqrt(gamma+1)+sqrt(gamma-1) cos theta,
    sqrt(gamma-1) e^(i phi) sin theta)
$
上下符号分别对应$u(vb(p),-1/2)$与$v(vb(p),1/2)$：
$
  1/(2 sqrt(gamma)) vec(delim: "[",
    sqrt(gamma-1) e^(-i phi) sin theta,
    sqrt(gamma+1)-sqrt(gamma-1) cos theta,
    plus.minus sqrt(gamma-1) e^(-i phi) sin theta,
    minus.plus sqrt(gamma+1) minus.plus sqrt(gamma-1) cos theta)
$
$
  gamma = sqrt(vb(p)^2+M^2)/M, quad M sqrt(gamma^2-1) = sqrt(vb(p)^2)
$
$
  p_mu gamma^mu = M [gamma gamma^0
    - sqrt(gamma^2-1) (sin theta cos phi gamma^1 + sin theta sin phi gamma^2 + cos theta gamma^3)]
$
#block(breakable: false)[
  #set text(size: 8.5pt)
  $
    p_mu gamma^mu &= M mat(
      0,-gamma - sqrt(gamma^2-1) (sin theta cos phi sigma^1 + sin theta sin phi sigma^2 + cos theta sigma^3);
      -gamma + sqrt(gamma^2-1) (sin theta cos phi sigma^1 + sin theta sin phi sigma^2 + cos theta sigma^3),0) \
    &= M mat(
      0,0,-gamma-sqrt(gamma^2-1) cos theta,-sqrt(gamma^2-1)e^(-i phi) sin theta;
      0,0,-sqrt(gamma^2-1)e^(i phi) sin theta,-gamma+sqrt(gamma^2-1) cos theta;
      -gamma+sqrt(gamma^2-1) cos theta,sqrt(gamma^2-1)e^(-i phi) sin theta,0,0;
      sqrt(gamma^2-1)e^(i phi) sin theta,-gamma-sqrt(gamma^2-1) cos theta,0,0)
  $
]

#block(breakable: false)[
  #theorem(subname: [自由旋量场的Dirac方程])[
    $
      (i gamma^mu partial_mu - M) psi(x) = 0, quad
      i gamma^mu partial_mu psi_mat(delim: #none, L; R) (x) - M psi_mat(delim: #none, R; L) (x) = 0
    $ <text.maroon>
  ]
]

// 教案第 100 页
==== 哈密顿量的坐标空间表达
自由旋量场的哈密顿量是体系的总能量算符。
$
  H_0 = sum_sigma integral dd(vb(p))
    [a^dagger (vb(p),sigma) a(vb(p),sigma) + a^(c dagger) (vb(p),sigma) a^c (vb(p),sigma)]
    sqrt(vb(p)^2 + M^2)
$
#block(breakable: false)[
哈密顿量的坐标空间表达：
$
  psi^dagger &= (2 pi)^(-3/2) sum_sigma integral dd(vb(p))
    [u^dagger (vb(p),sigma) e^(i p dot x) a^dagger (vb(p),sigma) \
  &quad + v^dagger (vb(p),sigma) e^(-i p dot x) a^c (vb(p),sigma)] \
  nabla psi(x) &= (2 pi)^(-3/2) i sum_sigma integral dd(vb(p)) vb(p)
    [u(vb(p),sigma) e^(-i p dot x) a(vb(p),sigma) \
  &quad - v(vb(p),sigma) e^(i p dot x) a^(c dagger) (vb(p),sigma)]
$
]

$
  u^dagger (vb(p),sigma) u(vb(p),sigma')
 = v^dagger (vb(p),sigma) v(vb(p),sigma') = delta_(sigma sigma')
$

以下取 $M>0$、$beta=gamma^0$、$alpha^i=beta gamma^i$。记 $s,r$ 为自旋标签，$u_s=u(vb(p),s)$，$v_s=v(vb(p),s)$。本章把模式的归一化因子直接放在 $u,v$ 中，$a,b=a^c$ 分别湮灭粒子、反粒子。

#exercise(count: false, subname: [2.16])[
  题单要求证明 $-u_s^dagger beta u_r=v_s^dagger beta v_r=delta_(s r)$。教案第 100 页与本题对应的是 $u_s^dagger u_r=v_s^dagger v_r=delta_(s r)$。分别检查这两个内积。
]
#solution[
  *一　从静止系开始*
  教案选 $beta u_s (0)=u_s (0)$、$beta v_s (0)=-v_s (0)$，每一组静止旋量都正交归一。因此静止时 $u_s^dagger beta u_r=delta_(s r)$、$v_s^dagger beta v_r=-delta_(s r)$。取 $s=r$ 就能看出题单的符号与这一选择相反。

  令 $D=D(L(p))$。由 $D^dagger beta D=beta$ 和本章的系数变换律
  $
    u_s (vb(p))=sqrt(M/E_p)D u_s (0), quad
    v_s (vb(p))=sqrt(M/E_p)D v_s (0),
  $
  在运动系得到
  $
    u_s^dagger beta u_r=M/E_p delta_(s r), quad
    v_s^dagger beta v_r=-M/E_p delta_(s r).
  $
  $D$ 保持的是带 $beta$ 的型，右边的 $M/E_p$ 来自两个系数各自带的平方根。若先给两组旋量同乘 $sqrt(E_p/M)$，再各左乘 $gamma_5$，利用 $gamma_5 beta gamma_5=-beta$，此时就得到题单的两项。后一操作也改变 Dirac 方程中质量项的符号。

  *二　怎样去掉 β？*
  定义 $h(vb(p))=vb(alpha) dot vb(p)+beta M$。两种平面波的空间动量符号相反，故
  $
    h(vb(p))u_r (vb(p))=E_p u_r (vb(p)), quad
    h(-vb(p))v_r (vb(p))=-E_p v_r (vb(p)).
  $
  由 $h^dagger=h$ 及 $lr({h(plus.minus vb(p)),beta})=2M I$，把反对易子夹在同一组旋量之间，
  $
    2M u_s^dagger u_r=2 E_p u_s^dagger beta u_r, quad
    2M v_s^dagger v_r=-2 E_p v_s^dagger beta v_r .
  $
  代入第一步，即得 $u_s^dagger u_r=v_s^dagger v_r=delta_(s r)$。这是把哈密顿量的空间积分化为粒子数算符时所需的归一化。
]

正负能旋量之间还满足正交关系，

$
  u^dagger (vb(p),sigma) v(-vb(p),sigma')
 = v^dagger (vb(p),sigma) u(-vb(p),sigma') = 0
$

#exercise(count: false, subname: [2.18])[
  题单给出 $u_s^dagger u_r=v_s^dagger v_r=(2p^0/M)delta_(s r)$。说明其归一化，并证明教案第 100 页的 $u_s^dagger (vb(p))v_r (-vb(p))=v_s^dagger (vb(p))u_r (-vb(p))=0$。
]
#solution[
  *一　固定相对因子*
  设某套静止系旋量的正定范数平方是 $N$，推进时只乘 $D$。由第 16 题，在这套约定下，带 $beta$ 的两组内积为 $plus.minus N delta_(s r)$，不带 $beta$ 的内积都是 $(N E_p/M) delta_(s r)$。取 $N=2$ 得题单本题的式子，等价于把教案的 $u,v$ 同乘 $sqrt(2 E_p/M)$，场展开时再除回这一因子。

  因此题单第 16 题的单位模与本题的因子 2 不能用同一组旋量同时实现。在静止系 $E_p=M$ 就能检验。以下恢复教案的单位归一化。

  *二　为何是相反的三动量？*
  令 $w_r=v_r (-vb(p))$，则 $h(vb(p))w_r=-E_p w_r$。将同一厄米矩阵分别作用到内积的两侧，
  $
    E_p u_s^dagger w_r=(h u_s)^dagger w_r
      =u_s^dagger h w_r=-E_p u_s^dagger w_r .
  $
  因 $E_p>0$，内积为零。取厄米共轭再换 $vb(p) arrow.r -vb(p)$，得到另一式。物理上，比较的是空间依赖同为 $e^(i vb(p) dot vb(x))$ 的两项，它们的频率相反。

  *三　合并两组自旋*
  由 $lr({alpha^i,alpha^j})=2delta^(i j) I$、$lr({alpha^i,beta})=0$ 得 $h^2=E_p^2 I$。四个正交归一的旋量张成整个四分量空间。分别在 $u,w$ 上检验左右两边的作用，就得到
  $
    sum_s u_s u_s^dagger=1/2 (I+h(vb(p))/E_p), quad
    sum_s w_s w_s^dagger=1/2 (I-h(vb(p))/E_p).
  $
  两个正交投影之和为 $I$。这就是第 19 题中空间 $delta$ 函数前的单位矩阵。
]

$
  H_0 = integral dd(vb(x)) : [psi^dagger (x) beta (-i vb(gamma) dot nabla + M) psi(x)] :
$

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.17])[
    从模式能量和证明 $H_0=op("Re") integral dd(x,3) : psi^dagger beta (-i gamma^i partial_i+M) psi :$，并核对题单中空间导数前的正号。
  ]
]
#solution[
  取 $partial_i=partial / (partial x^i)$、$p dot x=E_p t-vb(p) dot vb(x)$。由 $(i gamma^mu partial_mu-M)psi=0$ 左乘 $beta$ 得
  $
    i partial_t psi=h psi, quad
    h=-i alpha^i partial_i+beta M=beta(-i gamma^i partial_i+M).
  $
  因 $gamma_i=-gamma^i$，同一项可写成 $+i gamma_i partial_i$。若题单的 $vb(gamma)$ 指上指标空间分量，须与教案第 100 页一样取负号。

  展开场，并让 $h$ 作用到右边的平面波上。
  $
    psi(x)&=sum_s integral (dd(p,3))/(2 pi)^(3/2)
       [u_s (vb(p)) a_(p s) e^(-i p dot x)+v_s (vb(p)) b_(p s)^dagger e^(i p dot x)], \
    h psi(x)&=sum_s integral (dd(p,3) E_p)/(2 pi)^(3/2)
       [u_s (vb(p)) a_(p s) e^(-i p dot x)-v_s (vb(p)) b_(p s)^dagger e^(i p dot x)].
  $
  空间积分使 $a^dagger a,b b^dagger$ 两项含 $delta^3 (vb(p)-vb(q))$，另两项含 $delta^3 (vb(p)+vb(q))$。交叉项的系数为 $u_s^dagger (vb(p))v_r (-vb(p))$ 及其共轭，第 18 题证明它们为零。

  对角项代入第 16 题的单位归一化，并把费米算符正规排序，
  $
    integral dd(x,3) : psi^dagger h psi :
      &=sum_s integral dd(p,3) E_p : (a_(p s)^dagger a_(p s)-b_(p s) b_(p s)^dagger) : \
      &=sum_s integral dd(p,3) E_p (a_(p s)^dagger a_(p s)+b_(p s)^dagger b_(p s))=H_0 .
  $
  负频项的负号与交换费米算符的负号相消，反粒子也贡献正能量。又因 $alpha^i,beta$ 厄米，空间分部积分给出 $integral psi^dagger h psi=integral (h psi)^dagger psi$，边界项按波包条件消失。取厄米部分不改变结果。
]

$
  &integral dd(x,4) [overline(psi) i vb(gamma) dot nabla psi(x)]^* \
  &= -i integral dd(x,4) [partial^i psi^dagger (x)] gamma^(i dagger) beta psi(x) \
  &= -i integral dd(x,4) [partial^i overline(psi) (x)] gamma^i psi(x) \
  &= integral dd(x,4) overline(psi) (x) i vb(gamma) dot nabla psi(x)
$

// 教案第 101 页
$
  (i partial_t + i beta vb(gamma) dot nabla - beta M) psi(x) = 0
$
$psi(x)$为广义坐标，$H_0$对$psi(x)$的泛函微商定义了广义动量对时间导数的负值$-dot(pi)(x)$：
$
  -dot(pi)^T (x) equiv (frac(delta H_0, delta psi^T (x))) |_(pi "固定")
  = beta^* (i vb(gamma)^* dot nabla + M) psi^* = -i dot(psi)^* (x)
$
这里取左泛函微商。有
$
  pi(x) = i psi^* (x) = i [overline(psi)(x) beta]^T,
  quad overline(psi)(x) equiv psi^dagger (x) beta
$
$
  S_0 &= integral dd(x, 4) : pi^T (x) dot dot(psi)(x) : - integral dd(t) H_0 \
      &= integral dd(x, 4) : overline(psi)(x) (i gamma^mu partial_mu - M) psi(x) : \
  gamma^mu partial_mu &= beta partial_t + vb(gamma) dot nabla
$
略去边界积分，将$S_0$取极值得到Dirac方程！
$
  &integral dd(x, 4) [overline(psi) i gamma^mu partial_mu psi(x)]^* \
  =& -i integral dd(x, 4) [partial_mu psi^dagger (x)] gamma^(mu dagger) beta psi(x) \
  =& -i integral dd(x, 4) [partial_mu overline(psi)(x)] gamma^mu psi(x) \
  =& integral dd(x, 4) overline(psi)(x) i gamma^mu partial_mu psi(x)
$

// 教案第 102 页
$
  H_0 &= Re integral dd(vb(x)) : [psi^dagger (x) beta (-i vb(gamma) dot nabla + M) psi(x)] : \
  -dot(pi)(x) &equiv (frac(delta H_0, delta psi(x))) |_(pi "固定") = -i dot(psi)^* (x)
$
$
  {psi_l (vb(x), t), pi_(overline(l)) (vb(y), t)} &= i delta_(l overline(l)) delta(vb(x) - vb(y)) \
  {psi_l (vb(x), t), psi_(overline(l)) (vb(y), t)} &= {pi_l (vb(x), t), pi_(overline(l)) (vb(y), t)} = 0
$

#exercise(count: false, subname: [2.19])[
  取 $pi_l=i psi_l^dagger$。证明 $lr({psi_l (vb(x),t),pi_m (vb(y),t)})=i delta_(l m) delta^3 (vb(x)-vb(y))$，并证明两个场或两个动量间的等时反对易子为零。
]
#solution[
  非零模式反对易子只有
  $
    {a_(p s),a_(q r)^dagger}={b_(p s),b_(q r)^dagger}
     =delta_(s r) delta^3 (vb(p)-vb(q)).
  $
  把第 17 题的展开代入。等时能量相位相消，记 $vb(z)=vb(x)-vb(y)$，
  $
    &{psi_l (vb(x),t),psi_m^dagger (vb(y),t)} \
    &quad=integral (dd(p,3))/(2 pi)^3 sum_s [
        (u_s u_s^dagger)_(l m) e^(i vb(p) dot vb(z))
       +(v_s v_s^dagger)_(l m) e^(-i vb(p) dot vb(z))] \
    &quad=integral (dd(p,3))/(2 pi)^3 e^(i vb(p) dot vb(z))
       sum_s (u_s u_s^dagger+w_s w_s^dagger)_(l m) \
    &quad=delta_(l m) delta^3 (vb(z)).
  $
  第二步只在反粒子项中换元 $vb(p) arrow.r -vb(p)$，第三步用了第 18 题的完备性。乘 $i$ 即得第一式。两个 $psi$ 间只会出现 $lr({a,a})$、$lr({b^dagger,b^dagger})$ 和 $lr({a,b^dagger})$，都为零。取厄米共轭再乘 $i^2$ 给出 $lr({pi_l,pi_m})=0$。
]

$
  dot(psi)(vb(x), t) &= i [H_0, psi(vb(x), t)] = frac(delta H_0, delta pi(vb(x), t)) \
  dot(pi)(vb(x), t) &= i [H_0, pi(vb(x), t)] = -frac(delta H_0, delta psi(vb(x), t))
$

#exercise(count: false, subname: [2.20])[
  证明 $dot(psi)=i[H_0,psi]=(delta H_0)/(delta pi)$，$dot(pi)=i[H_0,pi]=-(delta H_0)/(delta psi)$。
]
#solution[
  以行向量 $pi=i psi^dagger$ 记正则动量（即正文列向量的转置），写
  $
    H_0=-i integral dd(x,3) : pi h psi : , quad
    pi h_l=i(partial_i pi)alpha^i+M pi beta .
  $
  $pi h_l$ 表示将 $h$ 的空间微分分部积分到左边。以下用分量缩并，保留奇变量次序，把 $delta pi$ 写在左端，$delta psi$ 写在右端。

  先按这个次序求变分。
  $
    delta H_0 &=-i integral dd(x,3)[(delta pi) h psi+pi h(delta psi)] \
               &=integral dd(x,3)[(delta pi)(-i h psi)+(-i pi h_l)(delta psi)].
  $
  故 $(delta H_0)/(delta pi)=-i h psi$，$-(delta H_0)/(delta psi)=i pi h_l$。若把两种变分都移到同一侧，必须计入两个奇量交换的负号。

  再算量子对易子。偶算符 $H_0$ 生成通常的时间演化，但拆开双线性型时用
  $
    [A B,C]=A{B,C}-{A,C}B .
  $
  令 $h_(a b)(vb(y),vb(z))$ 为 $h$ 的积分核，$delta_(y x)=delta^3 (vb(y)-vb(x))$。由第 19 题，
  $
    i[H_0,psi_c (vb(x))]
      &=-i integral dd(y,3) dd(z,3) delta_(a c) delta_(y x)
          h_(a b)(vb(y),vb(z)) psi_b (vb(z)) \
      &=-i(h psi)_c (vb(x)), \
    i[H_0,pi_c (vb(x))]
      &= i integral dd(y,3) dd(z,3) pi_a (vb(y))
          h_(a b)(vb(y),vb(z)) delta_(b c) delta_(z x) \
      &=i(pi h_l)_c (vb(x)).
  $
  与变分法一致。第一式乘 $i$ 就是 Dirac 方程的 Schrödinger 形式，第二式由第一式取厄米共轭再乘 $i$ 得到。
]

$
  S_0 &= integral dd(x, 4) cal(L)_0 \
  cal(L)_0 &= : overline(psi)(x) (i gamma^mu partial_mu - M) psi(x) : \
  pi^i (x) &= frac(partial cal(L)_0, partial dot(psi)(x)) = i psi^* (x)
$
零质量旋量场的结果可在有质量的旋量场结果中将质量趋于零得到！

#block(breakable: false)[
  #theorem(subname: [自由旋量场的作用量与正则反对易关系])[
    $
      S_0 &= integral dd(x, 4) : overline(psi)(x) (i gamma^mu partial_mu - M) psi(x) : \
      pi(x) &= i psi^* (x)
    $
    等时反对易关系为
    $
      {psi_l (vb(x), t), pi_(overline(l)) (vb(y), t)} &= i delta_(l overline(l)) delta(vb(x) - vb(y)) \
      {psi_l (vb(x), t), psi_(overline(l)) (vb(y), t)} &= {pi_l (vb(x), t), pi_(overline(l)) (vb(y), t)} = 0
    $
  ]
]

// 教案第 103 页
==== 费米子质量

$
  psi_R &= P_R psi, quad psi_L = P_L psi \
  psi^c &equiv C psi C^(-1) = xi^* beta cal(C) psi^* \
  (psi_L)^c &= xi^* beta cal(C) psi_L^* = P_R xi^* beta cal(C) psi^* = (psi^c)_R
$
$
  S_0 &= integral dd(x, 4) : overline(psi)(x) (i gamma^mu partial_mu - M) psi(x) : \
      &= integral dd(x, 4) : [overline(psi_L)(x) i gamma^mu partial_mu psi_L (x) \
      &quad + overline(psi_R)(x) i gamma^mu partial_mu psi_R (x) \
      &quad - M overline(psi_R)(x) psi_L (x) - M overline(psi_L)(x) psi_R (x)] :
$
- 如果费米子质量为零，左手场与右手场不发生作用！
- 这时左手场和右手场可以有相互独立的对称性，即手征对称性！
- 质量负责联系左手场和右手场！
- 这时左、右手场不能再有相互独立的对称性！
  $
    psi_R -> R psi_R, quad psi_L -> L psi_L, quad R != L
  $
- 若费米子存在手征对称性将禁戒质量项的出现！
- 费米子有质量意味着手征对称性必须发生破坏！

// 教案第 104 页
*Majorana（中微子？）质量*：
$
  psi^c equiv C psi C^(-1) = xi^* beta cal(C) psi^* arrow.r.double^"Majorana" xi^* psi
$
纯中性。
$
  (psi_L)^c &= xi^* beta cal(C) psi_L^* = P_R xi^* beta cal(C) psi^* = (psi^c)_R arrow.r.double^"Majorana" xi^* psi_R \
  (psi_R)^c &= (psi^c)_L arrow.r.double^"Majorana" xi^* psi_L \
  overline((psi_L)^c) &= overline((psi^c)_R) arrow.r.double^"Majorana" xi overline(psi_R) \
  overline((psi_R)^c) &= overline((psi^c)_L) arrow.r.double^"Majorana" xi overline(psi_L)
$
$
  overline(psi) gamma^mu psi
    &= overline(psi^c) gamma^mu psi^c = [beta cal(C) psi^*]^dagger beta gamma^mu beta cal(C) psi^* \
    &= psi^T cal(C) gamma^mu cal(C) beta psi^* = psi^T gamma^(mu T) beta psi^* \
    &= -overline(psi) gamma^mu psi = 0
$

Dirac质量项：
$
  integral dd(x, 4) : [-D overline(psi_R)(x) psi_L (x) - D overline(psi_L)(x) psi_R (x)] :
$

Majorana质量项（破坏费米子数）：
$
  integral dd(x, 4) : [-A/2 overline((psi_L)^c)(x) psi_L (x) - A/2 overline(psi_L)(x) (psi_L)^c (x)] :
$
$
  integral dd(x, 4) : [-B/2 overline((psi_R)^c)(x) psi_R (x) - B/2 overline(psi_R)(x) (psi_R)^c (x)] :
$

对左右手场都存在的情形：
$
  sqrt(2) chi &= psi_L + (psi_L)^c, quad chi^c = chi \
  sqrt(2) omega &= psi_R + (psi_R)^c, quad omega^c = omega \
  psi_L &= sqrt(2) P_L chi, quad (psi_L)^c = sqrt(2) P_R chi \
  psi_R &= sqrt(2) P_R omega, quad (psi_R)^c = sqrt(2) P_L omega
$

// 教案第 105 页
*Majorana质量*：
$
  psi^c equiv C psi C^(-1) = xi^* beta cal(C) psi^* arrow.r.double^"Majorana" psi
$
纯中性。
$
  &overline(psi_L) i gamma^mu partial_mu psi_L + overline(psi_R) i gamma^mu partial_mu psi_R \
  =& overline(chi) i gamma^mu partial_mu chi + overline(omega) i gamma^mu partial_mu omega
$
$
  &D overline(psi_R) psi_L + D overline(psi_L) psi_R
  + A/2 overline((psi_L)^c) psi_L + A/2 overline(psi_L) (psi_L)^c \
  &quad + B/2 overline((psi_R)^c) psi_R + B/2 overline(psi_R) (psi_R)^c \
  =& D (overline(chi) omega + overline(omega) chi) + A overline(chi) chi + B overline(omega) omega \
  =& (overline(chi), overline(omega)) mat(A, D; D, B) mat(chi; omega)
$
$
  M_(1,2) = A/2 + B/2 plus.minus sqrt((A/2 - B/2)^2 + D^2)
$

本征态：
$
  eta_1 &= chi cos theta - omega sin theta, quad eta_2 = chi sin theta + omega cos theta \
  tan 2 theta &= frac(2 D, A - B) \
  D &= 1/2 (M_1 - M_2) sin 2 theta \
  A &= M_1 cos^2 theta + M_2 sin^2 theta \
  B &= M_1 sin^2 theta + M_2 cos^2 theta
$

// 教案第 106 页
对左右手场分别单独存在的情形，不能有Dirac质量：
$
  S_L &= integral dd(x, 4) : [overline(psi_L) i gamma^mu partial_mu psi_L \
      &quad - A/2 overline((psi_L)^c) psi_L - A/2 overline(psi_L) (psi_L)^c] : \
      &= integral dd(x, 4) : overline(chi) [i gamma^mu partial_mu - A] chi : \
  S_R &= integral dd(x, 4) : [overline(psi_R) i gamma^mu partial_mu psi_R \
      &quad - B/2 overline((psi_R)^c) psi_R - B/2 overline(psi_R) (psi_R)^c] : \
      &= integral dd(x, 4) : overline(omega) [i gamma^mu partial_mu - B] omega :
$
$
  [i gamma^mu partial_mu - A] chi = 0 &=> i gamma^mu partial_mu P_L chi - A P_R chi = 0 \
      &arrow.r.double^"两分量方程" i gamma^mu partial_mu psi_L - A (psi_L)^c = 0 \
  [i gamma^mu partial_mu - B] omega = 0 &=> i gamma^mu partial_mu P_R omega - B P_L omega = 0 \
      &arrow.r.double^"两分量方程" i gamma^mu partial_mu psi_R - B (psi_R)^c = 0
$

// 教案第 107 页
*旋量场的自由度与两种质量*：
- 具有空间反射对称的旋量场有4个自由度！
- 若粒子中性或无质量，可只有2个自由度（Weyl）！但无空间反射对称性。
- 中性粒子每两自由度（左或右）可单独具有自己的Majorana质量，但破坏费米子数！
- 也可看成是中性左（右）手Dirac场分别和自己的电荷共轭场的关联。
- 左右各俩中性自由度（两个粒子）之间可以通过Dirac质量相互关联！
- 对中性粒子，两种质量可能共存，导致跷跷板机制。中微子属那种？

#block(breakable: false)[
  #theorem(subname: [Dirac质量与Majorana质量])[
    Dirac质量联系左手场和右手场。中性粒子的左手或右手自由度可以单独具有Majorana质量，此质量项联系该场与它的电荷共轭场，并破坏费米子数。两种质量共存时，质量矩阵和质量本征值为
    $
      mat(A, D; D, B), quad M_(1,2) = A/2 + B/2 plus.minus sqrt((A/2 - B/2)^2 + D^2)
    $
  ]
]

// 教案第 108 页
*自然界中的中微子的几种存在可能性*：

至少有三种，每种都有左手态，至少两种有很小质量！每种可能：
+ 是纯Dirac粒子，$A = B = 0$。有宇称；有右手（四分量）。无法解释小质量。
+ 是一组两分量纯Majorana粒子，$D = B = 0$。无宇称；无右手。无法解释小质量。
+ 是两组通过Dirac质量耦合的两分量Majorana粒子。$D = 0$对应退耦合。

两组耦合Majorana粒子可产生跷跷板机制解释小质量！产生重中微子。

三种中微子的每种都可以是上面三个可能中的某一种！

// 教案第 109 页
*旋量场的地位*：
- 是各种非平庸量子场中最简单的场！
- 十分复杂！且没有经典对应！
- 现实世界已发现的所有物质型基本粒子都由旋量场描述！
- Dirac、Weyl、Majorana粒子正被凝聚态、量子信息密切关注！
- 存在两种的基本旋量场！
- 左右手场的不同对称性（手征对称性）在现实世界起关键作用。

利用 $gamma^mu P_L=P_R gamma^mu$，Dirac 方程分成 $i gamma^mu partial_mu psi_L=M psi_R$ 和 $i gamma^mu partial_mu psi_R=M psi_L$。零质量时两种手征分量各自演化，质量项把它们耦合起来。

// 教案第 110 页
== 矢量量子场

=== 按自旋分类

矢量量子场取
$
  D^plus.minus (Lambda)^mu_nu &equiv Lambda^mu_nu \
  (J^1 plus.minus i J^2)_(sigma' sigma)
    &= delta_(sigma', sigma plus.minus 1) sqrt((j minus.plus sigma)(j plus.minus sigma + 1)),
       quad j = 0, 1 \
  J^3_(sigma' sigma) &= sigma delta_(sigma' sigma)
$
$
  D(1 + omega)^mu_nu &= g^mu_nu + omega^mu_nu
    = g^mu_nu + i/2 omega_(sigma rho) (cal(J)^(sigma rho))^mu_nu \
  &arrow.r.double^(e^omega "正交么正！") (cal(J)^(sigma rho))^mu_nu
    = i (g^sigma_nu g^(rho mu) - g^rho_nu g^(sigma mu))
$
厄密。

$
  phi^(+mu) (x) &= sum_sigma (2 pi)^(-3/2) integral dd(vb(p)) u^mu (vb(p), sigma) a(vb(p), sigma) e^(-i p dot x) \
  phi^(-mu) (x) &= sum_sigma (2 pi)^(-3/2) integral dd(vb(p)) v^mu (vb(p), sigma) a^dagger (vb(p), sigma) e^(i p dot x)
$
$
  u^mu (vb(p), sigma) &= (M/p^0)^(1/2) L(p)^mu_nu u^nu (0, sigma) \
  v^mu (vb(p), sigma) &= (M/p^0)^(1/2) L(p)^mu_nu v^nu (0, sigma)
$
$
  sum_(overline(sigma)) u^mu (0, overline(sigma)) vb(J)^((j))_(overline(sigma) sigma)
    &= vb(cal(J))^mu_nu u^nu (0, sigma) \
  sum_(overline(sigma)) v^mu (0, overline(sigma)) vb(J)^((j)*)_(overline(sigma) sigma)
    &= -vb(cal(J))^mu_nu v^nu (0, sigma)
$
转动生成元$vb(cal(J))^mu_nu$是$Lambda^mu_nu$的纯转动部分的四矢量表达：
$
  (cal(J)_k)^mu_nu &= -1/2 epsilon_(i j k) (cal(J)^(i j))^mu_nu
    = i epsilon_(i j k) g^(i mu) g^j_nu \
  (cal(J)_k)^0_0 &= (cal(J)_k)^0_i = (cal(J)_k)^i_0 = 0,
    quad (cal(J)_k)^i_j = i epsilon_(i j k) \
  (vb(cal(J))^2)^0_0 &= (vb(cal(J))^2)^0_i = (vb(cal(J))^2)^i_0 = 0,
    quad (vb(cal(J))^2)^i_j = 2 delta^i_j
$
场自旋为1。

// 教案第 111 页
$
  sum_(overline(sigma)) u^0 (0, overline(sigma)) (vb(J)^2)^((j))_(overline(sigma) sigma)
    &= sum_(sigma') vb(cal(J))^0_nu u^nu (0, sigma') dot vb(J)^((j))_(sigma' sigma) \
    &= (vb(cal(J))^2)^0_nu u^nu (0, sigma) = 0 \
  sum_(overline(sigma)) u^i (0, overline(sigma)) (vb(J)^2)^((j))_(overline(sigma) sigma)
    &= sum_(sigma') vb(cal(J))^i_nu u^nu (0, sigma') dot vb(J)^((j))_(sigma' sigma) \
    &= (vb(cal(J))^2)^i_nu u^nu (0, sigma) = 2 u^i (0, sigma)
$
$
  sum_(overline(sigma)) v^0 (0, overline(sigma)) (vb(J)^2)^((j)*)_(overline(sigma) sigma)
    &= -sum_(sigma') vb(cal(J))^0_nu v^nu (0, sigma') dot vb(J)^((j)*)_(sigma' sigma) \
    &= (vb(cal(J))^2)^0_nu v^nu (0, sigma) = 0 \
  sum_(overline(sigma)) v^i (0, overline(sigma)) (vb(J)^2)^((j)*)_(overline(sigma) sigma)
    &= -sum_(sigma') vb(cal(J))^i_nu v^nu (0, sigma') dot vb(J)^((j)*)_(sigma' sigma) \
    &= (vb(cal(J))^2)^i_nu v^nu (0, sigma) = 2 v^i (0, sigma)
$

// 教案第 112 页
$
  cal(J)_3 &= mat(0, 0, 0; 0, -sigma_2, 0; 0, 0, 0) \
  e^(i phi cal(J)_3) &= mat(1, 0, 0; 0, e^(-i phi sigma_2), 0; 0, 0, 1)
    = mat(1, 0, 0; 0, cos phi - i sigma_2 sin phi, 0; 0, 0, 1)
$
转一圈回归。

==== 自旋为0的情况

$
  j &= 0, quad L^mu_0 (p) = p^mu/M \
  u^i (0) &= v^i (0) = 0, quad u^0 (0) = -v^0 (0) = i (M/2)^(1/2) \
  u^mu (vb(p)) &= -v^mu (vb(p)) = i p^mu (2 p^0)^(-1/2)
$
#block(breakable: false)[
  #theorem(subname: [自旋为0的矢量场])[
    标量场的基础上加上一个微商即可得到现在的矢量场。
    $
      phi^(+mu) (x) = -partial^mu phi^+ (x), quad phi^(-mu) (x) = -partial^mu phi^- (x)
    $
  ]
]

// 教案第 113 页
==== 自旋为1有质量的情况

$j = 1$。态自旋为$1/2$和大于$1$时，上式只有零解。
$
  J^plus.minus_(sigma' sigma)
    &= (J^1 plus.minus i J^2)_(sigma' sigma)
     = delta_(sigma', sigma plus.minus 1) sqrt((1 minus.plus sigma)(1 plus.minus sigma + 1)) \
  J^3_(sigma' sigma) &= sigma delta_(sigma' sigma)
$
$
  u^0 (0, sigma) &= v^0 (0, sigma) = 0 \
  u^i (0, sigma) sigma &= i epsilon_(i j 3) u^j (0, sigma) \
  v^i (0, sigma) sigma &= -i epsilon_(i j 3) v^j (0, sigma)
$
$
  u^1 (0, 0) &= u^2 (0, 0) = v^1 (0, 0) = v^2 (0, 0) = 0 \
  u^3 (0, plus.minus 1) &= v^3 (0, plus.minus 1) = 0
$
$
  u^1 (0, sigma) sigma &= i u^2 (0, sigma), quad
  u^2 (0, sigma) sigma = -i u^1 (0, sigma) \
  v^1 (0, sigma) sigma &= -i v^2 (0, sigma), quad
  v^2 (0, sigma) sigma = i v^1 (0, sigma)
$

// 教案第 114 页
$
  u^mu (vb(p), sigma) &= v^(mu*) (vb(p), sigma) = (2 p^0)^(-1/2) e^mu (vb(p), sigma) \
  u^mu (0, 0) &= v^mu (0, 0) = (2 M)^(-1/2) mat(delim: "[", 0; 0; 0; 1) \
  u^mu (0, 1) &= -v^mu (0, -1) = -frac((2 M)^(-1/2), sqrt(2)) mat(delim: "[", 0; 1; i; 0) \
  u^mu (0, -1) &= -v^mu (0, 1) = frac((2 M)^(-1/2), sqrt(2)) mat(delim: "[", 0; 1; -i; 0)
$

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.24])[
    利用 $u J_k=cal(J)_k u$、$v J_k^* =-cal(J)_k v$，$(cal(J)_k)^i_j=-i epsilon_(i j k)$，时间行、列均为零。结合 $J_3,J_±$ 的矩阵元求 $j=1$ 的 $u^mu (0,sigma),v^mu (0,sigma)$。
  ]
]
#solution[
  *一　时间分量为什么消失？*
  把 $u$ 看成三列，每列对应 $sigma=1,0,-1$。时间行 $u^0$ 满足 $u^0 J_k=0$。右乘 $J_k$ 并对 $k$ 求和得 $j(j+1)u^0=0$，对 $j=1$ 有 $u^0=0$。对 $v^0$ 取复共轭可同样证明。

  在空间三维子空间中，$cal(J)_3$ 和升降算符是
  $
    cal(J)_3=mat(0,-i,0;i,0,0;0,0,0), quad
    cal(J)_±=cal(J)_1 plus.minus i cal(J)_2
       =mat(0,0,minus.plus 1;0,0,-i;plus.minus 1,i,0).
  $
  零本征值对应的单位向量取 $vb(e)_0=(0,0,1)^T$。对 $sigma=plus.minus 1$，方程
  $
    -i e^2=sigma e^1, quad i e^1=sigma e^2, quad sigma e^3=0
  $
  给出 $e^2=i sigma e^1$、$e^3=0$，与 $vb(e)_0$ 正交。

  *二　升降算符固定相对相位*
  因 $J_± ket(1\,0)=sqrt(2) ket(1\,plus.minus 1)$，取
  $
    vb(e)_±=1/sqrt(2) cal(J)_± vb(e)_0
      =(minus.plus 1)/sqrt(2) (1,plus.minus i,0)^T .
  $
  代回得 $cal(J)_± vb(e)_±=0$、$cal(J)_± vb(e)_(∓)=sqrt(2) vb(e)_0$。转动方程保留一个公共归一化和整体相位。按正文取 $u_sigma=(0,vb(e)_sigma)^T/sqrt(2M)$。因 $cal(J)_k^*=-cal(J)_k$，对第一条方程复共轭即可取 $v_sigma=u_sigma^*$。于是
  $
    u_0=v_0&=1/sqrt(2M)(0,0,0,1)^T, \
    u_(+1)=-v_(-1)&=-1/sqrt(4M)(0,1,i,0)^T, \
    u_(-1)=-v_(+1)&=1/sqrt(4M)(0,1,-i,0)^T .
  $
  下标在这里标记自旋列。三个空间向量长度均为一，极化矢量 $e^mu$ 与场系数 $u^mu$ 相差 $sqrt(2 E_p)$。
]

// 教案第 115 页
$
  e^mu (vb(p), sigma) &equiv L^mu_nu (vb(p)) e^nu (0, sigma) \
  e^mu (0, 0) &= mat(delim: "[", 0; 0; 0; 1), quad
  e^mu (0, 1) = -1/sqrt(2) mat(delim: "[", 0; 1; i; 0), quad
  e^mu (0, -1) = 1/sqrt(2) mat(delim: "[", 0; 1; -i; 0)
$
#text(size: 8.5pt)[
  $
    L(vb(p)) = mat(
      gamma, sqrt(gamma^2 - 1) sin theta cos phi, sqrt(gamma^2 - 1) sin theta sin phi, sqrt(gamma^2 - 1) cos theta;
      sqrt(gamma^2 - 1) sin theta cos phi, 1 + (gamma - 1) sin^2 theta cos^2 phi, (gamma - 1) sin^2 theta sin phi cos phi, (gamma - 1) sin theta cos theta cos phi;
      sqrt(gamma^2 - 1) sin theta sin phi, (gamma - 1) sin^2 theta sin phi cos phi, 1 + (gamma - 1) sin^2 theta sin^2 phi, (gamma - 1) sin theta cos theta sin phi;
      sqrt(gamma^2 - 1) cos theta, (gamma - 1) sin theta cos theta cos phi, (gamma - 1) sin theta cos theta sin phi, 1 + (gamma - 1) cos^2 theta
    )
  $
]
$
  e^mu (vb(p), 0) &= mat(delim: "[",
    sqrt(gamma^2 - 1) cos theta;
    (gamma - 1) sin theta cos theta cos phi;
    (gamma - 1) sin theta cos theta sin phi;
    1 + (gamma - 1) cos^2 theta
  ) \
  e^mu (vb(p), plus.minus 1) &= minus.plus 1/sqrt(2) mat(delim: "[",
    sqrt(gamma^2 - 1) e^(plus.minus i phi) sin theta;
    1 + (gamma - 1) e^(plus.minus i phi) cos phi sin^2 theta;
    plus.minus i + (gamma - 1) e^(plus.minus i phi) sin phi sin^2 theta;
    (gamma - 1) e^(plus.minus i phi) sin theta cos theta
  )
$

// 教案第 116 页
$
  phi^(+mu) (x) &= phi^(-mu dagger) (x) \
    &= (2 pi)^(-3/2) sum_sigma integral frac(dd(vb(p)), sqrt(2 p^0))
      e^mu (vb(p), sigma) a(vb(p), sigma) e^(-i p dot x)
$
$
  [phi^(+mu) (x), phi^(-nu) (y)]_minus.plus
    &= integral frac(dd(vb(p)), (2 pi)^3 2 p^0) e^(-i p dot (x-y)) Pi^(mu nu) (vb(p)) \
    &= [-g^(mu nu) - frac(partial^mu partial^nu, M^2)] Delta_+ (M, x - y)
$

$
  Pi^(mu nu) (vb(p)) &equiv sum_sigma e^mu (vb(p), sigma) e^(nu*) (vb(p), sigma) \
    &= -g^(mu nu) + frac(p^mu p^nu, M^2)
$

#exercise(count: false, subname: [2.25])[
  求 $Pi^(mu nu)(vb(p))=sum_sigma e^mu (vb(p),sigma)e^(nu *)(vb(p),sigma)$，核对题单中 $g^(mu nu)-(p^mu p^nu)/M^2$ 的符号。
]
#solution[
  在 $k=(M,0,0,0)$ 处，第 24 题给出 $e^0=0$。两个圆极化外积的非对角虚部相消，
  $
    sum_(sigma=±1) vb(e)_sigma vb(e)_sigma^dagger
       &=1/2 mat(1,-i,0;i,1,0;0,0,0)+1/2 mat(1,i,0;-i,1,0;0,0,0) \
       &=op("diag")(1,1,0).
  $
  再加 $vb(e)_0 vb(e)_0^dagger$ 得三维单位矩阵。于是
  $
    Pi^(mu nu)(vb(0))=op("diag")(0,1,1,1)^(mu nu)
       =-g^(mu nu)+(k^mu k^nu)/M^2 .
  $
  用实 Lorentz 变换 $L k=p$，并用 $L g L^T=g$，
  $
    Pi^(mu nu)(vb(p))=L^mu_rho L^nu_lambda Pi^(rho lambda)(vb(0))
       =-g^(mu nu)+(p^mu p^nu)/M^2 .
  $
  检验 $p_mu Pi^(mu nu)=0$，$g_(mu nu)Pi^(mu nu)=-3$。更快的办法是看静止系 $11$ 分量，它是模方和，必为 $+1$。题单右边在本章度规下刚好相反。降一个指标后，投影到 $p$ 的正交补上的算符为 $-Pi^mu_nu=delta^mu_nu-(p^mu p_nu)/M^2$。
]

为保证因果性，须把矢量粒子看成是玻色子，必须以组合的$v^mu$构造$tilde(cal(H))(x)$。
- 对不带荷的矢量粒子，$v^mu (x) equiv phi^(+mu) (x) + phi^(+mu dagger) (x)$。
- 对带荷的矢量粒子须引入带相反荷的反粒子，$v^mu (x) equiv phi^(+mu) (x) + phi^(+c mu dagger) (x)$。

// 教案第 117 页
$
  v^mu (x) &= (2 pi)^(-3/2) sum_sigma integral frac(dd(vb(p)), sqrt(2 p^0)) \
    &quad times [e^mu (vb(p), sigma) a(vb(p), sigma) e^(-i p dot x)
    + e^(mu*) (vb(p), sigma) a^(c dagger) (vb(p), sigma) e^(i p dot x)]
$
不带荷的情形相当于$a^c (vb(p), sigma) = a(vb(p), sigma)$。
$
  [v^mu (x), v^nu (y)]_- &= [v^mu (x), v^(nu dagger) (y)]_- \
    &= -[g^(mu nu) + frac(partial^mu partial^nu, M^2)] Delta(M, x - y)
$

#exercise(count: false, subname: [2.26])[
  用极化和与 $Delta(M,z)$ 表示 $[v^mu (x),v^(nu dagger)(y)]$，并说明何时它等于 $[v^mu (x),v^nu (y)]$。
]
#solution[
  令 $z=x-y$、$d tilde(p)=dd(p,3)/((2 pi)^3 2 E_p)$，采用第 11 题的 $Delta$。用 $a,b$ 表示粒子、反粒子的模式。
  $
    v^mu (x)=sum_s integral (dd(p,3))/((2 pi)^(3/2) sqrt(2E_p))
       [ e_s^mu a_(p s) e^(-i p dot x)+e_s^(mu *) b_(p s)^dagger e^(i p dot x)] .
  $
  由 $[a,a^dagger]$ 得正频项，由 $[b^dagger,b]$ 得负频项的负号。
  $
    [v^mu (x),v^(nu dagger)(y)] &=
       integral d tilde(p) [Pi^(mu nu)(vb(p)) e^(-i p dot z)
                        -Pi^(nu mu)(vb(p)) e^(i p dot z)] \
      &= integral d tilde(p) (-g^(mu nu)+(p^mu p^nu)/M^2)
                    (e^(-i p dot z)-e^(i p dot z)).
  $
  两个指数均满足 $partial^mu partial^nu e^(±i p dot z)=-p^mu p^nu e^(±i p dot z)$，导数取在 $z$ 上。故
  $
    [v^mu (x),v^(nu dagger)(y)]=
      - (g^(mu nu)+(partial^mu partial^nu)/M^2)Delta(M,z).
  $
  前面的整体负号沿用第 25 题的极化和。对自共轭场，$b=a$ 且 $v^dagger=v$，可直接去掉上式的 $dagger$。对带电场，两套模式独立，$[v^mu (x),v^nu (y)]=0$。在开类空区域 $Delta$ 恒为零，各阶导数也为零，因而局域性得到保证。
]

#block(breakable: false)[
  #theorem(subname: [有质量自旋1的矢量场])[
    极化矢量满足
    $
      Pi^(mu nu) (vb(p)) equiv sum_sigma e^mu (vb(p), sigma) e^(nu*) (vb(p), sigma)
      = -g^(mu nu) + frac(p^mu p^nu, M^2)
    $
    为保证因果性，矢量粒子取玻色统计，并以组合场$v^mu$构造$tilde(cal(H))(x)$。带荷的矢量粒子须引入带相反荷的反粒子。
  ]
]

有质量粒子在静止系的三个空间极化随转动互相混合。推进之后，纵向极化的空间部分沿三动量方向，整个四矢量却仍满足 $p dot e=0$，所以四维横截条件保留了纵向极化。

// 教案第 118 页
#block(breakable: false)[
  ==== 自旋为1无质量的情况

  $
    u^mu (vb(p), sigma) &= (k^0/p^0)^(1/2) L(p)^mu_nu u^nu (0, sigma) \
    v^mu (vb(p), sigma) &= (k^0/p^0)^(1/2) L(p)^mu_nu v^nu (0, sigma) \
    u^mu (vb(k), sigma) e^(i theta sigma) &= R^mu_nu (theta) u^nu (vb(k), sigma), quad
    u^mu (vb(k), sigma) = S^mu_nu u^nu (vb(k), sigma) \
    v^mu (vb(k), sigma) e^(-i theta sigma) &= R^mu_nu (theta) v^nu (vb(k), sigma), quad
    v^mu (vb(k), sigma) = S^mu_nu v^nu (vb(k), sigma)
  $
]
$j = 1$。有质量的无质量极限产生发散！
$
  u^mu (vb(p), sigma) &= v^(mu*) (vb(p), sigma) = (2 p^0)^(-1/2) e^mu (vb(p), sigma) \
  e^mu (vb(p), sigma) &= L(p)^mu_nu e^nu (vb(k), sigma), quad p^mu = L(p)^mu_nu k^nu
$
螺旋度指标取$plus.minus 1$。
$
  e^mu (vb(k), sigma) e^(i sigma theta) &= R^mu_nu (theta) e^nu (vb(k), sigma) \
  e^mu (vb(k), sigma) &= S^mu_nu (alpha, beta) e^nu (vb(k), sigma) \
  e^mu (vb(k), plus.minus 1) &= 1/sqrt(2) (0, 1, plus.minus i, 0)
$
$
  S^mu_nu (alpha, beta) &= mat(delim: "[",
    1 + zeta, alpha, beta, -zeta;
    alpha, 1, 0, -alpha;
    beta, 0, 1, -beta;
    zeta, alpha, beta, 1 - zeta
  ) \
  R^mu_nu (theta) &= mat(delim: "[",
    1, 0, 0, 0;
    0, cos theta, sin theta, 0;
    0, -sin theta, cos theta, 0;
    0, 0, 0, 1
  )
$

// 教案第 119 页
$
  S^mu_nu (alpha, beta) e^nu (vb(k), plus.minus 1)
    &= 1/sqrt(2) mat(delim: "[",
      1 + zeta, alpha, beta, -zeta;
      alpha, 1, 0, -alpha;
      beta, 0, 1, -beta;
      zeta, alpha, beta, 1 - zeta
    ) mat(delim: "[", 0; 1; plus.minus i; 0) \
    &= 1/sqrt(2) mat(delim: "[", alpha plus.minus i beta; 1; plus.minus i; alpha plus.minus i beta)
$
$
  S^mu_nu (alpha, beta) e^nu (vb(k), sigma)
    &= e^mu (vb(k), sigma) + (alpha + i sigma beta) frac(k^mu, sqrt(2) abs(vb(k))) \
  W(theta, alpha, beta) &= S(alpha, beta) R(theta)
$
$
  D^mu_nu (W(theta, alpha, beta)) e^nu (vb(k), sigma)
    &= S^mu_lambda (alpha, beta) R^lambda_nu (theta) e^nu (vb(k), sigma) \
    &= e^(i sigma theta) [e^mu (vb(k), sigma) + frac(alpha + i sigma beta, sqrt(2) abs(vb(k))) k^mu]
$

// 教案第 120 页
$
  W &equiv L^(-1) (Lambda p) Lambda L(p), quad p^mu_Lambda = Lambda^mu_nu p^nu
$
$
  D^mu_nu (Lambda) e^nu (vb(p), sigma)
    &= D^mu_nu (Lambda L(p)) e^nu (vb(k), sigma) \
    &= D^mu_nu (L(Lambda p) W) e^nu (vb(k), sigma) \
    &= D^mu_nu (L(Lambda p)) e^(i sigma theta(Lambda, p)) \
    &quad times [e^nu (vb(k), sigma) + frac(alpha(Lambda, p) + i sigma beta(Lambda, p), sqrt(2) abs(vb(k))) k^nu] \
    &= e^(i sigma theta(Lambda, p)) [e^mu (vb(p)_Lambda, sigma)
       + p^mu_Lambda frac(alpha(Lambda, p) + i sigma beta(Lambda, p), sqrt(2) abs(vb(k)))]
$
$
  &e^(-i sigma theta(Lambda, p)) e^mu (vb(p), sigma) \
  =& D^mu_nu (Lambda^(-1)) e^nu (vb(p)_Lambda, sigma)
    + p^mu frac(alpha(Lambda, p) + i sigma beta(Lambda, p), sqrt(2) abs(vb(k)))
$

// 教案第 121 页
$
  v^mu (x) &= (2 pi)^(-3/2) sum_(sigma = plus.minus 1) integral frac(dd(vb(p)), sqrt(2 p^0)) \
    &quad times [e^mu (vb(p), sigma) a(vb(p), sigma) e^(-i p dot x)
    + e^(mu*) (vb(p), sigma) a^(c dagger) (vb(p), sigma) e^(i p dot x)]
$
$
  U(Lambda) a(vb(p), sigma) U^(-1) (Lambda)
    &= sqrt((Lambda p)^0/p^0) e^(-i sigma theta(Lambda, p)) a(vb(p)_Lambda, sigma) \
  U(Lambda) a^dagger (vb(p), sigma) U^(-1) (Lambda)
    &= sqrt((Lambda p)^0/p^0) e^(i sigma theta(Lambda, p)) a^dagger (vb(p)_Lambda, sigma)
$
$
  U(Lambda) v^mu (x) U^(-1) (Lambda)
    &= (2 pi)^(-3/2) sum_(sigma = plus.minus 1) integral frac(dd(vb(p)), sqrt(2 p^0)) sqrt((Lambda p)^0/p^0) \
    &quad times [e^mu (vb(p), sigma) e^(-i sigma theta(Lambda, p)) a(vb(p)_Lambda, sigma) e^(-i p dot x) + ...] \
    &= (2 pi)^(-3/2) sum_(sigma = plus.minus 1) integral frac(dd(vb(p)_Lambda), sqrt(2 p^0_Lambda)) \
    &quad times {[
      D^mu_nu (Lambda^(-1)) e^nu (vb(p)_Lambda, sigma)
      + p^mu frac(alpha(Lambda, p) + i sigma beta(Lambda, p), sqrt(2) abs(vb(k)))
    ] \
    &quad times a(vb(p)_Lambda, sigma) e^(-i p_Lambda dot (Lambda x)) + ...} \
    &= D^mu_nu (Lambda^(-1)) v^nu (Lambda x) + partial^mu Omega(x, Lambda)
$
$
  D^mu_nu (Lambda^(-1)) = [D^mu_nu (Lambda^(-1))]^* = (Lambda^(-1))^mu_nu
$
$
  Omega(x, Lambda) &equiv (2 pi)^(-3/2) i sum_(sigma = plus.minus 1)
    integral frac(dd(vb(p)), sqrt(2 p^0)) sqrt((Lambda p)^0/p^0) \
    &quad times [frac(alpha(Lambda, p) + i sigma beta(Lambda, p), sqrt(2) abs(vb(k)))
      a(vb(p)_Lambda, sigma) e^(-i p dot x) \
    &quad - frac(alpha(Lambda, p) - i sigma beta(Lambda, p), sqrt(2) abs(vb(k)))
      a^(c dagger) (vb(p)_Lambda, sigma) e^(i p dot x)]
$

// 教案第 122 页
洛伦兹转动不只给出时空转动结果，还多出全散度项。虽避免了单纯在有质量矢量场理论中取零质量极限导致的发散，但矢量场洛伦兹变换性质无法实现！

只有矢量场多一个全散度项不产生任何影响的理论能够保证实现理论本该具有的洛伦兹变换的性质，它要求理论在如下变换下是不变的：
$
  v^mu (x) -> v^(mu') (x) = v^mu (x) + partial^mu Omega(x)
$
冗余的自由度！

#block(breakable: false)[
  #definition(subname: [规范变换与规范理论])[
    变换$v^mu (x) -> v^(mu') (x) = v^mu (x) + partial^mu Omega(x)$叫*规范变换*。在规范变换下保持不变的理论叫*规范理论*。
  ]
]

// 教案第 123 页
#block(breakable: false)[
*规范对称性的引入回顾*

$
  v^(mu +) (x) &= v^(mu - dagger) (x) \
  &= sum_(sigma,n) integral dd(p, 3) / (2 pi)^3
  e^(-i p dot x) u^mu (vb(p), sigma) a(vb(p), sigma)
$
]
$
  &sum_(overline(sigma)) u^mu (vb(p)_Lambda, overline(sigma))
      D_(overline(sigma) sigma) (W(Lambda,p)) \
  &= sqrt(p^0 / (Lambda p)^0) sum_l Lambda^mu_nu u^nu (vb(p),sigma) \
  D_(overline(sigma) sigma) (W(Lambda,p))
  &= e^(i theta(Lambda,p) sigma) delta_(overline(sigma) sigma)
$
$
  u^mu (vb(p),sigma) &= v^(mu *) (vb(p),sigma)
      = (2 p^0)^(-1/2) e^mu (vb(p),sigma) \
  sum_(overline(sigma)) e^mu (vb(p)_Lambda,overline(sigma))
      D_(overline(sigma) sigma)(W(Lambda,p))
    &= sum_l Lambda^mu_nu e^nu (vb(p),sigma)
$
取 $p = k$，$Lambda = L(q)$，$q = Lambda p$，则
$
  L(p) &= 1, quad W(Lambda,p) equiv L^(-1)(Lambda p) Lambda L(p) = 1 \
  e^mu (vb(q),sigma) &= sum_l L^mu_nu (q) e^nu (vb(k),sigma)
$
取 $p = k$，$Lambda = S(alpha,beta)$，$q = Lambda p = k$，则
$
  e^mu (vb(k),sigma) = sum_l S^mu_nu (alpha,beta) e^nu (vb(k),sigma)
$
取 $p = k$，$Lambda = R(theta)$，$q = Lambda p = k$，则
$
  e^mu (vb(k),sigma) e^(i theta sigma)
  = sum_l R^mu_nu (theta) e^nu (vb(k),sigma)
$
$
  S^mu_nu (alpha,beta) e^nu (vb(k),sigma)
    &= e^mu (vb(k),sigma) + (alpha+i sigma beta) k^mu / (sqrt(2) abs(vb(k))) \
  U(Lambda) v^mu (x) U^(-1)(Lambda)
    &= (Lambda^(-1))^mu_nu v^nu (Lambda x) + partial^mu Omega(x,Lambda)
$

对光子，$p^2=0$ 使 $e$ 和 $e+c p$ 同时满足横截条件。二者同守恒流的收缩相同，因为 $p_mu J^mu=0$。扣除这一个规范自由度，留下两个物理偏振。

// 教案第 124 页
=== 矢量场的分立对称性变换性质

==== 空间反射变换

$
  v^mu (x) = (2 pi)^(-3/2) sum_sigma integral dd(vb(p)) / sqrt(2 p^0)
  & [e^mu (vb(p),sigma) a(vb(p),sigma) e^(-i p dot x) \
  &+ e^(mu *) (vb(p),sigma) a^(c dagger) (vb(p),sigma) e^(i p dot x)]
$
#block(breakable: false)[
有质量情形：
$
  L^mu_nu (-vb(p)) &= cal(P)^mu_rho L^rho_sigma (vb(p)) cal(P)^sigma_nu \
  e^mu (vb(p),sigma) &= L^mu_nu (vb(p)) e^nu (0,sigma)
$
]
$
  e^mu (0,0) = mat(delim: "[", 0; 0; 0; 1), quad
  e^mu (0,1) = -1/sqrt(2) mat(delim: "[", 0; 1; i; 0), quad
  e^mu (0,-1) = 1/sqrt(2) mat(delim: "[", 0; 1; -i; 0)
$
$
  e^mu (-vb(p),sigma) &= -cal(P)^mu_nu e^nu (vb(p),sigma) \
  P a(vb(p),sigma) P^(-1) &= eta^* a(-vb(p),sigma) \
  P a^c (vb(p),sigma) P^(-1) &= eta^(c *) a^c (-vb(p),sigma)
$
为保证用空间反射态来构造 $tilde(H)(x)$ 同样能够使其在类空区间相互对易，只能取
$
  eta^c = eta^*
  quad arrow.double.r quad
  P v^mu (x) P^(-1) = -eta^* cal(P)^mu_nu v^nu (cal(P)x)
$

// 教案第 125 页
零质量情形：
$
  e^mu (vb(k),1) = 1/sqrt(2) mat(delim: "[", 0; 1; i; 0), quad
  e^mu (vb(k),-1) = 1/sqrt(2) mat(delim: "[", 0; 1; -i; 0)
$
$
  e^mu (-vb(p),-sigma) &= -cal(P)^mu_nu e^(nu *) (vb(p),sigma) \
  P a(vb(p),sigma) P^(-1) &= eta_sigma^* e^(plus.minus i pi sigma) a(-vb(p),-sigma) \
  P a^c (vb(p),sigma) P^(-1) &= eta_sigma^c e^(minus.plus i pi sigma) a^c (-vb(p),-sigma)
$
$
  eta^c = eta^*, quad P v^mu (x) P^(-1) = -eta^* cal(P)^mu_nu v^nu (cal(P)x)
$

// 教案第 126 页
==== 时间反演变换

有质量的情形：
$
  e^(mu *) (0,sigma) &= (-1)^sigma e^mu (0,-sigma) \
  (-1)^(1+sigma) e^(mu *) (-vb(p),-sigma) &= cal(P)^mu_nu e^nu (vb(p),sigma)
$
$
  T a(vb(p),sigma) T^(-1) &= (-1)^(1-sigma) a(-vb(p),-sigma) \
  T a^c (vb(p),sigma) T^(-1) &= (-1)^(1-sigma) a^c (-vb(p),-sigma)
$
为保证用时间反演态来构造 $tilde(H)(x)$ 同样能够使其在类空区间相互对易，只能取
$
  T v^mu (x) T^(-1) = cal(P)^mu_nu v^nu (-cal(P)x)
$

// 教案第 127 页
#block(breakable: false)[
零质量的情形：
$
  e^mu (-vb(p),-sigma) &= -cal(P)^mu_nu e^(nu *) (vb(p),sigma) \
  T a(vb(p),sigma) T^(-1) &= zeta_sigma^* e^(minus.plus i pi sigma) a(-vb(p),sigma) \
  T a^c (vb(p),sigma) T^(-1) &= zeta_sigma^c e^(plus.minus i pi sigma) a^(c dagger) (-vb(p),sigma)
$
]
为保证用时间反演态来构造 $tilde(H)(x)$ 同样能够使其在类空区间相互对易，只能取
$
  zeta^c = zeta^*
  quad arrow.double.r quad
  T v^mu (x) T^(-1) = zeta^* cal(P)^mu_nu v^nu (-cal(P)x)
$

// 教案第 128 页
==== 电荷共轭变换与 CPT 联合变换

$
  e^mu (0,1) &= -e^mu (vb(k),1) = -1/sqrt(2) mat(delim: "[", 0; 1; i; 0) \
  e^mu (0,-1) &= e^mu (vb(k),-1) = 1/sqrt(2) mat(delim: "[", 0; 1; -i; 0)
$
$
  C a(vb(p),sigma) C^(-1) &= xi^* a^c (vb(p),sigma) \
  C a^c (vb(p),sigma) C^(-1) &= xi^(c *) a(vb(p),sigma)
$
为保证用电荷共轭态来构造 $tilde(H)(x)$ 同样能够使其在类空区间相互对易，只能取
$
  xi^c = xi^* quad arrow.double.r quad C v^mu (x)(x) C^(-1) = xi^* v^(mu dagger) (x)
$
$
  P v^mu (x)(x) P^(-1) &= -eta^* cal(P)^mu_nu v^nu (cal(P)x) \
  T v^mu (x)(x) T^(-1) &= zeta^* cal(P)^mu_nu v^nu (-cal(P)x) \
  "CPT" v^mu (x) ["CPT"]^(-1) &= -xi^* eta^* zeta^* v^(mu dagger) (-x)
$

#block(breakable: false)[
  #theorem(subname: [矢量场的分立变换])[
    空间反射、时间反演和电荷共轭分别给出
    $
      P v^mu (x) P^(-1) &= -eta^* cal(P)^mu_nu v^nu (cal(P)x) \
      T v^mu (x) T^(-1) &= zeta^* cal(P)^mu_nu v^nu (-cal(P)x) \
      C v^mu (x) C^(-1) &= xi^* v^(mu dagger) (x)
    $
    联合变换为 $"CPT" v^mu (x) ["CPT"]^(-1) = -xi^* eta^* zeta^* v^(mu dagger) (-x)$。
  ]
]

// 教案第 129 页
#block(breakable: false)[
=== 自由矢量场的场方程、哈密顿量和作用量、正则对易关系

==== 场方程

$
  p^mu p_mu = M^2, quad (partial^2+M^2) v^mu (x) = 0
$
]
*有质量的矢量场*
$
  L^i_k (p) &= delta_(i k) + (gamma-1) hat(p)_i hat(p)_k,
      quad L^i_0 (p) = L^0_i (p) = p^i/M \
  L^0_0 (p) &= gamma equiv sqrt(vb(p)^2+M^2)/M,
      quad hat(p)_i equiv p^i / abs(vb(p))
$
$
  p_mu L^mu_k (vb(p))
    &= p^0 p^k/M - p^i (delta_(i k) + (gamma-1) (p^i p^k)/(vb(p) dot vb(p))) \
    &= p^0 p^k/M - p^k + (1-gamma) p^k = 0 \
  p_mu e^mu (vb(p),sigma)
    &= p_mu L^mu_k (vb(p)) e^k (0,sigma) + p_mu L^mu_0 (vb(p)) e^0 (0,sigma) = 0 \
    &quad arrow.double.r quad partial_mu v^mu (x) = 0
$
注意：虽然 $e^0 (0,sigma) = 0$，但 $e^0 (vb(p),sigma) != 0$，因此 $v^0 (x) != 0$。

$v^mu (x)$ 的四个分量不都是独立分量，通常取三个空间分量为独立变量。

// 教案第 130 页
#block(sticky: true)[
*无质量的矢量场*
]
$
  e^mu (vb(p),sigma) &= L(p)^mu_nu e^nu (vb(k),sigma), quad p^mu = L(p)^mu_nu k^nu \
  L(p) &= R(hat(p)) B(abs(vb(p))/kappa) \
  B^mu_nu (abs(vb(p))/kappa) e^nu (vb(k),sigma) &= e^mu (vb(k),sigma)
$
$B$ 是沿 $z$ 轴的推进，不影响只有 $x,y$ 分量的 $e^mu (vb(k),sigma)$。
$
  e^mu (vb(k),plus.minus 1) = 1/sqrt(2) (0,1,plus.minus i,0)
$
$
  e^mu (vb(p),sigma)
    &= [R(hat(p)) B(abs(vb(p))/kappa)]^mu_nu e^nu (vb(k),sigma)
    = R^mu_nu (hat(p)) e^nu (vb(k),sigma) \
  R^0_0 &= 1, quad R^0_i = R^i_0 = 0 \
  e^0 (vb(p),sigma) &= R^0_nu (hat(p)) e^nu (vb(k),sigma) = e^0 (vb(k),sigma) = 0
    quad arrow.double.r quad v^0 (x) = 0 \
  p_mu e^mu (vb(p),sigma) &= (L(p)k)_mu (L(p)e(vb(k),sigma))^mu = k_mu e^mu (vb(k),sigma) = 0 \
    &quad arrow.double.r quad vb(p) dot vb(e)(vb(p),sigma) = 0
    quad arrow.double.r quad nabla dot vb(v)(x) = 0
$
现在约束条件是两个，比有质量的矢量场多了一个约束条件。两个独立自由度。

#block(breakable: false)[
  #theorem(subname: [自由矢量场的场方程与约束])[
    $(partial^2+M^2)v^mu (x) = 0$。有质量矢量场满足 $partial_mu v^mu (x) = 0$，有三个独立自由度。无质量矢量场满足 $v^0 (x) = 0$、$nabla dot vb(v)(x) = 0$，有两个独立自由度。
  ]
]

// 教案第 131 页
#block(sticky:true)[
==== 自共轭自由矢量场的哈密顿量和拉格朗日量

自共轭场只有一组产生、湮灭算符。先看两个这样的场怎样合成一个带电场。
]

#exercise(count: false, subname: [2.27])[
  对带电矢量场，导出哈密顿量、作用量及正则对易关系。
]
#solution[
  与第 14 题的复标量场一样，一个带电场可由两个实场合成。这里还要先处理时间分量造成的约束，才能识别独立的正则坐标。

  *一　把两个实场合成一个复场*
  考虑质量为 $M>0$ 的 Proca 场。取两个等质量、彼此独立的实矢量场 $v_1,v_2$，令 $V=(v_1+i v_2)/sqrt(2)$，$F_(mu nu)=partial_mu V_nu-partial_nu V_mu$。两个实场的作用量相加，交叉项相消，得到
  $
    S_0=integral dd(x,4) cal(L), quad
    cal(L)=-1/2 F_(mu nu)^dagger F^(mu nu)+M^2 V_mu^dagger V^mu .
  $
  对 $V_nu^dagger$ 变分，场强的两项因反对称性合并。分部积分后
  $
    delta S_0=integral dd(x,4) (delta V_nu^dagger)
        (partial_mu F^(mu nu)+M^2 V^nu).
  $
  因 $partial_nu partial_mu F^(mu nu)=0$，运动方程的散度给出 $M^2 partial_nu V^nu=0$。代回得 $(partial^2+M^2)V^nu=0$。共轭方程同理。

  *二　找出真正的正则对*
  选坐标 $vb(V)=(V^1,V^2,V^3)$，梯度分量 $partial_i=partial/(partial x^i)$。定义 $vb(X)=dot(vb(V))+nabla V^0$、$vb(Y)=nabla times vb(V)$。因 $F_(0 i)=-X_i$，
  $
    cal(L)&=vb(X)^dagger dot vb(X)-vb(Y)^dagger dot vb(Y)
        +M^2 (V^(0 dagger) V^0-vb(V)^dagger dot vb(V)), \
    Pi_i&=(partial cal(L))/(partial dot(V)^i)=X_i^dagger, quad
    Pi_i^dagger=X_i, quad Pi_0=Pi_0^dagger=0.
  $
  下标 $i$ 在 $Pi_i$ 上仅为三维分量编号。把 $dot(vb(V))=vb(Pi)^dagger-nabla V^0$ 及其共轭代入 Legendre 变换，记 $abs(vb(Y))^2=vb(Y)^dagger dot vb(Y)$，
  $
    cal(H)&=vb(Pi) dot dot(vb(V))+vb(Pi)^dagger dot dot(vb(V))^dagger-cal(L) \
      &=abs(vb(Pi))^2+abs(vb(Y))^2+M^2 abs(vb(V))^2-M^2 abs(V^0)^2 \
      &quad - vb(Pi) dot nabla V^0-vb(Pi)^dagger dot nabla V^(0 dagger).
  $
  末行分部积分为 $(nabla dot vb(Pi)) V^0+(nabla dot vb(Pi)^dagger)V^(0 dagger)$。没有 $dot(V)^0$，对 $V^(0 dagger),V^0$ 的驻值条件直接给出
  $
    M^2 V^0=nabla dot vb(Pi)^dagger, quad
    M^2 V^(0 dagger)=nabla dot vb(Pi).
  $
  代回后，时间分量带来的三项合成一个正项。量子化后取正规序，
  $
    H_0=integral dd(x,3) : [
       abs(vb(Pi))^2+abs(nabla times vb(V))^2+M^2 abs(vb(V))^2
       +abs(nabla dot vb(Pi))^2/M^2] : .
  $

  *三　量子化和粒子解释*
  记两实场的正则动量为 $vb(pi)_1,vb(pi)_2$，则 $vb(Pi)=(vb(pi)_1-i vb(pi)_2)/sqrt(2)$。每个实场都满足正则等时对易关系，两个实场之间的对易子为零，故
  $
    [V^i (vb(x)),Pi_j (vb(y))]
    &=[V^(i dagger) (vb(x)),Pi_j^dagger (vb(y))]
       =i delta_(i j) delta^3 (vb(x)-vb(y)), \
    [V^i (vb(x)),Pi_j^dagger (vb(y))]&=1/2 (1+i^2)i delta_(i j) delta^3 (vb(x)-vb(y))=0.
  $
  其余独立的等时对易子均为零。$V^0$ 的对易关系随约束确定，不再独立量子化。

  同样对两套模式作幺正组合 $a=(a_1+i a_2)/sqrt(2)$、$b=(a_1-i a_2)/sqrt(2)$。每个动量、自旋下有 $a_1^dagger a_1+a_2^dagger a_2=a^dagger a+b^dagger b$，故两个实场的模式能量相加给出
  $
    H_0=sum_(s=-1)^1 integral dd(p,3) E_p
       (a_(p s)^dagger a_(p s)+b_(p s)^dagger b_(p s)).
  $
  粒子和反粒子各有三个极化。消约束时除过 $M^2$，所以不能用这一步直接取零质量极限。
]

回到自共轭场，哈密顿量为

$
  H'_0 &= sum_sigma integral dd(vb(p)) a^dagger (vb(p),sigma) a(vb(p),sigma)
      sqrt(vb(p)^2+M^2) = H_0 \
  &= sum_sigma integral dd(vb(p)) 1/2 sqrt(vb(p)^2+M^2)
    :{ a^dagger (vb(p),sigma) a(vb(p),sigma) + a(vb(p),sigma) a^dagger (vb(p),sigma) }:
$

#block(breakable: false)[
  #exercise(count: false, subname: [2.32])[
    证明自共轭矢量场的 $H'_0=sum_s integral dd(p,3) E_p a_(p s)^dagger a_(p s)$ 是时间平移生成元。
  ]
  #solution[
    这次用玻色模式。仍记 $r=(vb(p),s)$、$q=(vb(k),s')$，由 $[a_r,a_q^dagger]=delta_(r q)$，
    $
      [a_r^dagger a_r,a_q]
         &=a_r^dagger [a_r,a_q]+[a_r^dagger,a_q]a_r=-delta_(r q) a_r, \
      [a_r^dagger a_r,a_q^dagger]
         &=a_r^dagger [a_r,a_q^dagger]+[a_r^dagger,a_q^dagger]a_r
           =delta_(r q) a_r^dagger .
    $
    对 $r$ 积分求和后，$[H'_0,a_q]=-E_k a_q$、$[H'_0,a_q^dagger]=E_k a_q^dagger$。代入第 26 题中 $b=a$ 的模式展开，极化矢量与时间无关，
    $
      i[H'_0,v^mu (x)]
        &=sum_s integral (dd(p,3))/((2 pi)^(3/2) sqrt(2E_p))
         [(-i E_p)e_s^mu a_(p s) e^(-i p dot x) \
        &#h(84pt) +(i E_p)e_s^(mu *) a_(p s)^dagger e^(i p dot x)] \
        &=partial_t v^mu (x).
    $
    把每个模式的一阶方程积分到有限 $tau$，得到
    $
      e^(i H'_0 tau) v^mu (t,vb(x))e^(-i H'_0 tau)=v^mu (t+tau,vb(x)).
    $
    四个分量都满足此式。平移与时空微商可交换，所以 $pi_i=dot(v)^i+partial_i v^0$ 也同样平移，$partial_mu v^mu=0$ 的约束保持。无质量时在物理横向模式上只求和 $s=±1$，上述证明依旧成立。
  ]
]

$
  dot(v)^mu (x) &= i sum_sigma integral dd(vb(p)) / (2 pi)^(3/2) sqrt(p^0 / 2) \
    &quad times [-e^mu (vb(p),sigma) a(vb(p),sigma) e^(-i p dot x)
      + e^(mu *) (vb(p),sigma) a^dagger (vb(p),sigma) e^(i p dot x)] \
  nabla v^mu (x) &= i sum_sigma integral dd(vb(p)) / (2 pi)^(3/2) vb(p) / sqrt(2 p^0) \
    &quad times [e^mu (vb(p),sigma) a(vb(p),sigma) e^(-i p dot x)
      - e^(mu *) (vb(p),sigma) a^dagger (vb(p),sigma) e^(i p dot x)]
$
$
  H_0 &= - integral dd(vb(x)) 1/2
      :[dot(v)^2 (x) + (nabla v_mu (x)) dot (nabla v^mu (x)) + M^2 v^2 (x)]: \
    &= integral dd(vb(x)) (-1/2)
      :{-dot(vb(v))^2 (x) + [nabla dot vb(v)(x)]^2
        + [nabla v_mu (x)] dot [nabla v^mu (x)] + M^2 v^2 (x)}:
$
其中 $e^mu (vb(p),sigma) e_mu^* (vb(p),sigma') = -delta_(sigma sigma')$。

#block(sticky: true, breakable: false)[
  #exercise(count: false, subname: [2.28])[
    分别证明两类极化矢量的正交归一关系，并核对题单的 $e^mu (vb(p),s)e_mu (vb(p),r)=delta_(s r)$。
  ]
]
#solution[
  *一　有质量时，在静止系算*
  由第 24 题，$e_s^0=0$。空间圆极化与 $z$ 方向正交。两个圆极化的欧氏内积取复共轭后，对角元为 $(1+1)/2=1$，非对角元为 $-(1+(-i)^2)/2=0$。故
  $
    e_s^* (k) dot e_r (k)=-vb(e)_s^* dot vb(e)_r=-delta_(s r).
  $
  用 $e_s (p)=L(p)e_s (k)$ 和 $L^T g L=g$ 推广到任意动量，
  $
    e_s^dagger (p) g e_r (p)
       =e_s^dagger (k)L^T g L e_r (k)=-delta_(s r), quad s,r=0,±1.
  $

  *二　无质量时，在标准光线方向算*
  取 $k=kappa(1,0,0,1)$，$e_s (k)=(0,1,i s,0)^T/sqrt(2)$，$s=±1$。于是
  $
    k dot e_s (k)=0, quad e_s^* (k) dot e_r (k)=-(1+s r)/2=-delta_(s r).
  $
  把 $k$ 沿 $z$ 轴推进再转到 $vb(p)$，仍由 Lorentz 不变性得到同一结果。若改变代表 $e_s arrow.r e_s+c_s p$，新内积比原来多出
  $
    c_s^* p dot e_r+c_r e_s^* dot p+c_s^* c_r p^2=0.
  $
  这说明两个物理极化的内积也与这一规范选择无关。

  在本章度规下，题单的正号对应纯空间欧氏内积（且取纯横向或静止系代表），四维收缩应为负。圆极化还必须对一边取复共轭，否则 $e_+ dot e_+=0$。
]

// 教案第 132 页
$
  -dot(vb(pi))(x) &equiv evaluated(frac(delta H_0, delta vb(v)(x)))_("π 固定") \
    &= -nabla [nabla dot vb(v)(x)] - (nabla^2-M^2) vb(v)(x)
     = nabla [dot(v)_0 (x)] - dot.double(vb(v))(x) \
    &quad arrow.double.r quad vb(pi)(x) = dot(vb(v))(x) - nabla v_0 (x)
$
$
  S_0 &= integral dd(x,4) :vb(pi)(x) dot dot(vb(v))(x): - integral dd(t) H_0 \
    &= integral dd(x,4) 1/2 :{-[partial_mu v_nu (x)][partial^mu v^nu (x)] + M^2 v^2 (x)}: \
    &= integral dd(x,4) :{-1/4 F_(mu nu)(x) F^(mu nu)(x)
       - 1/2 [partial_mu v^mu (x)]^2 + 1/2 M^2 v^2 (x)}:
$
$
  F_(mu nu)(x) equiv partial_mu v_nu (x) - partial_nu v_mu (x)
$
略去边界积分，将 $S_0$ 取极值就得到场方程 $(partial^2+M^2)v^mu (x)=0$。

// 教案第 133 页
$
  H_0 &= -1/2 integral dd(vb(x)) :{-dot(vb(v))^2 (x)
     + [nabla v_0 (x)] dot [nabla v_0 (x)] + [nabla dot vb(v)(x)]^2 \
    &quad + [nabla v_i (x)] dot [nabla v^i (x)] + M^2 v^2 (x)}:
$
$
  S_0 &= integral dd(x,4) :vb(pi)(x) dot dot(vb(v))(x): - integral dd(t) H_0 \
    &= 1/2 integral dd(x,4) :{2 dot(vb(v))^2 (x) - 2 dot(vb(v))(x) dot nabla v_0 (x)
       - dot(vb(v))^2 (x) \
    &quad + [nabla dot vb(v)(x)]^2 + [nabla v_mu (x)] dot [nabla v^mu (x)]
       + M^2 v^2 (x)}: \
    &= 1/2 integral dd(x,4) :{dot(vb(v))^2 (x) - 2 nabla dot vb(v)(x) dot(v)_0 (x)
       + [nabla dot vb(v)(x)]^2 \
    &quad + [nabla v_mu (x)] dot [nabla v^mu (x)] + M^2 v^2 (x)}: \
    &= 1/2 integral dd(x,4) :{dot(vb(v))^2 (x) - dot(v)_0^2 (x)
       + [nabla v_mu (x)] dot [nabla v^mu (x)] + M^2 v^2 (x)}: \
    &= 1/2 integral dd(x,4) :{-[partial_0 v_mu (x)][partial_0 v^mu (x)]
       + [nabla v_mu (x)] dot [nabla v^mu (x)] + M^2 v^2 (x)}: \
    &= 1/2 integral dd(x,4) :{-[partial_mu v_nu (x)][partial^mu v^nu (x)] + M^2 v^2 (x)}:
$

// 教案第 134 页
$
  S_0 &= integral dd(x,4) cal(L)_0 \
  cal(L)_0 &= :{-1/4 F_(mu nu)(x) F^(mu nu)(x)
       - 1/2 [partial_mu v^mu (x)]^2 + 1/2 M^2 v^2 (x)}:
$
$
  cal(L)_0 &= 1/2 :{[dot(vb(v))^2 (x)] - dot(vb(v))(x) dot nabla v_0 (x) \
    &quad + nabla v^0 (x) dot nabla v^0 (x)
       - [partial_i v_j (x)][partial^i v^j (x)] + M^2 v^2 (x)}: \
  pi^i (x) &= pdv(cal(L)_0, dot(v)^i (x)) = dot(v)^i (x) - partial^i v_0 (x)
$

// 教案第 135 页
==== 正则对易关系

$
  [v^i (vb(x),t), pi^j (vb(y),t)]_- &= i delta^(i j) delta(vb(x)-vb(y)) \
  [v^i (vb(x),t), v^j (vb(y),t)]_- &= [pi^i (vb(x),t), pi^j (vb(y),t)]_- = 0
$

#exercise(count: false, subname: [2.29])[
  利用矢量场对易子、$Delta(M,x-y)$ 与正则动量，证明 $[v^i (vb(x),t),pi_j (vb(y),t)]=i delta_(i j)delta^3 (vb(x)-vb(y))$，以及 $[v^i,v^j]=[pi_i,pi_j]=0$（等时）。
]
#solution[
  取自共轭场。题单写作 $vb(pi)=-dot(vb(v))+nabla v_0$。取 $v^i$ 为坐标，$partial_i=partial/(partial x^i)$。第 27 题的实场动能项为 $(dot(vb(v))+nabla v^0)^2/2$，对 $dot(v)^i$ 求导得 $pi_i=dot(v)^i+partial_i v^0=dot(v)^i-partial^i v_0$，与教案第 134 页一致。若改用 $v_i=-v^i$ 作坐标，正则动量须整体变号。

  令 $z=x-y$、$tau=z^0$。由第 26 题及第 11 题，
  $
    C^(mu nu)(z)&=[v^mu (x),v^nu (y)]
       =-(g^(mu nu)+(partial^mu partial^nu)/M^2)Delta(M,z), \
    Delta|_(tau=0)&=0, quad
    partial_tau Delta|_(tau=0)=-i delta^3 (vb(z)), quad
    partial_tau^2 Delta|_(tau=0)=0.
  $
  第一，$C^(i j)=(delta_(i j)-(partial_i partial_j)/M^2)Delta$ 只含空间微商，等时为零。第二，$y$ 微商作用到 $z$ 上多一个负号，先求导再取等时，
  $
    [v^mu (x),pi_j (y)]
      &=-partial_tau C^(mu j)-partial_j C^(mu 0) \
      &=(g^(mu j) partial_tau+g^(mu 0)partial_j)Delta \
      &quad +(partial^mu)/M^2
            (partial_tau partial^j+partial_j partial^0) Delta \
      &=(g^(mu j)partial_tau+g^(mu 0)partial_j)Delta .
  $
  括号内由 $partial^j=-partial_j$ 精确抵消。取 $mu=i$，得到
  $
    [v^i (x),pi_j (y)]|_(tau=0)
       =-delta_(i j) partial_tau Delta|_(tau=0)
       =i delta_(i j) delta^3 (vb(z)).
  $
  第三，对上面的混合对易子再作 $x$ 微商，
  $
    [pi_i (x),pi_j (y)]
      &=partial_tau [v^i (x),pi_j (y)]+partial_i [v^0 (x),pi_j (y)] \
      &=(-delta_(i j) partial_tau^2+partial_i partial_j)Delta .
  $
  等时两项分别为零。若把正则动量误写成 $dot(v)^i$，第二步就会留下多余的纵向导数项。$v^0$ 不独立，却参与决定正则关系。
]

#block(breakable: false)[
利用对易关系，可以证明量子情形下的正则场方程：
$
  dot(vb(v))(vb(x),t) &= i [H_0, vb(v)(vb(x),t)] = frac(delta H_0, delta vb(pi)(vb(x),t)) \
  dot(vb(pi))(vb(x),t) &= i [H_0, vb(pi)(vb(x),t)] = -frac(delta H_0, delta vb(v)(vb(x),t))
$
]

#exercise(count: false, subname: [2.30])[
  对自由有质量实矢量场，证明 $dot(vb(v))=i[H_0,vb(v)]=(delta H_0)/(delta vb(pi))$ 及 $dot(vb(pi))=i[H_0,vb(pi)]=-(delta H_0)/(delta vb(v))$。
]
#solution[
  取第 27 题中的一个实分量，$v^0=(nabla dot vb(pi))/M^2$。此时只有三对独立正则变量，
  $
    H_0=1/2 integral dd(x,3) : [
      vb(pi)^2+(nabla times vb(v))^2+M^2 vb(v)^2+(nabla dot vb(pi))^2/M^2] : .
  $
  在波包边界条件下，两项空间微商分别满足
  $
    integral dd(x,3) (nabla dot vb(pi))(nabla dot delta vb(pi))
     &=-integral dd(x,3) nabla(nabla dot vb(pi)) dot delta vb(pi), \
    integral dd(x,3) (nabla times vb(v)) dot (nabla times delta vb(v))
     &=integral dd(x,3) (nabla times (nabla times vb(v))) dot delta vb(v).
  $
  变分中每个平方给出因子 2，抵消 $1/2$。所以
  $
    (delta H_0)/(delta vb(pi))&=vb(pi)-nabla(nabla dot vb(pi))/M^2, \
    -(delta H_0)/(delta vb(v))&=-nabla times (nabla times vb(v))-M^2 vb(v).
  $
  独立验算对易子。记 $D=delta^3 (vb(y)-vb(x))$，$vb(B)=nabla times vb(v)$，导数取在 $vb(y)$ 上。第 29 题给出
  $
    i[H_0,v^i (vb(x))]
      &=integral dd(y,3)[pi_i (vb(y))D
        +(nabla dot vb(pi))/M^2 partial_i D] \
      &=pi_i-partial_i (nabla dot vb(pi))/M^2, \
    i[H_0,pi_i (vb(x))]
      &=-integral dd(y,3)[M^2 v^i (vb(y))D+B_k epsilon_(k j i) partial_j D] \
      &=-M^2 v^i-(nabla times vb(B))_i .
  $
  两组结果逐项相同。再对第二式取散度，因旋度的散度为零，
  $
    dot(v)^0=(nabla dot dot(vb(pi)))/M^2=-nabla dot vb(v).
  $
  对第一式再取时间导数，代入 $dot(vb(pi))$ 和 $dot(v)^0$，用 $nabla times(nabla times vb(v))=nabla(nabla dot vb(v))-nabla^2 vb(v)$，得 $(partial_t^2-nabla^2+M^2)vb(v)=0$。再由 $dot(v)^0=-nabla dot vb(v)$、$dot(vb(v))=vb(pi)-nabla v^0$ 得 $partial_t^2 v^0=nabla^2 v^0-M^2 v^0$，四维场方程全部恢复。
]

#block(breakable: false)[
  #theorem(subname: [自由矢量场的正则关系])[
    自共轭自由矢量场的正则动量是
    $pi^i (x) = dot(v)^i (x) - partial^i v_0 (x)$，满足等时对易关系
    $
      [v^i (vb(x),t),pi^j (vb(y),t)]_- = i delta^(i j) delta(vb(x)-vb(y)).
    $
    场与场、正则动量与正则动量的等时对易子均为零。
  ]
]

// 教案第 136 页
==== 约束条件与拉格朗日量

关于约束条件 $partial_mu v^mu (x)=0$（从原拉格朗日量无法得到）及 $pi^0$：
$
  cal(L)'_0 = :{-1/4 F_(mu nu)(x) F^(mu nu)(x) + 1/2 M^2 v^2 (x)}:
$
$cal(L)'_0$ 不含 $dot(v)_0$，因而
$
  pi^0 = pdv(cal(L)_0, dot(v)^0 (x)) = 0.
$
$v^0$ 不是动力学变量！
$
  pdv(cal(L)'_0, v_mu (x)) - partial_nu frac(partial cal(L)'_0, partial partial_nu v_mu (x)) &= 0 \
  &quad arrow.double.r quad M^2 v^mu + partial_nu (partial^nu v^mu - partial^mu v^nu) = 0 \
  &quad arrow.double.r quad M^2 partial_mu v^mu = 0
$
- 非零质量：$partial_mu v^mu = 0$，$(partial^2+M^2)v^mu=0$，$v^mu$ 作为基本场。
- 零质量：$partial_mu F^(mu nu)=0$，$F^(mu nu)=partial^mu v^nu-partial^nu v^mu$，
  $v^mu -> v'^(mu) = v^mu + partial^mu Omega$。$v^mu$ 不显式出现，$F_(mu nu)$ 作为基本场。

$partial_mu v^mu=0$ 此时以规范固定角色出现，它仍留有剩余规范变换自由度，只要 $partial^2 Omega=0$。利用此自由度使 $v^0=0$。

// 教案第 137 页
*推广的处理*

关于约束条件 $partial_mu v^mu (x) = 0$，从原拉格朗日量无法得到。
$
  cal(L)''_0 = :{-1/4 F_(mu nu)(x) F^(mu nu)(x)
      - lambda/2 [partial_mu v^mu (x)]^2 + 1/2 M^2 v^2 (x)}:
$
$
  pdv(cal(L)''_0,lambda) = 0 quad arrow.double.r quad partial_mu v^mu (x)=0
$
$
  pdv(cal(L)''_0,v_mu (x)) - partial_nu frac(partial cal(L)''_0,partial partial_nu v_mu (x)) &= 0 \
  &quad arrow.double.r quad M^2 v^mu + partial_nu [partial^nu v^mu-(1-lambda)partial^mu v^nu]=0 \
  &quad arrow.double.r quad (partial^2+M^2)v^mu=0
$
原始导出的拉氏量 $cal(L)_0$ 对应 $lambda=1$，但导不出 $v^0=0$。修改的拉氏量 $cal(L)'_0$ 对应 $lambda=0$。

// 教案第 138 页
*矢量场的地位*

- 是各种非平庸量子场中有经典对应的最简单的场！
- 零质量矢量场要求*规范对称性*！
- 有质矢量场对质量零点连续要求规范对称性的破坏与质量相关！
- 现实世界已发现除引力外所有物质间相互作用都由矢量场描述！
- 规范对称性是决定物质基本相互作用的对称性！
- 时空对称性决定物质的相互作用？

// 教案第 139 页
*如何理解标量、旋量场无质量奇异，而矢量场有质量奇异性？*

- 因为有无质量的标量、旋量场对应的态的数目无差别！
- 而有无质量的矢量场对应的态的数目是有差别的！
- 更高自旋的量子场有无质量的态的数目都有差别！
- 更高自旋的量子场应该都具有质量的奇异性！
- 因此更高自旋的零质量量子场需要*规范对称性*消除这种奇异性！
- 高自旋的零质量量子场的*在壳纲领*是量子场论新发展的核心！

有质量时，可用约束 $v^0=(nabla dot vb(pi))/M^2$ 消去时间分量。令 $M=0$ 后，这个方程转而约束空间变量，不能再用它解出 $v^0$。这就是零质量情形要重新处理规范自由度的原因。

// 教案第 140 页
#block(sticky:true)[
== 任意自旋量子场

=== 非奇次洛伦兹群的一般不可约表示
]

$
  i [cal(J)^(mu nu),cal(J)^(rho sigma)]
    &= g^(nu rho) cal(J)^(mu sigma) - g^(mu rho) cal(J)^(nu sigma) \
    &quad - g^(sigma mu) cal(J)^(rho nu) + g^(sigma nu) cal(J)^(rho mu)
$
$
  vb(cal(J)) &= {cal(J)^1, cal(J)^2, cal(J)^3} = {-cal(J)_1,-cal(J)_2,-cal(J)_3}
        = {-cal(J)^23,-cal(J)^31,-cal(J)^12} \
  vb(cal(K)) &= {cal(K)^1, cal(K)^2, cal(K)^3} = {-cal(K)_1,-cal(K)_2,-cal(K)_3}
        = {-cal(J)^10,-cal(J)^20,-cal(J)^30}
$
$
  [cal(J)^i,cal(J)^j] &= i epsilon_(i j k) cal(J)^k,
    quad [cal(J)^i,cal(K)^j] = i epsilon_(i j k) cal(K)^k \
  [cal(K)^i,cal(K)^j] &= -i epsilon_(i j k) cal(J)^k
$
$
  cal(A)^i equiv 1/2 (cal(J)^i+i cal(K)^i), quad
  cal(B)^i equiv 1/2 (cal(J)^i-i cal(K)^i)
$
若要求 $cal(A), cal(B)$ 是厄米的，则 $cal(J)$ 必须厄米，$cal(K)$ 必须反厄米。

可证，上节矢量场给出的厄米 $vb(cal(J))$ 和 $vb(cal(K))$ 与本节定义的厄米 $vb(cal(J))$、反厄米 $vb(cal(K))$ 之间满足
$
  vb(cal(J))_"vec" &= Q vb(cal(J)) Q^(-1), quad
  vb(cal(K))_"vec" = Q vb(cal(K)) Q^(-1) \
  Q &= "diag"(1,i,i,i), quad Q^(-1) = "diag"(1,-i,-i,-i)
$
$
  [cal(A)^i,cal(A)^j] = i epsilon_(i j k) cal(A)^k, quad
  [cal(B)^i,cal(B)^j] = i epsilon_(i j k) cal(B)^k, quad
  [cal(A)^i,cal(B)^j] = 0
$
两个相互独立的自旋分别为 $A$ 和 $B$（整数或半整数）的不耦合的粒子对的直和。
$
  (vb(cal(A)))_(a'b',a b) &= delta_(b'b) vb(J)^((A))_(a'a), quad
  (vb(cal(B)))_(a'b',a b) = delta_(a'a) vb(J)^((B))_(b'b)
$
$(A,B)$ 表示的维数为 $(2A+1)(2B+1)$。
$
  (J^((A),3))_(a'a) &= a delta_(a'a), quad a=-A,-A+1,dots,+A \
  (J^((A),1) plus.minus i J^((A),2))_(a'a)
    &= delta_(a',a plus.minus 1) sqrt((A minus.plus a)(A plus.minus a+1)) \
  (J^((B),3))_(b'b) &= b delta_(b'b), quad b=-B,-B+1,dots,+B \
  (J^((B),1) plus.minus i J^((B),2))_(b'b)
    &= delta_(b',b plus.minus 1) sqrt((B minus.plus b)(B plus.minus b+1))
$
#block(breakable: false)[
宇称变换：
$
  (A,B) &<==>^("宇称变换") (B,A) \
  beta cal(J) beta^(-1) &= cal(J), quad beta cal(K) beta^(-1) = -cal(K) \
    &quad arrow.double.r quad beta cal(A) beta^(-1) = cal(B), quad
       beta cal(B) beta^(-1) = cal(A)
$
]

// 教案第 141 页
由 $vb(cal(J)) = vb(cal(A)) + vb(cal(B))$，$(A,B)$ 表示的空间转动表现为具有自旋 $j$ 的场：
$
  j = A+B, A+B-1, dots, abs(A-B).
$
- $j=0$，$(0,0)$ 场。
- $j=1/2$，$(1/2,0)$ 或 $(0,1/2)$ 场，讨论见后。Dirac 旋量 $(1/2,0) plus.o (0,1/2)$ 具有确定的宇称。
- $j=1$，$(1/2,1/2)$（讨论见后）、$(1,0)$ 或 $(0,1)$ 场。
  - $(1/2,1/2)$ 由 $j=1$ 和 $j=0$ 的场组成，分别对应 $(vb(v),v^0)$。与标量场有关系吗？有确定宇称。
  - $(1,0)$ 和 $(0,1)$ 分别对应自对偶和反自对偶的反对称二阶张量。
  - $(1,0) plus.o (0,1)$ 具有确定的宇称。

$(A,A)$ 包含 $j=2A,2A-1,dots,0$ 的场，只对有质量非平庸。无质量讨论见后。

#block(breakable: false)[
  #theorem(subname: [$(A,B)$ 表示、自旋与宇称])[
    $cal(A)$、$cal(B)$ 分别满足角动量对易关系，彼此对易。$(A,B)$ 表示的维数为 $(2A+1)(2B+1)$。
    空间转动的自旋为 $j=A+B,A+B-1,dots,abs(A-B)$，宇称变换交换 $(A,B)$ 与 $(B,A)$。
  ]
]

// 教案第 142 页
#block(sticky:true)[
==== 旋量场所属的表示

判断我们讨论过的旋量场：
]
$
  gamma^0 &= mat(0,-I;-I,0), quad gamma^j = mat(0,sigma^j;-sigma^j,0), quad
      cal(J)^(mu nu) = -i/4 [gamma^mu,gamma^nu] \
  gamma_5 &equiv i gamma^0 gamma^1 gamma^2 gamma^3 = mat(I,0;0,-I) \
  P_L &equiv (1-gamma_5)/2 = mat(0,0;0,I), quad
  P_R equiv (1+gamma_5)/2 = mat(I,0;0,0)
$
$
  gamma^j gamma^k &= mat(-sigma^j sigma^k,0;0,-sigma^j sigma^k) \
  cal(J)^i &= -1/2 epsilon_(i j k) cal(J)^(j k) = i/8 epsilon_(i j k) [gamma^j,gamma^k] \
    &= 1/4 epsilon_(i j k) epsilon_(l j k) mat(sigma^l,0;0,sigma^l)
       = mat(sigma^i/2,0;0,sigma^i/2)
$
$
  [gamma^0,gamma^i] &= 2 gamma^0 gamma^i = mat(2 sigma^i,0;0,-2 sigma^i) \
  cal(K)^i &= cal(J)^(0 i) = -i/4 [gamma^0,gamma^i]
    = mat(-i sigma^i/2,0;0,i sigma^i/2)
$
$
  cal(A)^i &= 1/2 (cal(J)^i+i cal(K)^i) = mat(sigma^i/2,0;0,0) = P_R cal(J)^i \
  cal(B)^i &= 1/2 (cal(J)^i-i cal(K)^i) = mat(0,0;0,sigma^i/2) = P_L cal(J)^i
$
$
  cal(J)^2 &= 3/4 I = cal(A)^2+cal(B)^2 \
  cal(A)^2 &= P_R cal(J)^2 = P_R 1/2 (1/2+1), quad
  cal(B)^2 = P_L cal(J)^2 = P_L 1/2 (1/2+1), quad
  cal(A)^i cal(B)^j = 0
$
我们讨论过的旋量场属于 $(1/2,0) plus.o (0,1/2)$ 场。

// 教案第 143 页
==== 矢量场所属的表示

判断我们讨论过的矢量场：
$
  (cal(J)^(sigma rho))^mu_nu = i (g^sigma_nu g^(rho mu)-g^rho_nu g^(sigma mu))
$
$
  mat(delim: #none, (cal(A)^2)^mu_nu; (cal(B)^2)^mu_nu)
    &= 1/4 (vb(cal(J))^2-vb(cal(K))^2 plus.minus 2i vb(cal(J)) dot vb(cal(K)))^mu_nu \
    &= 1/4 mat(delim: "[", align: #left,
      (cal(J)^23)^2+(cal(J)^31)^2+(cal(J)^12)^2;
      -(cal(J)^10)^2-(cal(J)^20)^2-(cal(J)^30)^2;
      plus.minus 2i (cal(J)^23 cal(J)^10 + cal(J)^31 cal(J)^20 + cal(J)^12 cal(J)^30)
    )^mu_nu \
    &= 1/16 epsilon_(i j k) epsilon_(i l m) (cal(J)^(j k))^mu_lambda (cal(J)^(l m))^lambda_nu \
    &quad -1/4 (cal(J)^(i 0))^mu_lambda (cal(J)^(i 0))^lambda_nu
      plus.minus i/4 epsilon_(i j k) (cal(J)^(i 0))^mu_lambda (cal(J)^(j k))^lambda_nu \
    &= 1/8 (cal(J)^(j k))^mu_lambda (cal(J)^(j k))^lambda_nu
       -1/4 (cal(J)^(i 0))^mu_lambda (cal(J)^(i 0))^lambda_nu \
    &quad plus.minus i/4 epsilon_(i j k) (cal(J)^(i 0))^mu_lambda (cal(J)^(j k))^lambda_nu
$
$
  &= -1/8 (g^j_lambda g^(k mu)-g^k_lambda g^(j mu))(g^j_nu g^(k lambda)-g^k_nu g^(j lambda)) \
  &quad +1/4 (g^i_lambda g^(0 mu)-g^0_lambda g^(i mu))(g^i_nu g^(0 lambda)-g^0_nu g^(i lambda)) \
  &quad minus.plus i epsilon_(i j k) (g^i_lambda g^(0 mu)-g^0_lambda g^(i mu))
                          (g^j_nu g^(k lambda)-g^k_nu g^(j lambda)) \
  &= 1/8 [
      -(g^(j k) g^(k mu)-g^(k k) g^(j mu))g^j_nu
      +(g^(j j) g^(k mu)-g^(k j) g^(j mu))g^k_nu \
  &quad +2(g^(i 0) g^(0 mu)-g^(0 0) g^(i mu)) g^i_nu
      -2(g^(i i) g^(0 mu)-g^(0 i) g^(i mu))g^0_nu ] \
  &quad minus.plus 2i epsilon_(i j k) [(g^(i k) g^(0 mu)-g^(0 k) g^(i mu))g^j_nu
       -(g^(i j) g^(0 mu)-g^(0 j) g^(i mu))g^k_nu] \
  &= 1/8 [g^k_nu g^(k mu)-3g^(j mu)g^j_nu-3g^(k mu)g^k_nu
       +g^j_nu g^(j mu)-2g^(mu i)g^i_nu+6g^(0 mu)g^0_nu] \
  &= 3/4 g^(rho mu)g^rho_nu = 1/2 (1/2+1) g^mu_nu
$
#block(breakable: false)[
  #theorem(subname: [矢量场的表示])[
    我们讨论过的矢量场属于 $(1/2,1/2)$ 场，它包含 $j=1,0$ 两部分：
    $
      cal(A)^2 = cal(B)^2 = 1/2 (1/2+1) I.
    $
  ]
]

// 教案第 144 页
#block(breakable: false)[
=== 有质量的任意自旋量子场

$
  psi_(a b) (x) &= (2 pi)^(-3/2) sum_sigma integral dd(p,3) \
    &quad times [kappa a(vb(p),sigma)e^(-i p dot x)u_(a b) (vb(p),sigma)
      + lambda a^(c dagger) (vb(p),sigma)e^(i p dot x)v_(a b) (vb(p),sigma)]
$
]
由 $vb(cal(J)) = vb(cal(A)) + vb(cal(B))$，
$
  &sum_a vb(J)^((A))_(overline(a) a) u_(a overline(b)) (0,sigma)
    + sum_b vb(J)^((B))_(overline(b) b) u_(overline(a) b) (0,sigma) \
  &= sum_(a,b) vb(cal(J))_(overline(a) overline(b),a b) u_(a b) (0,sigma) \
  &= sum_(overline(sigma)) u_(overline(a) overline(b)) (0,overline(sigma))
      vb(J)^((j))_(overline(sigma) sigma)
$
$
  &sum_a vb(J)^((A))_(overline(a) a) v_(a overline(b)) (0,sigma)
    + sum_b vb(J)^((B))_(overline(b) b) v_(overline(a) b) (0,sigma) \
  &= sum_(a,b) vb(cal(J))_(overline(a) overline(b),a b) v_(a b) (0,sigma) \
  &= -sum_(overline(sigma)) v_(overline(a) overline(b)) (0,overline(sigma))
      vb(J)^((j)*)_(overline(sigma) sigma)
$

*CG 系数分解*
$
  Psi^j_sigma equiv sum_(a b) C_(A B) (j sigma;a b) Psi_(a b)
$
标量场的微商构成的矢量场？在无穷小空间转动下，
$
  delta Psi^j_sigma
    &= i sum_(overline(sigma)) vb(theta) dot vb(J)^((j))_(overline(sigma) sigma)
      Psi^j_(overline(sigma)) \
  delta Psi_(a b)
    &= i sum_(overline(a)) vb(theta) dot vb(J)^((A))_(overline(a) a)
      Psi_(overline(a) b) \
    &quad + i sum_(overline(b)) vb(theta) dot vb(J)^((B))_(overline(b) b)
      Psi_(a overline(b))
$
$
  u_(a b) (0,sigma) = (2 m)^(-1/2) C_(A B) (j sigma;a b)
$
$
  &sum_(overline(sigma) overline(a) overline(b))
    vb(J)^((j))_(overline(sigma) sigma)
    C_(A B) (j overline(sigma);overline(a) overline(b))
    Psi_(overline(a) overline(b)) \
  &= sum_(overline(sigma)) vb(J)^((j))_(overline(sigma) sigma)
    Psi^j_(overline(sigma)) \
  &= sum_(overline(a) overline(b)) C_(A B) (j sigma;overline(a) overline(b))
    bracket.l sum_a vb(J)^((A))_(a overline(a)) Psi_(a overline(b)) \
  &quad + sum_b vb(J)^((B))_(b overline(b)) Psi_(overline(a) b) bracket.r \
  &= sum_(overline(a) overline(b))
    bracket.l sum_a vb(J)^((A))_(overline(a) a)
      C_(A B) (j sigma;a overline(b)) \
  &quad + sum_b vb(J)^((B))_(overline(b) b)
      C_(A B) (j sigma;overline(a) b) bracket.r
    Psi_(overline(a) overline(b))
$
从矩阵元得出
$
  -vb(J)^((j)*)_(sigma sigma')
    = (-1)^(-sigma+sigma') vb(J)^((j))_(-sigma,-sigma')
$
从而
$
  v_(a b) (0,sigma) = (-1)^(j+sigma) u_(a b) (0,-sigma)
$
去掉 $Psi_(overline(a) overline(b))$ 正是第二行公式。

推进变换满足
$
  cosh theta=sqrt(vb(p)^2+m^2)/m, quad sinh theta=abs(vb(p))/m \
  L^i_k (theta)=delta_(i k)+(cosh theta-1)hat(p)_i hat(p)_k, \
  L^i_0(theta)=L^0_i (theta)=hat(p)_i sinh theta, quad L^0_0(theta)=cosh theta.
$
无穷小 $theta$ 时，
$
  [L(theta)]^mu_nu &= g^mu_nu+omega^mu_nu \
  omega^i_0 &= omega^0_i=hat(p)_i theta, quad omega^i_j=omega^0_0=0.
$

// 教案第 145 页
$
  D(L(p))&=e^(-i hat(p) dot vb(cal(K)) theta)
   =^([i vb(cal(K))=vb(cal(A))-vb(cal(B))])e^(-hat(p) dot vb(J)^((A))theta)e^(hat(p) dot vb(J)^((B))theta) \
  D(L(p))_(a'b',a b)&=(e^(-hat(p) dot vb(J)^((A))theta))_(a'a)
                      (e^(hat(p) dot vb(J)^((B))theta))_(b'b)
$
$
  u_(a b) (vb(p),sigma)&=1/sqrt(2 p^0) sum_(a'b')
     (e^(-hat(p) dot vb(J)^((A))theta))_(a a')
     (e^(hat(p) dot vb(J)^((B))theta))_(b b') C_(A B) (j sigma;a'b') \
  v_(a b) (vb(p),sigma)&=(-1)^(j+sigma)u_(a b) (vb(p),-sigma)
$

#block(breakable: false)[
  #theorem(subname: [有质量任意自旋场的系数函数])[
    静止系数由 CG 系数给出，$u_(a b) (0,sigma)=(2 m)^(-1/2)C_(A B) (j sigma;a b)$。
    任意动量下由推进矩阵确定 $u$，并有 $v_(a b) (vb(p),sigma)=(-1)^(j+sigma)u_(a b) (vb(p),-sigma)$。
  ]
]

// 教案第 146 页
$
  &[psi_(a b) (x),tilde(psi)_(tilde(a) tilde(b))^dagger (y)]_minus.plus \
  &=(2 pi)^(-3)integral dd(p,3)/(2 p^0) pi_(a b,tilde(a) tilde(b)) (vb(p))
       [kappa tilde(kappa)^*e^(-i p dot(x-y)) minus.plus lambda tilde(lambda)^*e^(i p dot(x-y))]
$
$
  pi_(a b,tilde(a) tilde(b)) (vb(p))
    &equiv 2 p^0 sum_sigma u_(a b) (vb(p),sigma)tilde(u)_(tilde(a) tilde(b))^* (vb(p),sigma) \
    &=2 p^0 sum_sigma v_(a b) (vb(p),sigma)tilde(v)_(tilde(a) tilde(b))^* (vb(p),sigma)
$
$tilde(j)=j$，$tilde(sigma)=sigma$；不等的为零。
$
  pi_(a b,tilde(a) tilde(b)) (vb(p))
    &=sum_(a'b')sum_(tilde(a)'tilde(b)')sum_sigma
       C_(A B) (j sigma;a'b')C_(tilde(A)tilde(B)) (j sigma;tilde(a)'tilde(b)') \
    &quad times (e^(-hat(p) dot vb(J)^((A))theta))_(a a')
       (e^(hat(p) dot vb(J)^((B))theta))_(b b') \
    &quad times (e^(-hat(p) dot vb(J)^((A))theta))^*_(tilde(a)tilde(a)')
       (e^(hat(p) dot vb(J)^((B))theta))^*_(tilde(b)tilde(b)') \
    &=P_(a b,tilde(a)tilde(b)) (vb(p))+2 sqrt(vb(p)^2+m^2)Q_(a b,tilde(a)tilde(b)) (vb(p))
$
$P$、$Q$ 中 $p^0$ 均为偶幂次。例子见后。
$
  P(-vb(p))&=(-1)^(2 A+2 tilde(B))P(vb(p)), \
  Q(-vb(p))&=-(-1)^(2 A+2 tilde(B))Q(vb(p)).
$
类空间隔下 $vb(x)!=vb(y)$，$x-y$ 是类时间隔。
在 $x^0=y^0$ 时，
$
  &[psi_(a b) (x),tilde(psi)_(tilde(a)tilde(b))^dagger (y)]_minus.plus \
  &=[kappa tilde(kappa)^* minus.plus (-1)^(2 A+2 tilde(B))lambda tilde(lambda)^*]
      P_(a b,tilde(a)tilde(b)) (i nabla)Delta_+(vb(x)-vb(y),0) \
  &quad+[kappa tilde(kappa)^* plus.minus (-1)^(2 A+2 tilde(B))lambda tilde(lambda)^*]
      Q_(a b,tilde(a)tilde(b)) (i nabla)delta^3(vb(x)-vb(y))
$

// 教案第 147 页
考虑 $vb(p)$ 沿 $z$ 轴的情况，
$
  pi_(a b,tilde(a)tilde(b)) (vb(p))
  =sum_sigma C_(A B) (j sigma;a b)C_(tilde(A)tilde(B)) (j sigma;tilde(a)tilde(b))
      e^((-a+b-tilde(a)+tilde(b))theta).
$
$
  evaluated(C_(A B) (j sigma;a b))_(sigma != a+b)
    &=evaluated(C_(tilde(A)tilde(B)) (j sigma;tilde(a)tilde(b)))_(sigma != tilde(a)+tilde(b))=0 \
  -a+b-tilde(a)+tilde(b)&=-2 a+sigma+2 tilde(b)-sigma=2 tilde(b)-2 a
$
$
  cosh theta=p^0/m, quad sinh theta=p^3/m \
  e^(plus.minus theta)=cosh theta plus.minus sinh theta=(p^0 plus.minus p^3)/m
$
零质量极限 $p^0=abs(p^3)$ 与规范对称性？
$
  pi_(a b,tilde(a)tilde(b)) (vb(p))
    &=sum_sigma C_(A B) (j sigma;a b)C_(tilde(A)tilde(B)) (j sigma;tilde(a)tilde(b)) \
    &quad times cases(
      ((p^0+p^3)/m)^(2 tilde(b)-2 a) & tilde(b)>=a,
      ((p^0-p^3)/m)^(2 a-2 tilde(b)) & a>=tilde(b)
    ) \
    &arrow.r^(vb(p)->-vb(p),p_0->-p_0) (-1)^(2 A+2 tilde(B))pi_(a b,tilde(a)tilde(b)) (vb(p))
$
$
  (-1)^(2 tilde(b)-2 a)&=(-1)^(2 A+2 tilde(B)) (-1)^(2 tilde(b)-2 tilde(B)-2 a-2 A)
      =(-1)^(2 A+2 tilde(B)) \
  (-1)^(2 a-2 tilde(b))&=(-1)^(2 A+2 tilde(B)) (-1)^(-2 tilde(b)-2 tilde(B)+2 a-2 A)
      =(-1)^(2 A+2 tilde(B))
$

// 教案第 148 页
$
  kappa tilde(kappa)^*=plus.minus (-1)^(2 A+2 tilde(B))lambda tilde(lambda)^*
$
*自旋统计关系*：$j$ 为整数对应玻色子，$j$ 为半整数对应费米子。
$
  A=tilde(A),quad B=tilde(B)
    &arrow.double.r abs(kappa)^2=plus.minus(-1)^(2 A+2 B)abs(lambda)^2 \
    &arrow.double.r^(2 A+2 B-2 j="偶数") plus.minus(-1)^(2j)=1,
       quad abs(kappa)^2=abs(lambda)^2
$
$
  abs(tilde(kappa))^2=abs(tilde(lambda))^2
    &arrow.double.r tilde(kappa)/kappa
       =plus.minus(-1)^(2 A+2 tilde(B))tilde(lambda)/lambda
       =(-1)^(-2 B+2 tilde(B))tilde(lambda)/lambda \
    &arrow.double.r lambda=(-1)^(2 B)c kappa
    arrow.double.r^(abs(kappa)^2=abs(lambda)^2)c=1
    arrow.double.r lambda=(-1)^(2 B)kappa
$

#block(breakable: false)[
  #theorem(subname: [自旋与统计的联系])[
    局域对易性给出整数自旋场服从玻色统计，半整数自旋场服从费米统计。
    场的产生与湮灭部分系数满足 $abs(kappa)=abs(lambda)$，可取 $lambda=(-1)^(2 B)kappa$。
  ]
]

只考虑空间转动时，$(A,B)$ 中两组角动量合成 $j=abs(A-B),dots,A+B$。对固定的有质量粒子，系数函数从中选出所需的自旋表示。

// 教案第 149 页
#block(breakable: false)[
=== 无质量的任意自旋量子场

$
  u_(overline(a)overline(b)) (vb(k),sigma)e^(i theta sigma)
    &=sum_(a b)D_(overline(a)overline(b),a b) (R(theta))u_(a b) (vb(k),sigma) \
  u_(overline(a)overline(b)) (vb(k),sigma)
    &=sum_(a b)D_(overline(a)overline(b),a b) (S(alpha,beta))u_(a b) (vb(k),sigma) \
  v_(overline(a)overline(b)) (vb(k),sigma)e^(-i theta sigma)
    &=sum_(a b)D_(overline(a)overline(b),a b) (R(theta))v_(a b) (vb(k),sigma) \
  v_(overline(a)overline(b)) (vb(k),sigma)
    &=sum_(a b)D_(overline(a)overline(b),a b) (S(alpha,beta))v_(a b) (vb(k),sigma)
$
]
$
  S^mu_nu (alpha,beta)=mat(delim: "[",1+zeta,alpha,beta,-zeta;alpha,1,0,-alpha;beta,0,1,-beta;zeta,alpha,beta,1-zeta)
$
$
  R^mu_nu (theta)=mat(delim: "[",1,0,0,0;0,cos theta,sin theta,0;0,-sin theta,cos theta,0;0,0,0,1)
$
对无穷小 $theta$，$D(R(theta))=1+i theta cal(J)^3$。
$
  sigma u_(a b) (vb(k),sigma)&=(a+b)u_(a b) (vb(k),sigma)
     arrow.double.r u_(a b) (vb(k),sigma)=^([sigma != a+b])0 \
  -sigma v_(a b) (vb(k),sigma)&=(a+b)v_(a b) (vb(k),sigma)
     arrow.double.r v_(a b) (vb(k),sigma)=^([sigma != -a-b])0
$
从方程看可取 $v_(a b) (vb(k),sigma)=u_(a b) (vb(k),-sigma)$。

// 教案第 150 页
对无穷小 $alpha,beta$，
$
  D(S(alpha,beta))=1-i alpha(cal(J)^01-cal(J)^13)-i beta(cal(J)^02-cal(J)^23)
$
$
  cal(J)^01-cal(J)^13&=cal(K)^1-cal(J)^2=-i cal(A)^1+i cal(B)^1-cal(A)^2-cal(B)^2 \
  cal(J)^02-cal(J)^23&=cal(K)^2+cal(J)^1=-i cal(A)^2+i cal(B)^2+cal(A)^1+cal(B)^1
$
$
  0&=(J^((A),2)+i J^((A),1))_(a a')u_(a'b) (vb(k),sigma) \
  &quad +(J^((B),2)-i J^((B),1))_(b b')u_(a b') (vb(k),sigma) \
  0&=(J^((A),1)-i J^((A),2))_(a a')u_(a'b) (vb(k),sigma) \
  &quad +(J^((B),1)+i J^((B),2))_(b b')u_(a b') (vb(k),sigma) \
$
$
  (J^((A),1)-i J^((A),2))_(a a')u_(a'b) (vb(k),sigma)&=0 \
  (J^((B),1)+i J^((B),2))_(b b')u_(a b') (vb(k),sigma)&=0
$
$
  u_(a b) (vb(k),sigma)=^(a != -A,b != B)0,quad sigma=B-A \
  v_(a b) (vb(k),sigma)=^(a != -A,b != B)0,quad sigma=A-B
$
反粒子有相反的螺旋度！

// 教案第 151 页
*任意自旋的零质量量子场 $(A,B)$*

$
  u_(a b) (vb(k),sigma)=^(a != -A,b != B)0,quad sigma=B-A=plus.minus j \
  v_(a b) (vb(k),sigma)=^(a != -A,b != B)0,quad sigma=A-B=minus.plus j
$
两个方程的冲突哪里去了？

宇称变换：
$
  (A,B)<==>^("宇称变换") (B,A)
    quad <==> quad beta cal(A) beta^(-1)=cal(B),quad beta cal(B) beta^(-1)=cal(A)
$
- $j=0$、$sigma=0$，$(0,0)$ 场；$(1/2,1/2)$ 对应 $partial_mu phi$，见后。$(A,A)$ 场，红色是零质量特殊的。
- $j=1/2$，$(1/2,0)$ 或 $(0,1/2)$ 场，$sigma=plus.minus 1/2$。Dirac 旋量 $(1/2,0) plus.o (0,1/2)$ 具有确定的宇称。
- $j=1$，$(1,0)$ 或 $(0,1)$ 场，$sigma=plus.minus 1$。$(1,0) plus.o(0,1)$ 有确定宇称；对应 $F_(mu nu)=partial_mu v_nu-partial_nu v_mu$，$v_mu$ 不显式出现。
- $j=A$，$(A,0)$ 或 $(0,A)$ 场，$sigma=plus.minus A$。$(A,0) plus.o(0,A)$ 具有确定的宇称。

可以证明，$(A,A+j)$ 是对 $(0,j)$ 进行 $2A$ 次微商；$(B+j,B)$ 是对 $(j,0)$ 进行 $2B$ 次微商。

只要讨论 $(j,0)$（只有 $u_(-j,0) (vb(k),-j)$ 和 $v_(-j,0) (vb(k),j)$ 非零）和 $(0,j)$（只有 $u_(0,j) (vb(k),j)$ 和 $v_(0,j) (vb(k),-j)$ 非零）场。

#block(breakable: false)[
  #theorem(subname: [无质量场的螺旋度与表示])[
    $(A,B)$ 场的粒子螺旋度是 $B-A$，反粒子的螺旋度是 $A-B$。
    任意自旋的零质量场可归结为 $(j,0)$ 与 $(0,j)$ 场，宇称变换交换两种表示。
  ]
]

// 教案第 152 页
$
  psi_(-j,0) (x)&=(2 pi)^(-3/2) integral dd(p,3) \
    &quad times [tilde(kappa) a(vb(p),-j)e^(-i p dot x)u_(-j,0) (vb(p),-j)
      +tilde(lambda) a^(c dagger) (vb(p),j)e^(i p dot x)v_(-j,0) (vb(p),j)] \
  psi_(0,j) (x)&=(2 pi)^(-3/2) integral dd(p,3) \
    &quad times [kappa' a(vb(p),j)e^(-i p dot x)u_(0,j) (vb(p),j)
      +lambda' a^(c dagger) (vb(p),-j)e^(i p dot x)v_(0,j) (vb(p),-j)]
$
$
  u_(overline(a)overline(b)) (vb(p),sigma)
    &=sqrt(kappa/p^0)sum_(a,b)D_(overline(a)overline(b),a b) (L(p))u_(a b) (vb(k),sigma) \
  v_(overline(a)overline(b)) (vb(p),sigma)
    &=sqrt(kappa/p^0)sum_(a,b)D_(overline(a)overline(b),a b) (L(p))v_(a b) (vb(k),sigma)
$
$
  L(p)&=R(hat(p))B(abs(vb(p))/kappa) \
  D(L(p))&=D(R(hat(p)))D(B(abs(vb(p))/kappa)),quad B(abs(vb(p))/kappa)=e^omega
$
#text(size: 9pt)[$
  B(u)&=mat((u^2+1)/(2u),0,0,(u^2-1)/(2u);0,1,0,0;0,0,1,0;(u^2-1)/(2u),0,0,(u^2+1)/(2u)) \
  &=exp mat(0,0,0,op("arc cosh") ((u^2+1)/(2u));0,0,0,0;0,0,0,0;op("arc cosh") ((u^2+1)/(2u)),0,0,0)
$]
$
  omega_03&=evaluated(op("arc cosh") ((u^2+1)/(2u)))_(u=abs(vb(p))/kappa)
    =evaluated(ln u)_(u=abs(vb(p))/kappa)=ln(abs(vb(p))/kappa) \
  D(B(abs(vb(p))/kappa))&=e^(-i omega_03 cal(K)^3)
    =^([i cal(K)^3=cal(A)^3-cal(B)^3]) (abs(vb(p))/kappa)^(-cal(A)^3+cal(B)^3)
    =(p^0/kappa)^j
$
$
  u_(overline(a)overline(b)) (vb(p),sigma)
    &=(p^0/kappa)^(j-1/2)sum_(a,b)D_(overline(a)overline(b),a b) (R(hat(p)))u_(a b) (vb(k),sigma) \
  v_(overline(a)overline(b)) (vb(p),sigma)
    &=(p^0/kappa)^(j-1/2)sum_(a,b)D_(overline(a)overline(b),a b) (R(hat(p)))v_(a b) (vb(k),sigma)
$

// 教案第 153 页
$
  psi_(-j,0) (x)&=(2 pi)^(-3/2)integral dd(p,3) (p^0/kappa)^(j-1/2) \
    &quad times [tilde(kappa) a(vb(p),-j)e^(-i p dot x) (D u)_(-j,0) (vb(p),-j)
      \
    &quad +tilde(lambda) a^(c dagger) (vb(p),j)e^(i p dot x) (D v)_(-j,0) (vb(p),j)] \
  psi_(0,j) (x)&=(2 pi)^(-3/2)integral dd(p,3) (p^0/kappa)^(j-1/2) \
    &quad times [kappa' a(vb(p),j)e^(-i p dot x) (D u)_(0,j) (vb(p),j)
      \
    &quad +lambda' a^(c dagger) (vb(p),-j)e^(i p dot x) (D v)_(0,j) (vb(p),-j)]
$
$
  (D u)_(overline(a)overline(b)) (vb(p),sigma)
    &equiv sum_(a,b)D_(overline(a)overline(b),a b) (R(hat(p)))u_(a b) (vb(k),sigma) \
  (D v)_(overline(a)overline(b)) (vb(p),sigma)
    &equiv sum_(a,b)D_(overline(a)overline(b),a b) (R(hat(p)))v_(a b) (vb(k),sigma)
$
$
  &[psi_(-j,0) (x),psi_(-j,0)^dagger (y)]_minus.plus \
  &=integral dd(p,3)/((2 pi)^3 2 p^0)pi(p)
     [abs(tilde(kappa))^2 e^(-i p dot(x-y)) minus.plus abs(tilde(lambda))^2 e^(i p dot(x-y))] \
  &[psi_(0,j) (x),psi_(0,j)^dagger (y)]_minus.plus \
  &=(2 pi)^(-3)integral dd(p,3)/(2 p^0)pi'(p)
     [abs(kappa')^2e^(-i p dot(x-y)) minus.plus abs(lambda')^2e^(i p dot(x-y))]
$
利用 $v_(a b) (vb(k),sigma)=u_(a b) (vb(k),-sigma)$，
$
  pi(p)&=2 kappa(p^0/kappa)^(2j) (D u)_(-j,0) (vb(p),-j) (D u)_(-j,0)^* (vb(p),-j) \
  &arrow.r^(p^0->-p^0,vb(p)->-vb(p)) (-1)^(2j)pi(p) \
  pi'(p)&=2 kappa(p^0/kappa)^(2j) (D u)_(0,j) (vb(p),j) (D u)_(0,j)^* (vb(p),j) \
  &arrow.r^(p^0->-p^0,vb(p)->-vb(p)) (-1)^(2j)pi'(p)
$
$pi(p)$、$pi'(p)$ 后面证。
$
  &[psi_(-j,0) (x),psi_(-j,0)^dagger (y)]_minus.plus \
  &=pi(-i partial_x)[(-1)^(2j)abs(tilde(kappa))^2Delta_+(x-y)
        minus.plus abs(tilde(lambda))^2Delta_+(y-x)] \
  &[psi_(0,j) (x),psi_(0,j)^dagger (y)]_minus.plus \
  &=pi'(-i partial_x)[(-1)^(2j)abs(kappa')^2Delta_+(x-y)
        minus.plus abs(lambda')^2Delta_+(y-x)]
$
类同有质量情形，得到自旋统计关系。

// 教案第 154 页
$
  delta_(overline(a),-j)delta_(overline(a)',-j)
    &=frac(1 times 2 times dots times (2j-1) times 2j,(2j)!)delta_(overline(a),-j)delta_(overline(a)',-j) \
    &=1/((2j)!) [product_(lambda=-j+1)^j (lambda-J^((A),3))]_(overline(a)overline(a)')
       delta_(overline(a),-j)delta_(overline(a)',-j) \
  delta_(overline(b),j)delta_(overline(b)',j)
    &=frac(2j times(2j-1)times dots times 2 times 1,(2j)!)delta_(overline(b),j)delta_(overline(b)',j) \
    &=1/((2j)!) [product_(lambda=-j)^(j-1) (J^((B),3)-lambda)]_(overline(b)overline(b)')
       delta_(overline(b),j)delta_(overline(b)',j)
$
第一式最后两个 $delta$ 可不要。
$
  pi(p)&=2 kappa(p^0/kappa)^(2j)
    [u^dagger (vb(k),-j)D^dagger (R(hat(p)))]_(-j,0)
    [D(R(hat(p)))u(vb(k),-j)]_(-j,0) \
  &=2 kappa(p^0/kappa)^(2j)
    [u^dagger (vb(k),-j)D^dagger (R(hat(p)))]_(overline(a),0)
    delta_(overline(a),-j)delta_(overline(a)',-j) \
  &quad times [D(R(hat(p)))u(vb(k),-j)]_(overline(a)',0) \
  &=frac(2 kappa,(2j)! kappa^(2j))
    [u^dagger (vb(k),-j)D^dagger (R(hat(p)))]_(overline(a),0)
    [product_(lambda=-j+1)^j (p^0 lambda-J^((A),3)p^0)]_(overline(a),overline(a)') \
  &quad times [D(R(hat(p)))u(vb(k),-j)]_(overline(a)',0) \
  &=^([D "幺正"])frac(2 kappa,(2j)! kappa^(2j))
    u_(overline(a),0)^dagger (vb(k),-j)
    [product_(lambda=-j+1)^j (p^0 lambda-vb(J)^((A))dot vb(p))]_(overline(a),overline(a)')u_(overline(a)',0) (vb(k),-j)
$
其中
$
  D^dagger (R(hat(p)))J^((A),3)D(R(hat(p)))=vb(J)^((A))dot hat(p).
$
$
  pi'(p)&=2 kappa(p^0/kappa)^(2j)
    [u^dagger (vb(k),j)D^dagger (R(hat(p)))]_(0,j)
    [D(R(hat(p)))u(vb(k),j)]_(0,j) \
  &=^([D "幺正"])frac(2 kappa,(2j)! kappa^(2j))
    u_(0,overline(b))^dagger (vb(k),j)
    [product_(lambda=-j)^(j-1) (vb(J)^((B))dot vb(p)-p^0 lambda)]_(overline(b),overline(b)')u_(0,overline(b)') (vb(k),j)
$

// 教案第 155 页
#block(breakable: false)[
=== 分立对称性变换性质

==== 空间反射变换

有质量：
$
  psi_(a b) (x) &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) [
    a(vb(p), sigma) e^(-i p dot x) u_(a b) (vb(p), sigma) \
    &quad + (-1)^(2 B) a^(c dagger) (vb(p), sigma) e^(i p dot x) v_(a b) (vb(p), sigma)]
$
]
$
  u_(a b) (vb(p), sigma) &= 1/sqrt(2 p^0) sum_(a' b')
    (e^(-hat(p) dot vb(J)^((A)) theta))_(a a')
    (e^(hat(p) dot vb(J)^((B)) theta))_(b b') C_(A B)(j sigma; a' b') \
  v_(a b) (vb(p), sigma) &= (-1)^(j + sigma) u_(a b) (vb(p), -sigma)
$
$
  P a(vb(p), sigma) P^(-1) &= eta^* a(-vb(p), sigma) \
  P a^(c dagger) (vb(p), sigma) P^(-1) &= eta^c a^(c dagger) (-vb(p), sigma)
$
$
  P psi_(a b)^(A B) (x) P^(-1)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) [
      eta^* a(-vb(p), sigma) e^(-i p dot x) u_(a b)^(A B) (vb(p), sigma) \
    &quad + eta^c (-1)^(2 B) a^(c dagger) (-vb(p), sigma) e^(i p dot x) v_(a b)^(A B) (vb(p), sigma)]
$
$
  C_(A B)(j sigma; a b) &= (-1)^(A + B - j) C_(B A)(j sigma; b a) \
  => u_(a b)^(A B) (-vb(p), sigma) &= (-1)^(A + B - j) u_(b a)^(B A) (vb(p), sigma) \
  v_(a b)^(A B) (-vb(p), sigma) &= (-1)^(A + B - j) v_(b a)^(B A) (vb(p), sigma)
$
$
  P psi_(a b)^(A B) (x) P^(-1)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) (-1)^(A + B - j) [
      eta^* a(vb(p), sigma) e^(-i p dot cal(P) x) u_(b a)^(B A) (vb(p), sigma) \
    &quad + eta^c (-1)^(2 B) a^(c dagger) (vb(p), sigma) e^(i p dot cal(P) x) v_(b a)^(B A) (vb(p), sigma)]
$
$
  frac(eta^c (-1)^(2 B), eta^*) &= (-1)^(2 A)
    => eta^c = eta^* (-1)^(2 j) \
  P psi_(a b)^(A B) (x) P^(-1)
    &= eta^* (-1)^(A + B - j) psi_(b a)^(B A) (-vb(x), x^0)
$

// 教案第 156 页
#block(breakable: false)[
无质量：
$
  psi_(-j, 0) (x)
    &= (2 pi)^(-3/2) integral dd(p, 3) (p^0/kappa)^(j - 1/2) [
      a(vb(p), -j) e^(-i p dot x) (D u)_(-j, 0) (vb(p), -j) \
    &quad + a^(c dagger) (vb(p), j) e^(i p dot x) (D v)_(-j, 0) (vb(p), j)] \
  psi_(0, j) (x)
    &= (2 pi)^(-3/2) integral dd(p, 3) (p^0/kappa)^(j - 1/2) [
      a(vb(p), j) e^(-i p dot x) (D u)_(0, j) (vb(p), j) \
    &quad + a^(c dagger) (vb(p), -j) e^(i p dot x) (D v)_(0, j) (vb(p), -j)]
$
]
$
  (D u)_(overline(a) overline(b)) (vb(p), sigma)
    &equiv sum_(a, b) D_(overline(a) overline(b) a b)(R(hat(p))) u_(a b) (vb(k), sigma) \
  (D v)_(overline(a) overline(b)) (vb(p), sigma)
    &equiv sum_(a, b) D_(overline(a) overline(b) a b)(R(hat(p))) v_(a b) (vb(k), sigma)
$
$
  P a^dagger (vb(p), sigma, n) P^(-1)
    &= eta_sigma e^(minus.plus i pi sigma) a^dagger (cal(P) vb(p), -sigma, n) \
  P a(vb(p), sigma, n) P^(-1)
    &= eta_sigma^* e^(plus.minus i pi sigma) a(cal(P) vb(p), -sigma, n)
$
负号对应$0 <= phi < pi$，正号对应$pi <= phi < 2 pi$。$phi$是$vb(p)$在$x y$平面上的投影与$x$轴的夹角。
$
  P psi_(-j, 0) (x) P^(-1)
    &= (2 pi)^(-3/2) integral dd(p, 3) (p^0/kappa)^(j - 1/2) [
      eta_(-j)^* e^(minus.plus i pi j) a(-vb(p), j) e^(-i p dot x) (D u)_(-j, 0) (vb(p), -j) \
    &quad + eta_j^c e^(minus.plus i pi j) a^(c dagger) (-vb(p), -j) e^(i p dot x) (D v)_(-j, 0) (vb(p), j)] \
    &=^(vb(p) -> -vb(p)) eta_(-j)^* (-1)^(A + B - j) integral frac(dd(p, 3), (2 pi)^(3/2)) (p^0/kappa)^(j - 1/2) \
    &quad times [
      a(vb(p), j) e^(-i p dot cal(P) x) (D u)_(0, j) (vb(p), j) \
    &quad + eta_(-j) eta_j^c a^(c dagger) (vb(p), -j) e^(i p dot cal(P) x) (D v)_(0, j) (vb(p), -j)] \
    &=^(eta_j^* = eta_j^c) eta_j^* (-1)^(A + B - j) psi_(0, j) (cal(P) x)
$
$
  U(R(hat(p)) R_2) &= U(R(-hat(p))) e^(plus.minus i pi J^3) \
  D_(a' b' a b) (R_2)
    &= (e^(-i pi A^2))_(a' a) (e^(-i pi B^2))_(b' b) \
    &= (-1)^(A + a) delta_(a', -a) (-1)^(B + b) delta_(b', -b) \
  => D_(overline(a) overline(b) a b) (R(-hat(p))) e^(plus.minus i pi (a + b))
    &= D_(overline(a) overline(b) a b) (R(hat(p)) R_2) \
    &= (-1)^(A + B + a + b) D_(overline(a) overline(b), -a, -b) (R(hat(p)))
$
#block(breakable: false)[
类似地：
$
  P psi_(0, j) (x) P^(-1) = eta_j^* (-1)^(A + B - j) psi_(-j, 0) (cal(P) x)
$
]
#block(breakable: false)[
与有质量结果一致：
$
  P psi_(a b)^(A B dagger) (x) P^(-1)
    = eta^* (-1)^(A + B - j) psi_(b a)^(B A) (-vb(x), x^0)
$
]

// 教案第 157 页
==== 电荷共轭变换

$
  psi_(a b) (x) &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) u_(a b) (vb(p), sigma) [
    a(vb(p), sigma) e^(-i p dot x) \
    &quad + (-1)^(2 B) (-1)^(j - sigma) a^(c dagger) (vb(p), -sigma) e^(i p dot x)]
$
$
  C a(vb(p), sigma) C^(-1) &= xi^* a^c (vb(p), sigma) \
  C a^(c dagger) (vb(p), sigma) C^(-1) &= xi^c a^dagger (vb(p), sigma)
$
$
  C psi_(a b)^(A B) (x) C^(-1)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) u_(a b)^(A B) (vb(p), sigma) [
      xi^* a^c (vb(p), sigma) e^(-i p dot x) \
    &quad + xi^c (-1)^(2 B) a^dagger (vb(p), -sigma) (-1)^(j - sigma) e^(i p dot x)] \
  psi_(b a)^(B A dagger) (x)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) u_(b a)^(B A *) (vb(p), sigma) [
      (-1)^(2 A) (-1)^(j - sigma) a^c (vb(p), -sigma) e^(-i p dot x) \
    &quad + a^dagger (vb(p), sigma) e^(i p dot x)]
$
$
  -vb(J)^((j)*)_(sigma sigma')
    &= (-1)^(-sigma + sigma') vb(J)^((j))_(-sigma, -sigma') \
  => vb(J)^((j)*) &= -cal(B) vb(J)^((j)) cal(B)^(-1) \
  cal(B)_(overline(sigma) sigma) &= (-1)^(j + sigma) delta_(overline(sigma), -sigma) \
  cal(B)^(-1)_(overline(sigma) sigma) &= (-1)^(-j + sigma) delta_(overline(sigma), -sigma)
$
$
  u_(b a)^(B A) (vb(p), sigma)^*
    &= 1/sqrt(2 p^0) sum_(a' b')
      (e^(-hat(p) dot vb(J)^((A)) theta))_(-a, -a')
      (e^(hat(p) dot vb(J)^((B)) theta))_(-b, -b') \
    &quad times (-1)^(a' - a) (-1)^(b' - b) C_(B A)(j sigma; b' a') \
  C_(B A)(j, -sigma; -b', -a')
    &= C_(A B)(j sigma; a' b') delta_(a' + b', sigma) \
  => u_(-b, -a)^(B A) (vb(p), -sigma)^*
    &= (-1)^(a + b - sigma) u_(a b)^(A B) (vb(p), sigma)
$
$
  psi_(-b, -a)^(B A dagger) (x)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) (-1)^(a + b - sigma) u_(a b)^(A B) (vb(p), sigma) \
    &quad times [(-1)^(2 A) (-1)^(j + sigma) a^c (vb(p), sigma) e^(-i p dot x)
      + a^dagger (vb(p), -sigma) e^(i p dot x)] \
  (-1)^(-2 A - a - b - j) psi_(-b, -a)^(B A dagger) (x)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) u_(a b)^(A B) (vb(p), sigma) \
    &quad times [a^c (vb(p), sigma) e^(-i p dot x)
      + (-1)^(j - sigma + 2 B) a^dagger (vb(p), -sigma) e^(i p dot x)]
$

// 教案第 158 页
$
  xi^* &= xi^c \
  C psi_(a b)^(A B) (x) C^(-1)
    &= xi^* (-1)^(-2 A - a - b - j) psi_(-b, -a)^(B A dagger) (x)
$
粒子等于反粒子时：
$
  psi_(a b)^(A B) (x) = (-1)^(-2 A - a - b - j) psi_(-b, -a)^(B A dagger) (x)
$

// 教案第 159 页
==== 时间反演与$C P T$联合变换

$
  T a(vb(p), sigma) T^(-1) &= zeta^* (-1)^(j - sigma) a(-vb(p), -sigma) \
  T a^(c dagger) (vb(p), sigma) T^(-1) &= zeta^c (-1)^(j - sigma) a^(c dagger) (-vb(p), -sigma)
$
$
  T psi_(a b)^(A B) (x) T^(-1)
    &= (2 pi)^(-3/2) sum_sigma integral dd(p, 3) u_(a b)^(A B) (vb(p), sigma)^* (-1)^(j - sigma) \
    &quad times [zeta^* a(-vb(p), -sigma) e^(i p dot x)
      + zeta^c (-1)^(2 B + j - sigma) a^(c dagger) (-vb(p), sigma) e^(-i p dot x)]
$
$
  C_(A B)(j sigma; a b)
    &= (-1)^(A + B - j) C_(A B)(j, -sigma; -a, -b) \
  => u_(a b)^(A B *) (-vb(p), -sigma)
    &= (-1)^(a + b + sigma + A + B - j) u_(-a, -b)^(A B) (vb(p), sigma) \
  zeta^c &= zeta^*
$
$
  T psi_(a b)^(A B) (x) T^(-1)
    &= zeta^* (-1)^(a + b + A + B - 2 j) psi_(-a, -b)^(A B) (vb(x), -x^0) \
  C P T psi_(a b)^(A B) (x) [C P T]^(-1)
    &= xi^* eta^* zeta^* (-1)^(2 A) psi_(a b)^(A B dagger) (-x)
$

#block(breakable: false)[
  #theorem(subname: [任意自旋场的分立对称性变换])[
    $
      P psi_(a b)^(A B) (x) P^(-1)
        &= eta^* (-1)^(A + B - j) psi_(b a)^(B A) (-vb(x), x^0) \
      C psi_(a b)^(A B) (x) C^(-1)
        &= xi^* (-1)^(-2 A - a - b - j) psi_(-b, -a)^(B A dagger) (x) \
      T psi_(a b)^(A B) (x) T^(-1)
        &= zeta^* (-1)^(a + b + A + B - 2 j) psi_(-a, -b)^(A B) (vb(x), -x^0) \
      C P T psi_(a b)^(A B) (x) [C P T]^(-1)
        &= xi^* eta^* zeta^* (-1)^(2 A) psi_(a b)^(A B dagger) (-x)
    $
  ]
]

无质量的有限螺旋度态满足 $sigma=B-A$。场强的 $(1,0)$ 和 $(0,1)$ 两部分给出两个螺旋度。用四势表示光子时，Lorentz 变换可以附带一个梯度，超出了严格按 $(1/2,1/2)$ 变换的假设。

// 教案第 160 页
== 量子场小结

$
  psi(x) = sum_sigma integral frac(dd(p, 3), (2 pi)^(3/2)) [
    e^(-i p dot x) u(vb(p), sigma) a(vb(p), sigma)
    + e^(i p dot x) v(vb(p), sigma) a^(c dagger) (vb(p), sigma)]
$

#block(breakable: false)[
*标量场*：$sigma = 0$。
$
  u(vb(p)) &= v(vb(p)) = 1/sqrt(2 (vb(p)^2 + M^2)) \
  cal(L)_"自共轭" &= 1/2 : [(partial_mu phi(x))^2 - M^2 phi^2 (x)] : \
  (partial^2 + M^2) phi(x) &= 0
$
]
没发现质量与对称性的联系。

#block(breakable: false)[
*旋量场*：$sigma = plus.minus 1/2$。
$
  u(vb(p), sigma) &= sqrt(M/p^0) D(L(p)) u(0, sigma) \
  v(vb(p), sigma) &= sqrt(M/p^0) D(L(p)) v(0, sigma) \
  cal(L)_0 &= : overline(psi)(x) (i gamma^mu partial_mu - M) psi(x) : \
  (i gamma^mu partial_mu - M) psi(x) &= 0
$
]
旋量场质量与手征对称性相联系。

#block(breakable: false)[
  *矢量场*：$sigma = 0, plus.minus 1$或$plus.minus 1$。
$
  u(vb(p), sigma) &= v^* (vb(p), sigma) = (2 p^0)^(-1/2) e(vb(p), sigma) \
  e^mu (vb(p), sigma) &equiv L^mu_nu (vb(p)) e^nu (0, sigma) \
  cal(L)_"自共轭" &= : {-1/4 F_(mu nu)(x) F^(mu nu)(x) + 1/2 M^2 v^2 (x)} : \
  (partial^2 + M^2) v^mu (x) &= 0, quad partial_mu v^mu (x) = 0
$
]
矢量场质量与规范对称性相联系。零质量额外要求$v^0 = 0$。

我们虽然建立了自由场理论，但还没讨论相互作用，因此还不能讨论$S$矩阵！

#block(sticky: true)[
*一般情况*：
]
$
  a &= -A, ..., A, quad b = -B, ..., B \
  u_(a b) (vb(p), sigma)
    &= 1/sqrt(2 p^0) sum_(a' b')
      (e^(-hat(p) dot vb(J)^((A)) theta))_(a a')
      (e^(hat(p) dot vb(J)^((B)) theta))_(b b') C_(A B)(j sigma; a' b') \
    &= (-1)^(j + sigma) v_(a b) (vb(p), -sigma)
$
$
  u_(a b) (vb(p), sigma)
    &= (p^0/kappa)^(j - 1/2) sum_(a', b') D_(a b a' b')(R) u_(a' b') (vb(k), a' + b') \
  v_(a b) (vb(p), sigma)
    &= (p^0/kappa)^(j - 1/2) sum_(a', b') D_(a b a' b')(R) v_(a' b') (vb(k), -a' - b') \
  (a, b), (a' b') &= (-j, 0), (0, j)
$
$
  [psi_l (vb(x), t), psi_(l') (vb(y), t)]_minus.plus
    &= [pi_l (vb(x), t), pi_(l') (vb(y), t)]_minus.plus = 0 \
  [psi_l (vb(x), t), pi_(l') (vb(y), t)]_minus.plus
    &= i delta(vb(x) - vb(y))
$
自旋统计关系。

// 教案第 161 页
现在我们应该能够理解如下问题：

为什么所有具有同样自旋的自由粒子具有同样的波函数？

或说满足同样的场方程。不管它在什么微观物质层次上，不管它有无内在结构。

#block(breakable: false)[
  #theorem(subname: [同样自旋的自由粒子的场方程])[
    相对性原理要求它们属于同一个洛伦兹群的表示。这个表示与体系的尺度无关，完全将波函数确定下来，因而导致确定的方程！
  ]
]

// 教案第 162 页
#block(breakable: false)[
  == 绘景与$C P T$

  === 三种绘景

  ==== 能动量算符

  自由量子场满足
$
  dot(psi)(vb(x), t) &= i [H_0, psi(vb(x), t)] = frac(delta H_0, delta pi(vb(x), t)) \
  dot(pi)(vb(x), t) &= i [H_0, pi(vb(x), t)] = -frac(delta H_0, delta psi(vb(x), t))
$
]
自由场的能动量算符：
$
  H_0 equiv P_0^0 &= integral dd(vb(x)) : [-cal(L)_0 + pi_l (x) dot(psi)_l (x)] : \
  vb(P)_0 &equiv integral dd(vb(x)) : pi_l (x) nabla psi_l (x) :
$
可直接算！
$
  dot(vb(P))_0
    &= integral dd(vb(x)) : {dot(pi)_l (x) nabla psi_l (x) + pi_l (x) nabla dot(psi)_l (x)} : \
    &= i integral dd(vb(x)) {
      [H_0, pi_l (x)] nabla psi_l (x) + pi_l (x) nabla [H_0, psi_l (x)]} \
    &= i [H_0, vb(P)_0] = 0
$
$
  i [vb(P)_0, psi(vb(x), t)]
    &= plus.minus i integral dd(vb(y)) [pi_l (vb(y), t), psi(vb(x), t)]_minus.plus nabla_y psi_l (vb(y), t) \
    &= nabla psi(vb(x), t) \
  i [vb(P)_0, pi(vb(x), t)]
    &= i integral dd(vb(y)) pi_l (vb(y), t) nabla_y [psi_l (vb(y), t), pi(vb(x), t)]_minus.plus \
    &= nabla pi(vb(x), t)
$

// 教案第 163 页
#block(breakable: false)[
  ==== 相互作用绘景和海森堡绘景

  相互作用：
$
  S &= U(+infinity, -infinity) \
  Omega(tau) &= e^(i H tau) e^(-i H_0 tau), quad Psi^plus.minus_alpha = Omega(minus.plus infinity) Phi_alpha \
  U(tau, tau_0)
    &= Omega^dagger (tau) Omega(tau_0) \
    &= e^(i H_0 tau) e^(-i H (tau - tau_0)) e^(-i H_0 tau_0)
     = "T" e^(-i integral_(tau_0)^tau dd(t) V(t)) \
  V(t) &equiv e^(i H_0 t) V e^(-i H_0 t) = integral dd(vb(x)) cal(H)(vb(r), t), quad V = H - H_0
$
]

海森堡绘景的场算符：
$
  psi_H (vb(x), t) &equiv Omega(t) psi(vb(x), t) Omega^dagger (t) \
  pi_H (vb(x), t) &equiv Omega(t) pi(vb(x), t) Omega^dagger (t)
$
$
  dot(psi)_H (vb(x), t)
    &= dot(Omega)(t) psi(vb(x), t) Omega^dagger (t)
      + Omega(t) dot(psi)(vb(x), t) Omega^dagger (t) \
    &quad + Omega(t) psi(vb(x), t) dot(Omega)^dagger (t) \
    &= i [H Omega(t) - Omega(t) H_0] psi(vb(x), t) Omega^dagger (t) \
    &quad + i Omega(t) [H_0, psi(vb(x), t)] Omega^dagger (t) \
    &quad + i Omega(t) psi(vb(x), t) [H_0 Omega^dagger (t) - Omega^dagger (t) H] \
    &= i [H, psi_H (vb(x), t)] \
  dot(pi)_H (vb(x), t) &= i [H, pi_H (vb(x), t)]
$
$
  [psi_(H, l) (vb(x), t), psi_(H, l') (vb(y), t)]_minus.plus
    &= [pi_(H, l) (vb(x), t), pi_(H, l') (vb(y), t)]_minus.plus = 0 \
  [psi_(H, l) (vb(x), t), pi_(H, l') (vb(y), t)]_minus.plus
    &= i delta(vb(x) - vb(y))
$

// 教案第 164 页
==== 海森堡绘景算符时空平移

含相互作用的能动量算符：
$
  H equiv P^0 &= integral dd(vb(x)) : [-cal(L) + pi_l (x) dot(psi)_l (x)] : \
  vb(P) &equiv integral dd(vb(x)) : pi_l (x) nabla psi_l (x) : \
  pi_l &equiv frac(partial cal(L), partial dot(psi)_l)
$
相互作用不含广义速度，因而$vb(P) = vb(P)_0$。
$
  Omega(0) &= 1, quad psi_H (vb(x), 0) equiv psi(vb(x), 0),
    quad pi_H (vb(x), 0) equiv pi(vb(x), 0) \
  U_0 (a) psi(x) U_0^(-1) (a) &= psi(x + a), quad U_0 (a) = e^(i a_mu P_0^mu) \
  U(a) &= e^(i a_mu P^mu)
$
$
  psi_H (x + a)
    &= Omega(t + a^0) psi(x + a) Omega^dagger (t + a^0) \
    &= e^(i H (t + a^0)) e^(-i H_0 (t + a^0))
      e^(i (a^0 H_0 - vb(a) dot vb(P)_0)) psi(x) \
    &quad times e^(-i (a^0 H_0 - vb(a) dot vb(P)_0))
      e^(i H_0 (t + a^0)) e^(-i H (t + a^0)) \
    &= e^(i H t) e^(i H a^0) e^(-i H_0 t) e^(-i vb(a) dot vb(P)_0) psi(x) \
    &quad times e^(i vb(a) dot vb(P)_0) e^(i H_0 t) e^(-i H a^0) e^(-i H t) \
    &= e^(i (H a^0 - vb(a) dot vb(P))) e^(i H t) e^(-i H_0 t) psi(x) \
    &quad times e^(i H_0 t) e^(-i H t) e^(-i (H a^0 - vb(a) dot vb(P))) \
    &= U(a) psi_H (x) U^(-1) (a)
$

// 教案第 165 页
==== 相互作用绘景和薛定谔绘景

薛定谔绘景的场算符：
$
  psi_S (vb(x), t) &equiv e^(-i H_0 t) psi(vb(x), t) e^(i H_0 t) \
  pi_S (vb(x), t) &equiv e^(-i H_0 t) pi(vb(x), t) e^(i H_0 t)
$
$
  dot(psi)_S (vb(x), t)
    &= (dv(e^(-i H_0 t), t)) psi(vb(x), t) e^(i H_0 t) \
    &quad + e^(-i H_0 t) dot(psi)(vb(x), t) e^(i H_0 t) \
    &quad + e^(-i H_0 t) psi(vb(x), t) dv(e^(i H_0 t), t) \
    &= -i e^(-i H_0 t) H_0 psi(vb(x), t) e^(i H_0 t) \
    &quad + i e^(-i H_0 t) [H_0, psi(vb(x), t)] e^(i H_0 t) \
    &quad + i e^(-i H_0 t) psi(vb(x), t) H_0 e^(i H_0 t) = 0 \
  dot(pi)_S (vb(x), t) &= 0
$
$
  [psi_(S, l) (vb(x), t), psi_(S, l') (vb(y), t)]_minus.plus
    &= [pi_(S, l) (vb(x), t), pi_(S, l') (vb(y), t)]_minus.plus = 0 \
  [psi_(S, l) (vb(x), t), pi_(S, l') (vb(y), t)]_minus.plus
    &= i delta(vb(x) - vb(y))
$

#block(breakable: false)[
  #theorem(subname: [三种绘景中的场算符])[
    $
      psi_H (vb(x), t) &= Omega(t) psi(vb(x), t) Omega^dagger (t),
        quad Omega(t) = e^(i H t) e^(-i H_0 t) \
      dot(psi)_H (vb(x), t) &= i [H, psi_H (vb(x), t)] \
      psi_S (vb(x), t) &= e^(-i H_0 t) psi(vb(x), t) e^(i H_0 t),
        quad dot(psi)_S (vb(x), t) = 0
    $
    三种绘景的场算符满足相同的等时对易或反对易关系。
  ]
]

// 教案第 166 页
==== 关于用场量表达的哈密顿量

$dot(H)_0 = 0$，明显验证。
$
  psi_S (vb(x), 0) &= psi(vb(x), 0), quad pi_S (vb(x), 0) = pi(vb(x), 0) \
  H equiv H(psi_S, pi_S) &= e^(-i H_0 t) H(psi, pi) e^(i H_0 t) \
  H_0 &= e^(-i H_0 t) H_0 (psi, pi) e^(i H_0 t) \
  V &= e^(-i H_0 t) V(psi, pi) e^(i H_0 t)
$
$
  [cal(H)(x), cal(H)(x')] =^"类空" 0
$
$
  integral dd(vb(x)) cal(H)(vb(r), t)
    &= e^(i H_0 t) V e^(-i H_0 t) = V(psi, pi) \
  S &= U(infinity, -infinity) = "T" e^(-i integral_(-infinity)^infinity dd(t) V(psi, pi)) \
    &= "T" e^(-i integral dd(x, 4) cal(H)(x))
$
给出$V(psi, pi)$，利用$psi$、$pi$的产生湮灭算符展开即可计算$S$矩阵元，得到*正则计算体系*！

Wick定理给出进一步的简化！

令 $ket(psi_I (t))=e^(i H_0 t)ket(psi_S (t))$。求导后两个 $H_0$ 项相消，留下
$
  i partial_t ket(psi_I (t))=V_I (t)ket(psi_I (t)), quad V_I (t)=e^(i H_0 t)V e^(-i H_0 t).
$
因此相互作用绘景中的场仍按自由场展开，相互作用进入态的编时演化。

// 教案第 167 页
=== $C P T$定理

$cal(H)(vb(r), t)$是厄米的洛伦兹标量。
$
  C P T psi_(a b)^(A B) (x) [C P T]^(-1)
    = xi^* eta^* zeta^* (-1)^(2 A) psi_(a b)^(A B dagger) (-x)
$
为使$psi_(a_1 b_1)^(A_1 B_1) (x) psi_(a_2 b_2)^(A_2 B_2) (x) ...$能耦合成标量$cal(H)(vb(r), t)$：

沿$z$轴的无穷小转动不变导致
$
  a_1 + a_2 + ... + b_1 + b_2 + ... = 0
$
沿$z$轴的无穷小推进不变导致
$
  a_1 + a_2 + ... - b_1 - b_2 - ... = 0
$
$
  (-1)^(2 a_1 + 2 a_2 + ...) = 1
    => (-1)^(2 (a_i - A_i)) = 1
    => (-1)^(2 A_1 + 2 A_2 + ...) = 1
$
由于转动和推进的参数与多项式中场的可能的时空微商无关，这些时空微商对上面$(-1)^(2 A)$因子不造成影响。

#block(breakable: false)[
  为使$psi_(a_1 b_1)^(A_1 B_1) (x) psi_(a_2 b_2)^(A_2 B_2) (x) ...$能保证$cal(H)(vb(r), t)$厄米，它必须与其共轭场同时出现。因此其中$C P T$变换产生的复常数相角无贡献！
  $
    [C P T] cal(H)(x) [C P T]^(-1) = cal(H)(-x)
  $
  $
    [C P T] S [C P T]^(-1)
      &= "T" e^(+i integral dd(x, 4) C P T cal(H)(x) [C P T]^(-1)) \
      &= "T" e^(+i integral dd(x, 4) cal(H)(-x)) \
      &= overline("T") e^(+i integral dd(x, 4) cal(H)(x)) \
      &= S^dagger = S^(-1)
  $
  $overline("T")$是反编时。

  #theorem(subname: [$C P T$定理])[
    $
      [C P T] cal(H)(x) [C P T]^(-1) &= cal(H)(-x) \
      [C P T] S [C P T]^(-1) &= S^dagger = S^(-1)
    $ <text.maroon>
  ]
]

记 $C P T$ 联合变换为 $Theta$。它把粒子换成反粒子，并交换进、出态，因此 $abs(braket(f,S,i))^2=abs(braket(Theta i,S,Theta f))^2$。例如 $gamma gamma -> e^- e^+$ 对应变换后的 $e^+e^- -> gamma gamma$，自旋和偏振也须一起变换。比较截面还要计入入射流强、初态平均及末态相空间。

#block(breakable: false)[
  #note(subname: [小结])[
    在 $gamma gamma -> e^- e^+$ 中，初态是两个光子，末态是一对正负电子。用产生、湮灭算符构造的 Fock 空间能同时容纳这些态。要把相互作用写在时空点 $x$ 上，还需要局域场。例如带电标量场既含有湮灭粒子的部分，也含有产生反粒子的部分，这两部分对类空对易子的贡献恰好相消。对一般自旋的场，局域性把整数自旋同玻色统计、半整数自旋同费米统计联系起来。

    $S_(beta alpha)$ 把远过去准备的初态与远未来探测的末态联系起来。相互作用绘景把自由传播放在场算符中，把相互作用放进 $S$ 的编时指数。要算一个具体过程，接下来就要计算一串场算符的编时乘积。
  ]
]
