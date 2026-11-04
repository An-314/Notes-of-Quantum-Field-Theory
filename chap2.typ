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
$
  "无相互作用的无穷将来" <- "发生相互作用的现在" <- "无相互作用的无穷过去"
$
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
先将态自由演化到无穷过去，再相互作用演化回现在。

作业1,2,3。

#theorem(subname: [进态、出态与自由粒子态的渐近关系])[
  进态和出态与自由粒子态的渐近关系为
  $
    Psi^+_alpha = Omega(-oo) Phi_alpha\
    Psi^-_alpha = Omega(+oo) Phi_alpha
  $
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
      $
      是$alpha -> beta$的跃迁几率幅，其中
      $
        alpha = (p_1, sigma_1, n_1; ...; p_N, sigma_N, n_N), beta = (p'_1, sigma'_1, n'_1; ...; p'_M, sigma'_M, n'_M)
      $
    ]
  ]
]
#newpara()

作业4,5。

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
记$p_alpha = p_beta$，四动量是连续变量，动量守恒意味着$S$矩阵元含有因子$delta(vb(p)_beta - vb(p)_alpha)$，即
$
  S_(beta alpha) - delta(beta - alpha) = - 2 pi i delta(E_beta - E_alpha) T^+_(beta alpha) = - 2 pi i M_(beta alpha) delta^4(p_beta - p_alpha)
$
这说明跃迁矩阵减去非平凡跃迁的部分的结果是运动学上的约束（四动量守恒）加上动力学上的跃迁矩阵元$M_(beta alpha)$。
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

时间排序依赖于观察者的时间坐标，不同惯性系甚至可能对两个事件的先后顺序有不同判断。那么这样定义的$S$矩阵，为什么还能满足 Lorentz 对称性？这是引入*局域性（locality）和微因果性（microcausality）*的重要动机。
$
  V_"I" (t) = integral dd(vb(x), 3) tilde(cal(H))_"I" (t, vb(x))\
$
$tilde(cal(H))_"I" (t, vb(x))$是相互作用绘景中的局域相互作用 Hamiltonian 密度。因而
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
  $
  $"T"$ 为编时乘积，将时间早的算符排在右边。局域的相互作用 Hamiltonian 密度满足
  $
    V(t) = integral dd(vb(x), 3) tilde(cal(H))_"I" (x),
    quad [tilde(cal(H))_"I" (x), tilde(cal(H))_"I" (x')] = 0,
    quad (x-x')^2 < 0
  $
]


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
  $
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
#newpara()
产生与湮灭算符的性质：作业8。

产生、湮灭算符的对易与反对易关系如下
$
  [a(q'), a^dagger (q)] & = delta(q' - q) \
          [a(q'), a(q)] & = [a^dagger (q'), a^dagger (q)] = 0
$
这里$[]$
- 是对易子：对应两个都是Boson，或者一个是Boson，一个是Fermion
- 是反对易子：对应两个都是Fermion
Boson同一个模式可以被反复占据；而Fermion的$(a^dagger)^2 = 0$正是 Pauli 不相容原理在产生、湮灭算符语言中的体现。

可以定义*粒子数算符*表示占据数
$
  N = integral dd(vb(q)) a^dagger (q) a(q)
$
这里的 $dd(vb(q))$ 概括对全部单粒子模式的求和或积分，包括动量积分以及自旋、种类等离散标签求和。就有
$
  [N, a^dagger (q)] & = a^dagger (q) \
          [N, a(q)] & = - a(q)
$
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
#newpara()
既然产生算符可以产生一个确定动量、自旋的粒子，那么更换惯性参考系以后，这个产生算符应该怎样变化？空间反射、时间反演和内部对称性又会怎样作用于它？我们把上一章的单粒子表示理论，完整地搬到 Fock 空间的算符语言中。

==== Lorentz变换

下面我们考虑产生湮灭算符在Lorentz变换下的行为，回忆多粒子态
$
  & U_0 (Lambda, b) Phi_(p,sigma,n;p_1,sigma_1,n_1; ...;p_N, sigma_N,n_N) \
  = & e^(i b_mu ((Lambda p)^mu + sum_(i=1)^N (Lambda p_i)^mu))
  sqrt(((Lambda p)^0 product_(i=1)^N (Lambda p_i)^0) / (p^0 product_(i=1)^N p_i^0)) sum_(overline(sigma) overline(sigma)_1 ... overline(sigma)_N)
  D_(overline(sigma) sigma) (W(Lambda,p)) product_(i=1)^N D_(overline(sigma)_i sigma_i) (W(Lambda,p_i)) Phi_(Lambda p,overline(sigma),n; Lambda p_1,overline(sigma)_1,n_1; ...; Lambda p_N,overline(sigma)_N,n_N)
$
而
$
  U_0 (Lambda,b) Phi_(p,sigma,n;p_1,sigma_1,n_1;...;p_N,sigma_N,n_N) = U_0 (Lambda,b) a^dagger (vb(p),sigma,n) U_0^(-1) (Lambda,b) U_0 (Lambda,b) Phi_(p_1,sigma_1,n_1;...;p_N,sigma_N,n_N)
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
                                          eta a^dagger (cal(P) vb(p),sigma,n) & "有质量", \
                                          eta_sigma e^(minus.plus i pi sigma) a^dagger (cal(P) vb(p),-sigma,n) & "无质量" \
                                        ) \
           P a (vb(p),sigma,n) P^(-1) & = cases(
                                          eta^* a (cal(P) vb(p),sigma,n) & "有质量", \
                                          eta_sigma^* e^(plus.minus i pi sigma) a (cal(P) vb(p),-sigma,n) & "无质量" \
                                        )
  $
  在时间反演变换下的行为为
  $
    T a^dagger (vb(p),sigma,n) T^(-1) & = cases(
                                          (-1)^(j-sigma) a^dagger (cal(P) vb(p),-sigma,n) & "有质量", \
                                          zeta_sigma e^(plus.minus i pi sigma) a^dagger (cal(P) vb(p),sigma,n) & "无质量" \
                                        ) \
           T a (vb(p),sigma,n) T^(-1) & = cases(
                                          (-1)^(j-sigma) a (cal(P) vb(p),-sigma,n) & "有质量", \
                                          zeta_sigma^* e^(minus.plus i pi sigma) a (cal(P) vb(p),sigma,n) & "无质量" \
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


=== 量子场

现在我们拥有产生湮灭算符$a^dagger, a$，它们能够增加或减少确定动量的粒子。

但它们还不是局域的场算符。例如$a^dagger$创建的是一个具有确定动量$vb(p)$的模式，而不是局域在某个时空点$x$的激发。我们前面讨论相互作用时却希望构造局域密度$tilde(cal(H))_"I"$并要求其满足 Lorentz 协变性和微因果性。

下面我们完成场算符的引入、场的 Lorentz 变换和无穷小生成元；再推导系数函数 $u_l,v_l$ 应满足的具体条件。

==== 产生和湮灭算符在坐标空间的表达

回到相互作用 Hamiltonian 密度，首先尝试用产生、湮灭算符表示它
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
- 满足局域性，它导致的结果可满足cluster decomposition原理，相距极远的独立散射过程不应通过不受控制的非局域相互作用产生关联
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
$
  U_0 (e^omega,epsilon) psi_l^plus.minus (x) U_0^(-1) (e^omega,epsilon) &= psi_l^plus.minus (x) + [i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho,psi_l^plus.minus (x)] + O(omega^2,epsilon^2)\
  &= D^plus.minus_(l overline(l)) (e^(-omega)) psi_(overline(l))^plus.minus (e^(-omega) x-epsilon)\
  & = (I - i/2 omega_(rho sigma) cal(J)^(rho sigma) + O(omega^2,epsilon^2)) (psi_l^plus.minus (x) + (omega_(rho sigma) x^sigma + epsilon_rho) partial^rho psi_l^plus.minus (x) + O(omega^2,epsilon^2))
$
比较得到
$
  [i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho,psi_l^plus.minus (x)] &= -i/2 omega_(rho sigma) cal(J)_(l overline(l))^(rho sigma) psi_(overline(l))^plus.minus (x) + [omega_(rho sigma) x^sigma + epsilon_rho] partial^rho psi_l^plus.minus (x)
$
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
$
  braket(0, psi_l^- (x) p^rho, Psi) & tilde -i partial^rho braket(0, psi_l^- (x), Psi) = braket(0, [P^rho, psi_l^- (x)], Psi) = -braket(0, psi_l^- (x) P^rho, Psi)
$
平移对称性只决定了$x$依赖，下一节会决定剩下的$vb(p),sigma,n$依赖。
#newpara()
代入交织关系，得到连接 Wigner 表示与场表示的公式
$
  sum_(overline(sigma)) u_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^+_(overline(l) l) (Lambda) u_l (vb(p), sigma, n) \
  sum_(overline(sigma)) v_(overline(l)) (vb(p)_Lambda, overline(sigma), n) D^*_(overline(sigma) sigma) (W(Lambda,p)) &= sqrt(p^0 / (Lambda p)^0) sum_l D^-_(overline(l) l) (Lambda) v_l (vb(p), sigma, n)
$
剩下的代数问题是：如何选择$u_l(vb(p),sigma,n)$和$v_l(vb(p),sigma,n)$，使交织关系成立；这正是以后构造 Dirac 旋量、矢量场偏振矢量等对象的共同方法。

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
#newpara()

=== 推进与转动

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
作业11。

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
    $
    满足
    $
      [phi(x), phi^dagger (y)] & = Delta(M, x - y) =^"类空区间" 0 \
                 [Q_a, phi(x)] & = -q_a phi(x)
    $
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

