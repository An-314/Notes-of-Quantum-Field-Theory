#import "@preview/scripst:1.1.2": *
#show figure: set block(breakable: true)

#newpara()

传统的量子场论以来对电磁学的场论经验，讲量子化规则应用其上。但对于场的存在、粒子的自选、量子化规则、Lagrange量的选择等问题，仍然缺乏一个系统的理论基础。

第一性原理最近被物理学家强调：从最基本的物理定律出发，通过严格的数学推导来建立理论框架，而不是依赖于经验性的假设或近似方法。20世纪以来，量子力学和狭义相对论的公理化为第一性原理，成为现代物理学的基石。

Wigner把场的量子（粒子）定义为非齐次 Lorentz 群的不可约表示。
- 量子力学规定量子的粒子性：粒子（量子）与波（场）的统一
- 狭义相对论的非齐次 Lorentz 变换确定这些粒子的分类：相对论量子场

场量子场论诞生之前，描述物质及其相互作用的理论主要有
- 描述波动的理论——经典场论：Maxwell 经典电磁场理论，广义相对论
  - 引入 Faraday 场的观念：充满并弥漫在空间的场作为波的载体，它随时间的变化导致了波动
  - 为满足相对性原理，以及与光速不变的事实相符合，Einstein 提出了描述基本相互作用的波动理论必须满足的狭义相对论
    - 它不能描述波的粒子性；而对电磁波，光电效应实验显示出光所具有的粒子性
- 描述粒子的理论——量子力学
  - 量子力学是经典力学的量子化
  - 粒子不同时具有确定位置和动量，由 de Broglie 提出的波粒二象性，粒子具有波动性

如果将波函数看成是经典场，量子力学可被看成是一种经典场论，似乎描述粒子和波的理论都被统一到经典场论的框架下来进行描述。

经典场论对物质世界的波和粒子的描述并不是完备的：
- 光波的粒子性在经典场论的体系中并没有得到体现
- 波动理论中经典场不具有量子力学波函数作为几率幅的物理诠释
- 量子力学与狭义相对论简单地结合起来的相对论量子力学不完备
  - 负能问题
  - 粒子数不守恒
  - 负几率问题
所有这些问题通过对经典场论中的"经典场"进行"量子化"而得到解决。

现代粒子物理几乎全部写成 QFT，如今的标准模型
$
  "SU"(3)_c times "SU"(2)_L times "U"(1)_Y
$
本质上就是一个量子场论。

真正重要的转变：QFT 不一定是“终极理论”

#theorem(subname: [Folk Theorem(Weinberg)])[
  Any quantum theory that at sufficiently low energy and large distances looks Lorents invariant and satisfies the cluster decomposition principle will also at sufficiently low energy look like a quantum field theory.
]
```
未知 UV 理论 -|coarse graining/降低能标|-> Quantum Field Theory/EFT --> 低能实验
```
低能观察者必然看到场论，有效理论的观点是即使底层根本不是量子场，低能物理还是会成为 QFT。就例如热力学是一种有效理论，微观上明明是原子分子，大量不同微观体系在宏观尺度都会服从热力学。

#newpara()

QFT 在现代物理中的地位
- 第一层：它是现代粒子物理的基础
  - QED, QCD, electroweak theory, Standard Model全部是 QFT
- 第二层：它是量子力学与狭义相对论相容后的自然形式
  - 粒子数可变、反粒子、自旋统计关系等，都在 QFT 中自然出现
- 第三层：它是跨学科的通用理论工具
  - particle, nuclear,condensed matter, statistical physics都大量依赖 QFT
- 第四层，也是最现代的一层：
  - QFT 是低能、长距离量子物理的一种普适结构。

#pagebreak()

= 量子力学与狭义相对论

*物理学基本单位*

#definition(subname: [单位和量纲])[
  物理学中的基本*单位*是描述物理量的最小单位，它们是相互独立的，不能由其他单位组合而成。而*量纲*是更抽象的概念，不再局限于具体的单位，而是描述物理量的性质和关系。

  每个物理量都有一个对应的量纲，它表示该物理量在不同单位下的变化规律。通过量纲分析，可以推导出物理公式的正确性和一致性。
]

物理学的基本元素包括*时间、空间、物质（能力）*，这就是三个物理学基本单位。所以一般一个物理量可以写成
$
  [Q] = L^alpha T^beta M^gamma
$
量纲本质上是一种关于“尺度变换”的 bookkeeping。SI 认为长度、时间、质量是三个基本单位，其他单位都是由这三个基本单位组合而成的。于是
$
  [x] = L, [t] = T, [m] = M\
  [v] = L T^(-1), [a] = L T^(-2), [F] = M L T^(-2), [E] = M L^2 T^(-2)
$
但“长度、时间、质量必须是三个相互独立的量纲”并不是逻辑必然，这是经典物理时代很自然的一种选择。现代物理告诉我们，它们之间其实存在非常特殊的、普适的联系。

- 狭义相对论有常数$c$，由狭义相对论光速不变假设给出
  $
    c = 299792.458 "km/s"
  $
  可以把时间转成长度
  $
    [c] = L T^(-1), [c t] = L <--> 1"s" tilde 3 times 10^8 "m"
  $
  所以我们不把$x,t$看成两个独立的量纲，而是把它们看成同一个量纲$L$的不同表现形式。于是四矢量
  $
    x^mu = (c t, vb(x))
  $
- 量子力学有常数$hbar$，由时空转动的生成元的量纲常数给出
  $
    hbar = 6.5821220 times 10^(-22) "MeV s"
  $
  同样可以把时间和能量联系起来
  $
    E = hbar omega
  $

*自然单位制*中只有一个基本单位
- $c=1$：长度单位和时间单位关联起来
- $hbar=1$：能量单位和动量单位关联起来
  $
    [L] = [T] = E^(-1), [M] = [E] = [p]
  $

物理学量纲的起源是*维数转移*，即利用普适常数把它改写成另一种量纲的数值。从数学上看，这像是在做*量纲空间降维*，在自然单位制下所有物理量都可以用能量的量纲来表示。

取 $hbar=c=1$ 后，质量也给出了能量和长度的尺度。产生两个质量为 $M$ 的粒子，质心能量至少是 $2M$。相应的约化康普顿波长为 $1/M$，例如 $M=200 "MeV"$ 对应约 $1 "fm"$。

== 量子力学与Hilbert空间

#theorem(subname: [量子力学基本原理（其一）])[
  物理状态用Hilbert空间$cal(H)$中的态矢量$ket(Psi)$表示。相差一个复数因子的两个态矢量，描写同一物理状态。
]

#definition(subname: [复矢量空间])[
  元素（矢量）${psi,phi,chi,...}$的集合$L$在复数域$CC$上定义了加法和数乘后，则称它为复矢量空间。
  - 加法$(L,+)$：$psi+phi in L$
    - 封闭性：$psi+phi in L$
    - 结合律：$(psi+phi)+chi = psi+(phi+chi)$
    - 交换律：$psi+phi = phi+psi$
    - 零元：存在$0 in L$，使得$psi+0 = psi$
    - 逆元：存在$-psi in L$，使得$psi+(-psi) = 0$
  - 数乘$(L,CC)$：$alpha psi in L$
    - 封闭性：$alpha psi in L$
    - 结合律：$alpha(beta psi) = (alpha beta)psi$
    - 分配律：$alpha(psi+phi) = alpha psi + alpha phi$
    - 单位元：$1 psi = psi$
]

#definition(subname: [完备的基矢组])[
  *线性无关*：如果矢量集${psi_1, psi_2, ..., psi_n}$中不存在非平凡的线性组合为零，则称它们是线性无关的。

  *完备*：如果矢量集${psi_1, psi_2, ..., psi_n}$的线性组合可以表示空间中任意矢量，则称它们是完备的。
  $
    ket(Psi) = sum_i c_i ket(psi_i), forall ket(Psi) in cal(H)
  $
]

#definition(subname: [内积空间])[
  在复矢量空间$L$中定义一个内积$braket(psi, phi)$，它是一个从$L times L$到复数域$CC$的映射
  $
    braket(dot) : L times L -> CC, (psi, phi) |-> braket(psi, phi)
  $
  满足以下条件：
  - 共轭对称性：$braket(psi, phi) = braket(phi, psi)^*$
  - 正定性：$braket(psi, psi) >= 0$，且当且仅当$psi=0$时取等号。
  - 线性性：
    - $braket(alpha psi + beta phi, chi) = alpha braket(psi, chi) + beta braket(phi, chi)$
    - $braket(psi, alpha phi + beta chi) = alpha^* braket(psi, phi) + beta^* braket(psi, chi)$
  如果两个矢量$psi$和$phi$满足$braket(psi, phi) = 0$，则称它们是*正交*的。
]
也可以说这是$L$的共轭空间$L^*$上的矢量和$L$上的矢量之间的映射
$
  braket(dot) : L^* times L -> CC, (bra(psi), ket(phi)) |-> braket(psi, phi)
$
其中
$
  L^* = {bra(psi) | ket(psi) in L}, bra(psi) = ket(psi)^dagger
$
#definition(subname: [Hilbert空间])[
  如果内积空间$L$是完备的，则称它为Hilbert空间$cal(H)$。
]


#theorem(subname: [量子力学基本原理（其二）])[
  可观察物理量由Hermite算符$hat(A)$表示，测量它的结果是$hat(A)$的本征值$lambda$，测量后体系处于对应的本征态$psi$。
]


#definition(subname: [算符])[
  在Hilbert空间中，算符$hat(A)$是将一个态矢量映射到另一个态矢量的线性变换。
  $
    hat(A) : cal(H) -> cal(H), psi |-> hat(A)psi
  $
]

#definition(subname: [线性算符与反线性算符])[
  - 线性算符$hat(A)$满足线性性：
    $
      hat(A)(alpha psi + beta phi) = alpha hat(A)psi + beta hat(A)phi
    $
    - 反线性算符$hat(A)$满足反线性：
      $
        hat(A)(alpha psi + beta phi) = alpha^* hat(A)psi + beta^* hat(A)phi
      $
]

#definition(subname: [Hermite共轭])[
  Hermite共轭$hat(A)^dagger$是将算符$hat(A)$映射到另一个算符$hat(A)^dagger$的反线性变换：
  $
    hat(A)^dagger : cal(H) -> cal(H), psi |-> hat(A)^dagger psi
  $
  定义为
  $
    braket(Phi, hat(A)Psi) = braket(hat(A)^dagger Phi, Psi) = braket(Psi, hat(A)^dagger Phi)^*
  $
]

#definition(subname: [Hermite算符])[
  Hermite算符$hat(A)$满足：
  $
    hat(A) = hat(A)^dagger
  $
]

#definition(subname: [算符的本征值])[
  Hermite算符$hat(A)$的本征值$lambda$是满足：
  $
    hat(A)psi = lambda psi
  $
  的复数$lambda$，其中$psi$是非零态矢量。
]

#theorem(subname: [Hermite算符的本征值是实数])[
  Hermite算符$hat(A)$的本征值$lambda$是实数。
]

#proof[
  设$lambda$是Hermite算符$hat(A)$的本征值，$psi$是对应的本征矢量。
  由Hermite算符的定义，有
  $
    braket(Psi, hat(A)Psi) = braket(hat(A)Psi, Psi)
  $
  即
  $
    lambda braket(Psi, Psi) = lambda^* braket(Psi, Psi)
  $
  因为$psi != 0$，所以$braket(Psi, Psi) != 0$，因此
  $
    lambda = lambda^*
  $
  这说明$lambda$是实数。
]

#newpara()
局域粒子通过态的*叠加*形成波，也就是*场*
$
  ket(psi) = a ket(x) + b ket(y)
$
意味着粒子既在$x$点也在$y$点。通过叠加态的概率幅，粒子可以同时存在于空间的不同位置。

直积的量子态通过*叠加*形成*纠缠态*
$
  ket(psi^(plus.minus)) = a ket(arrow.t arrow.t) plus.minus b ket(arrow.b arrow.b)
$

产生粒子，所有算符都可以转化为产生算符与其共轭的乘积，波或场通过*激发（算符作用）*产生粒子
$
  hat(a)^dagger (vb(p)) ket(psi) = ket(psi + vb(p))
$

#theorem(subname: [量子力学基本原理（其三）])[
  如果体系处于归一化态$Psi$。通过实验测量它位于一组正交归一态${Psi_i}$的概率为：
  $
    PP_i = abs(braket(Psi_i, Psi))^2
  $ <text.red>
]

进一步从态空间的完备性有
$
  sum_i PP_i = sum_i abs(braket(Psi_i, Psi))^2 = 1
$
对于态矢量展开
$
  ket(Psi) = sum_i braket(Psi_i, Psi) ket(Psi_i) = sum_i c_i ket(Psi_i)
$
其中
$
  c_i = braket(Psi_i, Psi)
$
完备性是
$
  sum_i ketbra(Psi_i) = hat(I)
$
#newpara()

在量子力学中，态和粒子之间的关系是通过态矢量和算符来描述的。态矢量表示系统的状态，而算符表示可观测的物理量。但到目前为止，看不出态和粒子有什么关系。虽然态的属性和波相似，但还不是波，因为没有时空背景。

#newpara()
经典物理中的光的偏振就有态的叠加、几率的思想。在$z$方向传播的平面电磁波是
$
  vb(E)(z,t) &= mat(E_(x 0) e^(i(k z - omega t + phi_(x 0))); E_(y 0) e^(i(k z - omega t + phi_(y 0)))) = e^(i(k z - omega t)) sqrt(E_(x 0)^2 + E_(y 0)^2) mat(cos theta; sin theta e^(i delta))\
  &prop cos theta ket(h) + sin theta e^(i delta) ket(v)
$
其中
$
  ket(h) = mat(1; 0), ket(v) = mat(0; 1)
$
可以定义*偏振态*
- 透振方向为$alpha$的偏振片的偏振光：$ket(psi) = cos alpha ket(h) + sin alpha ket(v)$
- 椭圆偏振态：$ket(psi) = cos alpha ket(h) + sin alpha e^(i delta) ket(v)$
而*穿透概率*就是内积，其中$abs(braket(psi', psi))^2$为偏振态$ket(psi)$对透振态$ket(psi')$偏振片的穿透概率
$
  abs(braket(psi', psi))^2 = cos^2 theta + sin^2 theta + 2 cos 2theta sin 2theta cos delta/2
$

例如 $ket(psi)=cos theta ket(h)+e^(i delta)sin theta ket(v)$ 通过方向为 $alpha$ 的偏振片时，两个分量投影到同一个末态，透过率为
$
  P_alpha=abs(cos alpha cos theta+e^(i delta)sin alpha sin theta)^2.
$
取 $alpha=theta=pi/4$，$delta=0$ 时全透，$delta=pi$ 时全挡。改变相对相位会改变实验结果，给整个态乘 $e^(i chi)$ 则不影响任何投影概率。这就是用射线表示纯态的物理理由。

== 对称性

=== 群

#definition(subname: [群])[
  集合$cal(G)={g,h,k,...}$上定义一个二元运算$dot$
  $
    dot : cal(G) times cal(G) -> cal(G)
  $
  如果满足以下条件，则称$(cal(G), dot)$为*群*：
  - 封闭性：$g dot h in cal(G)$
  - 结合律：$g dot (h dot k) = (g dot h) dot k$
  - 单位元：存在$e in cal(G)$，使得
    $
      e dot g = g dot e = g
    $
  - 逆元：对于每个$g in cal(G)$，存在$g^(-1) in cal(G)$，使得
    $
      g dot g^(-1) = g^(-1) dot g = e
    $
]
- 若再满足结合率$g dot h = h dot g$，则称群为*交换群*或*Abel群*。
- 群的元素$g$的阶是满足$g^n = e$的最小正整数$n$，若不存在这样的$n$，则称$g$的阶为无穷大。
- 群的子集$cal(H) subset cal(G)$若满足
  - 封闭性：$h_1 dot h_2 in cal(H)$，对于所有$h_1,h_2 in cal(H)$
  - 单位元：$e in cal(H)$
  - 逆元：对于每个$h in cal(H)$，存在$h^(-1) in cal(H)$
    $
      h dot h^(-1) = h^(-1) dot h = e
    $
  就称$cal(H)$为群$cal(G)$的*子群*。

我们再定义几个常见的群
- $"GL"(n)$：$n$阶一般线性群，由所有$n times n$可逆矩阵组成
- $"U"(n)$：$n$阶酉群，由所有$n times n$酉矩阵组成，特别地$"U"(1): e^(i theta)$，$theta in RR$，是复平面上单位圆上的旋转群
- $"SO"(n)$：$n$阶特殊正交群，由所有$n times n$行列式为1的正交矩阵组成，$n$维空间转动群


  #definition(subname: [群表示])[
    群$cal(G)$的表示是将群元素映射到线性变换的映射
    $
      T : cal(G) -> "GL"(V), g |-> T(g)
    $
    其中$"GL"(V)$是向量空间$V$上的可逆线性变换群。表示必须满足
    $
      T(g dot h) & = T(g) T(h)," " g,h in cal(G) \
       T(g^(-1)) & = T(g)^(-1)," " g in cal(G) \
            T(e) & = I
    $
    对于所有$g,h in cal(G)$。

    $cal(G)$到$"GL"(n)$的同态$T: cal(G) -> "GL"(n)$称为$n$维表示。若$V$是有限维的，则称表示为有限维表示。
  ]


群$cal(G)$的任一表示空间为$V$的表示$T$定义了许多矩阵表示。因为若${v_1,...,v_n}$是$V$的一组基，即
$
  T(g) v_k = T(g)_(k j) v_j
$
定义的$T(g)_(k j)$就是表示$T$在基${v_1,...,v_n}$下的矩阵元素。$V$的基底的每一种不同选择，给出一个由$T$确定的$cal(G)$的新的矩阵表示。例如
$
  v_j = S_(j i) v'_i
$
给出新的基底${v'_1,...,v'_n}$所对应的矩阵表示
$
  T'(g) = S^(-1) T(g) S
$
由
$
  (T')_(l i) v'_i = T v'_l = T S^(-1)_(l j) S_(k i) v'_i = S^(-1)_(l k) T v_k = S^(-1)_(l k) T_(k j) v_j = S^(-1)_(l k) T_(k j) S_(j i) v'_i
$
- 两个复$n$维向量空间之间的线性变换，如果它们的矩阵表示在某个基下是相似的，那么它们描述的是同一个线性变换。

#definition(subname: [子表示])[
  群$cal(G)$的表示$G: g |-> T(g)$对应的表示空间$V$若具有一个在$G-$线性作用下不变的子空间$U$，则称$U$是$V$的*不变子空间*，并称$T$在$U$上的限制为$cal(G)$的一个*子表示*。
]

#definition(subname: [不可约表示])[
  群$cal(G)$的表示$T$若没有非平凡的不变子空间，则称$T$是*不可约表示*。
]
不可约表示中的任何一个元素出发通过若干次群变换，总可以将其变成任何一个指定的元素，而可约表示做不到。

#definition(subname: [直和])[
  群$cal(G)$的两个表示$T_1$和$T_2$的直和$T_1 plus.o T_2$是将两个表示作用在同一个向量空间上的和。
]
若一个表示$T$经过适当的基变换后可以写成若干个不可约表示的直和，则称$T$是可约表示。

例如自旋 $1/2$ 的粒子，绕 $y$ 轴转动后，原来沿 $z$ 轴向上的态一般同时含有向上和向下两个分量。这两个态张成的空间在任意转动下封闭，其中没有更小的非零不变子空间。

=== 对称性

#definition(subname: [对称性])[
  物理体系具有*对称性*指不同观察者观察同一实验得到同样的实验结果。
]

观察者$cal(O)$通过实验测量处于归一化态$Psi$的物理体系位于一组正交归一态${Psi_1, Psi_2, ..., Psi_n}$的几率与另一个观察者$cal(O)'$对同一个物理体系的状态$Psi'$通过实验测量位于对应的正交归一态${Psi_1', Psi_2', ..., Psi_n'}$的几率相同
$
  abs(braket(Psi_i, Psi))^2 = abs(braket(Psi_i', Psi'))^2
$ <text.red>
联系${Psi_i}$与${Psi_i'}$的线性变换$T$成为*对称性变换*。

#theorem(subname: [对称性变换形成群])[
  满足对称性变换的线性变换$T$形成群$cal(G)$。
]

#proof[
  - 存在单位变换$T(e)$，使得$T(e)Psi = Psi$，对于所有态矢量$Psi$。
  - 存在逆变换$T(g^(-1))$，使得
    $
      T(g^(-1))T(g)Psi = T(g)T(g^(-1))Psi = Psi
    $
  - 对于任意两个对称性变换$T(g)$和$T(h)$，它们的复合$T(g)T(h)$也是对称性变换：
    $
      T(g)T(h)Psi = T(g)Psi' = Psi''
    $
]

#definition(subname: [幺正、反幺正算符])[
  幺正算符满足
  $
    braket(U Psi, U Phi) = braket(Psi, Phi)
  $
  即
  $
    U^(-1) = U^dagger
  $
  且有线性
  $
    U (alpha Psi + beta Phi) = alpha U Psi + beta U Phi
  $
  #newpara()

  反幺正算符满足
  $
    braket(U Psi, U Phi) = braket(Psi, Phi)^*
  $
  且有*反线性*
  $
    U (alpha Psi + beta Phi) = alpha^* U Psi + beta^* U Phi
  $
]
我们把反线性算符都采用如下的Hermite共轭定义
$
  braket(Phi, A^dagger Psi) = braket(A Phi, Psi)^* = braket(Psi, A Phi)
$
就有，对于幺正和反幺正算符$U$，都有
$
  U^dagger = U^(-1)
$

#theorem(subname: [])[
  对称性变换是幺正或反幺正算符。
]

#proof[
  对于正交归一完备基$psi_i$
  $
    Psi = sum_i a_i psi_i, a_i = braket(psi_i, Psi)
  $
  对称变换后
  $
    U Psi = sum_i a'_i psi'_i, psi'_i = U psi_i
  $
  也满足
  $
    braket(psi'_i, psi'_j) = braket(U psi_i, U psi_j) = braket(psi_i, psi_j) = delta_(i j)
  $
  有
  $
    abs(a'_i) = abs(braket(psi'_i, Psi')) = abs(braket(psi_i, Psi)) = abs(a_i)
  $
  从而
  $
    a_i = e^(i theta_i) a_i "或" a_i = e^(i theta_i) a_i^*
  $
  其实这里需要说明$delta_i$不依赖$a_i$，只依赖$i$，考虑
  #text(size: 0.96em)[$
    abs(b_i + c_i) = abs(b'_i + c'_i) & => cos(arg(b_i)-arg(c_i)) = cos(arg(b'_i)-arg(c'_i)) \
                                      & => arg(b_i)-arg(c_i) eq.triple arg(b'_i)-arg(c'_i)
  $]

  - 如果$a_i = e^(i theta_i) a_i$，则
    $
      U (alpha Psi + beta Phi) & = (alpha Psi + beta Phi)' = alpha Psi' + beta Phi' \
                               & = sum_i (alpha a_i + beta b_i) e^(i theta_i) psi_i = sum_i (alpha a_i + beta b_i) psi'_i \
                               & = alpha Psi' + beta Phi' = alpha U Psi + beta U Phi
    $
    这说明$U$是线性算符。进一步
    $
      braket(Psi', Phi') &= braket(sum_i a'_i psi'_i, sum_j b'_j psi'_j) = sum_i a'_i^* b'_i = sum_i (e^(i theta_i) a_i)^* (e^(i theta_i) b_i) \
      &= sum_i a_i^* b_i = braket(Psi, Phi)
    $
    从而$U$是幺正算符。
  - 如果$a_i = e^(i theta_i) a_i^*$，则
    $
      U (alpha Psi + beta Phi) & = (alpha Psi + beta Phi)' = alpha Psi' + beta Phi' \
                               & = sum_i (alpha a_i + beta b_i) e^(i theta_i) psi_i = sum_i (alpha a_i + beta b_i) psi'_i \
                               & = alpha^* Psi' + beta^* Phi' = alpha^* U Psi + beta^* U Phi
    $
    这说明$U$是反线性算符。进一步
    $
      braket(Psi', Phi') &= braket(sum_i a'_i psi'_i, sum_j b'_j psi'_j) = sum_i a'_i^* b'_i = sum_i (e^(i theta_i) a_i)^* (e^(i theta_i) b_i) \
      &= sum_i a_i b_i^* = braket(Psi, Phi)^*
    $
    从而$U$是反幺正算符。
]

记描述对称性变换$T$的幺正或反幺正算符为$U(T)$，考虑态所具有的相角任意性
$
  U(T_2) U(T_1) ket(Psi) = e^(i theta_Psi (T_2, T_1)) U(T_2 T_1) ket(Psi)
$
其中$phi_Psi (T_2, T_1)$表示态$Psi$在变换$T_2 T_1$下的相角。我们下面证明，它实际上是不依赖于态$Psi$的。

#proof[
  $
    Psi_(A B) = Psi_A + Psi_B
  $
  则
  $
    e^(plus.minus i phi_(A B)) Psi_(A B) & = U^(-1) (T_2 T_1) e^(i phi_(A B)) U(T_2 T_1) Psi_(A B) \
                                         & = U^(-1) (T_2 T_1) U(T_2) U(T_1) Psi_(A B) \
                                         & = U^(-1) (T_2 T_1) (U(T_2) U(T_1) Psi_A + U(T_2) U(T_1) Psi_B) \
                                         & = U^(-1) (T_2 T_1) (e^(i phi_A) U(T_2 T_1) Psi_A + e^(i phi_B) U(T_2 T_1) Psi_B) \
                                         & = e^(plus.minus i phi_A) Psi_A + e^(plus.minus i phi_B) Psi_B
  $
  对于任意态$Psi_A$和$Psi_B$，有
  $
    e^(phi_(A B)) = e^(phi_A) = e^(phi_B)
  $
  也就是相角与态无关。
]
所以可以写成
$
  U(T_2) U(T_1) ket(Psi) = e^(i phi(T_2, T_1)) U(T_2 T_1) ket(Psi)
$
下面我们只讨论$phi(T_2, T_1) = 0$的情况。

内积取复共轭后模方不变，所以反幺正变换也能保持跃迁概率。对态矢量而言，两次变换的乘积 $U(g_2)U(g_1)$ 和合成变换 $U(g_2 g_1)$ 只须把每条射线送到同一条射线，因而可以相差一个相位。取无穷小变换时，这个相位可能在生成元的对易关系中留下中心项。第 8 题将说明，在四维 Poincaré 代数中怎样重新选取生成元来消去它。

=== 连续对称性

$hat(U) = 1$是一个恒等变换，它把态矢量映射到自身，是一个幺正算符
$
  hat(U)=1: ket(Psi) |-> ket(Psi)
$
#note(subname: [反幺正算符不可能连续趋于恒等算符])[
  如果$hat(A)$是反幺正算符，则
  $
    hat(A)(i ket(psi)) = -i hat(A) ket(psi)
  $
  变换$hat(A)(theta), theta -> 0$时
  $
    hat(A)(theta) -> 1
  $
  但
  $
    hat(A)(theta)(i ket(psi)) -> -i ket(psi)
  $
  这是不可能的，所以反幺正算符不可能连续趋于恒等算符。
]
任何可以通过一些参数的连续变化变成恒等变换的对称性变换，由连续性要求一定要由幺正算符而不是反幺正算符来代表。特别地，当无穷接近恒等变换时，可以引入无穷小的实參数来描述
$
  hat(U) = 1 + i epsilon hat(t)
$
$hat(U)$的幺正性要求
$
  hat(U)^dagger hat(U) = (1 - i epsilon hat(t)^dagger)(1 + i epsilon hat(t)) = 1 + i epsilon (hat(t) - hat(t)^dagger) + O(epsilon^2) = 1
$
这意味着
$
  hat(t) = hat(t)^dagger
$
$hat(t)$是Hermite算符，称为*生成元*。它是连续对称性变换的无穷小生成元，也是一个物理可观测量的候选者。

一类由一组有限个实连续参数$theta^alpha$描述，所有变换都连续地连接到恒等变换的变换形成的群叫联通Lie群。它的生成元$hat(t)^alpha$是Hermite算符，称为Lie代数。例如$"SO"(3)$的Lie代数是$"so"(3)$，它的生成元是角动量算符$hat(J)^i$。

两个群变换复合以后仍然是一个群变换
$
  T(overline(theta)) T(theta) in cal(G)
$
所以一定能用某个新的参数表示
$
  theta_"new" = f(theta, overline(theta))
$
因此
$
  T(overline(theta)) T(theta) = T(f(theta, overline(theta)))
$
这里的$f$就是群乘法在参数空间中的表达。就有
$
  hat(U)(T(overline(theta))) hat(U)(T(theta)) = hat(U)(T(f(theta, overline(theta))))
$
#newpara()
恒等变换对应$theta = 0$
$
  f^a (theta, 0) = f^a (0, theta) = theta^a
$
因此在恒等元附近
$
  f^a (theta, overline(theta)) = theta^a + overline(theta)^a +f^a_(b c) overline(theta)^b theta^c + O(theta^3)
$
一阶就是普通相加，二阶开始出现群真正的非平凡结构。同时展开$U(T(theta))$在恒等元附近
$
  hat(U)(T(theta)) = 1 + i theta^a hat(Q)_a + 1/2 theta^b theta^c hat(Q)_(b c) + O(theta^3)
$
其中$hat(Q)_a, hat(Q)_(b c) = hat(Q)_(c b)$是不依赖$theta, overline(theta)$的算符。且$hat(Q)_a$是Hermite算符。

我们把
$
  hat(U)(T(overline(theta))) hat(U)(T(theta)) = hat(U)(T(f(theta, overline(theta))))
$
展开，比较二阶项
#text(size: 0.92em)[$
  (1 + i overline(theta)^a hat(Q)_a + 1/2 overline(theta)^b overline(theta)^c hat(Q)_(b c) + O(overline(theta)^3)) (1 + i theta^a hat(Q)_a + 1/2 theta^b theta^c hat(Q)_(b c) + O(theta^3))\
  = 1 + i (theta^a + overline(theta)^a + f^a_(b c) overline(theta)^b theta^c) hat(Q)_a + 1/2 (theta^b + overline(theta)^b + f^b_(d e) overline(theta)^d theta^e)(theta^c + overline(theta)^c + f^c_(f g) overline(theta)^f theta^g) hat(Q)_(b c) + O(theta^3, overline(theta)^3)\
  1 + i(theta^a + overline(theta)^a + f^a_(b c) overline(theta)^b theta^c) hat(Q)_a + 1/2 (theta^b + overline(theta)^b)(theta^c + overline(theta)^c + f^c_(f g) overline(theta)^f theta^g) hat(Q)_(b c) + O(theta^3, overline(theta)^3)\
  = 1 + i(theta^a + overline(theta)^a) hat(Q)_a + overline(theta)^b theta^c (i f^a_(b c) hat(Q)_a + hat(Q)_(b c)) + 1/2 overline(theta)^b overline(theta)^c hat(Q)_(b c) + 1/2 theta^b theta^c hat(Q)_(b c) + O(theta^3, overline(theta)^3)
$]
得到
$
  hat(Q)_(b c) = - hat(Q)_b hat(Q)_c - i f^a_(b c) hat(Q)_a
$
同理
$
  hat(Q)_(c b) = - hat(Q)_c hat(Q)_b - i f^a_(c b) hat(Q)_a
$
相减得到
$
  hat(Q)_b hat(Q)_c - hat(Q)_c hat(Q)_b = - i f^a_(b c) hat(Q)_a + i f^a_(c b) hat(Q)_a
$
从而得到Lie代数的对易关系
$
  [hat(Q)_b, hat(Q)_c] = i C^a_(b c) hat(Q)_a
$
其中
$
  C^a_(b c) = - f^a_(b c) + f^a_(c b)
$
并且有生成元对称化
$
  hat(Q)_(b c) = - 1/2 (hat(Q)_b hat(Q)_c + hat(Q)_c hat(Q)_b) - i/2 (f^a_(b c) + f^a_(c b)) hat(Q)_a
$
这就是Lie代数的结构常数。通过它可以定义出展开地所有高阶项，将无穷小变换叠加到有限大变换。

#note[
  我们一般习惯在张量记号中把基底用下标表示，分量用上标表示。这里的$theta^a$是Lie群的参数，$hat(Q)_a$是Lie代数的生成元。它们是对偶的。

  例如Lorentz指标中
  $
    x_mu = eta_(mu nu) x^nu, eta_(mu nu) = diag(1, -1, -1, -1)
  $
  会改变空间分量符号
  $
    x^mu = (t,x,y,z), x_mu = (t,-x,-y,-z)
  $
]

#newpara()
另一方面在单位元附近群参数的可加性可将有限的参数分解为无穷多的单位元附近的参数的叠加
$
  hat(U)(T(theta)) & = lim_(N->oo) (hat(U)(T(theta/N)))^N = lim_(N->oo) (1 + i theta^a/N hat(Q)_a + O(theta^2/N^2))^N \
                   & = e^(i theta^a hat(Q)_a)
$
所以Lie群的有限变换可以由Lie代数的生成元指数化得到，$hat(Q)_a$是Lie代数的生成元。注意到若$theta^alpha$有量纲，那么$hat(Q)_a$是其逆量纲。

另外
$
  1/2(i hat(Q)_a theta^a)^2 =^"形式变换" -1/4 theta^b theta^c (hat(Q)_b hat(Q)_c + hat(Q)_c hat(Q)_b)
$
就有
$
  f^a_(b c) = - f^a_(c b)
$
#newpara()

生成元天然可能就是某种物理可观测量。实际上一些最重要的物理量恰好就是生成元：
- 空间平移的生成元：动量
  $
    U(vb(a)) = e^(i vb(a) dot hat(vb(p)))
  $
- 时间平移的生成元：Hamiltonian
  $
    U(t) = e^(i t hat(H))
  $
- 旋转的生成元：角动量
  $
    U(vb(theta)) = e^(i vb(theta) dot hat(vb(J)))
  $
生成元和参数对偶。

#note(subname: [对易是否意味着量子力学？])[
  事实上非对易本身并不意味着量子力学，其背后的Lie群/Lie代数式相当经典的。
  $
    {F,G}_"Piosson" = sum_i (pdv(F, q_i) pdv(G, p_i) - pdv(F, p_i) pdv(G, q_i)) <-> 1/(i hbar) [hat(F), hat(G)]
  $
  #newpara()

  如果$G$生成一个对称性，那么经典情况下
  $
    {H,G} = 0
  $
  Hamilton方程给出
  $
    dv(G, t) = {G,H} + pdv(G, t) = 0
  $
  这说明$G$是守恒量。量子力学中
  $
    [hat(H), hat(G)] = 0
  $
  Heisenberg方程也给出
  $
    dv(hat(G), t) = 1/(i hbar) [hat(G), hat(H)] + pdv(hat(G), t) = 0
  $
  于是同样得到$hat(G)$是守恒量。Noether定理在经典力学和量子力学都是Hamilton/Lie结构的必然结果。

  在经典力学里虽然满足
  $
    {q,p} = 1
  $
  但在一个确定的相空间点
  $
    (q,p)
  $
  上，$q$和$p$是确定的。量子力学中
  $
    [hat(q), hat(p)] = i hbar
  $
  却意味着不存在同时把二者精确确定的共同本征态，并导致
  $
    Delta q Delta p >= hbar/2
  $
  这才是量子算符非对易真正不同于经典 Poisson 非对易的地方。

  经典理论和量子理论都需要描述连续变换的生成元，而 Poisson bracket 和 commutator 恰好分别承担了完全相同的角色。

  *物理可观测量作为算符的非对易性+Born规则/Hilbert空间结构才产生我们通常所说的量子现象。*
  - 经典力学：状态是相空间中的一个点，$q,p$只是这个点的两个坐标，Piosson括号是相空间几何和生成关系
    - 经典状态根本不是一个波函数，经典纯态是一个点，形式化地表示成相空间上的分布：
      $
        rho(q, p) = delta(q-q_0) delta(p-p_0)
      $
      因为$rho(q, p)$是一个联合概率分布
      $
        rho(q, p) >= 0, integral dd(q, p) rho(q, p) = 1
      $
  - 量子力学：状态是 Hilbert 空间中的向量，$q,p$是作用在状态上的算符，对易关系让本征值的测量结果不可能同时精确确定
    - 位置和动量互为 Fourier 共轭：一个函数在 $x$ 空间越窄，它的 Fourier transform 在 $p$ 空间就越宽
    - 量子力学一般没有这样的普通正定联合概率分布，Wigner function$W(x,p)$是一个准概率分布，可能为负
]

#note(subname: [Weyl–Wigner：正则量子化])[
  量子力学中空间平移由幺正算符表示
  $
    U(a) = e^(-i/hbar a hat(p))
  $
  要求$hat(p)$真正生成位置平移
  $
    U^dagger (a) hat(q) U(a) = hat(q) + a
  $
  对$a=0$求导
  $
    evaluated(dv(, a) U^dagger (a) hat(q) U(a))_(a=0) = 1
  $
  另一方面
  $
    evaluated(dv(, a) U^dagger (a) hat(q) U(a))_(a=0) &= evaluated(dv(, a) e^(i/hbar a hat(p)) hat(q) e^(-i/hbar a hat(p)))_(a=0) \
    &= i/hbar evaluated(hat(p) U^dagger hat(q) U - U^dagger hat(q) hat(p) U)_(a=0)\
    & = i/hbar (hat(p) hat(q) - hat(q) hat(p)) = i/hbar [hat(p), hat(q)]
  $
  从而自然能够得到，如果我们还要要求$hat(p)$是空间平移生成元，就必须有
  $
    [hat(q), hat(p)] = i hbar
  $
  这样 canonical commutation relation 就有明确的几何意义了。

  经典 Hamilton 力学的相空间带有辛结构
  $
    omega = dd(q) and dd(p)
  $
  无穷小正则变换保持辛结构，它决定了 Poisson bracket
  $
    delta F = epsilon {F, G}_"Piosson"
  $
  量子力学中无穷小变换保持 Hilbert 空间的内积结构
  $
    delta hat(F) = i/hbar epsilon [hat(G), hat(F)]
  $
  因此对应关系
  $
    {F, G}_"Piosson" <-> 1/(i hbar) [hat(F), hat(G)]
  $
  保持的是：“生成元如何产生连续变换”的 Lie 结构。

  因为$hat(q), hat(p)$是无界算符，有定义域问题，所以严格数学上直接操作$[hat(q), hat(p)] = i hbar$是不严格的。Weyl 的想法是研究它们指数化以后得到的有限变换
  $
    U(a) = e^(-i/hbar a hat(p)), V(b) = e^(i/hbar b hat(q))
  $
  它们分别代表位置平移和动量平移。它们满足
  $
    U(a) V(b) = e^(-i/hbar a b) V(b) U(a)
  $
  这里用到了
  #theorem(subname: [BCH formula])[
    $
      e^A e^B = e^(A + B + 1/2 [A, B] + 1/12 ([A, [A, B]] + [B, [B, A]]) + ...)
    $
  ]
  由于$e^[A,B]$是常数，所以可以交换，得到
  $
    U(a) V(b) = e^(-i/hbar a b) V(b) U(a)
  $
  这就是 Weyl relation。它说：先做位置平移，再做动量平移，和先做动量平移，再做位置平移，最终的量子态只差一个相位。所以辛几何结构
  $
    omega = dd(q) and dd(p)
  $
  在量子理论里，变成了平移算符之间的中心相位。

  把位置平移和动量平移合起来
  $
    W(q,p) = e^(i/hbar (p hat(q) - q hat(p)))
  $
  这些算符不是普通的二维平移群，因为乘法时会多出一个 phase。大致有
  $
    W(z_1) W(z_2) = e^(i/(2hbar) omega(z_1, z_2)) W(z_1 + z_2)
  $
  其中
  $
    z = (q, p), omega(z_1, z_2) = q_1 p_2 - q_2 p_1
  $
  $omega$正是经典辛形式，把$omega$嵌进了量子幺正算符的乘法法则。*量子化就是把经典相空间的平移群变成带中心相位的 Heisenberg 群表示。*

  经典物理量是相空间函数，我们想构造一个对应
  $
    f(q,p) <-> hat(f)
  $
  普通正则量子化会遇到 ordering ambiguity
  $
    hat(q) hat(p) != hat(p) hat(q)
  $
  Weyl 的办法是采用完全对称排序，例如
  $
    q p <-> 1/2 (hat(q) hat(p) + hat(p) hat(q))
  $
  更一般地，不直接量子化$q^m p^n$这些多项式，通过 Fourier 展开把一切函数分解成指数
  $
    f(q,p) = integral dd(alpha, beta) tilde(f)(alpha,beta) e^(i(alpha q + beta p))
  $
  然后定义
  $
    hat(f) = integral dd(alpha, beta) tilde(f)(alpha,beta) e^(i(alpha hat(q) + beta hat(p)))
  $
  这就是 Weyl quantization，通过 Weyl 算符完成*量子化*。这样的指数结构由于其不对易性，就完成了对称排序。

  量子算符也可以对应回某个相空间函数
  $
    hat(A) <-> A_W (q,p)
  $
  其中$A_W (q,p)$是算符$hat(A)$在相空间的 Weyl symbol。最典型的就是密度算符
  $
    hat(rho) <-> W(q,p)
  $
  对应 Wigner function。对于纯态$psi(q)$
  $
    W(q,p) = 1/(2 pi hbar) integral dd(y) e^(i/hbar p y) psi^*(q - y/2) psi(q + y/2)
  $
  很像经典相空间概率分布，但它可能为负，所以称为准概率分布。

  在从$hat(A)$到$A_W (q,p)$的映射中，算符的乘法变成了 Moyal star product
  $
    hat(A) hat(B) <-> A_W (q,p) star B_W (q,p)\
    (hat(A) hat(B))_W = A_W star B_W
  $
  即
  $
    & hat(A), hat(B) &   -->^"operator product" & hat(A) hat(B) & \
    & arrow.b "W"    &                          & arrow.b "W"   & \
    & A_W, B_W       & -->^"Moyal star product" & A_W star B_W  &
  $
  star product 是 operator product 在相空间中的像。Weyl transform 把算符变成相空间函数，为了让非交换结构不丢失，普通的函数乘法要被替换成 Moyal star product。其中
  #text(size: 0.96em)[$
    A_W (q,p) star B_W (q,p) &= A_W (q,p) exp((i hbar)/2 (arrow.l(pdv(, q)) arrow.r(pdv(, p)) - arrow.l(pdv(, p)) arrow.r(pdv(, q)))) B_W (q,p)\
    & = A B + (i hbar)/2 {A, B}_"Piosson" + O(hbar^2)
  $]
  非交换性就是由这个 Moyal star product 体现出来的
  $
    {A, B}_"Moyal" = 1/(i hbar) (A star B - B star A) = {A, B}_"Piosson" + O(hbar^2)
  $
  这是一种deformation quantization
  $
    A star B = A B + O(hbar), (A star B - B star A)/(i hbar) = {A, B}_"Piosson" + O(hbar^2)
  $
  所以量子理论可以理解成经典相空间函数代数的非交换形变，这里$hbar$就是 deformation parameter
  $
    A star B -> A B, hbar -> 0
  $
  于是
  $
    {A, B}_"Moyal" -> {A, B}_"Piosson", hbar -> 0
  $
  而
  $
    {A, B}_"Moyal" = 1/(i hbar) (A star B - B star A) <-> 1/(i hbar) [hat(A), hat(B)]
  $
  这就是 Weyl–Wigner 对应关系。在经典极限$hbar -> 0$下，star product 退化为普通函数乘法，Moyal bracket 退化为 Poisson bracket，这就是所谓的 classical limit。

  通过Moyal star product，量子力学的非交换结构被嵌入到相空间函数的代数中。Weyl–Wigner 对应关系提供了一个桥梁，使得经典和量子描述之间可以通过 deformation quantization 进行平滑过渡。这样对正则量子化的理解不仅仅是将经典变量替换为算符，而是通过非交换代数结构的引入，揭示了量子力学与经典力学之间深层次的联系。

]

无穷小变换由生成元决定。先后作两次变换再按原次序撤销，最低阶的剩余项正比于两个生成元的对易子。因此只要知道对易关系，就知道无穷小变换的先后次序有什么影响。

== 狭义相对论与非齐次Lorentz变换

=== 准备与约定

#definition(subname: [协变与逆变的坐标矢量])[
  - 逆变坐标四矢量 contravariant vector
    $
      x^mu=(x^0,x^1,x^2,x^3)=(x^0,x^i)=(t,vb(x))
    $
  - 协变坐标四矢量 covariant vector
    $
      x_mu=(x_0,x_1,x_2,x_3)=(x_0,x_i)=(t,-vb(x))
    $
  - 坐标四矢量的内积
    $
      x^2 = x_mu x^mu = x^mu x_mu = x_0^2 - x_1^2 - x_2^2 - x_3^2 = t^2 - vb(x)^2
    $
  除非特别声明，重复指标意味求和Einstein求和约定。要求和的两个相同指标必须是一个上标，一个下标。
]

逆变四矢量与协变四矢量的相互转换
$
  x^mu = g^(mu nu) x_nu, x_mu = g_(mu nu) x^nu\
$
其中$g$是Minkovski时空度规张量
$
  g_(mu nu) = g^(mu nu) = diag(1, -1, -1, -1)
$
#definition(subname: [Minkovski时空度规张量])[
  Minkovski时空度规张量$g_(mu nu)$是一个对称矩阵，它定义了四维时空中坐标矢量的内积。它的形式为
  $
    g_(mu nu) = diag(1, -1, -1, -1)
  $
  其中$g_(00) = 1$表示时间分量的正号，而空间分量$g_(11) = g_(22) = g_(33) = -1$表示空间分量的负号。这种度规张量反映了狭义相对论中时间和空间的不同性质。
]
事实上
$
  g^(mu nu) g_(nu rho) = delta^mu_rho, g_(mu nu) g^(" "nu rho) = delta_mu^rho\
  g^(-1) = g
$
$
  g^mu_(" "nu) = g^(mu mu') g_(mu' nu) = delta^mu_nu\
  g_mu^(" "nu) = g_(mu mu') g^(" "mu' nu) = delta_mu^nu
$
其中$g^mu_(" "nu)$是单位矩阵，$delta^mu_nu$是Kronecker delta。

在因为狭义相对论里，不同观察者虽然不同意$Delta t, Delta vb(x)$，但他们同意$Delta s^2 = Delta t^2 - Delta vb(x)^2 = Delta x^mu Delta x_mu$，即时空间隔不变。这个不变性是狭义相对论的核心。

一般的协变和逆变矢量定义如下
- 逆变矢量
  $
    A^mu = (A^0, A^1, A^2, A^3) = (A^0, A^i) = (A^0, vb(A)) = g^(mu nu) A_nu
  $
- 协变矢量
  $
    V_mu = (V_0, V_1, V_2, V_3) = (V_0, V_i) = (V_0, -vb(V)) = g_(mu nu) V^nu
  $
- 矢量的内积
  $
    A dot V & = A^mu V_mu = A_mu V^mu = g_(mu nu) A^mu V^nu = g^(mu nu) A_mu V_nu \
            & = A_0 V^0 - A_1 V^1 - A_2 V^2 - A_3 V^3 = A_0 V^0 - vb(A) dot vb(V)
  $
- 对坐标微商的逆变四矢量
  $
    partial^mu = pdv(, x_mu) = (partial^0, partial^1, partial^2, partial^3) = (partial^0, partial^i) = (partial^0, - grad_i) = g^(mu nu) partial_nu
  $
- 对坐标微商的协变四矢量
  $
    partial_mu = pdv(, x^mu) = (partial_0, partial_1, partial_2, partial_3) = (partial_0, partial_i) = (partial_0, grad_i) = g_(mu nu) partial^nu
  $
- D'Alembert算符
  $
    square &= partial^mu partial_mu = partial_mu partial^mu = g_(mu nu) partial^mu partial^nu = g^(mu nu) partial_mu partial_nu\
    &= partial_0^2 - partial_1^2 - partial_2^2 - partial_3^2 = partial_t^2 - grad^2
  $

=== 狭义相对论基本原理

#theorem(subname: [狭义相对论基本原理])[
  狭义相对论基本原理指出：
  - 所有惯性参考系都等价
  - 光速在所有惯性系中都不变
]
对称性的角度：
- 物理规律在非齐次Lorentz变换下不变。这样被称为*相对论原理*
  $
    x^mu -> x'^mu = Lambda^mu_(" "nu) x^nu + a^mu
  $
变换参数$Lambda^mu_(" "nu)$是Lorentz变换矩阵，$a^mu$是平移参数。
- Lorentz变换矩阵必须保证时空间隔的不变性，这也意味着*光速不变*
  $
    g_(mu nu) dd(x'^mu) dd(x'^nu) = g_(mu nu) dd(x^mu) dd(x^nu)
  $

间隔的不变性给出对变换参数$Lambda^mu_(" "nu)$的约束
$
  g_(mu nu) Lambda^mu_(" "rho) Lambda^nu_(" "sigma) = g_(rho sigma)\
  Lambda^TT g Lambda = g
$
从而
$
  Lambda^(-1) = g Lambda^TT g
$
即
$
  g_(mu nu) Lambda^mu_(" "rho) = g_(rho sigma) (Lambda^(-1))^sigma_(" "nu)\
  (Lambda^(-1))^mu_(" "nu) = g^(mu rho) Lambda^sigma_(" "rho) g_(sigma nu) = Lambda_nu^(" "mu)\
$
降指标得到
$
  (Lambda^(-1))_(rho nu) = Lambda_(nu rho)\
$
#note[
  对于指标语言
  $
    (Lambda^TT)_rho^(" "mu) = Lambda^mu_(" "rho)
  $
  对于协变矢量
  $
    A_mu = g_(mu nu) A^nu
  $
  有
  $
    A'_mu &= g_(mu rho) A'^rho = g_(mu rho) Lambda^rho_(" "sigma) A^sigma = g_(mu rho) Lambda^rho_(" "sigma) g^(" "sigma nu) A_nu \
    &= (Lambda^(-1))_(mu nu) A_nu
  $
  所以，上下指标确实记录着不同的变换规律
  $
    A'^mu = Lambda^mu_(" "nu) A^nu, A'_mu = (Lambda^(-1))^(nu)_(" "mu) A_nu
  $
  从几何上说，协变矢量可以看成“输入一个矢量，输出一个数”的线性函数；它与矢量的配对应当不依赖坐标，所以两者的变换必须互相抵消。
]
带平移的逆变换于是为
$
  x^mu = (Lambda^(-1))^mu_(" "nu) (x'^nu - a^nu) = Lambda_nu^(" "mu) (x'^nu - a^nu)
$
从而
$
  x_mu = (Lambda^(-1))_mu^(" "nu) (x'_nu - a_nu) = Lambda^nu_(" "mu) (x'_nu - a_nu)
$
从而
$
  x_alpha = g_(alpha mu) Lambda_nu^(" "mu) (x'_nu - a_nu)\
  x_alpha = Lambda^beta_(" "alpha) g_(beta nu) (x'_nu - a_nu)
$
这样得到
$
  Lambda^mu_(" "sigma) Lambda^nu_(" "rho) g_(mu nu) = g_(sigma rho)\
$

=== Lorentz群与非齐次Lorentz群

#definition(subname: [非齐次Lorentz变换])[
  非齐次Lorentz变换是指在四维时空中，坐标矢量$x^mu$经过线性变换和位移后得到新的坐标矢量$x'^mu$的变换。它可以表示为：
  $
    T(Lambda,a): x^mu -> x'^mu = Lambda^mu_(" "nu) x^nu + a^mu
  $ <text.red>
  其中，$Lambda^mu_(" "nu)$是Lorentz变换矩阵，满足保持时空间隔不变的条件，而$a^mu$是平移向量。
]
可以证明其构成一个群。
- 存在单位变换
  $
    T(I, 0): x^mu -> x'^mu = x^mu
  $
- 对于任意一个变换$T(Lambda, a)$，存在逆变换$T(Lambda^(-1), -Lambda^(-1) a)$
  $
    T(Lambda, a) T(Lambda^(-1), -Lambda^(-1) a) = T(I, 0)
  $
- 对两个标安环变换$T(Lambda,a)$和$T(overline(Lambda),overline(a))$，它们的复合变换为
  $
    T(Lambda, a) T(overline(Lambda), overline(a)) = T(Lambda overline(Lambda), Lambda overline(a) + a)
  $
从而构成群结构。
#definition(subname: [非齐次Lorentz群])[
  *非齐次Lorentz群*是指所有非齐次Lorentz变换的集合，记为$"ISO"(1, 3)$。它包括所有保持时空间隔不变的线性变换和位移。非齐次Lorentz群是一个10维Lie群，其中6个维度对应于Lorentz变换（旋转和平移），4个维度对应于平移。非齐次Lorentz群也被称作Poincaré群。
  $
    "ISO"(1, 3) = RR^(1,3) times.r "O"(1, 3)
  $
  #newpara()

  *Lorentz群*是指所有保持时空间隔不变的线性变换的集合（$a = 0$），记为$"O"(1, 3)$。它是非齐次Lorentz群的一个子群，只包含旋转和平移，不包括位移。Lorentz群是一个6维Lie群，其中3个维度对应于空间旋转，3个维度对应于Lorentz boost（相对运动）。
]

#exercise(count: false, subname: [1.1])[
  对非齐次 Lorentz 变换求 $T^(-1)(Lambda,a)$。
]
#solution[
  从 $x'=Lambda x+a$ 出发。先把新原点减掉，再把坐标轴变回去，
  $
    x=Lambda^(-1)(x'-a)
    =Lambda^(-1)x'-Lambda^(-1)a
  $
  由 $Lambda^TT g Lambda=g$ 得 $Lambda^(-1)=g^(-1)Lambda^TT g$，亦即 $(Lambda^(-1))^mu_(" "nu)=g^(mu rho) Lambda^sigma_(" "rho) g_(sigma nu)$。代回去从两边检查，
  $
    Lambda^(-1)(Lambda x+a)-Lambda^(-1)a & =x \
     Lambda(Lambda^(-1)x-Lambda^(-1)a)+a & =x
  $
  因此
  $
    T^(-1)(Lambda,a)=T(Lambda^(-1),-Lambda^(-1)a)
  $
]

#exercise(count: false, subname: [1.2])[
  证明 $T(overline(Lambda),overline(a)) T(Lambda,a)=T(overline(Lambda)Lambda,overline(Lambda)a+overline(a))$。
]
#solution[
  右边的算符先作用。保留两次操作之间的坐标 $x'$，
  $
     x' & =Lambda x+a \
    x'' & =overline(Lambda)x'+overline(a)
          =overline(Lambda)Lambda x+overline(Lambda)a+overline(a)
  $
  比较 $x$ 的系数与常数项即得所求。又有 $(overline(Lambda)Lambda)^TT g(overline(Lambda)Lambda)=Lambda^TT g Lambda=g$，所以线性部分仍为 Lorentz 变换。

  特别地，$T(Lambda,0)T(I,a)T(Lambda,0)^(-1)=T(I,Lambda a)$。先平移再旋转，位移也跟着转。平移构成正规子群，但一般不与转动对易，这正是半直积的含义。
]
#separator
#newpara()
对
$
  Lambda^mu_(" "sigma) Lambda^nu_(" "rho) g_(mu nu) = g_(sigma rho)
$
取行列式
$
  (det Lambda)^2 det g = det g => det Lambda = plus.minus 1
$
以及取00分量
$
  (Lambda^0_(" "0))^2 - sum_(i=1)^3 (Lambda^0_(" "i))^2 = 1 => Lambda^0_(" "0) >= 1 or Lambda^0_(" "0) <= -1
$
- $det Lambda = plus.minus 1$区分四维取向是否保持
- $Lambda^0_(" "0) >= 1 or Lambda^0_(" "0) <= -1$区分未来方向和过去方向是否互换
例如未来指向的单位类时矢量
$
  e_0 = (1, 0, 0, 0)
$
变换后为
$
  e'_0 = Lambda e_0 = (Lambda^0_(" "0), Lambda^1_(" "0), Lambda^2_(" "0), Lambda^3_(" "0))
$
它仍然是单位类时矢量，但时间分量可以为正，也可以为负。

非齐次Lorentz变换被$det Lambda = plus.minus 1$和$Lambda^0_(" "0)$分成四叶
- 正时叶：$det Lambda = 1, Lambda^0_(" "0) >= 1$
  - 该叶形成子群$RR^(1,3) times.r "SO"^+(1, 3)$，其中$"SO"^+(1, 3)$称为*正时正规Lorentz群*，它是非齐次Lorentz群的连通分支
- 正空间叶：$det Lambda = -1, Lambda^0_(" "0) >= 1$
  - 可以看成正时叶的空间反射
    $
      cal(P)^0_(" "0) = 1, cal(P)^i_(" "j) = - delta^i_j
    $
- 负时叶：$det Lambda = 1, Lambda^0_(" "0) <= -1$
  - 可以看成正时叶的时间反演
    $
      cal(T)^0_(" "0) = -1, cal(T)^i_(" "j) = delta^i_j
    $
- 负空间叶：$det Lambda = -1, Lambda^0_(" "0) <= -1$
  - 可以看成正时叶的时间反演和空间反射

四个分支可由 $det Lambda$ 和 $Lambda^0_(" "0)$ 的符号区分。几何时间反演只反转一个坐标，行列式为 $-1$，与空间反射合成才得到 $+1$。上面列表中两个负时分支的代表元应对调。

#exercise(count: false, subname: [1.3])[
  证明 $det Lambda=+1$ 且 $Lambda^0_(" "0)>=1$ 的非齐次 Lorentz 变换形成子群。
]
#solution[
  记这一集合为 $G_0$，$e_0=(1,0,0,0)$。由 Lorentz 条件看矩阵的第零列和第零行，
  $
    (Lambda^0_(" "0))^2-sum_i (Lambda^i_(" "0))^2
    =(Lambda^0_(" "0))^2-sum_i (Lambda^0_(" "i))^2=1
  $
  若 $u$ 是未来类时矢量，$u^0>abs(vb(u))$，用 Cauchy 不等式得
  $
    (Lambda u)^0
    >= Lambda^0_(" "0)u^0
    -sqrt((Lambda^0_(" "0))^2-1) abs(vb(u)) >0
  $
  取 $u=Lambda_2 e_0$，再作用 $Lambda_1$，就有 $(Lambda_1 Lambda_2)^0_(" "0)>0$。它还是单位类时矢量的时间分量，故至少为 $1$。行列式相乘仍为 $+1$。这证明封闭性。

  单位元 $T(I,0)$ 显然在其中。第 1 题给出 $(Lambda^(-1))^0_(" "0)=Lambda^0_(" "0)$ 且逆矩阵的行列式仍为 $+1$。平移量可任取，第 2 题的合成平移量和第 1 题的逆平移量都在 $RR^4$ 内。结合律由映射复合继承。故 $G_0=RR^4 times.r "SO"^+ (1,3)$。
]

#exercise(count: false, subname: [1.4])[
  证明 $det Lambda=-1$、$Lambda^0_(" "0)>=1$ 这一叶是第一叶与空间反射的乘积。
]
#solution[
  记 $cal(P)=op("diag")(1,-1,-1,-1)$，$cal(T)=op("diag")(-1,1,1,1)$。这两者是作用于坐标的矩阵。由 $cal(P)^2=I$，$det cal(P)=-1$ 且 $cal(P)e_0=e_0$，有
  $
    det(Lambda cal(P))=+1, quad
    (Lambda cal(P))^0_(" "0)=Lambda^0_(" "0)>=1
  $
  因此 $T(Lambda cal(P),a) in G_0$，且
  $
    T(Lambda,a)=T(Lambda cal(P),a)T(cal(P),0)
  $
  反过来，第一叶任一元素右乘 $T(cal(P),0)$，行列式变号，时间方向保留，恰在所求的一叶。两边的包含关系都已证明。
]

#exercise(count: false, subname: [1.5])[
  给定 $det Lambda=+1$、$Lambda^0_(" "0)<=-1$，要求写成第一叶与时间反演的乘积。检验并给出分解。
]
#solution[
  $cal(T)e_0=-e_0$，而 $det cal(T)=-1$。所以对任意 $L in "SO"^+ (1,3)$，$L cal(T)$ 的行列式为 $-1$，不能等于题给的 $+1$。仅取 $Lambda=-I$ 就是反例。

  在四维时空，$cal(P) cal(T)=-I$ 的行列式为 $+1$。令 $L=Lambda cal(P)cal(T)=-Lambda$，则 $det L=+1$，$L^0_(" "0)=-Lambda^0_(" "0)>=1$，因而
  $
    T(Lambda,a)=T(L,a)T(cal(P)cal(T),0)
  $
  逆向验算也成立。若保留题目的行列式条件，所需代表元就是 $cal(P)cal(T)$。若要只乘 $cal(T)$，应把行列式改成 $-1$。
]

#exercise(count: false, subname: [1.6])[
  给定 $det Lambda=-1$、$Lambda^0_(" "0)<=-1$，要求写成第一叶与时空联合反射的乘积。检验并给出分解。
]
#solution[
  联合反射的行列式为 $+1$，与题给的符号不符。令 $L=Lambda cal(T)$，则 $det L=(-1)(-1)=+1$，$L^0_(" "0)=-Lambda^0_(" "0)>=1$。利用 $cal(T)^2=I$ 得
  $
    T(Lambda,a)=T(L,a)T(cal(T),0)
  $
  反过来，所有这样的乘积都满足题设的两项条件。四个分支的代表元如下。
  #align(center)[
    #table(
      columns: (1fr, 1.3fr, 1fr, 1.6fr),
      align: center,
      inset: 5pt,
      stroke: .4pt,
      [$det Lambda$], [$Lambda^0_(" "0)$], [代表元], [变换后的 $e_0$],
      [$+1$], [$>=+1$], [$I$], [未来],
      [$-1$], [$>=+1$], [$cal(P)$], [未来],
      [$+1$], [$<=-1$], [$cal(P)cal(T)$], [过去],
      [$-1$], [$<=-1$], [$cal(T)$], [过去],
    )
  ]
  两个离散标记沿连续路径都不能跳变。第一叶的每个元素可分解为平移、连续的标准推进与空间转动，它们都能连续退回单位元。故乘上各代表元所得的四个集合正好是四个连通分支。这里尚未涉及态空间上的反幺正算符。
]

=== Lorentz群的Poincaré代数

在单位变换附近，变换参数可以写为
$
  Lambda^mu_(" "nu) = g^mu_(" "nu) + omega^mu_(" "nu), a^mu = epsilon^mu
$
其中$omega^mu_(" "nu)$是无穷小的反对称矩阵，$epsilon^mu$是无穷小的平移参数。

由于
$
  Lambda^TT g Lambda = g
$
有限制
$
  g_(sigma rho) = g_(mu nu) (g^mu_(" "sigma) + omega^mu_(" "sigma)) (g^nu_(" "rho) + omega^nu_(" "rho)) = g_(sigma rho) + omega_(sigma rho) + omega_(rho sigma) + O(omega^2)
$
从而有反对称性
$
  omega_(sigma rho) = - omega_(rho sigma)\
  w^TT g + g omega = 0
$
它把16个$omega^mu_(" "nu)$约束为6个独立的无穷小参数：
$
  omega^mu_(" "nu) = mat(
    0, kappa_1, kappa_2, kappa_3;
    kappa_1, 0, -theta_3, theta_2;
    kappa_2, theta_3, 0, -theta_1;
    kappa_3, -theta_2, theta_1, 0
  )
$
于是Lorentz代数无穷小坐标变化为
$
  delta x^mu = omega^mu_(" "nu) x^nu\
  delta t = vb(kappa) dot vb(x), delta vb(x) = vb(kappa) t + vb(theta) times vb(x)
$
- 三个代表坐标系之间的空间坐标架相对转动
  $
    omega^i_j tilde epsilon_(i j k) theta^k
  $
  是Euler转角
- 三个代表坐标系之间的相对运动
  $
    omega^0_i = arctan(v^i)
  $
  （实际上是$beta^i$）是快度，它们是Lorentz boost的无穷小参数

由其生成的第一叶的*有限大的变换*
$
  Lambda^mu_(" "nu) = exp(omega)^mu_(" "nu), a^mu = epsilon^mu
$
$omega^mu_(" "nu)$是Lorentz代数的生成元，$epsilon^mu$是平移的生成元。下面证明$e^omega$保持度规，定义一条矩阵路径
$
  Lambda(s) = exp(s omega)
$
考察
$
         M(s) & = Lambda^TT (s) g Lambda(s) \
  dv(M(s), s) & = dv(Lambda^TT (s), s) g Lambda(s) + Lambda^TT (s) g dv(Lambda(s), s) \
              & = Lambda^TT (s) omega^TT g Lambda(s) + Lambda^TT (s) g omega Lambda(s) \
              & = 0
$
从而
$
  G(s) = Lambda^TT (s) g Lambda(s) = G(0) = g
$
这说明
$
  Lambda = exp(omega)
$
#newpara()
对于$t-z$平面的Boost，考虑生成矩阵
$
  B = mat(
    0, 1;
    1, 0,
  ), omega = chi B
$
有
$
  e^(chi B) = I cosh chi + B sinh chi = mat(
    cosh chi, sinh chi;
    sinh chi, cosh chi
  )
$
对应
$
  beta = tanh chi, gamma = cosh chi, gamma beta = sinh chi
$
这就是标准的Lorentz boost矩阵。快度$chi$是纯Boost的无穷小参数。它们是Lorentz代数的生成元。对于同方向 boost
$
  B(chi_2) B(chi_1) = B(chi_1 + chi_2)
$
#newpara()
事实上一个*Lorentz变换*是
- *旋转*
  $
    R(theta) = exp(theta dot J)
  $
  其中$J$是旋转的生成元
- *Boost*
  $
    B(kappa) = exp(kappa dot K)
  $
  其中$K$是Boost的生成元
- *空间反射*
  $
    P = diag(1, -1, -1, -1)
  $
- *时间反演*
  $
    T = diag(-1, 1, 1, 1)
  $
的组合。

在光锥坐标 $x^±=t plus.minus z$ 中，上述推进使 $x^± -> e^(±chi) x^±$。连续作两次同方向推进，伸缩因子相乘，因而快度相加。

=== 态矢量的非齐次Lorentz变换

Hilbert空间中不同参考系观察者对同一个态矢量描述之间的变换
$
  Psi -> U(Lambda,a) Psi
$
其中
$
  U(Lambda,a) = U(T(Lambda,a))
$
是非齐次Lorentz群在态空间的幺正表示。它满足
$
  U(1 + omega, epsilon) = 1 + i/2 omega_(rho sigma) J^(rho sigma) + i epsilon^rho P_rho + O(omega^2, epsilon^2)
$
$U$的幺正性和$omega,rho$为实参数要求$J^(rho sigma)$是Hermite算符，$P_rho$是Hermite算符，它们是Lorentz群的生成元
$
  (J^(rho sigma))^dagger = J^(rho sigma), (P_rho)^dagger = P_rho
$
结合$omega_(sigma rho) = - omega_(rho sigma)$，可以得到
$
  J^(rho sigma) = - J^(sigma rho)
$
#newpara()

*非齐次Lorentz群的Lie代数由$J^(rho sigma), P_rho$生成*
$
  U(e^omega, epsilon) = e^(i/2 omega_(rho sigma) J^(rho sigma) + i epsilon^rho P_rho)
$<text.red>
半直积结构给出Lorentz变换和平移一般不对易，严格地
$
  U(Lambda, a) = U(I, a) U(Lambda, 0) = e^(i epsilon_rho P^rho) e^(i/2 omega_(rho sigma) J^(rho sigma))
$
其中$omega_(rho sigma), epsilon_rho$可以有限大，$J^(rho sigma), P^rho$是生成元在态空间的表示。

Hermite算符$J^(rho sigma)$和$P_rho$在非齐次Lorentz变换下的性质
$
  T^(-1) (Lambda, a) = T(Lambda^(-1), -Lambda^(-1) a)\
  T(overline(Lambda), overline(a)) T(Lambda, a) = T(overline(Lambda) Lambda, overline(Lambda) a + overline(a))
$
$
  U(Lambda, a) U(1+omega, epsilon) U^(-1) (Lambda, a) = U(Lambda (1 + omega) Lambda^(-1), Lambda epsilon - Lambda omega Lambda^(-1) a)
$
考虑$omega, epsilon$的一次
$
  U(Lambda, a) (1/2 omega_(rho sigma) J^(rho sigma) + epsilon_rho P^rho) U^(-1) (Lambda, a)\ = 1/2 (Lambda omega Lambda^(-1))_(mu nu) J^(mu nu) + (Lambda epsilon - Lambda omega Lambda^(-1) a)_mu P^mu
$
比较两边，注意反对称性
$
  J^(rho sigma) = - J^(sigma rho), (Lambda^(-1))^mu_(" "nu) = g^(mu rho) Lambda^sigma_(" "rho) g_(sigma nu)
$
有
$
  U(Lambda, a) J^(rho sigma) U^(-1) (Lambda, a) = Lambda^(" "rho)_(mu) Lambda^(" "sigma)_(nu) (J^(mu nu) + a^mu P^nu - a^nu P^mu)\
  U(Lambda, a) P^rho U^(-1) (Lambda, a) = Lambda^(" "rho)_(mu) P^mu
$<text.red>
- 对齐次Lorentz变换$a = 0$，有$J^(rho sigma)$是二阶张量，$P^rho$是四矢量
  $
            U P^rho U^(-1) & = Lambda^(" "rho)_(mu) P^m \
    U J^(rho sigma) U^(-1) & = Lambda^(" "rho)_(mu) Lambda^(" "sigma)_(nu) J^(mu nu)
  $
- 对平移变换$Lambda^mu_(" "nu) = g^mu_(" "nu)$，有$P^rho$不变1，$J^(rho sigma)$改变；动量不依赖时空原点，而角动量类的量依赖原点。
  $
            U P^rho U^(-1) & = P^rho \
    U J^(rho sigma) U^(-1) & = J^(rho sigma) + a^rho P^sigma - a^sigma P^rho
  $
  写成三维形式就是
  $
    vb(J) -> vb(J) - vb(a) times vb(P), H -> H, vb(P) -> vb(P)
  $
  和经典中的
  $
    vb(r - a) times vb(p) = vb(r) times vb(p) - vb(a) times vb(p)
  $
  是一致的。

#note(subname: [无穷小共轭产生对易子])[
  $
    G = 1/2 omega_(mu nu) J^(mu nu) + epsilon_rho P^rho
  $
  那么
  $
    U = I + i G + O(omega^2, epsilon^2), u^(-1) = I - i G + O(omega^2, epsilon^2)
  $
  对于任意算符$A$
  #text(size: 11.5pt)[$
    U A U^(-1) = (I + i G) A (I - i G) + O(omega^2, epsilon^2) = A + i [G, A] + O(omega^2, epsilon^2)
  $]
  这就是从“群的有限变换”走到“Lie代数的对易子”的标准方法。
]
#newpara()
再把外层的$Lambda$变成无穷小变换
$
  Lambda^mu_nu = g^mu_nu + omega^mu_nu, a^mu = epsilon^mu
$
考察一阶项
$
  i[1/2 omega_(mu nu) J^(mu nu) + epsilon_rho P^rho, J^(rho sigma)] &= omega^(" "rho)_(mu) J^(mu sigma) + omega^(" "sigma)_(nu) J^(rho nu) + epsilon^rho P^sigma - epsilon^sigma P^rho\
  1[1/2 omega_(mu nu) J^(mu nu) + epsilon_rho P^rho, P^rho] &= omega^(" "rho)_(mu) P^mu
$
比较等式两边$omega_(mu nu)$和$epsilon_rho$的系数，得到Poincaré代数的对易关系
$
  i [J^(mu nu), J^(rho sigma)] &= g^(nu rho) J^(mu sigma) - g^(mu rho) J^(nu sigma) - g^(sigma mu) J^(rho nu) + g^(sigma nu) J^(rho mu)\
  i [P^mu, J^(rho sigma)] &= g^(mu rho) P^sigma - g^(mu sigma) P^rho\
  i [P^mu, P^nu] &= 0
$
将$J$的六个分量和$P$的四个分量
$
  vb(J) & = {J^1, J^2, J^3}, = {-J_1, -J_2, -J_3} = {-J^(23), -J^(31), -J^(12)} \
  vb(K) & = {K^1, K^2, K^3} = {-K_1, -K_2, -K_3} = {-J^(01), -J^(02), -J^(03)} \
      H & = P^0 \
  vb(P) & = {P^1, P^2, P^3}
$
其中
- $vb(J)$是通常的角动量算符
- $vb(K)$是推进Boost算符
- $vb(P)$是通常的动量算符
- $H$是通常的能量算符
将这些定义代入四维代数，可以得到对易关系
$
  [J^i, J^j] = i epsilon^(i j k) J^k, [J^i, K^j] = i epsilon^(i j k) K^k, [K^i, K^j] = - i epsilon^(i j k) J^k
$
$
  [J^i, P^j] = i epsilon^(i j k) P^k, [K^i, P^j] = - i delta^(i j) H
$
$
  [J^i, H] = [P^i, H] = [H, H] = 0, [K^i, H] = + i P^i
$
从而
$
  [K^i, H^2 - vb(P)^2] = 0
$
这正是
$
  E^2 - p^2
$
在 boost 下不变的算符版本。

推进会同时改变能量和动量，却不能改变质量。写 $[K^i,H]=i a P^i$、$[K^i,P^j]=i b delta_(i j) H$，就有 $[K^i,H^2-vb(P)^2]=2i(a-b)H P^i$，故 $a=b$。按这里 $K^i=-J^(0 i)$ 的约定，二者均为 $-1$，上面 $[K^i,H]$ 的符号应取负。

#exercise(count: false, subname: [1.7])[
  令 $G=1/2 omega_(mu nu) J^(mu nu)+epsilon_mu P^mu$。从
  $
    i[G,J^(rho sigma)] & =omega_mu^(" "rho) J^(mu sigma)
                         +omega_nu^(" "sigma) J^(rho nu)+epsilon^rho P^sigma-epsilon^sigma P^rho, \
            i[G,P^rho] & =omega_mu^(" "rho) P^mu
  $
  导出 $vb(J), vb(K), vb(P), H$ 间的全部对易关系。题单末两行分别写 $[K^i,P^j]=i H delta_(i j)$ 与 $[K^i,H]=-i P^i$，需一并检验。
]
#solution[

  *一　比较独立参数*

  把 $omega_mu^(" "rho)$ 写成 $omega_(mu nu) g^(nu rho)$。由于 $omega_(mu nu)$ 反对称，+系数 $A^(mu nu)$ 只有反对称部分有贡献，
  $
    omega_(mu nu) A^(mu nu)=1/2 omega_(mu nu)(A^(mu nu)-A^(nu mu))
  $
  分别比较 $omega_(mu nu)/2$ 和 $epsilon_mu$，得到
  $
    i[J^(mu nu),J^(rho sigma)] & = g^(nu rho) J^(mu sigma)-g^(mu rho) J^(nu sigma)
                                 -g^(mu sigma) J^(rho nu)+g^(nu sigma) J^(rho mu) \
         i[P^mu,J^(rho sigma)] & = g^(mu rho) P^sigma-g^(mu sigma)P^rho \
                   [P^mu,P^nu] & =0
  $
  #newpara()
  *二　代入三维生成元*

  沿用正文的 $J^1=-J^(23)$ 及循环置换，$K^i=-J^(0 i)$，$H=P^0$。先选互异的 $1,2,3$，时空非对角度规分量为零，所以
  $
    i[J^1,J^2] & = i[J^(23),J^(31)] =-J^(21)=-J^3 \
    i[J^1,K^2] & = i[J^(23),J^(02)] = J^(03)=-K^3 \
    i[K^1,K^2] & = i[J^(01),J^(02)] =-J^(12)= J^3
  $
  循环置换生成其余非零分量，交换指标变号。$[J^i,K^i]$ 中两组四维指标互不重合，也为零。故
  $
    [J^i,J^j] & =i epsilon_(i j k) J^k, quad [J^i,K^j]=i epsilon_(i j k)K^k,
                quad [K^i,K^j]=-i epsilon_(i j k)J^k
  $
  再用 $i[J^(mu nu),P^rho]=g^(rho nu) P^mu-g^(rho mu)P^nu$，
  $
    i[J^1,P^j] & =-g^(j 3)P^2+g^(j 2)P^3
                 =delta_(j 3) P^2-delta_(j 2)P^3 \
    i[K^i,P^j] & =-g^(j i) H+g^(j 0)P^i=delta_(i j)H \
      i[K^i,H] & =-g^(0 i)H+g^(0 0)P^i=P^i
  $
  纯转动不混合时间分量。合并可得
  $
    [J^i,P^j] & =i epsilon_(i j k) P^k, quad
                [K^i,P^j]=-i delta_(i j)H, quad [K^i,H]=-i P^i \
      [J^i,H] & =[P^i,H]=[P^i,P^j]=[H,H]=0
  $
  #newpara()
  *三　用质量壳检查两个符号*

  由 $[H,P^j]=0$，
  $
    [K^i,H^2-vb(P)^2]
    =-2i H P^i+2i P^i H=0
  $
  对上指标 $P^j$，这两条推进关系必须同号。若定义 $K'^i=+J^(0 i)$，则两者同时改为正号。若把空间动量降为 $P_j=-P^j$，则 $[K^i,P_j]=+i delta_(i j) H$。
]

#exercise(count: false, subname: [1.8])[
  在第 7 题的 $[J,J]$、$[P,J]$、$[P,P]$ 关系中分别加入与所有生成元对易的中心项。证明在四维时空可重新定义生成元，把这些项消去。
]
#solution[
  在一个不可约扇区内中心项是常数乘单位算符。下列等式对每一个独立的中心生成元也逐项成立。用圆括号 $B(X,Y)=[X,Y]/i$ 消掉共同因子，空间指标暂用普通三维记号 $J_i,K_i,P_i$ 表示第 $i$ 个分量，均沿用上一题的上指标符号。

  *一　先使转动子代数具有标准形式*

  写 $B(J_i,J_j)=epsilon_(i j k)J_k+a_(i j)$。三维反对称张量必能写成 $a_(i j)=epsilon_(i j k)a_k$，因为
  $
    a_k=1/2 epsilon_(k i j)a_(i j)
  $
  把 $J_k$ 改成 $J'_k=J_k+a_k$，左边不变，右边成为 $epsilon_(i j k)J'_k$。下文省去撇号。若 $B(J_i,H)=h_i$，则 $J_i,J_j,H$ 的 Jacobi 恒等式
  $
    B(J_i,B(J_j,H))-B(J_j,B(J_i,H))=B(B(J_i,J_j),H)
  $
  给出 $epsilon_(i j k)h_k=0$，因而 $h_k=0$。

  *二　把推进和动量恢复为转动下的矢量*

  对 $X=K$ 和 $X=P$ 分别写 $B(J_i,X_j)=epsilon_(i j k) X_k+b_(i j)$。计算
  $
    B(J_i,B(J_j,X_k))-B(J_j,B(J_i,X_k))=B(B(J_i,J_j),X_k)
  $
  含 $X$ 的部分因通常的转动代数相消。常数部分满足
  $
    epsilon_(j k l)b_(i l)-epsilon_(i k l)b_(j l)=epsilon_(i j l)b_(l k)
  $
  取 $(i,j,k)=(1,2,3)$ 及其循环置换，得到
  $
    b_(11)+b_(22)=b_(33), quad b_(22)+b_(33)=b_(11), quad
    b_(33)+b_(11)=b_(22)
  $
  故三个对角元全为零。取 $k=i$ 且 $i != j$，余下指标为 $l$，得到 $b_(i l)=-b_(l i)$。于是 $b_(i j)=epsilon_(i j k)b_k$。分别改定义 $X'_k=X_k+b_k$，就去掉了 $B(J_i,K_j)$ 和 $B(J_i,P_j)$ 中的全部中心项。

  *三　利用转动对称性限制剩下的项*

  此时带一个 $J$ 的 Jacobi 恒等式说明 $B(X,Y)$ 必须按两个输入的转动规律变换。中心项本身在转动下不变，所以它的系数只能是不变张量。具体地，对 $B(X_i,H)$ 的余项 $c_i$ 及 $B(X_i,Y_j)$ 的余项 $d_(i j)$ 有
  $
    epsilon_(l i k)c_k=0, quad
    epsilon_(l i k)d_(k j)+epsilon_(l j k)d_(i k)=0
  $
  第一式给 $c=0$。第二式表示 $R d R^TT=d$。分别绕三根轴转 $pi$ 迫使非对角元为零，再转 $pi/2$ 迫使三个对角元相等。故 $d_(i j)=d delta_(i j)$。

  - $B(K_i,H)$ 与 $B(P_i,H)$ 都没有剩余常矢量。
  - $B(K_i,K_j)$ 与 $B(P_i,P_j)$ 在 $i,j$ 下反对称，故不能含 $delta_(i j)$ 项。
  - $B(K_i,P_j)$ 只可能是 $-delta_(i j)H+d delta_(i j)$。最后令 $H'=H-d$，它便等于 $-delta_(i j)H'$。

  这样所有中心项都已消去。对生成元加常数只会给有限变换增添整体相位。这里处理的是无穷小代数，半整数自旋在 $2 pi$ 转动下的负号仍须用覆盖群解释。
]

#separator

我们现在寻找*由生成元构成、却不随参考系和原点变化的量*。角动量依赖原点，纯平移会使
$
  J^(rho sigma) -> J^(rho sigma) + a^rho P^sigma - a^sigma P^rho
$
所以不能直接把所有$J^(rho sigma)$分量当成粒子的内禀标签。一种构造思路是：再与动量收缩，并做全反对称化，使原点相关的$a P$项自动消失。经典力学就有
$
  vb(J)' =vb(J) - vb(a) times vb(P)
$
但
$
  vb(P) dot vb(J)' = vb(P) dot vb(J)
$
将总角动量分成整体运动与内部运动：
$
  vb(J) = vb(R) times vb(P) + vb(S)
$
其中$vb(R)$是质心位置，$vb(S)$是内禀角动量。于是
$
  vb(P) dot vb(J) = vb(P) dot vb(S)
$
这就给出*Pauli-Lubanski 算符*
#definition(subname: [Pauli-Lubanski 算符])[
  Pauli-Lubanski 算符是
  $
    W^mu = 1/2 epsilon^(mu nu rho sigma) P_nu J_(rho sigma)
  $
]
有
$
  W^0 = P_1 J_(2 3) + P_2 J_(3 1) + P_3 J_(1 2) = vb(P) dot vb(J)\
$
于经典对应，以及
$
  W^1 = - P_0 J_(2 3) + P_2 J_(0 3) - P_3 J_(0 2) = P^0 J^1 + P^2 K^3 - P^3 K^2\
  W^2 = - P_0 J_(3 1) + P_3 J_(0 1) - P_1 J_(0 3) = P^0 J^2 + P^3 K^1 - P^1 K^3\
  W^3 = - P_0 J_(1 2) + P_1 J_(0 2) - P_2 J_(0 1) = P^0 J^3 + P^1 K^2 - P^2 K^1
$
即
$
  vb(W) = P^0 vb(J) + vb(P) times vb(K)
$
因此
$
  i[W^mu, J^(rho sigma)] = g^(mu rho) W^sigma - g^(mu sigma) W^rho\
$
$
  [P^mu, W^nu] = 0
$
即$W^mu$不依赖于时空原点的选择。以及
$
  P_mu W^mu = 0
$
在$P_mu W^mu = 0$意味着$W^mu$在Minkowski意义下与四动量正交。$W^mu$也按四矢量变换
$
  W^mu -> Lambda^mu_(" "nu) W^nu
$
单个没有内部自旋的经典质点的$W^mu = 0$，而有内部自旋的质点$W^mu != 0$。因此$W^mu$可以用来标记粒子的自旋。
#newpara()

*Casimir算符*是与这个对称群的所有生成元都对易的算符，即进行任何这类对称变换，都不会改变 Casimir 的本征值。
$
  [C, P^mu] = [C, J^(rho sigma)] = 0
$
其中两个是
$
  P^mu P_mu, W^mu W_mu
$
即
$
  P^mu P_mu = H^2 - vb(P)^2 = M^2, W^mu W_mu = (W^0)^2 - vb(W)^2
$
因此，它们适合用来标记“不会因为换参考系而变成另一种”的物理属性。这里它们分别通向*质量和自旋*。

总角动量随原点改变。把它同四动量作反对称收缩，平移引起的轨道部分消失。在有质量粒子的静止系，Pauli–Lubanski 矢量的空间部分便只含自旋，$P^2$ 和 $W^2$ 因而可分别用来区分质量和自旋。

== 单粒子态按非齐次Lorentz变换和内部对称性分类

=== 单粒子态

非齐次Lorentz变换（至少是其第一叶）和某些可能的内部对称性变换是量子力学态空间应该具有的对称性。

这些对称性将物理态按其在非齐次Lorentz变换下的行为分类，此分类可以用来确定在非齐次Lorentz变换和内部对称性变换下哪些态在是可以相互转化的，那些不能*将单粒子态定义为一组算符的本征态*。

同一种粒子处于不同动量、不同自旋取向的状态，它们通常不应该仅仅因为运动状态不同，就被称为不同种类的粒子。所以需要区分：粒子的种类和粒子状态。粒子的种类是由Casimir算符的本征值来标记的，而粒子状态则是由能量动量和自旋等其他量子数来标记的。

能量和动量算符之间是相互对易的。而且由于时空对称性与内部对称性之间应该是没有关系的，它导致能量和动量算符应该与内部对称性变换的生成元算符$Q_a$对易。

#exercise(count: false, subname: [1.10])[
  证明内部对称性生成元 $Q_a$ 与 $P^rho,J^(rho sigma)$ 对易。
]
#solution[
  先说明“内部”的含义。这里取与 Poincaré 作用独立的连续内部对称性，保持时空坐标不变，并在具有相同质量和自旋的多重态上作用。把内部指标写成 $r$，
  $
       V(theta) Psi_(p,sigma,r) & =sum_s D_(s r)(theta) Psi_(p,sigma,s) \
    U(Lambda,a) Psi_(p,sigma,r) & =sum_tau A_(tau sigma)(Lambda,a,p) Psi_(Lambda p,tau,r)
  $
  第一式的 $D$ 不依赖 $p,sigma$，第二式的 $A$ 不依赖 $r$。因此两种次序都得到 $sum_(s,tau) D_(s r) A_(tau sigma) Psi_(Lambda p,tau,s)$，从而 $U V=V U$。取 $V=1+i theta^a Q_a+ dots$，先比较 $theta^a$ 一次项，再展开 $U$，有
  $
    U Q_a U^(-1)=Q_a
    quad ==> quad
    [P^rho,Q_a]=[J^(rho sigma),Q_a]=0.
  $
  多粒子态上逐个因子相同。这里使用了内部变换与时空作用相互独立的前提。单凭 $[H,Q_a]=0$ 不能推出全部结论，例如角动量也可以守恒，却会旋转动量。
]

#separator

一般说生成元算符$Q_a$之间不一定相互对易，我们考虑它其中的一个相互对易的子部分$Q_overline(a)$它们和能量动量算符之间可以有共同本征态。我们将单粒子态定义为它们的本征态$Psi_(p,sigma)$
$
  P^mu Psi_(p, sigma) = p^mu Psi_(p, sigma)\
  Q_overline(a) Psi_(p, sigma) = q_overline(a) Psi_(p, sigma)
$
其中$p^mu$和$q_overline(a)$是能量动量和内部对称性生成元的本征值，$sigma$是其他的量子数。我们称$p^mu$为四动量，$q_overline(a)$为内部对称性量子数。

*我们把$sigma$取纯分立值的态定义为单粒子态。*

#definition(subname: [单粒子态])[
  *单粒子态*是能量动量算符和内部对称性生成元的本征态
  $
    P^mu Psi_(p, sigma) = p^mu Psi_(p, sigma)\
    Q_overline(a) Psi_(p, sigma) = q_overline(a) Psi_(p, sigma)
  $
  其中$p^mu$和$q_overline(a)$是能量动量和内部对称性生成元的本征值，$sigma$是其他的量子数。我们称$p^mu$为四动量，$q_overline(a)$为内部对称性量子数。
]

#note(subname: [为什么单粒子态要选为能动量算符的本征态？])[
  - 能量本征态
    - 因为能量算符控制体系的演化
      - 对于不含时的Hamiltonian，在Schrödinger绘景下，本征态矢量随时间演化的规律是
        $
          ket(Psi(t)) = e^(- i H t) ket(Psi(0)) = e^(- i E t) ket(Psi(0))
        $
        只是一个相位因子
    - 单粒子态的能量本征值不随时间变化
    - 本征态随时间演化的效应只是一个相角
    - 这就是所谓的定态
  - 为什么选动量本征态
    - 不同参考系会把能量与动量混合
      $
        E' = gamma (E - beta p_z), p'_z = gamma (p_z - beta E)
      $
      把完整四动量一起用作标签，才能让参考系变换的规则保持清楚
    - 动量标记的引入使得单粒子态成为有方向的态！
]

=== 时空平移

纯时空平移变换$U(1, a)$是可以连续变形到单位变换的变换。它只能是幺正算符，不可能是反幺正算符。
$
  U(e^omega, epsilon) = e^(i/2 omega_(rho sigma) J^(rho sigma) + i epsilon^rho P_rho)
$
在纯时空平移下
$
  U(1, a) Psi_(p, sigma) = e^(i a^mu P_mu) Psi_(p, sigma) = e^(i a^mu p_mu) Psi_(p, sigma)
$<text.red>
其中$e^(i a^mu P_mu)$是时空平移的幺正算符，$e^(i a^mu p_mu)$是其在动量表象下的表示。物理意义是平面波的相位随时空平移而改变。

Casimir算符
$
  P^mu P_mu Psi_(p, sigma) = p^mu p_mu Psi_(p, sigma) = M^2 Psi_(p, sigma)
$
质量参数$M^2$在这里是作为Lorentz群的Casimir算符$P^2$的本征值。它是一个标量，和参考系无关。我们称*$M^2$为单粒子态的质量平方*，这是质壳条件中的$M$。


=== 时空转动与动量类

纯时空转动变换$U(Lambda, 0)$是可以连续变形到单位变换的变换。它只能是幺正算符，不可能是反幺正算符。

定义由$Lambda$和$a^mu = 0$导致的纯时空转动变换算符为$U(Lambda) = U(Lambda, 0)$。它是幺正算符，满足
$
  U(Lambda, a) P^rho U^(-1) (Lambda, a) = Lambda^("  "rho)_(mu) P^mu
$
在纯时空转动变换下
#text(size: 11.5pt)[$
  P^mu U(Lambda) Psi_(p, sigma) &= U(Lambda) (U^(-1) (Lambda) P^mu U(Lambda)) Psi_(p, sigma) = U(Lambda) (U(Lambda)^(-1) P^mu U(Lambda)) Psi_(p, sigma)\
  &= U(Lambda) (Lambda^(-1mu)_(rho) P^rho) Psi_(p, sigma) = Lambda^(mu)_(" "rho) p^(rho) U(Lambda) Psi_(p, sigma)
$]
从而$U(Lambda) Psi_(p, sigma)$是四动量$P^mu$的本征值为$Lambda p$的态，这也说明单粒子态有运动的方向。一般写作
$
  U(Lambda) Psi_(p, sigma) = sum_(sigma') C_(sigma' sigma)(Lambda, p) Psi_(Lambda p, sigma')
$<text.red>
#newpara()
==== 参考动量与小群

给定一个四动量$k^mu$，考虑所有能由Lorentz变换得到的动量
$
  cal(O)_k = {Lambda k | Lambda in "SO"^+(1, 3)}
$
称为Lorentz轨道。它是一个三维流形，称为*动量类*。不同的动量类之间不能通过Lorentz变换相联系。在固有正时Lorentz变换下，正能量与负能量的类时、类光动量分属不同轨道。

于是我们可以把*单粒子态按动量进行分类*：$p^2 = g_(mu nu) p^mu p^nu$和$p^0$的符号(当$p^2≥0$时)在Lorentz变换下是不变的，并且任何两个具有同样的$p^2$值和$p^0$符号(当$p^2≥0$时)的动量一定可以通过某个Lorentz变换相联系，*可用这两个非齐次Lorentz变换的不变量的取值标记不同的动量类*
- $p^2 = M^2 > 0, p^0 > 0$：有质量的正能态
- $p^2 = M^2 > 0, p^0 < 0$：有质量的负能态
- $p^2 = 0, p^0 > 0$：无质量的正能态
- $p^2 = 0, p^0 < 0$：无质量的负能态
- $p^2 = - N^2 < 0$：虚质量态
- $p^mu = 0$：真空态

#exercise(count: false, subname: [1.9])[
  证明 $p^2=g_(mu nu)p^mu p^nu$ 及 $p^0$ 的符号在 Lorentz 变换下不变，并证明具有相同 $p^2$ 和能量符号的动量能相互变换。指出成立的范围。
]
#solution[
  对任意 Lorentz 变换有 $(Lambda p)^2=p^TT Lambda^TT g Lambda p=p^2$。以下对时空取向保持的连通群讨论轨道。对任意非零的未来类时或类光动量，$p^0>=abs(vb(p))$ 且 $p^0>0$。沿用第 3 题的估计，
  $
    (Lambda p)^0 >=
    [Lambda^0_(" "0)-sqrt((Lambda^0_(" "0))^2-1)]p^0>0
  $
  过去指向的情况用 $-p$ 即得。若允许几何时间反射，能量分量可以变号。

  *把每一类都变回同一参考动量*

  先旋转使 $vb(p)=(0,0,r)$，再用
  $
    p'^0=gamma(p^0-v r), quad p'^3=gamma(r-v p^0), quad
    gamma=(1-v^2)^(-1/2)
  $
  + *类时*　取 $v=r/p^0$，有 $abs(v)<1$。结果为 $(op("sgn")(p^0)M,0,0,0)$，其中 $M=sqrt(p^2)$。
  + *非零类光*　对正能态 $r=p^0$，变换后 $p'^0=p'^3=e^(-chi)r$，$v=tanh chi$。取 $chi=ln(r/kappa)$ 即得 $(kappa,0,0,kappa)$。负能态对 $-p$ 用同一构造。
  + *类空*　取 $v=p^0/r$ 得 $(0,0,0,sqrt(-p^2))$。穿过这个速度时能量变号。因此同一负 $p^2$ 只有一条轨道，能量符号没有分类作用。
  + *零矢量*　线性变换总把零映到零。它与非零光锥分开。

  若 $L_p k=p$、$L_q k=q$，则 $q=L_q L_p^(-1)p$。这同时给出变换的存在性及构造。
]

#separator

每类动量中引入基本参考动量$k^mu$，使这类动量中任意动量都可以由此参考动量通过某个Lorentz变换得到
$
  p^mu = L^mu_(" "nu) k^nu
$
*$L^mu_(" "nu)$*是一个Lorentz变换矩阵，它将参考动量$k^mu$变换为任意动量$p^mu$。不同的动量类对应不同的基本参考动量$k^mu$，从而可以用这些参考动量来标记单粒子态的不同种类。
- $p^2 = M^2 > 0, p^0 > 0$：$k^mu = (M, 0, 0, 0)$
- $p^2 = M^2 > 0, p^0 < 0$：$k^mu = (-M, 0, 0, 0)$
- $p^2 = 0, p^0 > 0$：$k^mu = (kappa, 0, 0, kappa)$ $kappa$是频率
- $p^2 = 0, p^0 < 0$：$k^mu = (-kappa, 0, 0, -kappa)$
- $p^2 = - N^2 < 0$：$k^mu = (0, 0, 0, N)$
- $p^mu = 0$：$k^mu = (0, 0, 0, 0)$

#definition(subname: [基本参考动量])[
  对于每类动量，选取一个基本参考动量$k^mu$，使这类动量中任意动量都可以由此参考动量通过某个Lorentz变换得到
  $
    p^mu = L^mu_(" "nu) k^nu
  $
  不同的动量类对应不同的基本参考动量$k^mu$，从而可以用这些参考动量来标记单粒子态的不同种类。
]

对每种$k^mu$，研究使它不变的子Lorentz变换的集合
$
  W^mu_("  "nu) k^nu = k^mu
$
的$W$形成群
- 存在单位变换$I$，使得$I k = k$
- 对于任意一个变换$W$，存在逆变换$W^(-1)$，使得$W^(-1) W k = k$
- 对两个变换$W_1$和$W_2$，它们的复合变换$W_1 W_2$也使得$W_1 W_2 k = k$
这个群称为*稳定子群*，它是Lorentz群的一个子群。
#definition(subname: [Little Group W])[
  对于不同类的基本参考动量$k^mu$，使得$k^mu$不变的Lorentz变换的集合称为*Little Group W*。它是Lorentz群的一个子群。Little Group W的结构决定了单粒子态的自旋和极化等内部自由度。
]

动量轨道给出换参考系后可能得到的全部动量。固定其中一个参考动量 $k$ 后，小群还可以混合同一动量下的自旋态。例如在静止系中，空间转动保持四动量不变，却能改变自旋的方向。

不同$k^mu$对应的$W$变换不一定一样，它主要由参考动量为零的分量张开的空间决定
- $p^2 = M^2 > 0, p^0 > 0$：产生3个空间坐标之间的所有转动变换和空间反射变换
  - 描述它的连续对称性是$"SO"(3)$
    $
      W^mu_("  "nu) k^nu = k^mu
    $
    由于$k$只有第零分量非零
    $
      M W^mu_0 = M delta^mu_0 => W^0_0 = 1, W^i_0 = 0
    $
    但其他元素也不是任意的，还要满足Lorentz条件
    $
      W^TT g W = g
    $
    这个等式的$0j$分量
    $
      g_(mu nu) W^mu_(" "0) W^nu_(" "j) = g_(0 j) = 0 => W^0_(" "j) = 0
    $
    从而
    $
      W = mat(
        1, 0;
        0, R
      )
    $
    空间部分的度规条件
    $
      R^TT R = I
    $
    限定在固有Lorentz变换下，$det R = 1$，从而$R in "SO"(3)$。这就是旋转群。
- $p^2 = M^2 > 0, p^0 < 0$：产生3个空间坐标之间的所有转动变换和空间反射变换
  - 描述它的连续对称性是$"SO"(3)$
- $p^2 = 0, p^0 > 0$：产生2个空间坐标之间的所有转动变换（包括空间反射变换），以及2个平移变换
  - 描述它的连续对称性是$"ISO"(2)$
- $p^2 = 0, p^0 < 0$：产生2个空间坐标之间的所有转动变换（包括空间反射变换），以及2个平移变换
  - 描述它的连续对称性是$"ISO"(2)$
- $p^2 = - N^2 < 0$：产生2个空间坐标和1个时间坐标之间的所有转动变换（包括空间反射变换）
  - 描述它的连续对称性是$"SO"(2,1)$
- $p^mu = 0$：产生3个空间坐标和1个时间坐标之间的所有转动变换（包括空间反射变换）
  - 描述它的连续对称性是$"SO"(3,1)$即Lorentz群本身

==== 单粒子态的Lorentz变换

刚才说明*单粒子态按动量进行分类*
$
  P^mu U(Lambda) Psi_(p, sigma) = Lambda^(mu)_(" "rho) p^rho U(Lambda) Psi_(p, sigma)
$
$U(Λ) Psi_(p,sigma)$是动量为$Λ p$的态，此类态可用不同的下标$sigma'$来标记
$
  U(Lambda) Psi_(p, sigma) = sum_(sigma') C_(sigma' sigma) (Lambda, p) Psi_(Lambda p, sigma')
$
其中$C_(sigma' sigma) (Lambda, p)$是变换矩阵，下面研究它的结构。

#theorem(subname: [单粒子态的Lorentz变换])[
  单粒子态$Psi_(p, sigma)$在Lorentz变换下的变换规律为
  $
    U(Lambda) Psi_(p, sigma) = sum_(sigma') C_(sigma' sigma) (Lambda, p) Psi_(Lambda p, sigma')
  $<text.red>
  其中$U(Lambda)$是Lorentz变换的幺正算符，$C_(sigma' sigma) (Lambda, p)$是变换矩阵，它的结构由Little Group W决定。对于不同的动量类，Little Group W不同，从而$C_(sigma' sigma) (Lambda, p)$的结构也不同。
]

#newpara()

先研究$Psi_(p, sigma)$对$sigma$的依赖结构，对固定不求和的$sigma$
#text(size: 0.97em)[$
  braket(Psi_(k, sigma), Psi_(k', sigma)) delta_(sigma sigma') &= braket(U(L(p)) Psi_(k, sigma), U(L(p)) Psi_(k', sigma'))\
  &= braket(sum_(sigma_1) C_(sigma_1 sigma) (L(p), k) Psi_(p, sigma_1), sum_(sigma'_1) C_(sigma'_1 sigma') (L(p), k') Psi_(p', sigma'_1))\
$]
其中
$
  p = L(p) k, p' = L(p) k'
$
则有
$
  braket(Psi_(p, sigma), Psi_(p', sigma)) delta_(sigma sigma') &= sum_(sigma_1) C^*_(sigma_1 sigma) (L(p), k) C_(sigma_1 sigma') (L(p), k') braket(Psi_(p, sigma_1), Psi_(p', sigma_1))\
$
其中
$
  braket(Psi_(p, sigma_1), Psi_(p', sigma'_1)) = delta_(sigma_1 sigma'_1) delta^3 (vb(p) - vb(p'))\
$
但$delta^3 (vb(p) - vb(p'))$不是Lorentz不变的，在积分中会给出一个因子
$
  dd(vb(p)') = dd(vb(p)) jacobianmatrix(vb(p)'; vb(p), delim: "|") =^"z boost" gamma(1 + beta p_z/p^0) dd(vb(p)) = p'^0/p^0 dd(vb(p))\
  delta^3 (vb(p) - vb(p')) = k^0/p^0 delta^3 (vb(k) - vb(k'))
$
从而
$
  braket(Psi_(p, sigma), Psi_(p', sigma)) delta_(sigma sigma') &= braket(Psi_(k, sigma), Psi_(k', sigma)) k^0/p^0 sum_sigma_1 C^*_(sigma_1 sigma) (L(p), k) C_(sigma_1 sigma') (L(p), k') \
$
上式成立是因为归一化条件，对比两侧的系数就给出$C$矩阵的幺正性
$
  C^dagger (L(p), k) C(L(p), k') = p^0/k^0 I
$
可以把$C$矩阵对角化为$lambda$
$
  C(L(p), k) = sqrt(p^0/k^0) S lambda S^(-1), lambda^dagger lambda = I
$
从而
$
  U(Lambda) Psi_(p, sigma) &= sum_(sigma') C_(sigma' sigma) (Lambda, p) Psi_(Lambda p, sigma')\
  U(Lambda) sum_sigma_1 Psi_(p, sigma_1) S_(sigma_1 sigma) &= sum_(sigma') C_(sigma' sigma) (Lambda, p) sum_sigma_1 S_(sigma_1 sigma) Psi_(Lambda p, sigma') \
  &= sum_sigma' (S^(-1) C(Lambda, p) S)_(sigma_1 sigma) S_(sigma' sigma_1) Psi_(Lambda p, sigma') \
$
对每个动量$vb(p)$，我们希望可以重新选择$sigma$的基底，吸收那个幺正矩阵
$
  Psi_(p, sigma) -> sum_(sigma_1) S_(sigma_1 sigma) Psi_(p, sigma_1)\
  C(Lambda, p) -> S^(-1) C(Lambda, p) S
$
这样就可以把$C(Lambda, p)$矩阵对角化为$lambda$，并且在新的基上
$
      U(Lambda) Psi_(p, sigma) & = sum_(sigma') C_(sigma' sigma) (Lambda, p) Psi_(Lambda p, sigma') \
  C_(sigma' sigma) (Lambda, p) & = sqrt(p^0/k^0) lambda_(sigma) delta_(sigma' sigma), abs(lambda_(sigma)) = 1 \
$
我们就约定*用参考动量态定义一般动量态*
$
  U(L(p)) Psi_(k, sigma) &= sum_sigma' C_(sigma' sigma) (L(p), k) Psi_(p, sigma') = lambda_sigma sqrt(p^0/k^0) Psi_(p, sigma) \
$
注意到$abs(lambda_sigma)=1$，我们可以重新选择相角
$
  Psi_(k, sigma) -> Psi_(k, sigma)/lambda_sigma
$
做完所有以上的约定，就有*用参考动量态定义一般动量态的约定*
$
  Psi_(p,sigma) = sqrt(k^0/p^0) U(L(p)) Psi_(k, sigma) = N(p) U(L(p)) Psi_(k, sigma) \
$ <text.red>
这是$C_(sigma' sigma) (L(p), k)$矩阵的结构。$N(p)$是一个归一化因子，它可以通过选择态的归一化来确定。

#theorem(subname: [单粒子态的一般动量态的定义])[
  对于每个动量类，选取一个参考动量$k^mu$，对于任意动量$p^mu$，选取一个Lorentz变换$L(p)$使得
  $
    p^mu = L^mu_(" "nu) k^nu
  $
  定义一般动量态为
  $
    Psi_(p,sigma) = sqrt(k^0/p^0) U(L(p)) Psi_(k, sigma) = N(p) U(L(p)) Psi_(k, sigma)
  $<text.red>
]
#newpara()

在纯时空转动变换下
#text(size: 11.5pt)[$
  U(Lambda) Psi_(p, sigma) = N(p) U(Lambda L(p)) Psi_(k, sigma) = N(p) U(L(Lambda p)) U(L^(-1)(Lambda p)Lambda L(p)) Psi_(k, sigma)
$]
$L^(-1)(Lambda p)Lambda L(p)$作用在参考动量$k^mu$上不改变其值
$
  (L^(-1)(Lambda p)Lambda L(p))^mu_(" "nu) k^nu = (L^(-1) (Lambda p) Lambda L(p) k)^mu = k^mu
$
$L^(-1)(Lambda p)Lambda L(p)$使得参考动量$k$不变的Lorentz变换$W$，从而
$
  W(Lambda, p) = L^(-1) (Lambda p) Lambda L(p)
$ <text.red>
是使参考动量$k$保持不变的Lorentz变换。它是Little Group W的一个元素。于是
$
  U(W) Psi_(k, sigma) = sum_(sigma') D_(sigma' sigma) (W, k) Psi_(k, sigma')\
$<text.red>
#theorem(subname: [小群$W$的表示])[
  使得参考动量$k$不变的Lorentz变换$W$可以写成
  $
    W(Lambda, p) = L^(-1) (Lambda p) Lambda L(p)
  $
  即
  $
    L^(-1)(Lambda p)Lambda L(p) k = k
  $
  其中$L$是把参考动量$k$变换为任意动量$p$的Lorentz变换。
]

#exercise(count: false, subname: [1.11])[
  对保持 $k$ 不变的 $W,overline(W)$，证明
  $
    D_(sigma' sigma)(overline(W) W)
    =sum_tau D_(sigma' tau)(overline(W))D_(tau sigma)(W)
  $
]

#solution[
  在覆盖群上选用普通表示。因 $W k=overline(W)k=k$，两次变换之间只须对自旋或螺旋度标签求和，
  $
    U(overline(W))U(W) Psi_(k,sigma) & =sum_tau D_(tau sigma)(W) U(overline(W)) Psi_(k,tau) \
                                     & =sum_(sigma',tau) D_(sigma' tau)(overline(W)) D_(tau sigma)(W) Psi_(k,sigma')
  $
  左边等于 $U(overline(W) W) Psi_(k,sigma)$。对相同的参考态基比较系数即得。若直接在转动群上处理半整数自旋而没有指定提升，乘法可能还差整体相位。
]

#separator

因此Lorentz变换为
$
  U(Lambda) Psi_(p, sigma) &= N(p) U(L(Lambda p)) U(W(Lambda, p)) Psi_(k, sigma) = N(p) U(L(Lambda p)) sum_(sigma') D_(sigma' sigma) (W(Lambda, p)) Psi_(k, sigma')\
  &= (N(p) / N(Lambda p)) sum_(sigma') D_(sigma' sigma) (W(Lambda, p), k) Psi_(Lambda p, sigma')
$<text.red>

这意味着$C_(sigma' sigma) (Lambda, p)$矩阵的结构由Little Group W的表示$D_(sigma' sigma) (W(Lambda, p), k)$和$N(p)$的选择决定。$N(p)$是一个归一化因子，它可以通过选择态的归一化来确定。

#theorem(subname: [$C(Lambda,p)$可以化成小群表示])[
  $C(Lambda, p)$矩阵可以化成Little Group W的表示$D_(sigma' sigma) (W(Lambda, p), k)$和归一化因子$N(p)$的乘积
  $
    C_(sigma' sigma) (Lambda, p) = (N(p) / N(Lambda p)) D_(sigma' sigma) (W(Lambda, p), k)
  $<text.red>
]

#exercise(count: false, subname: [1.12])[
  设参考态满足 $braket(Psi_(k',sigma'), Psi_(k,sigma))=delta^3 (vb(k)'-vb(k))delta_(sigma' sigma)$。证明取 $Psi_(p,sigma)=N(p) U(L(p)) Psi_(k,sigma)$、$N(p)=sqrt(k^0/p^0)$ 时，所有正能单粒子态都有同样的三维 $delta$ 归一化。
]
#solution[

  *一　求壳上体积元的 Jacobian*

  正能壳上的四维不变积分给出
  $
    dd(p, 4) theta(p^0) delta(p^2-M^2)
    = (dd(p, 3))/(2 E_p), quad
    abs(det((partial vb(p))/(partial vb(k))))=p^0/k^0
  $
  这里求导时对邻近动量使用*同一个*固定 Lorentz 变换 $L$。取 $p=L k$，$k'=L^(-1)p'$。由变量替换
  $
    delta^3 (vb(k)'-vb(k))=(p^0)/(k^0) delta^3 (vb(p)'-vb(p))
  $
  #newpara()
  *二　将两端一起变回参考系*

  固定 $L=L(p)$，对 $p'$ 附近的自旋基先用同一个 $U(L)$ 输运。在 $p'=p$ 处它与标准基一致。若别处改用 $L(p')$，两组基差一个随动量变化的小群幺正矩阵，在 $delta$ 函数的支集上该矩阵为单位矩阵。于是
  $
    braket(Psi_(p',sigma'), Psi_(p,sigma)) & =N(p')^* N(p) delta^3 (vb(k)'-vb(k))delta_(sigma' sigma) \
                                           & =abs(N(p))^2 (p^0)/(k^0) delta^3 (vb(p)'-vb(p))delta_(sigma' sigma)
  $
  取正实的 $N(p)=sqrt(k^0/p^0)$ 正好消掉 Jacobian。连续谱的等式按波包理解，不能把两个不同动量的变换直接当作互逆，也无需给 $delta^3 (0)$ 赋数值。

  相应地，$U(Lambda)$ 作用于归一化的动量态时，外面出现
  $
    N(p)/N(Lambda p)=sqrt((Lambda p)^0/p^0)
  $
  这两个平方根互相呼应。把基矢改成 $sqrt(2E_p) Psi_(p,sigma)$ 就得到常见的协变归一化。
]

#exercise(count: false, subname: [1.13])[
  从参考态的正交归一条件和 $U(W)Psi_(k,sigma)=sum_tau D_(tau sigma)(W)Psi_(k,tau)$ 出发，证明 $D^dagger (W)=D^(-1)(W)$。
]
#solution[
  取与恒等元连通的小群元素。由 $U(W)$ 幺正，同时变换内积两端，
  $
    braket(Psi_(k',sigma'), Psi_(k,sigma)) & =braket(U(W)Psi_(k',sigma'), U(W)Psi_(k,sigma)) \
                                           & = delta^3 (vb(k)'-vb(k))sum_tau
                                             D_(tau sigma')(W)^* D_(tau sigma)(W)
  $
  第二行按分布的系数比较。因为 $W k=k$，第 12 题的 Jacobian 在 $k$ 处为一。也可用同一个窄波包归一化后取极限。由此
  $
    (D^dagger D)_(sigma' sigma)=delta_(sigma' sigma)
  $
  第 11 题又给出 $D(W^(-1))D(W)=D(I)=I$，所以 $D^dagger (W)=D(W^(-1))=D^(-1)(W)$。注意动量表象中保概率的 $D(W)$ 与第二章在场分量上作用的有限维 Lorentz 矩阵所作用的空间不同。
]

#separator

最终得到*单粒子态在时空转动和时空平移联合变换下的行为*：
- 时空转动
  $
    U(Lambda, 0) Psi_(p, sigma) = sqrt((Lambda p)^0 / p^0) sum_(sigma') D_(sigma' sigma) (W(Lambda, p), k) Psi_(Lambda p, sigma')
  $<text.red>
- 时空平移
  $
    U(1, a) Psi_(p, sigma) = e^(i a_mu p^mu) Psi_(p, sigma)
  $<text.red>
- 时空转动和时空平移联合变换
  $
    T(overline(Lambda), overline(a)) T(Lambda, a) = T(overline(Lambda) Lambda, overline(Lambda) a + overline(a))
  $
  $
    U(Lambda, a) Psi_(p, sigma) &= U(1, a) U(Lambda, 0) Psi_(p, sigma) = sqrt((Lambda p)^0 / p^0) sum_(sigma') D_(sigma' sigma) (W(Lambda, p), k) U(1, a) Psi_(Lambda p, sigma')\
    &= sqrt((Lambda p)^0 / p^0) sum_(sigma') D_(sigma' sigma) (W(Lambda, p), k) e^(i a_mu (Lambda p)^mu) Psi_(Lambda p, sigma')
  $<text.red>
  动量标签变成了$Lambda p$，非动量标签一般会发生混合，平移作用在变换后的态上，给出相位 $e^(i a_mu (Lambda p)^mu)$，而平方根因子$sqrt((Lambda p)^0 / p^0)$是Lorentz变换的效应，它不是一种新的“自旋效应”。

我们下面不讨论
- 负能态：在物理上至今尚未发现实际与对应的正能态具有类似的性质
- 虚质量态：至今尚未发现；重新选择真空使其消失，只有一维tachyon 和无穷维么正表示
- 真空态：$Psi_0 = Psi_(p = 0)$要求唯一，只有一维恒等和角动量非零的无穷维spurion幺正表示。
所以我们只讨论有质量和无质量的正能量态。

角动量的$z$分量和能量及动量算符作用到能生成这样态的参考动量本征态$Psi_(k,sigma)$上相互对易
$
  [J^i, P^j] = i epsilon^(i j k) P^k, [J^i, H] = [P^i, H] = [H, H] = 0
$
我们就选取参考动量的本征态$Psi_(k,sigma)$为$J^3$的本征态
$
  J^3 Psi_(k, sigma) = sigma Psi_(k, sigma)
$
其中$sigma$是$J^3$的本征值。

从 $k$ 到 $Lambda p$，可以先作 $L(p)$ 再作 $Lambda$，也可以直接作 $L(Lambda p)$。两种做法的终点动量相同，所以 $L^(-1)(Lambda p)Lambda L(p)$ 保持 $k$ 不变，二者的差别由小群表示作用在自旋指标上。

=== 正能单粒子态

对于有质量和无质量的正能态
$
  p^0 = E >= 0\
  p^2 = E^2 - vb(p)^2 = M^2 > 0
$
引入速度矢量
$
  vb(v) = vb(p) / E = vb(p) / p^0 = vb(p) / sqrt(vb(p)^2 + M^2) = pdv(E, vb(p))
$
目前没有坐标时间导数图像，看不出和坐标的关系。从而
$
  abs(vb(v))^2 = vb(v)^2 = vb(p)^2 / (vb(p)^2 + M^2) < 1\
  vb(p)^2 = (M^2 vb(v)^2) / (1 - vb(v)^2)
$
在低速展开为
$
  vb(p) & = (M vb(v))/sqrt(1 - vb(v)^2) = M vb(v) + O(vb(v)^3) \
      E & = sqrt(vb(p)^2 + M^2) = M/sqrt(1 - vb(v)^2) = M + 1/2 M vb(v)^2 + O(vb(v)^4)
$
这就对应了经典力学的动量和能量的低速极限；Casimir 参数$M$在低速极限下与Newton惯性质量匹配。

从而若$M=0$，$abs(vb(v))=1$，这是光速极限。

==== 有质量的正能单粒子态

===== 有质量的正能单粒子态的参考动量与$L(p)$

对于有质量的正能单粒子态，参考动量为
$
  k^mu = (M, 0, 0, 0)
$
我们后面会证明从参考动量$k^mu$到任意动量$p^mu$的Lorentz变换矩阵$L(p)$是
$
       L^i_k (p) & = delta^i_k + (gamma - 1) hat(p)_i hat(p)_k \
  L^i_(" "0) (p) & = L^0_(" "i) (p) = hat(p)_i sqrt(gamma^2 - 1) = p^i/M \
  L^0_(" "0) (p) & = gamma = sqrt((M^2 + vb(p)^2) / M^2) = 1/sqrt(1 - vb(v)^2)
$ <text.red>
其中
$
  hat(p)_i = p^i / abs(vb(p))\
  sqrt(gamma^2 - 1) = abs(vb(p)) / M = abs(vb(v)) / sqrt(1 - vb(v)^2)
$
注意到
$
  L(p) = R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p))\
$
$R(vu(p))$是把$z$轴旋转到$vu(p)$方向的旋转，$B(abs(vb(p)))$是沿着$z$轴的Lorentz boost变换
$
  B(abs(vb(p))) = mat(
    gamma, 0, 0, sqrt(gamma^2 - 1);
    0, 1, 0, 0;
    0, 0, 1, 0;
    sqrt(gamma^2 - 1), 0, 0, gamma
  )
$
#newpara()
回到$L(p)$，有
$
  L(p) = R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p))\
$
选择一个三维旋转矩阵
$
  R_3 = (vb(a), vb(b), vu(p)), R_3 R_3^TT = I\
  R_3 mat(0; 0; abs(vb(p))) = vu(p) abs(vb(p)) = vb(p)
$
从而
$
  L(p) & = R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p)) = mat(1, O; O, R_3) B mat(1, O; O, R_3^TT) \
       & = mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), I + (gamma - 1) hat(p) hat(p)^TT) \
$
最终矩阵只依赖$vu(p)$，不再依赖横向基$vb(a),vb(b)$；也就是说，虽然把$z$轴转到$vu(p)$的旋转并不唯一，但
$
  R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p)) = L(p)
$
得到的这个纯boost是唯一的，不同的横向轴选择并没有留下额外旋转。
#theorem(subname: [有质量的正能单粒子态的Lorentz变换$L(P)$的约定])[
  $L(p)$是从参考动量$k^mu$到任意动量$p^mu$的Lorentz变换矩阵，它是一个纯boost变换，沿着$vb(p)$方向，不附加额外空间旋转。
  $
    L(p) = R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p)) &= mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), I + (gamma - 1) hat(p) hat(p)^TT)\
    &=mat(E/M, vb(p)^TT/M; vb(p)/M, I + (vb(p) vb(p)^TT/(M^2 + M E))), E=p^0
  $
  它既满足$L(p)k=p$，又只混合时间与$vb(p)$方向，横向分量不变。事实上这样的选法并不唯一，但不同的选法只会在横向分量上附加一个旋转，这个旋转不影响$L(p)$的定义。
]

#exercise(count: false, subname: [1.14])[
  取 $k=(M,vb(0))$，$gamma=E_p/M$，$n=vb(p)/abs(vb(p))$。给定
  $
    L^i_(" "j)=delta_(i j)+(gamma-1)n_i n_j, quad
    L^i_(" "0)=L^0_(" "i)=n_i sqrt(gamma^2-1), quad
    L^0_(" "0)=gamma
  $
  证明 $L^TT g L=g$ 和 $p_mu L^mu_(" "nu)=k_nu$。
]
#solution[
  令 $s=sqrt(gamma^2-1)$，$A=I+(gamma-1)n n^TT$。投影 $n n^TT$ 的平方等于自身，所以 $A n=gamma n$，$A^2=I+s^2 n n^TT$。按时间、空间分块写为
  $
    L=mat(gamma, s n^TT; s n, A), quad
    L^TT g L=mat(
      gamma^2-s^2, s n^TT (gamma I-A);
      s (gamma I-A)n, s^2 n n^T-A^2
    )=g
  $
  同时 $L k=(M gamma,M s n)=(E_p,vb(p))=p$。故
  $
    p^TT g L=k^TT L^TT g L=k^TT g
  $
  这就是第二个指标式。沿 $n$ 方向，时间与平行分量混合，两个横向分量不动。$vb(p)=0$ 时用 $(gamma-1)n_i n_j=p^i p^j/[M(E_p+M)]$ 取连续极限，$L=I$。
]

===== 有质量的正能单粒子态的小群元素$W(Lambda, p)$

前面的讨论我们有小群元素
$
  W(Lambda, p) = L^(-1) (Lambda p) Lambda L(p)\
$
现在我们考虑一下特殊情况下的计算。
#newpara()
对于任意*纯空间转动*$Lambda = cal(R)$我们先计算
#text(size: 11pt)[$
  W(cal(R), p) = L^(-1) (cal(R) p) cal(R) L(p) = R(cal(R) vu(p)) B^(-1) (abs(vb(p))) R^(-1) (cal(R) vu(p)) cal(R) R(vu(p)) B(abs(vb(p))) R^(-1) (vu(p))
$]
其中
$
  R^(-1) (cal(R) vu(p)) cal(R) R(vu(p)) = R(theta)
$
将$z$轴转到$vu(p)$，再转到$cal(R) vu(p)$，再转回$z$轴，这就是一个绕$z$轴的旋转；并且与$B(abs(vb(p)))$对易
$
  R^(-1) (cal(R) vu(p)) cal(R) R(vu(p)) = R(theta) = mat(
    1, 0, 0, 0;
    0, cos(theta), sin(theta), 0;
    0, -sin(theta), cos(theta), 0;
    0, 0, 0, 1
  )
$
从而
#text(size: 11.5pt)[$
  W(cal(R), p) = R(cal(R) vu(p)) B^(-1) (abs(vb(p))) R(theta) B(abs(vb(p))) R^(-1) (vu(p)) = R(cal(R) vu(p)) R(theta) R^(-1) (vu(p)) = cal(R)
$]
#newpara()
对于任意*共线boost*，即沿着$vu(p)$方向的boost变换$Lambda = cal(B)$，我们有
$
  B_gamma = mat(
    gamma, 0, 0, sqrt(gamma^2 - 1);
    0, 1, 0, 0;
    0, 0, 1, 0;
    sqrt(gamma^2 - 1), 0, 0, gamma
  ), B_gamma^(-1) = mat(
    gamma, 0, 0, -sqrt(gamma^2 - 1);
    0, 1, 0, 0;
    0, 0, 1, 0;
    -sqrt(gamma^2 - 1), 0, 0, gamma
  )
$
沿$z$轴的$p$和$cal(B) p$，若$gamma_0, gamma_1, gamma_2$分别是三个沿着$z$轴的boost变换的Lorentz因子，且$gamma_1$连接$gamma_0,gamma_2$，则
$
  p = B_(gamma_0) k, cal(B) p = B_(gamma_1) k, cal(B) p = B_(gamma_2) k = B_(gamma_1) B_(gamma_0) k
$
有
$
  mat(
    gamma_1, 0, 0, sqrt(gamma_1^2 - 1);
    0, 1, 0, 0;
    0, 0, 1, 0;
    sqrt(gamma_1^2 - 1), 0, 0, gamma_1
  ) mat(M gamma_0; 0 ; 0; M sqrt(gamma_0^2 - 1)) = mat(M gamma_2; 0 ; 0; M sqrt(gamma_2^2 - 1))
$
从而
$
  gamma_2 = gamma_1 gamma_0 + sqrt(gamma_1^2 - 1) sqrt(gamma_0^2 - 1)\
  sqrt(gamma_2^2 - 1) = sqrt(gamma_1^2 - 1) gamma_0 + gamma_1 sqrt(gamma_0^2 - 1)
$
则有
$
  cal(B)_(gamma_1) B_(gamma_0) = B_(gamma_2)
$
沿动量方向（取$z$方向）的boost变换小群
$
                L(p)_(vb(p) parallel vu(z)) & = cal(B)_(gamma_0) \
  L(cal(B) p)_(vb(cal(B) p) parallel vu(z)) & = cal(B)_(gamma_2) \
                                     Lambda & = cal(B)_(gamma_1)
$
则有对于共线的boost
$
  W(cal(B), p) = L^(-1) (cal(B)_(gamma_2) p) cal(B)_(gamma_1) L(cal(B)_(gamma_0) p) = B^(-1)_(gamma_2) B_(gamma_1) B_(gamma_0) = I
$
这意味着同一个方向的boost变换诱导出来的小群元素$W$是单位元。

#theorem(subname: [有质量正能单粒子态的两个特殊小群元素])[
  - 纯空间旋转诱导的小群元素，就是原来的旋转
    $
      W(cal(R), p) = cal(R)
    $
  - 沿动量方向的共线 boost，不会混合这套标准自旋标签
    $
      W(cal(B)_parallel, p) = I
    $
    其中$cal(B)_parallel$是沿着动量方向的boost变换。
]

#newpara()
对于*更一般的boost*
$
  p = L(p) k, cal(B) = L(p'), cal(B) = p'' = L(p') L(p) k
$
有
$
  mat(
    gamma', sqrt(gamma'^2 - 1) hat(p')^TT;
    sqrt(gamma'^2 - 1) hat(p'), I + (gamma' - 1) hat(p') hat(p')^TT
  ) mat(p^0; vu(p) p^0) = mat(p''^0; vu(p'') p''^0)
$
则
$
          p''^0 & = gamma' p^0 + sqrt(gamma'^2 - 1) hat(p')^TT vu(p) p^0 \
  vu(p'') p''^0 & = sqrt(gamma'^2 - 1) hat(p') p^0 + (I + (gamma' - 1) hat(p') hat(p')^TT) vu(p) p^0
$
一般作为纯boost的$L$
$
  L(p') L(p) = L(p'') R(p', p)
$
其中$R(p', p)$是一个绕$z$轴的旋转，在$p',p$共线时，$R(p', p) = I$。从而
$
  W(cal(B), p) = L^(-1) (cal(B) p) cal(B) L(p) = R(p', p)
$
这是前面同一方向的boost变换的推广。我们可以由此给出
$
  L(p') L(p) = L(p'') R(p', p)
$
得到
$
  & mat(
    A, B;
    C, D
  ) \
  & A = gamma' gamma + sqrt(gamma'^2 - 1) sqrt(gamma^2 - 1) hat(p')^TT hat(p)\
  & B = gamma' sqrt(gamma^2 - 1) hat(p)^TT + sqrt(gamma'^2 - 1) hat(p')^TT + (gamma-1) sqrt(gamma'^2 - 1) (hat(p')^TT hat(p)) hat(p')^TT\
  & C = gamma' sqrt(gamma^2 - 1) hat(p)^TT + sqrt(gamma'^2 - 1) hat(p')^TT + (gamma-1) sqrt(gamma'^2 - 1) (hat(p')^TT hat(p)) hat(p')^TT\
  & D = sqrt(gamma'^2 - 1) sqrt(gamma^2 - 1) hat(p') hat(p)^TT + (I + (gamma' - 1) hat(p') hat(p')^TT) (I + (gamma - 1) hat(p) hat(p)^TT)\
  = & mat(
    gamma', sqrt(gamma'^2 - 1) hat(p')^TT;
    sqrt(gamma'^2 - 1) hat(p'), I + (gamma' - 1) hat(p') hat(p')^TT
  ) mat(
    gamma, sqrt(gamma^2 - 1) hat(p)^TT;
    sqrt(gamma^2 - 1) hat(p), I + (gamma - 1) hat(p) hat(p)^TT
  ) \
  =& mat(
    gamma'', sqrt(gamma''^2 - 1) hat(p'')^TT;
    sqrt(gamma''^2 - 1) hat(p''), I + (gamma'' - 1) hat(p'') hat(p'')^TT
  ) mat(
    1, 0;
    0, R_3(p', p)
  )
$
其中$R_3(p', p)$是$R(p', p)$的空间部分，从而得到
$
  R_3(p', p) = (I - (1 - 1/gamma'') hat(p)'' hat(p)''^TT) \
  (sqrt(gamma'^2 - 1) sqrt(gamma^2 - 1) hat(p') hat(p)^TT + (I + (gamma' - 1) hat(p') hat(p')^TT) (I + (gamma - 1) hat(p) hat(p)^TT))
$
#newpara()

进一步地，我们还可以说明$L(p)$是沿$vb(p)$的推进；记$B_vb(v)$为沿着速度方向的boost变换，则$L(p) = B_(vb(p)/p^0)$。首先考虑任意动量
$
  q => q' = L(q) q
$
有
#text(size: 0.87em)[$
  q'^i &= L^i_(" "k) (p) q^k + L^i_(" "0) (p) q^0 = (delta^i_k + (gamma - 1) hat(p)^i hat(p)_k) q^k + hat(p)_i/M q^0 = q^i + (gamma - 1) hat(p)^i hat(p)_k q^k + hat(p)_i/M q^0 \
  q'^k hat(p) &= q^k hat(p)_k + (gamma - 1) hat(p)_k q^k + abs(vb(p)) / M q^0\
  q'^i - q'^k hat(p)_k hat(p)^i &= q^i - (gamma - 1) hat(p)^i hat(p)_k q^k + p^i/M q^0 - q^k hat(p)_k hat(p)^i - (gamma - 1) hat(p)_k q^k hat(p)^i - abs(vb(p)) / M q^0 hat(p)^i \
  &= q^i - q^k hat(p)_k hat(p)^i
$]
这意味着垂直于$vb(p)$的分量保持不变，只剩下沿着$vb(p)$的分量发生了变化，因而是沿着$vb(p)$的boost变换。并且
$
  q'^0 = L^0_(" "k) (p) q^k + L^0_(" "0) (p) q^0 = hat(p)_k sqrt(gamma^2 - 1) q^k + gamma q^0 = abs(vb(p)) / M q^k hat(p)_k + gamma q^0
$
从而
$
  mat(q'^0; q'_parallel) = mat(gamma, abs(vb(p)) / M; abs(vb(p)) / M, gamma) mat(q^0; q_parallel), vb(q)'_perp = vb(q)_perp
$
这意味着
$
  L(p) = B_(vb(p)/p^0)
$
#theorem(subname: [ $L(p)$是沿着$vb(p)$的boost])[
  $L(p)$是沿着$vb(p)$的boost变换
  $
    L(p) = B_(vb(p)/p^0)
  $
]
#newpara()
特别地，取$q=p$有
$
  p'^i & = p^i + (gamma - 1) hat(p)^i hat(p)_k p^k + abs(vb(p)) / M p^0 = (2p^0)/M p^i \
  p'^0 & = L^0_(" "k) (p) p^k + L^0_(" "0) (p) p^0 = p^i/M p^i + p^0/M p^0 = (vb(p)^2 + (p^0)^2)/M = 2p^0/M p^0- M
$
得到
$
  p' = 2 p^0/M p - k
$
#newpara()
下面把沿$z$的 boost 写成矩阵指数
$
  B(abs(vb(p))) = mat(
    cosh(eta), 0, 0, sinh(eta);
    0, 1, 0, 0;
    0, 0, 1, 0;
    sinh(eta), 0, 0, cosh(eta)
  ) = e^mat(0, 0, 0, "arccosh" gamma; 0, 0, 0, 0; 0, 0, 0, 0; "arccosh" gamma, 0, 0, 0) = e^omega
$
其中纯推进变换的
$
        omega_3^0 & = omega_(0 3) = - omega_(3 0) = omega_0^3 = "arccosh" gamma = chi \
  omega_rho^sigma & = 0, (rho, sigma) != (0, 3), (3, 0)
$
#newpara()
然后我们还可以证明对于任意的boost变换$cal(B)$，小群元素$W(cal(B), p)$是一个纯转动（前面其实也给出了证明），即
$
  W(cal(B),p) = L^(-1) (cal(B) p) cal(B) L(p)
$
特别地
$
  W(cal(B),p) k = k
$
知道$W(cal(B),p)$是一个纯转动，下面我们证明它是一个把动量$vb(p)$旋转到$cal(B)(p - k/alpha)$的旋转，两者方向相同，但空间矢量之间还有一个比例因子$alpha$。注意到
$
  cal(B) p' = 2 p^0/M cal(B) p - cal(B) k
$
且
#text(size: 0.92em)[$
  W(cal(B), p) p &= L^(-1) (cal(B) p) cal(B) L(p) p = L^(-1) (cal(B) p) cal(B) p = (2p^0)/M L^(-1) (cal(B) p) cal(B) p - L^(-1) (cal(B) p) cal(B) k\
  & = (2p^0)/M k - L^(-1) (cal(B) p) cal(B) k
$]
记
$
  cal(B) p = p'', cal(B) k = q, q' = L^(-1) (p'') q
$
则
$
  q' = mat(gamma, -sqrt(gamma^2 - 1) hat(p'')^TT; -sqrt(gamma^2 - 1) hat(p''), I + (gamma - 1) hat(p'') hat(p'')^TT) mat(q^0; vb(q))
$
其中
$
  gamma = sqrt(vb(p)^2 + M^2)/M, sqrt(gamma^2 - 1) = abs(vb(p))/M
$
从而
$
  q'^i & = q^i + p''^i ((p''^0/M - 1) (vb(p)'' - vb(q))/(vb(p)''^2) - q^0/M) \
  q'^0 & = - (vb(p) dot vb(q))/M + (p''^0 q^0)/M = (p''^mu q_mu)/M = (p^mu k_mu)/M = p^0
$
其中
$
  (W(cal(B), p) p)^i & = - (cal(B) k)^i + alpha (cal(B) p)^i = alpha(cal(B) p - k/alpha)^i \
  (W(cal(B), p) p)^0 & = p^0 \
               alpha & = (1 - p''^0/M) (vb(p)'' dot vb(q))/(vb(p)''^2) + q^0/M = (q^0 + p^0)/(p''^0 + M)
$
$alpha$依赖$cal(B),p$，且$alpha_(cal(B) = I) = 1$。并且
$
  (W(cal(B), p) p)^i
$<->
的空间部分模平方是$vb(p)^2$，这是由$(W(cal(B),p)p)^0 = p^0$决定的。且$p - k/alpha$的空间方向还是$vb(p)$，只是能量有改动。

#theorem(subname: [有质量正能单粒子态的任意boost诱导的小群元素——一般不共线 boost 会留下 Wigner 旋转])[
  对于任意的boost变换$cal(B)$，小群元素$W(cal(B), p)$是一个把动量$vb(p)$旋转到$cal(B)(p - k/alpha)$的旋转，两者方向相同，但空间矢量之间还有一个比例因子$alpha$。注意到
  $
    cal(B) p = 2 p^0/M cal(B) p - cal(B) k
  $
  且
  $
    W(cal(B), p) p & = alpha (cal(B) p - k/alpha) = L^(-1) (cal(B) p) cal(B) L(p) p \
  $
]
#newpara()

更一般地，可以证明任意的$Lambda$都可以一般唯一分解为一个纯转动$cal(R)'$再加一个纯boost$cal(B)$，即
$
  Lambda = cal(R)' cal(B)
$
从而
$
  W(Lambda, p) &= L^(-1) (Lambda p) Lambda L(p) = L^(-1) (cal(R)' cal(B) p) cal(R)' L(cal(B) p) L^(-1) (cal(B) p) cal(B) L(p) \
  &= W(cal(R)', cal(B) p) W(cal(B), p) = cal(R)
$
其中
$
  cal(R) = e^Theta = cal(R)' W(cal(B), p)
$
$cal(R)$正是将$vb(p)$旋转到$Lambda(p - k/alpha) = cal(R)' cal(B)(p - k/alpha)$的空间旋转，其中
$
  W(Lambda, p) p & = cal(R)' W(cal(B), p) p = alpha cal(R)' cal(B)(p - k/alpha) \
                 & = alpha Lambda(p - k/alpha)
                   , alpha = (p^0 + (Lambda k)^0)/((Lambda p)^0 + M)
$
转轴和转角由
$
  R'_3 R_3(p', p)
$
决定，其中$R'_3$是$cal(R)'$的空间部分。

#theorem(subname: [有质量正能单粒子态的任意Lorentz变换诱导的小群元素])[
  对于任意的Lorentz变换$Lambda$，可以唯一分解为一个纯转动$cal(R)'$再加一个纯boost$cal(B)$，即
  $
    Lambda = cal(R)' cal(B)
  $
  则$Lambda, p)$是一个把$vb(p)$旋转到$Lambda(p - k/alpha)$的旋转，两者方向相同，但空间矢量之间还有一个比例因子$alpha$
  $
    W(Lambda, p) p & = cal(R)' W(cal(B), p) p = alpha cal(R)' cal(B)(p - k/alpha) \
                   & = alpha Lambda(p - k/alpha)
                     , alpha = (p^0 + (Lambda k)^0)/((Lambda p)^0 + M)
  $

]
#newpara()

===== 有质量的正能单粒子态的标签

*至此我们已经研究清楚了具体的$W(Lambda, p)$。*下面我们研究这个旋转进入某一份自旋表示后，怎样成为真正作用于$sigma$标签的矩阵$D^((j))(W)$。

我们刚才知道了
$
  W(Lambda, p) = L^(-1) (Lambda p) Lambda L(p) = cal(R)' W(cal(B), p) = cal(R)
$
保证参考动量
$
  k^mu = (M, 0, 0, 0)
$
不变。

对于纯三维空间转动
$
  (R_3)_(i k) = (e^Theta)_(i k)
$
其中
$
  R_3 R_3^TT = I ==> Theta_(i k) = - Theta_(k i)
$
是将$p$旋转到$Lambda(p - k/alpha) = cal(R)' cal(B)(p - k/alpha)$的旋转矩阵。$"SO"(3)$的结论给出，其幺正的表示矩阵$D(R_3)$可以分为一系列不可与表示$D^((j))_(sigma' sigma) (R_3)$的直和，其中标记$j$不可约表示的维数为$2j + 1$，$j$是表示的*自旋*，可取值$j = 0, 1/2, 1, 3/2, ...$。

不可约表示
$
  U(W) Psi_(k, sigma) = U(e^Theta) Psi_(k, sigma) = sum_(sigma') D^((j))_(sigma' sigma) (W) Psi_(k, sigma')\
$
其中
$
  D_(sigma' sigma) (W) delta(k' - k) = braket(Psi_(k', sigma'), U(e^Theta) Psi_(k, sigma))
$
把前面Lorentz群元处理用在三维空间上
$
  D^((j))_(sigma' sigma) (e^Theta) = (e^(i/2 Theta_(i k) J^((j))_(i k)))_(sigma' sigma) \
  - (J^((j))_12)_(sigma' sigma) = (J^((j),3))_(sigma' sigma) = sigma delta_(sigma' sigma)
$
而
#text(size: 0.96em)[$
  - (J^((j))_23 plus.minus i J^((j))_31)_(sigma' sigma) = (J^((j))_1 plus.minus i J^((j))_2)_(sigma' sigma) = delta_(sigma', sigma plus.minus 1) sqrt((j minus.plus sigma)(j plus.minus sigma + 1))
$]
事实上是升降算符，其中$sigma = j, j - 1, ..., -j$，$J^((j))_i$是自旋$j$的角动量算符。

在参考动量态下，$sigma$就是自旋$j$的第三分量的本征值
$
        J^3 Psi_(k, sigma) & = sigma Psi_(k, sigma) \
  J^mu J_mu Psi_(k, sigma) & = j(j + 1) Psi_(k, sigma)
$
在一般动量下
$
  U(L(p)) J^3 U^(-1) (L(p)) Psi_(p, sigma) = sigma Psi_(p, sigma)
$
$sigma$ 表示按照选定的标准Lorentz推进退回静止系后，自旋在选定$z$轴上的投影。

#theorem(subname: [有质量正能单粒子态的自旋表示])[
  对于有质量的正能单粒子态，其自旋表示可以由三维空间的旋转群$"SO"(3)$的不可约表示来描述。
  $
    D^((j)) (W) = D^((j)) (e^Theta) = e^(i/2 Theta_(i k) J^((j))_(i k)) = e^(Theta vu(b) dot vb(J))
  $
]

这意味着：*三维空间有的正能单粒子态可以分为各种自旋$j$的不可约表示*，每个自旋$j$的不可约表示有$2j + 1$个$sigma$标签。在纯时空转动变换下
$
  U(Lambda) Psi_(p, sigma) = sqrt((Lambda p)^0 / p^0) sum_(sigma') D^((j))_(sigma' sigma) (W(Lambda, p)) Psi_(Lambda p, sigma')
$

#note(subname: [$"SO"(3)$群的不可约表示])[
  $"SO"(3)$群的角动量算符$J^i$满足
  $
           vb(J)^2 & = (J^1)^2 + (J^2)^2 + (J^3)^2 \
        [J^i, J^j] & = i epsilon^(i j k) J^k \
    [vb(J)^2, J^i] & = 0
  $
  将$vb(J)^2, J^3$的共同本征态$Psi_(lambda, sigma)$作为自旋$j$的不可约表示的基底
  $
    vb(J)^2 Psi_(lambda, sigma) & = lambda Psi_(lambda, sigma) \
        J^3 Psi_(lambda, sigma) & = sigma Psi_(lambda, sigma)
  $
  引入升降算符$J_plus.minus = J^1 plus.minus i J^2$，则
  $
    J^3 J_plus.minus Psi_(lambda, sigma) & = (J_plus.minus J^3 plus.minus J_plus.minus) Psi_(lambda, sigma) = (sigma plus.minus 1) J_plus.minus Psi_(lambda, sigma) \
    vb(J)^2 J_plus.minus Psi_(lambda, sigma) & = J_(plus.minus) vb(J)^2 Psi_(lambda, sigma) = lambda J_plus.minus Psi_(lambda, sigma)
  $
  设
  $
    J_plus.minus Psi_(lambda, sigma) = C_(plus.minus) (lambda, sigma) Psi_(lambda, sigma plus.minus 1)
  $
  有
  $
    abs(C_(plus.minus) (lambda, sigma))^2 &= braket(C_(plus.minus) (lambda, sigma) Psi_(lambda, sigma plus.minus 1), C_(plus.minus) (lambda, sigma) Psi_(lambda, sigma plus.minus 1))\
    & = braket(J_(plus.minus) Psi_(lambda, sigma), J_(plus.minus) Psi_(lambda, sigma)) = braket(Psi_(lambda, sigma), J_(minus.plus) J_(plus.minus) Psi_(lambda, sigma))\
    & = braket(Psi_(lambda, sigma), (vb(J)^2 - (J^3)^2 minus.plus J^3) Psi_(lambda, sigma)) = lambda - sigma (sigma plus.minus 1)
  $
  这里了设$J^i$是Hermitian算符，$C_(plus.minus) (lambda, sigma)$是实数
  $
    C_(plus.minus) (lambda, sigma) = sqrt(lambda - sigma (sigma plus.minus 1))
  $
  进一步利用
  $
    vb(J)^2 - (J^3)^2 = 1/2 (J^dagger_- J_- + J^dagger_+ J_+)
  $
  有
  $
    lambda - sigma^2 &= (lambda - sigma^2) braket(Psi_(lambda, sigma), Psi_(lambda, sigma)) = braket(Psi_(lambda, sigma), (vb(J)^2 - (J^3)^2) Psi_(lambda, sigma))\
    &= 1/2 (braket(Psi_(lambda, sigma), (J^dagger_- J_- + J^dagger_+ J_+) Psi_(lambda, sigma)) >= 0
  $
  这意味着$sigma$有上下限，设上限是$j$，下限是$j'$，则
  $
    J_+ Psi_(lambda, j) = 0, J_- Psi_(lambda, j') = 0
  $
  $
    0 = J_- J_+ Psi_(lambda, j) = (vb(J)^2 - (J^3)^2 plus.minus J^3) Psi_(lambda, j) = (lambda - j^2 - j) Psi_(lambda, j)\
    0 = J_+ J_- Psi_(lambda, j') = (vb(J)^2 - (J^3)^2 minus.plus J^3) Psi_(lambda, j') = (lambda - j'^2 + j') Psi_(lambda, j')
  $
  从而
  $
    lambda = j (j + 1) = j' (j' - 1) => j' = -j
  $
  从而$sigma = j, j - 1, ..., -j$，只要求
  $
    j - (-j) in ZZ
  $
  所以$j$可以是整数或半整数。对二维空间$j,sigma$不再量子化，可以是任意实数。从而
  $
    vb(J)^2 Psi_(j(j+1), sigma) & = j (j + 1) Psi_(j(j+1), sigma) \
        J^3 Psi_(j(j+1), sigma) & = sigma Psi_(j(j+1), sigma)
  $
  从而
  #text(size: 0.92em)[$
    (J_plus.minus)^j_(sigma' sigma) &= braket(Psi_(j(j+1), sigma'), J_plus.minus, Psi_(j(j+1), sigma)) = C_plus.minus (j(j+1), sigma) delta_(sigma', sigma plus.minus 1) \
    &= sqrt(j (j + 1) - sigma (sigma plus.minus 1)) delta_(sigma', sigma plus.minus 1) = sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) delta_(sigma', sigma plus.minus 1)\
    (J^3)^j_(sigma' sigma) &= braket(Psi_(j(j+1), sigma'), J^3, Psi_(j(j+1), sigma)) = sigma delta_(sigma', sigma)
  $]
]

#exercise(count: false, subname: [1.15])[
  对有质量正能单粒子态，从小群表示 $D^((j))(e^Theta)=exp(i Theta_(i k) J_(i k)^((j))/2)$ 出发，证明参考态是 $J^3$ 的本征态，并求 $J^1 plus.minus i J^2$ 的作用。
]
#solution[
  静止动量 $k=(M,vb(0))$ 在空间转动下不变。选用与 $U(R_z (theta))=exp(-i theta J^3)$ 对应的轴角约定。从小群表示选取 $J^((j),3)$ 对角的基，
  $
    U(R_z (theta)) Psi_(k,sigma)
    =sum_tau D^((j))_(tau sigma)(R_z (theta)) Psi_(k,tau)
    =e^(-i theta sigma)Psi_(k,sigma)
  $
  两边在 $theta=0$ 求导得 $J^3 Psi_(k,sigma)=sigma Psi_(k,sigma)$。下面只写 $ket(sigma)$。令 $J_±=J^1 plus.minus i J^2$，从角动量代数有
  $
    [J^3,J_±]=plus.minus J_±, quad
    J^3 J_± ket(sigma)=(sigma plus.minus 1) J_± ket(sigma)
  $
  所以 $J_±$ 的结果若非零，必落到相邻本征空间。又因 $(J_±)^dagger=J_∓$，
  $
                   J_∓ J_± & =vb(J)^2-(J^3)^2 minus.plus J^3, \
    norm(J_± ket(sigma))^2 & =j(j+1)-sigma^2 minus.plus sigma
                             =(j minus.plus sigma)(j plus.minus sigma+1)
  $
  选取相邻基矢的相对相位使升降系数非负，
  $
    (J^1 plus.minus i J^2) Psi_(k,sigma)
    =sqrt((j minus.plus sigma)(j plus.minus sigma+1))
    Psi_(k,sigma plus.minus 1)
  $
  最上端 $sigma=j$ 不能再升，最下端 $sigma=-j$ 不能再降，中间步长为一，给出 $2j+1$ 个取值。对运动中的态，$sigma$ 随标准推进从参考系带过去，一般不能把它直接当作实验室 $J^3$ 的本征值。
]

#newpara()
所以有质量的正能单粒子态的*Casimir算符*
#text(size: 11.5pt)[$
  W^mu &= 1/2 epsilon^(mu nu rho sigma) P_nu J_(rho sigma)=1/2 epsilon^(mu nu rho sigma) (J_(rho sigma) P_nu - i g_(nu rho) P_sigma + i g_(nu sigma) P_rho) = 1/2 epsilon^(mu nu rho sigma) J_(rho sigma) P_nu
$]
注意到
$
  Psi_(p,sigma) = N(p) U(L(p)) Psi_(k, sigma)
$
并且
$
  P^mu P_mu Psi_(p,sigma) = M^2 Psi_(p,sigma)
$
有
$
  W^mu W_mu Psi_(p,sigma) = N(p) U(L(p)) W^mu W_mu Psi_(k, sigma)
$
而
#text(size: 0.92em)[$
  W^mu W_mu Psi_(k, sigma) &= W^mu M/2 epsilon_mu^(" "0 rho sigma) J_(rho sigma) Psi_(k, sigma) = W^l M/2 epsilon_l^(" "0 j i) J_(j i) Psi_(k, sigma)\
  &= M^2/4 epsilon^(l 0 j' i') epsilon_l^(" "0 j i) J_(j' i') J_(j i) Psi_(k, sigma) = - M^2/2 J^(j i) J_(j i) Psi_(k, sigma) = - M^2 vb(J)^2 Psi_(k, sigma)\
  &= - M^2 j (j + 1) Psi_(k, sigma)
$]
从而
$
  W^mu W_mu Psi_(p,sigma) = - M^2 j (j + 1) Psi_(p, sigma)
$
对有质量正能单粒子态，$j$在Lorentz不变下不变，$sigma$不是。只能用$j$来标记粒子态。Lorentz可以把$sigma$从一个取值变成任意取值。$j$是粒子的自旋。

#theorem(subname: [有质量正能单粒子态的Casimir算符])[
  对有质量的正能单粒子态
  - 其动量算符$P^mu$的本征值为
    $
      P^mu Psi_(p,sigma) = p^mu Psi_(p, sigma)
    $
  - 其Casimir算符$P^mu P_mu$的本征值为
    $
      P^mu P_mu Psi_(p,sigma) = M^2 Psi_(p, sigma)
    $ <text.red>
  - 其Casimir算符$W^mu W_mu$的本征值为
    $
      W^mu W_mu Psi_(p,sigma) = - M^2 j (j + 1) Psi_(p, sigma)
    $ <text.red>
    在静止系中，$W^2=-M^2 vb(J)^2$。$W^2$ 是 Lorentz 不变量，故在任意动量的态上有相同的本征值。

    *因此 $M,j$ 标记有质量粒子的不可约表示，$p,sigma$ 标记其中的态。*
]
最终可以得到*完整的单粒子态变换规律*，把时空平移也加回来，并把此前省略的其他固定标签记为$alpha$，最终公式是
$
  U(Lambda, a) Psi_(p, sigma; alpha) = sqrt((Lambda p)^0 / p^0) e^(i Lambda p dot a) sum_(sigma'=-j)^j D^((j))_(sigma' sigma) (L^(-1)(Lambda p) Lambda L(p)) Psi_(Lambda p, sigma'; alpha)
$
其中
$
  D^((j))_(sigma' sigma) (W) = (e^(i/2 Theta_(i k) J^((j))_(i k)))_(sigma' sigma) = (e^(Theta vu(b) dot vb(J)))_(sigma' sigma)
$
其中$vb(J)$是Pioncaré群的角动量算符，$Theta vu(b)$是将$vb(p)$旋转到$Lambda(p - k/alpha)$的旋转角和旋转轴。

沿两个不共线的方向先后推进，与从静止系直接推进到同一末动量相比，随粒子运动的坐标轴一般相差一个转动。这就是 Wigner 转动。

#note(subname: [Poincaré 群和相对论单粒子理论])[
  #three-line-table[
    | 普通角动量理论 | 相对论单粒子理论 |
    |---|---|
    | 旋转群 | Poincaré 群 |
    | Casimir 算符 $J^mu J_mu$ | Casimir 算符 $P^mu P_mu, W^mu W_mu$ |
    | 表示由 $j$ 标记 | 有质量正能表示由 $M,j$ 标记 |
    | 基底态由 $m$ 标记 | 基底态由 $p,sigma$ 标记 |
    | 旋转混合不同的 $m$ | 洛伦兹变换改变 $p$，并可能混合不同的 $sigma$ |
  ]
]

==== 无质量的正能单粒子态

===== 无质量的正能单粒子态的参考动量与$L(p)$

对无质量的正能单粒子态，参考动量为
$
  k^mu = (kappa, 0, 0, kappa)
$
以及熟知的
$
  W(Lambda, p) = L^(-1) (Lambda p) Lambda L(p)
$
我们下面将证明
$
  L(p) = R(vu(p)) B(abs(vb(p))/(kappa))
$
其中$R(vu(p))$是把$z$轴旋转到$vu(p)$方向的纯转动变换，$B(u)$是沿着$z$轴的Lorentz boost变换
$
  U(R(vu(p))) = e^(i phi J_3) e^(i theta J_2)
$
其中
$
  vu(p) = (sin(theta) cos(phi), sin(theta) sin(phi), cos(theta))
$
以及
$
  B(u) = mat((u^2+1)/(2u), 0, 0, (u^2-1)/(2u); 0, 1, 0, 0; 0, 0, 1, 0; (u^2-1)/(2u), 0, 0, (u^2+1)/(2u))
$
即先把$(kappa, 0, 0, kappa)$boost到$(abs(vb(p)), 0, 0, abs(vb(p)))$，再把它旋转到$vb(p)$方向。

后面我们会证明
$
  W(cal(R), p) = I
$
旋转不会产生 Wigner rotation。$W$由产生2个空间坐标之间的转动变换及那些不能化成纯2个空间坐标之间转动但保持$k^mu = (κ, 0, 0, κ)$不变的变换构成。我们之后会证明其幺正的表示矩阵$D(W)$是对角的
$
  D_(sigma' sigma) (W) = e^(i theta(Lambda, p) sigma) delta_(sigma' sigma)
$
$θ$是2个空间坐标之间的转动角(与$Λ$的关系见后)；$sigma$是角动量的第三分量的本征值。因参考动量$vb(k)$沿$z$轴方向，$sigma$给出的是角动量算符在运动方向上投影的本征值，称*螺旋度*，它只能取值整数或半整数。

进一步可以得到，对螺旋度为$sigma$无质量的正能单粒子态，在纯时空转动变换下
$
  U(Lambda) Psi_(p, sigma) = sqrt((Lambda p)^0 / p^0) e^(i theta(Lambda, p) sigma) Psi_(Lambda p, sigma)
$

#newpara()

我们现在考虑无质量标准 boost 的矩阵形式
$
  B(u) = mat((u^2+1)/(2u), 0, 0, (u^2-1)/(2u); 0, 1, 0, 0; 0, 0, 1, 0; (u^2-1)/(2u), 0, 0, (u^2+1)/(2u)) & =^(u=e^chi) mat(cosh(chi), 0, 0, sinh(chi); 0, 1, 0, 0; 0, 0, 1, 0; sinh(chi), 0, 0, cosh(chi))\
  &=^(gamma = 1/2 (u + 1/u)) mat(gamma, 0, 0, sqrt(gamma^2 - 1); 0, 1, 0, 0; 0, 0, 1, 0; sqrt(gamma^2 - 1), 0, 0, gamma)
$
是沿$z$的boost变换，其中
$
  u = gamma + sqrt(gamma^2 - 1), 1/u = gamma - sqrt(gamma^2 - 1)
$
在经过变换后
#text(size: 11.5pt)[$
  k'^0 = kappa((u^2 + 1)/(2u) + (u^2 - 1)/(2u)) = kappa u, k'^3 = kappa((u^2 - 1)/(2u) + (u^2 + 1)/(2u)) = kappa u
$]
#newpara()
现在考虑空间旋转部分
$
  R_3 = (vb(a), vb(b), vu(p)), R_3^TT R_3 = R_3 R_3^TT = I, abs(vb(a)) = abs(vb(b)) = 1
$
则有
$
  vb(a) perp vu(p), vb(b) perp vu(p), vb(a) perp vb(b)
$
和有质量情况完全一样，构成新的空间基
$
  R_3 mat(0; 0; abs(vb(p))) = vu(p) abs(vb(p)) = vb(p)
$
现在计算$L(p)$
$
  L(p) & = R(vu(p)) B(abs(vb(p))/kappa) = mat(1, O^TT; O, R_3) B(abs(vb(p))/kappa) \
       & =mat(gamma, mat(0, 0, sqrt(gamma^2 - 1)); R_3 mat(0; 0; sqrt(gamma^2 - 1)), R_3 diag(1, 1, gamma)) \
       & =mat(gamma, mat(0, 0, sqrt(gamma^2 - 1)); R_3 mat(0; 0; sqrt(gamma^2 - 1)), R_3 diag(1, 1, gamma)) \
       & = mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), R_3 + (gamma - 1) R_3 diag(1, 1, gamma)) \
       & = mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), (vb(a), vb(b), gamma vu(p))) \
$
且有
$
  L^(-1) & = B^(-1) (abs(vb(p))/kappa) R^(-1) (vu(p)) \
         & = mat(gamma, -sqrt(gamma^2 - 1) hat(p)^TT; -sqrt(gamma^2 - 1) hat(p), diag(1, 1, gamma^(-1)) R_3^TT) \
$
从而
$
  L^(-1) (p) L(p) &= mat(gamma, -sqrt(gamma^2 - 1) hat(p)^TT; -sqrt(gamma^2 - 1) hat(p), diag(1, 1, gamma^(-1)) R_3^TT) mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), (vb(a), vb(b), gamma vu(p))) \
  &= mat(1, O^TT; O, R_3^TT (vb(a), vb(b), vu(p))) = I
$
这就意味
$
  L^(-1) (p) = L(-p)
$
是Lorentz变换的逆变换。$L(p)$是把参考动量$k^mu = (kappa, 0, 0, kappa)$变换到任意动量$p^mu = (abs(vb(p)), vb(p))$的Lorentz变换。对一般现$q$，现在我们计算$L(p)q$
$
  q' &= L(p) q = mat(gamma, mat(0, 0, sqrt(gamma^2 - 1)); sqrt(gamma^2 - 1) hat(p), R_3 + (gamma - 1)mat(0, 0, vu(p))) mat(q^0; vb(q)) \
  &= mat(gamma q^0 + sqrt(gamma^2 - 1) q^3; sqrt(gamma^2 - 1) hat(p) q^0 + R_3 vb(q) + (gamma - 1) mat(0, 0, vu(p)) vb(q))\
  &= mat(gamma q^0 + sqrt(gamma^2 - 1) q^3; (sqrt(gamma^2 - 1) q^0 + (gamma-1) q^3 ) hat(p)+ R_3 vb(q)) \
  &= mat(gamma q^0 + sqrt(gamma^2 - 1) q^3; (sqrt(gamma^2 - 1) q^0 + gamma q^3 ) hat(p)+ q^1 vb(a) + q^2 vb(b)) \
  &= (sqrt(gamma^2 - 1) q^0/p^0 + gamma q^3/p^0) p + mat(1/u (q^0-q^3); q^1 vb(a) + q^2 vb(b))
$
特别地，$q=k$有$q^0 = q^3 = kappa$，$q^1 = q^2 = 0$，则
$
  k' & = L(p) k = kappa/p^0 (sqrt(gamma^2 - 1) + gamma) p \
     & = kappa/p^0 ((u^2-1)/(2u) + (u^2+1)/(2u)) p = kappa/p^0 u p = p
$
#theorem(subname: [无质量的正能单粒子态的Lorentz变换$L(P)$的约定])[
  对无质量的正能单粒子态，标准boost变换$L(p)$是把参考动量$k^mu = (kappa, 0, 0, kappa)$变换到任意动量$p^mu = (abs(vb(p)), vb(p))$的Lorentz变换。对一般现$q$，有
  $
    L(p) = R(vu(p)) B(abs(vb(p))/kappa)\
  $
  确保$L(p) k = p$。
]
#newpara()

===== 无质量的正能单粒子态的Lorentz变换诱导的小群元素

从而
$
  Lambda q' = (sqrt(gamma^2 - 1) q^0/p^0 + gamma q^3/p^0) Lambda P + Lambda mat(1/u (q^0-q^3); q^1 vb(a) + q^2 vb(b))
$
则有
$
  Lambda k' = Lambda p = p''
$
得到
$
  W(Lambda, p) q &= L^(-1) (Lambda p) Lambda L(p) q = L^(-1) (p'') Lambda q' \
  &= (sqrt(gamma^2 - 1) q^0 + gamma q^3) k/p^0 + L^(-1) (p'') Lambda mat(1/u (q^0-q^3); q^1 vb(a) + q^2 vb(b)) \
  &= (sqrt(gamma^2 - 1) q^0 + gamma q^3) k/p^0 + L^(-1) (p'') q''_perp, q_perp = Lambda mat(1/u (q^0-q^3); q^1 vb(a) + q^2 vb(b))
$
有
$
  L^(-1) (p'') q''_perp = mat(gamma'', - sqrt(gamma''^2 - 1) hat(p'')^TT; 0, vb(a)''^TT; 0, vb(b)''^TT; - sqrt(gamma''^2 - 1), gamma'' vu(p)''^TT) mat(q''_perp^0; q''_perp^1; q''_perp^2; q''_perp^3) = mat(gamma'' q''_perp^0 - sqrt(gamma''^2 - 1) vu(p)^TT vb(q)''_perp; vb(a)''^TT vb(q)''_perp; vb(b)''^TT vb(q)''_perp; - sqrt(gamma''^2 - 1) q''_perp^0 + gamma'' hat(p)''^TT vb(q)''_perp)
$
进一步如果Lorentz变换$Lambda$是纯转动$cal(R)$，则
$
  Lambda = cal(R), gamma'' = gamma, vb(p)'' = R_3 vb(p), vb(a)'' = R_3 vb(a), vb(b)'' = R_3 vb(b)
$
有
$
  q''_perp &= R_3 mat(1/u (q^0-q^3); q^1 R_3 vb(a) + q^2 R_3 vb(b))\
  L^(-1) (p'') q''_perp &= mat(gamma q_perp^0 - sqrt(gamma^2 - 1) vu(p)^TT R_3 vb(q)_perp; vb(a)^TT R_3 vb(q)_perp; vb(b)^TT R_3 vb(q)_perp; - sqrt(gamma^2 - 1) q_perp^0 + gamma hat(p)^TT R_3 vb(q)_perp) = mat(gamma/u (q^0-q^3); q^1; q^2; - sqrt(gamma^2 - 1)/u (q^0-q^3))
$
从而
$
  W(cal(R), p) q = (sqrt(gamma^2 - 1) q^0 + gamma q^3) k/kappa + mat(gamma/u (q^0-q^3); q^1; q^2; - sqrt(gamma^2 - 1)/u (q^0-q^3)) = q
$
从而得到
$
  W(cal(R), p) = I
$

#theorem(subname: [无质量正能单粒子态的空间旋转Lorentz变换诱导的小群元素])[
  对无质量的正能单粒子态，空间旋转Lorentz变换$cal(R)$诱导的小群元素$W(cal(R), p)$是恒等变换。
  $
    W(cal(R), p) = I
  $
]
#newpara()
如果$Lambda$是于$vb(p)$方向一致的boost变换$cal(B)$，则
#text(size: 0.85em)[$
  p'' = cal(B) p = mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), I + (gamma - 1) hat(p) hat(p)^TT) mat(1; vu(p)) p^0 = (gamma + sqrt(gamma^2 - 1)) mat(1; vu(p)) p^0 = u p
$]
其中
$
  u'' = p''^0/kappa = (p^0 u)/kappa = u^2\
  gamma^2 = 1/2 (u^2 + 1/u^2) = 2 gamma^2 - 1\
  sqrt(gamma''^2 - 1) = 1/2 (u^2 - 1/u^2) = 2 gamma sqrt(gamma^2 - 1)\
  vb(a)'' = vb(a), vb(b)'' = vb(b)
$
并且
$
  q''_perp &= cal(B) q_perp = mat(gamma, sqrt(gamma^2 - 1) hat(p)^TT; sqrt(gamma^2 - 1) hat(p), I + (gamma - 1) hat(p) hat(p)^TT) mat(1/u (q^0-q^3); q^1 vb(a) + q^2 vb(b))\
  &= mat(gamma/u (q^0-q^3) + sqrt(gamma^2 - 1)/u (q^0-q^3); sqrt(gamma^2 - 1)/u (q^0-q^3) hat(p) + q^1 vb(a) + q^2 vb(b)) = mat(u (q^0-q^3); sqrt(gamma^2 - 1)/u (q^0-q^3) hat(p) + q^1 vb(a) + q^2 vb(b))
$
则有
$
  L^(-1) (p'') q''_perp = mat(gamma'' q''_perp^0 - sqrt(gamma''^2 - 1) vu(p)^TT vb(q)''_perp; vb(a)^TT vb(q)''_perp; vb(b)^TT vb(q)''_perp; - sqrt(gamma''^2 - 1) q''_perp^0 + gamma'' hat(p)''^TT vb(q)''_perp)\
$
则有
#text(size: 0.805em)[$
  W(cal(B), p) q &= (sqrt(gamma^2 - 1) q^0 + gamma q^3) k/kappa + L^(-1) (p'') q''_perp \
  &= (sqrt(gamma^2 - 1) q^0 + gamma q^3) k/kappa + mat(((2gamma^2-1)gamma/u - 2 gamma sqrt(gamma^2 - 1) sqrt(gamma^2 - 1)/u) (q^0-q^3); q^1; q^2; (- 2 gamma sqrt(gamma^2 - 1) gamma/u + (2gamma^2-1) sqrt(gamma^2 - 1)/u) (q^0-q^3))\
  &= mat(1/u(sqrt(gamma^2 - 1) q^0 + gamma q^3 + gamma(q^0 - q^3)); q^1; q^2; 1/u(- sqrt(gamma^2 - 1) q^0 - gamma q^3 + sqrt(gamma^2 - 1)(q^0 - q^3))) = q
$]
从而也有
$
  W(cal(B)_parallel, p) = I
$
#theorem(subname: [无质量正能单粒子态的沿运动方向的boost Lorentz变换诱导的小群元素])[
  对无质量的正能单粒子态，沿运动方向的boost Lorentz变换$cal(B)_parallel$诱导的小群元素$W(cal(B)_parallel, p)$是恒等变换。
  $
    W(cal(B)_parallel, p) = I
  $
]
#newpara()

对于更一般的情况，我们说保证参考动量$k^mu$不变的Lorentz变换构成了一个小群$"ISO"(2)$。引入类时四矢量$t^mu = (1, 0, 0, 0)$，考虑能使它保持不变的变换。先将$W$作用$t$上得到的仍是一类时四矢量$W t$，它还满足
$
  (W t)^mu (W t)_mu & = t^mu (W^(-1) W t)_mu = t^mu t_mu = 1 \
      (W t)^mu k_mu & = t^mu (W^(-1) k)_mu = t^mu k_mu = kappa
$
满足第二个条件的$(W t)^mu$的最一般形式为
$
  (W t)^mu = (1+ zeta, alpha, beta, zeta)
$
它还受第一个条件的限制
$
  (1 + zeta)^2 - alpha^2 - beta^2 - zeta^2 = 1
$
给出限制
$
  zeta = (alpha^2 + beta^2)/2
$
$W$作用到$t$上和如下Lorentz变换$S$作用到$t$上等价
$
  S^mu_(" "nu) (alpha, beta) = mat(1 + zeta, alpha, beta, - zeta; alpha, 1, 0, -alpha; beta, 0, 1, -beta; zeta, alpha, beta, 1 - zeta)
$
从而$S^(-1) W$保持类时四矢量$t^mu = (1, 0, 0, 0)$不变，$S$保持参考动量$k^mu = (kappa, 0, 0, kappa)$不变，于是$S^(-1) W$保持$t^mu$和$k^mu$不变，从而$S^(-1) W$只能是绕第三轴的纯转动
$
  S^(-1) (alpha, beta) W(theta, alpha, beta) = R(theta)
$
其中$R(theta)$是绕$z$轴的纯转动，$S(alpha, beta)$是保持参考动量$k^mu = (kappa, 0, 0, kappa)$不变的Lorentz变换。于是
$
  R^mu_(" "nu) (theta)= mat(1, 0, 0, 0; 0, cos(theta), sin(theta), 0; 0, -sin(theta), cos(theta), 0; 0, 0, 0, 1)
$
我们取
$
  W(theta, alpha, beta) = S(alpha, beta) R(theta)
$

我们考虑$"ISO"(2)$群的不可约表示。

事实上$S$保持Minkowski间距
$
  mat(t'; x'; y'; z') = mat(1 + zeta, alpha, beta, - zeta; alpha, 1, 0, -alpha; beta, 0, 1, -beta; zeta, alpha, beta, 1 - zeta) mat(t; x; y; z) = mat(t + alpha x + beta y - zeta (t + z); x + alpha (t - z); y + beta (t - z); z + alpha x + beta y + zeta (t + z))
$
引入
$
  l = t - z, v = t + z, vb(r) = (x, y), vb(c) = (alpha, beta)
$
则有
$
  l' = l, vb(r)' = vb(r) + l vb(c), v' = v + 2 vb(c) dot vb(r) + l abs(vb(c))^2
$
从而
#text(size: 0.86em)[$
  t'^2 - x'^2 - y'^2 - z'^2 &= l' v' - abs(vb(r)')^2 = l (v + 2 vb(c) dot vb(r) + l abs(vb(c))^2) - abs(vb(r) + l vb(c))^2 = l v - abs(vb(r))^2\
  &= t^2 - x^2 - y^2 - z^2
$]
从而
$
  S^TT g S = g
$
以及
$
  S^(-1) (alpha,beta) = S(-alpha, -beta)
$

对于群$"ISO"(2)$，有这样的乘法法则
$
  S(overline(alpha), overline(beta)) S(alpha, beta) = S(overline(alpha) + alpha, overline(beta) + beta)
$
$
  R(overline(theta)) R(theta) = R(overline(theta) + theta)
$

$
  R(theta) S(alpha, beta) R^(-1) (theta) & = S(alpha cos(theta) + beta sin(theta), - alpha sin(theta) + beta cos(theta)) \
                      mat(alpha'; beta') & = mat(cos theta, sin theta; -sin theta, cos theta) mat(alpha; beta)
$
即旋转会将参数$alpha,beta$当成二维矢量来旋转。于是$"ISO"(2)$群的元素可以表示为
$
  W(overline(theta), overline(vb(c))) W(theta, vb(c)) = W(overline(theta) + theta, overline(vb(c)) + r(overline(theta)) vb(c))
$
这就是
$
  "ISO"(2) = RR^2 times.r "SO"(2)
$

我们可以知道$W$是由二维矢量平移一个矢量$(alpha, beta)$，再绕$z$轴旋转一个角度$theta$构成的。于是$"ISO"(2)$群的不可约表示可以由二维矢量平移的不可约表示和绕$z$轴旋转的不可约表示来描述。

对于一般的$W(Lambda, p)$，我们可以从$Lambda,p$提取出$theta, alpha, beta$：
#text(size: 0.85em)[$
  W(Lambda, p) q &= S(alpha, beta) R(theta) q = mat(1 + zeta, alpha, beta, - zeta; alpha, 1, 0, -alpha; beta, 0, 1, -beta; zeta, alpha, beta, 1 - zeta) mat(1, 0, 0, 0; 0, cos(theta), sin(theta), 0; 0, -sin(theta), cos(theta), 0; 0, 0, 0, 1) mat(q^0; q^1; q^2; q^3) \
  &= mat((1 + zeta) q^0 - zeta q^3 + q^1 (alpha cos theta - beta sin theta) + q^2 (alpha sin theta + beta cos theta); q^1 cos theta + q^2 sin theta + alpha (q^0 - q^3); - q^1 sin theta + q^2 cos theta + beta (q^0 - q^3); zeta q^0 + (1 - zeta) q^3 + q^1 (alpha cos theta - beta sin theta) + q^2 (alpha sin theta + beta cos theta))
$]
在目标动量处选择横向单位基$vb(a)'', vb(b)''$，则有
#text(size: 0.82em)[$
  q^1 cos theta + q^2 sin theta + alpha (q^0 - q^3) = vb(a)''^TT vb(q)''_perp = vb(a)''^TT Lambda vb(q)_perp = a''^i (Lambda_(i 0) (q^0 - q^3)/u + Lambda_(i j) (q^1 a^j + q^2 b^j))\
  - q^1 sin theta + q^2 cos theta + beta (q^0 - q^3) = vb(b)''^TT vb(q)''_perp = vb(b)''^TT Lambda vb(q)_perp = b''^i (Lambda_(i 0) (q^0 - q^3)/u + Lambda_(i j) (q^1 a^j + q^2 b^j))
$]
从而
$
  cos theta = a''^i Lambda_(i j) a^j = b''^i Lambda_(i j) b^j, sin theta = b''^i Lambda_(i j) a^j = - a''^i Lambda_(i j) b^j\
  alpha = a''^i Lambda_(i 0)/u, beta = b''^i Lambda_(i 0)/u
$
其中$theta$是与$vb(p)$垂直的矢量$vb(a),vb(b)$在经过Lorentz变换$Lambda$后形成的矢量$Lambda_(i j) a^j vu(e)^i, Lambda_(i j) b^j vu(e)^i$和与$Lambda vb(p)$垂直的$vb(a)'',vb(b)''$之间的夹角
$
  e_a = (0, vb(a)), e_a dot p = 0, e_a^2 = -1\
  X = Lambda e_a, X^2 = -1, X dot Lambda p = 0\
$
从而
$
  X^0 = vu(p)'' dot vb(X), vb(X)_T = vb(X) - X^0 vu(p)''
$
从而
$
  vb(X)_T = cos theta vb(a)'' - sin theta vb(b)'', vb(X)_T^2 = -1
$
$alpha, beta$是与$vb(p)$垂直的矢量$vb(a),vb(b)$在经过Lorentz变换$Lambda$后形成的矢量$Lambda_(i 0) a^i, Lambda_(i 0) b^i$在与$Lambda vb(p)$垂直的矢量$vb(a)'',vb(b)''$上的投影。

这样就可以回到我们先前对特殊情况的推导
- $Lambda$是*纯空间转动*
  $
    vb(a)'' = R_3 vb(a), vb(b)'' = R_3 vb(b), Lambda_(i j) = R_(i j), Lambda_(i 0) = 0
  $
  这里我们把末端横向量基随$cal(R)$进行了搬动，则
  $
    theta = alpha = beta = 0
  $
  从而
  $
    W(cal(R), p) = I
  $
- $Lambda$是*沿$vb(p)$的boost*
  $
    vb(a)'' = vb(a), vb(b)'' = vb(b), Lambda_(i j) = delta_(i j) +(gamma - 1) hat(p)^i hat(p)^j, Lambda_(i 0) = sqrt(gamma^2 - 1) hat(p)^i
  $
  则
  $
    theta = alpha = beta = 0
  $
  从而
  $
    W(cal(B)_parallel, p) = I
  $
- $Lambda$是*一般沿$vu(p)'$的boost*
  $
    cos theta & = vb(a)'' dot vb(a) + (gamma' - 1) vb(a)'' dot vu(p)' vb(a) dot vu(p) \
              & = vb(b)'' dot vb(b) + (gamma' - 1) vb(b)'' dot vu(p)' vb(b) dot vu(p) \
    sin theta & = vb(a)'' dot vb(b) + (gamma' - 1) vb(a)'' dot vu(p)' vb(b) dot vu(p) \
              & = - vb(b)'' dot vb(a) - (gamma' - 1) vb(b)'' dot vu(p)' vb(a) dot vu(p)
  $
  由
  $
    alpha = sqrt(gamma'^2 - 1) vb(a)'' dot vu(p)', beta = sqrt(gamma'^2 - 1) vb(b)'' dot vu(p)'\
    gamma' = 1/2 (abs(vb(p)')/kappa + kappa/abs(vb(p)'))
  $
  最终方向满足
  $
    vb(p)'' parallel vb(p) + vu(p)' (sqrt(gamma'^2 - 1) + (gamma' - 1) vu(p)' dot vu(p))\
  $
- 最一般的*Lorentz变换*$Lambda = cal(R)' cal(B)$，则
  $
    W(Lambda, p) & = L^(-1) (Lambda p) Lambda L(p) = L^(-1) (cal(R') cal(B) p) cal(R') cal(B) L(p) \
                 & = L^(-1) (cal(R') cal(B) p) cal(R') L(cal(B) p) L^(-1) (cal(B) p) cal(B) L(p) \
                 & = W(cal(R'), cal(B) p) W(cal(B), p) = W(cal(B), p)
  $

#theorem(subname: [无质量正能单粒子态的Lorentz变换诱导的小群元素])[
  对无质量的正能单粒子态，Lorentz变换$Lambda$诱导的小群元素$W(Lambda, p)$是由二维矢量平移一个矢量$(alpha, beta)$，再绕$z$轴旋转一个角度$theta$构成的。
  $
    W(Lambda, p) = W(cal(B), p)
  $
  其中
  $
    Lambda = cal(R)' cal(B)\
    W(theta, alpha, beta) = S(alpha, beta) R(theta)
  $
  而$Lambda$与$theta, alpha, beta$的关系为
  $
    cos theta = a''^i Lambda_(i j) a^j = b''^i Lambda_(i j) b^j, sin theta = b''^i Lambda_(i j) a^j = - a''^i Lambda_(i j) b^j\
    alpha = a''^i Lambda_(i 0)/u, beta = b''^i Lambda_(i 0)/u
  $
]

#note(subname: [球极投影])[
  我们前面讨论过$S$矩阵
  $
    S^mu_(" "nu) =^(zeta = (alpha^2 + beta^2)/2) mat(1 + zeta, alpha, beta, - zeta; alpha, 1, 0, -alpha; beta, 0, 1, -beta; zeta, alpha, beta, 1 - zeta)\
    x'^mu = S^mu_(" "nu) x^nu = mat((1 + zeta) t - zeta z + alpha x + beta y; t alpha + x - alpha z; t beta + y - beta z; t zeta + z (1 - zeta) + alpha x + beta y)
  $
  注意到有
  $
    l' = t' - z' = t - z = l
  $
  以及
  $
    x' + i y' = (alpha + i beta) (t - z) + (x + i y)\
    vb(r)' = vb(r) + l vb(c), vb(c) = (alpha, beta)
  $
  因此
  $
    (x' + i y')/(t' - z') = (x + i y)/(t - z) + (alpha + i beta)
  $
  定义复坐标
  $
    xi = (x + i y)/(t - z) => xi' = (x' + i y')/(t' - z') = xi + (alpha + i beta)
  $
  所以在复平面$xi$上，$S(alpha, beta)$是一个平移变换，平移矢量为$alpha + i beta$。

  限制在非零未来光锥
  $
    t^2 = x^2 + y^2 + z^2, t > 0\
    X = x/t, Y = y/t, Z = z/t
  $
  从而光锥上的传播方向可以由单位球面上的点表示
  $
    xi = (X + i Y)/(1 - Z)
  $
  这正是从北极$(0,0,1)$做球极投影得到的复平面坐标：从北极经点面$P$作直线，交赤道平面为$P'$
  $
    P' = (X/(1-Z), Y/(1-Z), 0) = (Re(xi), Im(xi), 0)
  $
  北极自己对应$xi = oo$，其逆变换为
  $
    P = ((xi + overline(xi))/(xi overline(xi) + 1), (xi - overline(xi))/(i (xi overline(xi) + 1)), (xi overline(xi) - 1)/(xi overline(xi) + 1))
  $
  其中有
  $
    abs(xi)^2 = (X^2 + Y^2)/(1 - Z)^2 = (1 + Z)/(1 - Z) => Z = (abs(xi)^2 - 1)/(abs(xi)^2 + 1)\
    X + i Y = xi(1- Z) = 2 xi/(abs(xi)^2 + 1)
  $
  #newpara()
  事实上Lorentz变换在光锥上的作用是
  $
           S: & xi |-> xi + (alpha + i beta) \
    R(theta): & xi |-> e^(i theta) xi \
    B_z (v) : & xi |-> v xi
  $
]

#figure(
  image("pic/2026-09-29-12-27-31.png", width: 80%),
  numbering: none,
)

===== 无质量的正能单粒子态的标记

最后我们从小群矩阵推导其生成元和代数。

考虑
$
  W(theta, alpha, beta)^mu_(" "nu) = g^mu_(" "nu) + omega^mu_(" "nu) + O(theta^2, alpha^2, beta^2)
$
其中
$
  omega^mu_(" "nu) = mat(0, alpha, beta, 0; alpha, 0, theta, - alpha; beta, - theta, 0, - beta; 0, alpha, beta, 0)
$
则
$
  U(I + omega) = I + i/2 omega_(mu nu) J^(mu nu) + O(theta^2, alpha^2, beta^2)\
  omega_(01) = alpha, omega_(02) = beta, omega_(13) = alpha, omega_(23) = beta, omega_(12) =- theta
$
因此在Lorentz群的生成元中
$
  1/2 omega_(mu nu) J^(mu nu) = alpha (J^(01) + J^(13)) + beta (J^(02) + J^(23)) - theta J^(12) = alpha A + beta B + theta J^3
$
从而有
$
  U(W(theta, alpha, beta)) = I + i alpha A + i beta B + i theta J^3 + O(theta^2, alpha^2, beta^2)
$
其中
$
  A = J^2 + K^1, B = - J^1 + K^2
$
其中$A,B$都是Hermite算符。利用共轭变换
$
  R(theta) S(alpha, beta) R^(-1) (theta) = S(alpha cos(theta) + beta sin(theta), - alpha sin(theta) + beta cos(theta))
$
展开到一阶
$
  U(R) (I + i alpha A + i beta B) U^(-1) (R) \
  = I + i (alpha cos theta + beta sin theta) A + i (- alpha sin theta + beta cos theta) B
$
从而
$
  U(R) A U^(-1) (R) = cos theta A - sin theta B\
  U(R) B U^(-1) (R) = sin theta A + cos theta B
$
而
$
  U(R) = I + i theta J^3 + O(theta^2)
$
便有对易关系
$
  [J^3, A] = i B, [J^3, B] = - i A, [A,B] = 0
$
其中$[A, B] = 0$是Poincaré代数中直接给出的对易关系。进而
$
  [J^3, A^2 + B^2] = 0
$
这就有点像平移生成元
$
  [J^3, P_x] = i P_y, [J^3, P_y] = - i P_x, [P_x, P_y] = 0
$
#newpara()
以及动量算符
$
  [P^i, A] = i delta_(i l) (P^3 - H) - i delta_(i 3) P^1\
  [P^i, B] = i delta_(i 2) (P^3 - H) - i delta_(i 3) P^2
$
Hamilton算符$H = P^0$，于是
$
  [H, A] = - i P^1, [H, B] = - i P^2
$
而且对于参考动量态
$
  P^1 = P^2 = 0, P^3 = H = kappa
$
在参考动量态$vb(P),A,B$相互对易，取其共同本征态
$
  A Psi_(k,a,b) = a Psi_(k,a,b), B Psi_(k,a,b) = b Psi_(k,a,b), P^mu Psi_(k,a,b) = k^mu Psi_(k,a,b)
$
对其作旋转变换
$
  Psi_(k,a,b)^theta = U^(-1) (R(theta)) Psi_(k,a,b)
$
于是
$
  A Psi_(k,a,b)^theta & = U^(-1) (R(theta)) U(R(theta)) A U^(-1) (R(theta)) Psi_(k,a,b) \
                      & = U^(-1) (R(theta)) (cos theta A - sin theta B) Psi_(k,a,b) \
                      & = (a cos theta - b sin theta) Psi_(k,a,b)^theta \
$
同理
$
  B Psi_(k,a,b)^theta = (a sin theta + b cos theta) Psi_(k,a,b)^theta
$
这相当于一个二维矢量的旋转变换。*但在物理上没有看到无质量粒子具有$theta$描述的连续自由度，这要求$a=b=0$。*
$
  A Psi_(k,0,0) = B Psi_(k,0,0) = 0
$
进一步可以选择这些态为$J^3$的本征态
$
  J^3 Psi_(k,sigma) = sigma Psi_(k,sigma), A Psi_(k,sigma) = B Psi_(k,sigma) = 0, P^mu Psi_(k,sigma) = k^mu Psi_(k,sigma)
$
现在动量$vb(k)$沿$z$方向，$sigma$是角动量沿运动方向的投影，称之为*螺旋度*。

对有限大的$theta,alpha,beta$
$
  U(S(alpha, beta)) = e^(i alpha A + i beta B) = I\
  U(R(theta)) = e^(i theta J^3)
$
从而
$
  U(W(theta, alpha, beta)) Psi_(k,sigma) = e^(i theta sigma) Psi_(k,sigma)
$
得到表示
$
  D_(sigma' sigma) (W) = e^(i theta sigma) delta_(sigma' sigma)
$
从而在连通Poincaré变换中，固定$sigma$的不可约表示会混合到另一个螺旋度
$
  U(Lambda) Psi_(p,sigma) = sqrt((Lambda p)^0/p^0) sum_(sigma') D_(sigma' sigma) (W(Lambda, p)) Psi_(Lambda p, sigma') = sqrt((Lambda p)^0/p^0) e^(i theta sigma) Psi_(Lambda p, sigma)
$
一份固定的螺旋度不可约表示，在每一个固定动量处是一维的。


#theorem(subname: [无质量正能单粒子态的螺旋度不可约表示])[
  对无质量的正能单粒子态，螺旋度$sigma$是沿运动方向的角动量投影，螺旋度不可约表示是由固定螺旋度$sigma$的态组成的。
  $
    U(Lambda) Psi_(p,sigma) = sqrt((Lambda p)^0/p^0) e^(i theta sigma) Psi_(Lambda p, sigma)
  $ <text.red>
]


#newpara()

对于Poincaré的两个Casimir算符
$
  P^mu P_mu Psi_(p,sigma) = 0
$
这是因为其无质量，而
$
  W^mu W_mu Psi_(p,sigma) = N(p) U(L(P)) W^mu W_mu psi_(k,sigma)
$
其中
$
  W^mu = 1/2 epsilon^(mu nu rho sigma) P_nu J_(rho sigma)
$
我们可以计算
#text(size: 0.775em)[$
  & W^mu W_mu psi_(k,sigma) \
  & = W^mu kappa/2 (epsilon_mu^(" "0 rho sigma) - epsilon_mu^(" "3 rho sigma)) J_(rho sigma) psi_(k,sigma) \
  & = kappa^2/4 (epsilon^(mu 0 rho' sigma') - epsilon^(mu 3 rho' sigma')) (epsilon_(mu)^(" "0 rho sigma) - epsilon_(mu)^(" "3 rho sigma)) J_(rho' sigma') J_(rho sigma) psi_(k,sigma) \
  & = kappa^2/4 (epsilon^(mu 0 rho' sigma') epsilon_(mu)^(" "0 rho sigma) + epsilon^(mu 3 rho' sigma') epsilon_(mu)^(" "3 rho sigma) - epsilon^(mu 0 rho' sigma') epsilon_(mu)^(" "3 rho sigma) - epsilon^(mu 3 rho' sigma') epsilon_(mu)^(" "0 rho sigma)) J_(rho' sigma') J_(rho sigma) psi_(k,sigma)\
  & = kappa^2/4 (- epsilon^(k 0 rho' sigma') epsilon^(k 0 rho sigma) + epsilon^(0 3 rho' sigma') epsilon^(0 3 rho sigma) - epsilon^(k 3 rho' sigma') epsilon^(k 3 rho sigma) + epsilon^(k 0 rho' sigma') epsilon^(k 3 rho sigma) + epsilon^(k 3 rho' sigma') epsilon^(k 0 rho sigma)) J_(rho' sigma') J_(rho sigma) psi_(k,sigma)\
  & = kappa^2/4 (-2 J_(i j) J_(i j) + 2 J_( a b) J_( a b) - 4 J_(0 a) J_(0 a) + 4 J_(23) J_(02) + 4 J_(13) J_(01) + 4 J_(02) J_(23) + 4 J_(01) J_(13)) psi_(k,sigma) = 0\
  & = - kappa^2 (J^(a 3) J^(a 3) + J^(0 a) J^(0 a) + J^(2 3) J^(0 2) + J^(1 3) J^(0 1) + J^(0 2) J^(2 3) + J^(0 1) J^(1 3)) psi_(k,sigma)\
  & = - kappa^2 ((J^(1 3) + J^(0 2))^2 + (J^(2 3) - J^(0 1))^2) psi_(k,sigma) = - kappa^2 ((J^2 + K^1)^2 + (- J^1 + K^2)^2) psi_(k,sigma) \
  & = - kappa^2 (A^2 + B^2) psi_(k,sigma) = - kappa^2 (a^2 + b^2) psi_(k,sigma) = 0
$]
其中第四个等号分离时间、空间求和指标，$A,B$直接控制第二个Poincaré Casimir算符$W^mu W_mu$的本征值。由于$A,B$在无质量粒子态上本征值为零，因此$W^mu W_mu$在无质量粒子态上本征值为零。

在参考动量处，由 Pauli–Lubanski 定义直接得到
$
  W^0 & = kappa J^3 \
  W^1 & = kappa (J^1 - K^2) = - kappa B \
  W^2 & = kappa (J^2 + K^1) = kappa A \
  W^3 & = kappa J^3
$
这里等式理解为在参考动量子空间上的作用。所以
$
  W^mu W_mu = - kappa^2 (A^2 + B^2)
$
时间分量和纵向分量完全抵消，剩下的是两个横向小群生成元的平方。

在$A=B=0$的分支，Pauli–Lubanski矢量只剩沿参考零动量的部分
$
  P_mu W^mu = 0 => W^3 Psi_k = W^0 Psi_k
$
从而
$
  W^3 Psi_k = kappa J^3 Psi_k = kappa sigma Psi_k
$
$W^mu$与$P^mu$都按四矢量变换。因此对
$
  Psi_(p,sigma) = N(p) U(L(p)) Psi_(k,sigma)
$
有
$
  W^mu Psi_(p,sigma) & = N(p) U(L(p)) W^mu Psi_(k,sigma) \
                     & = sigma L^mu_(" "nu) p^nu Psi_(p,sigma) \
                     & = sigma p^mu Psi_(p,sigma)
$
特别地
$
  W^0 Psi_(p,sigma) = sigma p^0 Psi_(p,sigma)
$
并且有
$
  W^0 = vb(P) dot vb(J) , p^0 = abs(vb(p))
$
从而
$
  (vb(P) dot vb(J))/abs(vb(P)) Psi_(p,sigma) = sigma Psi_(p,sigma)
$
#newpara()

注意到
$
  W^mu P_mu = 0 => W^0 = (vb(P) dot vb(W))/P^0
$
其中
$
  [P^mu, W^nu] = 0
$
从而
$
  vb(W)_perp = vb(W) - (vb(P) dot vb(W))/P^0 vb(P)/P^0
$

沿光的传播方向追赶，观察者会看到频率降低。只要快度有限，光子的能量仍大于零，因而没有光子静止系。对有限螺旋度表示，自旋标签由绕动量方向的转动给出。

=== 非齐次 Lorentz 变换的拓扑性质 $RR^4 times RR^3 times S_3\/ZZ_2$

我们后面会说明$cal(P)_+^arrow.t = "ISO"^+(1,3)$和$RR^4 times RR^3 times S_3\/ZZ_2$在拓扑上同胚
$
  "ISO"^+(1,3) = RR^(1,3) times.r "SO"^+(3,1) tilde.eq RR^4 times RR^3 times S_3\/ZZ_2
$
- 有4个连续自由度像平移空间
- 有3个自由度像 boost
- 有3个旋转自由度组成 $S^3\/ZZ_2$

为此，我们先证明非齐次 Lorentz 变换 $"SO"^+(3,1)$ 和 $"SL"(2,CC)\/ZZ_2$ 的等价性。

Lorentz 变换有 6 个自由度，这是因为
$
  Lambda^TT g Lambda = g
$
给出10个约束条件，而$Lambda$是一个$4 times 4$矩阵，有16个自由度。

Lorentz 变换作用于四维矢量$V^mu$，但是四维矢量可以重新写成一个 $2 times 2$ Hermitian 矩阵。对四矢量$V^mu$的$"SL"(2,CC)$*左手*变换
$
  V^mu sigma_mu = mat(V^0 + V^3, V^1 - i V^2; V^1 + i V^2, V^0 - V^3) = v
$
其中$sigma$是Pauli矩阵
$
  sigma^mu = (I, sigma_x, sigma_y, sigma_z)\
  sigma_x = mat(0, 1; 1, 0), sigma_y = mat(0, -i; i, 0), sigma_z = mat(1, 0; 0, -1)
$
并且注意到
$
  v = v^dagger
$
这是Hermitian矩阵，且注意到其行列式
$
  det v = (V^0)^2 - (V^1)^2 - (V^2)^2 - (V^3)^2 = V_mu V^mu
$
Lorentz 不变量$V^2$成为了矩阵的不变量$det v$。四维 Minkowski 范数，恰好等于一个二阶 Hermitian 矩阵的行列式。

#note[
  $"SL"(n, FF)$在$FF$上定义为行列式为1的$n times n$矩阵的群，称为特殊线性群。
]
#newpara()
现在考虑$"SL"(2,CC)$如何产生 Lorentz 变换，考虑
$
  v -> lambda v lambda^dagger
$
其中$lambda in "SL"(2,CC)$，就有
$
  det lambda = 1
$
可以保持
$
  det v' = det v
$
即 Lorentz 不变量保持不变。于是我们可以定义一个 Lorentz 变换
$
                                V^mu & -> Lambda^mu_(" "nu) V^nu \
  lambda V^mu sigma_mu lambda^dagger & = Lambda^mu_(" "nu)(lambda) V^nu sigma_mu
$
#newpara()

考虑到
$
  (lambda overline(lambda)) V^mu sigma_mu (lambda overline(lambda))^dagger &= lambda (overline(lambda) V^mu sigma_mu overline(lambda)^dagger) lambda^dagger = lambda Lambda^mu_(" "nu)(overline(lambda)) V^nu sigma_mu lambda^dagger\
  & = Lambda^mu_(" "rho)(lambda) Lambda^rho_(" "nu)(overline(lambda)) V^nu sigma_mu
$
就有
$
  Lambda(lambda overline(lambda)) = Lambda(lambda) Lambda(overline(lambda))
$
以及
$
  Lambda(- lambda) = Lambda(lambda)
$
这就是$ZZ_2$对称性的来源。从而
$
  "SO"(3,1)^+ tilde.eq "SL"(2,CC)\/{plus.minus I} = "SL"(2,CC)\/ZZ_2
$
#newpara()
同样地，也有对四矢量$V^mu$的$"SL"(2,CC)$*右手*变换
$
  V^mu overline(sigma)_mu = mat(V^0 - V^3, - V^1 + i V^2; - V^1 - i V^2, V^0 + V^3) = overline(v) = overline(v)^dagger
$
也有
$
  det v V_mu V^mu
$
Lorentz变换由
$
  V^mu &-> overline(Lambda)^mu_(" "nu) V^nu\
  overline(lambda) V^mu overline(sigma)_mu overline(lambda)^dagger &= overline(Lambda)^mu_(" "nu)(overline(lambda)) V^nu overline(sigma)_mu
$
给出，其中
$
  overline(Lambda) = cal(P) Lambda cal(P)^(-1)
$

#newpara()

考虑$"SL"(2,CC)$的拓扑性质，对于任意$lambda in "SL"(2,CC)$只需要满足
$
  det lambda = 1
$
#note(subname: [极分解定理])[
  极分解定理（polar decomposition）：任何可逆复方阵$A$，都能唯一写成$A = U H$，其中$U$是酉矩阵，$H$是正定 Hermitian 矩阵。
  $
    U U^dagger = I, H = H^dagger > 0
  $
  这类似于复数的极形式：
  $
    z = r e^(i theta)
  $
  一个复数可以分解成“正的模长”乘以“单位相位”；极分解则是它的矩阵推广。
]
可以做极分解
$
  lambda = u e^h\
$
满足关系
$
  u u^dagger = I, det u = 1
$
$
  h = h^dagger, tr h = 0
$
$
  tr (u v u^dagger) = tr v = 2 V^0
$
我们下面说明
$
  lambda in "SL"(2,CC) tilde.eq RR_3 times S_3
$
#newpara()
$u$对应$"SU"(2)$的旋转部分
$
  det u = 1 => u in "SU"(2) tilde.eq S_3
$
则有
$
  u = mat(d + i e, f + i g; - f + i g, d - i e), d^2 + e^2 + f^2 + g^2 = 1
$
这是一个三维球面$S_3$。而$h$对应三维实空间$RR_3$的boost部分
$
  tr h = 0 => h = mat(a, b + i c; b - i c, - a), a,b,c in RR
$
其中$a,b,c in RR$，从而$h$对应三维实空间$RR_3$。于是一个一般的Lorentz变换可以写成
$
  lambda = u e^h, u in "SU"(2), h\
  "SO"(3,1)^+ tilde.eq "SL"(2,CC)\/ZZ_2 tilde.eq RR_3 times S_3\/ZZ_2
$
而对于非齐次Lorentz变换即Poincaré变换，加入四维平移，Poincaré群与恒等元连通的部分为
$
  cal(P)_+^arrow.t = "translation" times.r "SO"(3,1)^+ tilde.eq RR_4 times RR_3 times S_3\/ZZ_2
$
我们说这是双连通的
- $RR^4,RR^3$是单连通的
- $S_3\/ZZ_2$是双连通的：$u -> -u$分成两类

  例如
  $
    lambda(theta) = mat(e^(i theta/2), 0; 0, e^(-i theta/2))
  $
  对应绕第三轴转$theta$的转动
  $
    - lambda(theta) & = lambda(theta + 2 pi) \
      lambda(theta) & = lambda(theta + 4 pi)
  $

  #note(subname: [单连通])[
    连通指空间内任意两个点都能通过一条连续路径相连。*单连通（simply connected）*还要求：任何闭合路径都能够在这个空间内部，连续收缩成一个点。一个典型例子是平面$RR^2$
    #figure(
      image("pic/1-1.svg", width: 80%),
      numbering: none,
    )
    左边的闭合路径可以不断缩小，最终变成一个点。右边如果删去了中央小圆盘，那么绕这个洞一圈的路径，就不能在不穿过洞的前提下缩成一点。注意，这里讨论的是路径能否变形，而不是长度、面积或变换矩阵是否连续。

    对任意闭合路径
    $
      gamma: [0,1] -> RR^n, gamma(0)=gamma(1)=x_0
    $
    可以写出收缩
    $
      H(s,t) = (1-s)gamma(t) + s x_0
    $
    从而闭合路径可以连续收缩到一点。

    注意到
    $
      "SU"(2) tilde.equiv_"top" S_3\
      "SO"(3) tilde.eq S_3\/{plus.minus I}
    $
    从而
    $
      "SO"(3) tilde.equiv_"top" S^3\/ZZ_2
    $
    这个空间又称为三维实射影空间：$RR PP^3$。

    但在商空间$S^3\/ZZ_2$中，我们规定$u = (a,b,c,d), -u=( -a,-b,-c,-d)$表示同一个点
    $
      u tilde - u
    $
    假设一条路径从恒等元$I$出发，在$"SO"(3)$ 中绕一圈后回到 $I$。将它提升（lift）到覆盖空间$"SU"(2)$中，且指定起点为$I$，则路径的终点为$I, -I$。这是因为二者对应同一个$"SO"(3)$元素
    - 终点为 $I$：属于可以连续收缩的路径类
    - 终点为 $-I$：属于不能连续收缩的路径类
    因为如果它在$"SO"(3)$中能连续收缩成一点，那么收缩过程可以提升到$"SU"(2)$中，并保持路径起点为$I$。这个连续过程中，提升路径的终点只能在${I,-I}$中取值。由于这两个点是离散的，终点不能在连续形变中从$-I$跳成$I$。所以这种收缩不可能存在。

    上面的$lambda(theta)$是$"SU"(2)$中的一条连续路径，对应绕第三轴的空间旋转。考虑绕$z$轴旋转：
    $
      gamma(theta)=R_z (theta)
    $
    当$theta in [0, 2pi]$，起点和终点都是$I_3$，因此这是$"SO"(3)$中的一条闭合路径。起点和终点都是$I_3$，因此这是$"SO"(3)$中的一条闭合路径。但它提升到$"SU"(2)$后：
    $
      I ->^(theta:0->2pi) - I
    $
    提升路径并不闭合，所以原路径不可收缩。再绕一次才
    $
      I ->^(2pi) - I ->^(2pi) I
    $
    这一次，它在$"SU"(2)$中成为闭合路径。

    由于$"SU"(2) tilde.equiv S^3$单连通，它可以在$"SU"(2)$中连续收缩成一点；将整个收缩投影到$"SO"(3)$，就得到$4pi$旋转路径在$"SO"(3)$中的收缩。
  ]
  双连通的意思是任意走同一路径的两遍的双圈可以连续收缩到一点。

  普通群表示要求
  $
    U(g_2) U(g_1) = U(g_2 g_1)
  $
  但量子力学中的物理态是 Hilbert 空间中的射影态
  $
    ket(psi) tilde e^(i phi) ket(psi)
  $
  因此，两个算符如果只差一个整体相位，对量子射线的作用就相同。Wigner 定理允许对称性在 Hilbert 空间上形成射影表示：
  $
    U(g_2) U(g_1) = e^(i omega(g_2, g_1)) U(g_2 g_1)
  $
  其中$e^{i omega}$是一个与态无关的相位。先做$Lambda$再做$overline(Lambda)$，与做联合变换$overline(Lambda) Lambda$只差一个相位。
  - 一个圈
    $
      1 => Lambda => overline(Lambda) Lambda => 1\
      U^(-1) (overline(Lambda) Lambda) U(overline(Lambda)) U(Lambda)
    $
  - 两个圈可以被连续收缩到一点
    $
      (U^(-1) (overline(Lambda) Lambda) U(overline(Lambda)) U(Lambda))^2 = 1
    $
    则有
    $
      U(overline(Lambda)) U(Lambda) = plus.minus U(overline(Lambda) Lambda)
    $
  第三轴转$4pi$角的Lorentz转动等于单位元。对角动量第三分量本征值为$sigma$的态
  $
    e^(4 pi i sigma) = 1
  $
  从而$sigma$必须是整数和半整数。


  #theorem(subname: [Poincaré群的拓扑性质])[
    连通的Poincaré群$cal(P)_+^arrow.t = "ISO"^+(1,3)$在拓扑上同胚于
    $
      RR^4 times RR^3 times S_3\/ZZ_2
    $
    其中$RR^4$是平移空间，$RR^3$是boost空间，$S_3\/ZZ_2$是旋转空间。由于$S_3\/ZZ_2$是双连通的，量子态可以形成射影表示，允许自旋为整数和半整数。
  ]

#newpara()

最后我们总结*有质量的正能单粒子态与无质量的正能单粒子态的差别*。

前面我们主要研究的是数学问题：
$
  "Poincaré 群" -> "little group" -> "不可约表示" -> "质量、自旋或螺旋度"
$
回到物理，我们关注为什么有质量和无质量的粒子拥有不同数量的物理自由度？当粒子的质量趋于零时，多出来的自由度去了哪里？这件事又为什么与规范对称性（gauge symmetry）、Higgs 机制和相互作用的幺正性有关？

有质量与无质量粒子为什么状态数不同？
- 有质量的正能单粒子态有$2j + 1$个态
- 无质量正能单粒子态在通常的有限螺旋度分类中，考虑空间反射后，最多有两个对应的螺旋度态
  - 无质量粒子并不因为 Poincaré 对称性就一定具有两个态。一份固定螺旋度$lambda$的不可约表示，在每个动量处只有一个螺旋度态。如果理论还具有空间反射对称性，则非零$lambda$通常需要同时具有$-lambda$。上表讨论的就是这类成对的有限螺旋度表示。
- 也就是说，对自旋为$0$和$1/2$的态，有无质量的单粒子态的数目是一样的
- 对自旋$≥1$的态，有无质量的单粒子态的数目是不一样的

从有质量变成无质量，多余的自由度去了哪里？
- 从有质量的零质量极限看自旋$≥1$的无质量态，极限存在需理论使多余的自由度观测不到：理论要求存在*规范对称性*。
- 反过来，对自旋$≥1$态的理论，若零质量极限存在，理论规范对称性的破坏必须与质量相关，而与其它类型的相互作用无关。
- 这就是质量起源和规范对称性破缺。
在无质量规范场的物理描述中，一些配置成为规范冗余；但在完整零质量极限中，这些自由度也可能重新组织为独立的标量或其他低螺旋度场，因此不能无条件说它们消失。因为要求无质量高自旋粒子既具有正确的物理偏振，又能使用局域 Lorentz 协变场描述，并拥有一致的相互作用，便自然引入规范等价关系。这些等价关系进一步约束散射幅度和允许的相互作用结构。由此进入规范场论。
#note[
  *从有质量粒子的零质量极限去看无质量态，多余的自由度是否会随着质量变小而逐渐变得无法观测？*

  我们先用自旋1做具体计算，因为它既能解释粒子状态数的变化，也能直接联系 Maxwell 场和规范对称性——从 Proca 场到 Maxwell 场。

  有质量自旋1：Proca 场有三个物理自由度。考虑一个实矢量场$A_mu (x)$
  $
    F_(mu nu) = partial_mu A_nu - partial_nu A_mu
  $
  它的有质量Lagrangian是
  $
    cal(L)_"Proca" = - 1/4 F_(mu nu) F^(mu nu) + 1/2 m^2 A_mu A^mu
  $
  通过 Euler–Lagrange 方程，得到
  $
    partial_mu F^(mu nu) + m^2 A^nu = 0
  $
  将$F^(mu nu)$的表达式代入，得到
  $
    partial_mu F^(mu nu) = square A^nu - partial^nu (partial_mu A^mu)\
    square A^nu - partial^nu (partial_mu A^mu) + m^2 A^nu = 0
  $
  而且对$nu$求导，得到
  $
    m^2 partial_nu A^nu = 0
  $
  对于$m != 0$，有
  $
    partial_nu A^nu = 0
  $
  这不是我们额外指定的 gauge condition，而是有质量场运动方程自身要求的约束。代回运动方程：
  $
    square A^nu + m^2 A^nu = 0
  $
  矢量场有四个分量，而且有一个约束$partial_nu A^nu = 0$，因此有三个自由度。

  取粒子沿$z$方向运动：
  $
    p^mu = (E,0,0,p), E = sqrt(p^2 + m^2)
  $
  则
  $
    A^mu (x) = epsilon^mu (p) e^(- i p dot x)
  $
  约束为
  $
    p_mu epsilon^mu (p) = 0
  $
  选择满足约束的三个偏振基
  $
    epsilon^mu_1 (p) = (0,1,0,0), epsilon^mu_2 (p) = (0,0,1,0), epsilon^mu_L (p) = (p/E, 0, 0, E/p)
  $
  用圆偏振基组合前两个横向态：
  $
    epsilon^mu_plus.minus = 1/sqrt(2) (epsilon^mu_1 plus.minus i epsilon^mu_2)
  $
  就得到三个螺旋度态：$lambda = +1, -1, 0$。这就是有质量自旋1的三个自由度。

  现在考虑$m=0$的情形。把Lagrangian中的质量项去掉，得到 Maxwell 场的 Lagrangian
  $
    cal(L)_"Maxwell" = - 1/4 F_(mu nu) F^(mu nu)
  $
  此时运动方程变成
  $
    partial_mu F^(mu nu) = 0
  $
  关键变化是：当我们再次取散度时，得到的仅仅是$0=0$，而没有$partial_nu A^nu = 0$的约束。与此同时Lagrangian具有规范不变性
  $
    A_mu (x) -> A_mu (x) + partial_mu chi(x)
  $
  所以$F_(mu nu)$，Lagrangian和运动方程都不变。这就是*规范冗余*（gauge redundancy）。在适当边界条件下，可以施加 Lorenz gauge：
  $
    partial_mu A^mu = 0
  $
  它把四个分量中的一个组合约束住；但仍有满足
  $
    square chi = 0
  $
  的剩余规范变换，可以消去另一个非物理自由度。因此因此
  $
    4 - 1 - 1 = 2
  $
  最终只剩两个横向偏振：
  $
    lambda = +1, -1
  $
  这里的自由度计数是对自由平面波模的简写；严格的约束Hamilton分析也给出相同的两个传播自由度。

  物理图像是真正传播的是横向电磁场
  - 有质量自旋1：两个横向偏振加一个纵向偏振，合计三个自由度
  - 无质量电磁波：在真空中，物理电磁波的独立传播偏振只有两个横向方向
  所以自由度减少的根本原因，是无质量理论拥有了规范冗余，某些四势配置不再代表不同的物理态。

  无质量参考动量的小群为$"ISO"(2)$，包含$S(alpha,beta)$，现在取两个横向偏振四矢量：
  $
    epsilon^mu_1 = (0,1,0,0), epsilon^mu_2 = (0,0,1,0)
  $
  让 null rotation 作用
  $
    S(alpha,beta) epsilon^mu_1 = epsilon^mu_1 + alpha/kappa k^mu\
    S(alpha,beta) epsilon^mu_2 = epsilon^mu_2 + beta/kappa k^mu
  $
  我们说明这恰好是规范变换：如果偏振矢量代表的是相同的物理粒子态，那么相差$c k^mu$的两个偏振配置，必须在物理上等价
  $
    A^mu (x) = epsilon^mu e^(- i k dot x) -> A^mu (x) + c k^mu e^(- i k dot x)
  $
  而
  $
    c k^mu e^(- i k dot x) = partial^mu (i c/kappa e^(- i k dot x))
  $
  则
  $
    A^mu (x) -> A^mu (x) + partial^mu chi(x), chi(x) = i c/kappa e^(- i k dot x)
  $
  是一个规范变换。也就是说，null rotation的作用就是规范变换。由于$S(alpha,beta)$是小群的一部分，Poincaré对称性要求物理态在小群作用下不变，因此物理态必须在规范变换下不变。这就是为什么无质量自旋1的自由度减少的原因。
]

自旋 $1/2$ 态转过 $2pi$ 得到负号，仍代表原来的射线。若只把干涉仪一条路径上的自旋转过 $2pi$，这个负号就成为两条路径之间可观测的相对相位。

=== 空间反射

对空间反射算符$P$，有
$
  P = U(cal(P),0)
$
其中
$
  cal(P)^mu_("  "nu) = mat(1, 0, 0, 0; 0, -1, 0, 0; 0, 0, -1, 0; 0, 0, 0, -1)
$
它的时空作用是
$
  (t, vb(x)) ->^(cal(P)) (t, - vb(x))
$
空间反射不属于我们前面讨论的连通 Lorentz 群 $"SO"^+(1,3)$
$
  cal(P) in.not "SO"^+(1,3)
$
但
$
  cal(P)^TT g cal(P) = g ==> cal(P) in "O"(1,3)
$
空间反射不是 Lorentz 群以外的某种全新几何操作，而是完整 Lorentz 群中一个不与恒等元连通的离散变换。

在$"SL"(2,CC)$中有
$
  v = V^mu sigma_mu = mat(V^0 + V^3, V^1 - i V^2; V^1 + i V^2, V^0 - V^3)
$
做空间反射
$
  V^mu -> cal(P) V^mu = (V^0, - V^1, - V^2, - V^3)
$
于是定义
$
  overline(sigma)_mu = cal(P)^(nu) sigma_nu = (I, - sigma_x, - sigma_y, - sigma_z)
$
使
$
  cal(P) V^mu sigma_mu = V^mu overline(sigma)_mu = overline(v)
$
这就是上面提到的右手变换，两种嵌入都都能通过
$
  v |-> lambda v lambda^dagger, lambda in "SL"(2,CC)
$
来生成Lorentz变换。如果原来的嵌入给出$Lambda(lambda)$那么在反射后的嵌入中，相应的 Lorentz 矩阵满足
$
  overline(Lambda)(lambda) = cal(P) Lambda(lambda) cal(P)^(-1)
$

它与左右手 Weyl 旋量有关
- $"SL"(2,CC)$描述与恒等元连通的 Lorentz 变换
- 空间反射$cal(P)$本身不属于$"SL"(2,CC)$所覆盖的连通分支
- 空间反射会交换两种互为共轭的旋量变换结构
在量子场论里，这最终对应
$
  (1/2 , 0) <->^(cal(P)) (0, 1/2)
$
即左手与右手 Weyl 旋量表示的交换。

// 需要判断它是否幺正或反幺正
有Lorentz变换$Lambda$和四维平移$a$，可以得到反射作用于整个 Poincaré 变换有
$
  P U(Lambda, a) P^(-1) = U(cal(P) Lambda cal(P)^(-1), cal(P) a)
$
这说明反射并不只作用于一个粒子状态，还改变连续变换的参数：
- 空间平移方向反转；
- 时间平移方向不变；
- boost 方向反转；
- 空间旋转角动量的变换性质不同于普通空间矢量。

取
$
  Lambda^mu_(" "nu) = g^mu_(" "nu) + omega^mu_(" "nu), a^mu = epsilon^mu
$
准到$omega, epsilon$一阶，有
$
     U(1 + omega, epsilon) & = 1 + i/2 omega_(rho sigma) J^(rho sigma) + i epsilon_rho P^rho \
  P i J^(rho sigma) P^(-1) & = i cal(P)^(rho)_( " "mu) cal(P)^sigma_(" "nu) J^(mu nu) \
          P i P^rho P^(-1) & = i cal(P)_mu^(" "rho) P^mu
$
空间反射并不是与恒等元连通的变换，所以不能仅靠连续性排除反幺正。空间反射不改变时间平移，因此
$
  P i H P^(-1) = i H
$
但若物理粒子的能量为正，如果$P$为反幺正，则
$
  P H P^(-1) = - H
$
这意味着反射会将正能粒子变成负能粒子。在具有能量下界、且存在正能激发的理论中，这与能谱性质不相容。所以我们认为*$P$是幺正算符*。

取$P$是幺正算符
$
  P vb(J) P^(-1) & = vb(J) \
  P vb(K) P^(-1) & = - vb(K) \
  P vb(P) P^(-1) & = - vb(P) \
      P H P^(-1) & = H
$
其中$vb(P),vb(r),vb(K)=H vb(x) - t vb(P)$都是极矢量，$vb(J),vb(S)$是赝矢量。

#theorem(subname: [空间反射的幺正性以及对动量和角动量的作用])[
  空间反射算符$P$是幺正算符，且
  $
    P vb(J) P^(-1) = vb(J), P vb(K) P^(-1) = - vb(K), P vb(P) P^(-1) = - vb(P), P H P^(-1) = H
  $
]

==== 有质量正能单粒子态空间反射

参考动量$k^mu = (M,0,0,0)$，其空间反射变换为
$
  cal(P) k^mu = (M,0,0,0) = k^mu
$
$k^mu$的单粒子态$Psi_(k,sigma)$，其能动量和$J^3$本征值标志态
$
      H Psi_(k,sigma) & = M Psi_(k,sigma) \
  vb(P) Psi_(k,sigma) & = 0 \
    J^3 Psi_(k,sigma) & = sigma Psi_(k,sigma) \
$
空间反射态$P Psi_(k,sigma)$满足
$
      H P Psi_(k,sigma) & = M P Psi_(k,sigma) \
  vb(P) P Psi_(k,sigma) & = 0 \
    J^3 P Psi_(k,sigma) & = sigma P Psi_(k,sigma) \
$
空间反射态$P Psi_(k,sigma)$的能动量和角动量的$z$分量的本征值与原来态的本征值完全一样。在已经固定粒子种类、自旋$j$及其他内部标签，且这一组本征值没有额外简并的情况下，空间反射态$P Psi_(k,sigma)$与原来的态$Psi_(k,sigma)$只能相差一个相角
$
  P Psi_(k,sigma) = eta_sigma Psi_(k,sigma)
$
如果存在多个完全相同的量子数、而宇称会混合它们，则应先在那个简并空间中进一步对角化宇称算符。

注意到
$
  (J^1 plus.minus i J^2) Psi_(k, sigma) = sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) Psi_(k, sigma plus.minus 1)
$
且
$
  cal(P) L(p) cal(P)^(-1) = L(cal(P) p)
$
则有
#text(size: 0.94em)[$
  &sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) eta_sigma Psi_(k, sigma plus.minus 1) = (J^1 plus.minus i J^2) P Psi_(k, sigma) = P(J^1 plus.minus i J^2) Psi_(k, sigma)\
  =& sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) P Psi_(k, sigma plus.minus 1) = sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) eta_(sigma plus.minus 1) Psi_(k, sigma plus.minus 1)
$]
从而
$
  eta_sigma = eta_(sigma plus.minus 1)
$
这意味着$eta_sigma$与$sigma$无关
$
  P Psi_(k,sigma) = eta Psi_(k,sigma)
$
这就得到
$
  P Psi_(k,sigma) & = sqrt(M/p^0) P U(L(p)) Psi_(k,sigma) = sqrt(M/p^0) U(cal(P) L(p) cal(P)^(-1)) P Psi_(k,sigma) \
                  & = eta sqrt(M/p^0) U(L(cal(P) p)) Psi_(k,sigma) = eta Psi_(cal(P) p, sigma)
$

#figure(
  stack(dir: ltr)[
    #image("pic/1-2.svg", width: 50%)
  ][#image("pic/1-3.svg", width: 50%)],
  caption: [宇称变换],
)
这时如果改用螺旋度来描述：
$
  h = (vb(J) dot vb(P))/abs(vb(P)) ==> cal(P) h cal(P)^(-1) = - h
$
宇称反转螺旋度，即使粒子有质量也是如此。

#theorem(subname: [有质量正能单粒子态空间反射])[
  有质量正能单粒子态$Psi_(p,sigma)$在空间反射下的变换为
  $
    P Psi_(p,sigma) = eta Psi_(cal(P) p, sigma)
  $
  其中$eta$是与$sigma$无关的相角，称为粒子的*内禀宇称*（intrinsic parity）。
]

==== 无质量正能单粒子态空间反射

参考动量$k^mu=(kappa,0,0,kappa)$在空间反射变换下变为
$
  cal(P) k^mu = (kappa,0,0,-kappa)
$
我们不能像有质量的情况那样，直接拿到参考动量的单粒子态$Psi_(k,sigma)$，因为它们的能动量本征值不一样。我们考虑再做一次旋转，把反射后的动量转回原来的参考动量。

考虑以$y$轴为轴转$-180 degree$的转动变换$R_2$，它同样使$k$变为$cal(P) k$，但$R_2$变换使得$J^3$变号
$
                R_2 k^mu & = cal(P) k^mu \
  U(R_2) J^3 U^(-1)(R_2) & = - J^3 \
$
其中
$
  U(R_2) = e^(i pi J^2), R_2 = mat(1, 0, 0, 0; 0, -1, 0, 0; 0, 0, 1, 0; 0, 0, 0, -1)
$
由
$
  P vb(J) P^(-1) = vb(J), P vb(K) P^(-1) = - vb(K), P vb(P) P^(-1) = - vb(P), P H P^(-1) = H
$
对$Psi_(k,sigma)$的空间反射和$R_2$联合变换态
$
  U(R_2^(-1)) P Psi_(k,sigma)
$
的能动量和角动量$z$分量的本征值满足
$
      H U(R_2^(-1)) P Psi_(k,sigma) & = kappa U(R_2^(-1)) P Psi_(k,sigma) \
  vb(P) U(R_2^(-1)) P Psi_(k,sigma) & = kappa U(R_2^(-1)) P Psi_(k,sigma) \
    J^3 U(R_2^(-1)) P Psi_(k,sigma) & = - sigma U(R_2^(-1)) P Psi_(k,sigma)
$
该联合变换$U(R_2^(-1)) P Psi_(k,sigma)$与参考动量的单粒子态$Psi_(k,-sigma)$具有相同的能动量本征值，以及相反的角动量$z$分量本征值。于是
$
  U(R_2^(-1)) P Psi_(k,sigma) = eta_sigma Psi_(k,-sigma)
$
应用到
$
  Psi_(p,sigma) = sqrt(kappa/p^0) U(L(p)) Psi_(k,sigma), L(p) = R(vu(p)) B(abs(vb(p))/kappa)
$
有
$
  P Psi_(p,sigma) &= sqrt(kappa/p^0) P U(R(vu(p)) B(abs(vb(p))/kappa) Psi_(k,sigma) = sqrt(kappa/p^0) U(cal(P) R(vu(p)) B(abs(vb(p))/kappa) cal(P)^(-1) R_2) U(R_2^(-1)) P Psi_(k,sigma) \
  & = eta_sigma sqrt(kappa/p^0) U(R(vu(p)) R_2 B(abs(vb(p))/kappa)) Psi_(k,-sigma)
$
其中用到了矩阵$cal(P)^(-1) R_2$与沿$z$轴的boost$B(abs(vb(p))/kappa)$对易，$cal(P)$和$R(vu(p))$对易。下面我们考虑$U(R(vu(p)) R_2)$与$U(R(-vu(p)))$的关系
$
  U(R(vu(p))) & = e^(- i phi J_3) e^(- i theta J_2) \
  U(R(-vu(p))) & = e^(- i (phi plus.minus pi) J^3) e^(- i (pi minus theta) J^2), cases(phi + pi\, 0<= phi < pi, phi - pi\, pi <= phi < 2 pi)
$
从而
$
  U^(-1) (R(-vu(p))) U(R(vu(p)) R_2) &= e^(i (pi - theta) J^2) e^(i (phi plus.minus pi) J^3) e^(- i phi J^3) e^(- i theta J^2) e^(i pi J^2) \
  &= e^(i (pi - theta) J^2) e^(plus.minus i pi J^3) e^(- i theta J^2) e^(i (pi - theta) J^2) = e^(plus.minus i pi J^3)
$
$
  e^(plus.minus i pi J^3) J^2 e^(plus.minus i pi J^3) = - J^2
$
从而
$
  U(R(vu(p)) R_2) = U(R(-vu(p))) e^(plus.minus i pi J^3)
$
其中$vu(p) = (sin theta cos phi, sin theta sin phi, cos theta)$，正号对应$0<= phi < pi$，负号对应$pi <= phi < 2 pi$。$e^(plus.minus i pi J^3)$是绕$z$轴旋转$pi$角的旋转算符，和$B(vb(p)/kappa)$对易
$
  P Psi_(p,sigma) = eta_sigma e^(minus.plus i pi sigma) Psi_(cal(P) p,-sigma)
$
把所有结果合并，得到无质量单粒子的宇称变换规律。额外相位是$eta_sigma$和选基相位$e^(plus.minus i pi sigma)$的乘积。注意到$eta_sigma$与$sigma$无关，而$e^(plus.minus i pi sigma)$与$sigma$有关。

#theorem(subname: [无质量正能单粒子态空间反射])[
  无质量正能单粒子态$Psi_(p,sigma)$在空间反射下的变换为
  $
    P Psi_(p,sigma) = eta_sigma e^(minus.plus i pi sigma) Psi_(cal(P) p,-sigma)
  $
  其中$eta_sigma$和$e^(plus.minus i pi sigma)$是与$sigma$相关的相位。
]

=== 时间反演

对时间反演算符$T$，有
$
  cal(T)^mu_("  "nu) = mat(-1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1)
$
$
  T = U(cal(T),0)
$
同样有群的共轭关系
$
  T U(Lambda, a) T^(-1) = U(cal(T) Lambda cal(T)^(-1), cal(T) a)
$
上式中进一步取
$
  Lambda^mu_(" "nu) = g^mu_(" "nu) + omega^mu_(" "nu), a^mu = epsilon^mu
$
准到$omega, epsilon$一阶，有
$
  T i J^(rho sigma) T^(-1) & = i cal(T)^(rho)_( " "mu) cal(T)^sigma_(" "nu) J^(mu nu) \
          T i P^rho T^(-1) & = i cal(T)_mu^(" "rho) P^mu
$
零分量是
$
  T i H T^(-1) = - i H
$
如果$T$是幺正算符，则
$
  T H T^(-1) = - H
$
这意味着如果假设体系具有时间反演对称性，对应能量为$E$每一个正能态$ket(E)$，都存在一个负能态$ket(-E)$。这与我们前面讨论的能量下界和正能激发的物理要求不相容。因此*$T$为反幺正算符*。这与我们在量子力学中对时间反演的理解是一致的。

十个生成元的变化为
$
  T vb(J) T^(-1) = - vb(J), T vb(K) T^(-1) = vb(K), T vb(P) T^(-1) = - vb(P), T H T^(-1) = H
$

#theorem(subname: [时间反演的反幺正性以及对动量和角动量的作用])[
  时间反演算符$T$是反幺正算符，且
  $
    T vb(J) T^(-1) = - vb(J), T vb(K) T^(-1) = vb(K), T vb(P) T^(-1) = - vb(P), T H T^(-1) = H
  $
]

==== 有质量正能单粒子态时间反演

参考动量$k^mu = (M,0,0,0)$，其时间反演变换为
$
  cal(T) k^mu = (-M,0,0,0)
$
参考动量$k^mu$的单粒子态$Psi_(k,sigma)$，用其能动量和$J^3$的本征值标记态
$
      H Psi_(k,sigma) & = M Psi_(k,sigma) \
  vb(P) Psi_(k,sigma) & = 0 \
    J^3 Psi_(k,sigma) & = sigma Psi_(k,sigma)
$
时间反演态$T Psi_(k,sigma)$满足
$
      H T Psi_(k,sigma) & = M T Psi_(k,sigma) \
  vb(P) T Psi_(k,sigma) & = 0 \
    J^3 T Psi_(k,sigma) & = - sigma T Psi_(k,sigma)
$
$T Psi_(k,sigma)$的能动量本征值和原态的能动量本征值相同，但角动量$z$分量本征值相反。在已经固定粒子种类、自旋$j$及其他内部标签，且这一组本征值没有额外简并的情况下，时间反演态$T Psi_(k,sigma)$与原来的态$Psi_(k,-sigma)$只能相差一个相角
$
  T Psi_(k,sigma) = zeta_sigma Psi_(k,-sigma)
$
同样地
$
  (J^1 plus.minus i J^2) Psi_(k,sigma) & = sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) Psi_(k,sigma plus.minus 1) \
               cal(T) L(p) cal(T)^(-1) & = L(cal(T) p)
$
从而
$
  &zeta_sigma sqrt((j minus.plus)(j plus.minus sigma + 1)) Psi_(k,-(sigma plus.minus 1)) = (J^1 plus.minus i J^2) T Psi_(k,sigma) =- T(J^1 plus.minus i J^2) Psi_(k,sigma)\
  = & - T sqrt((j minus.plus sigma)(j plus.minus sigma + 1)) Psi_(k,sigma plus.minus 1) = - zeta_(sigma plus.minus 1) sqrt((j minus.plus sigma)(j plus.minus sigma + 1))Psi_(k,-(sigma plus.minus 1))
$
和上面一样，得到
$
  zeta_sigma = - zeta_(sigma plus.minus 1)
$
从而
$
  zeta_sigma = (-1)^(j - sigma) zeta_j
$
其中$zeta$是与$sigma$无关的相角，$(-1)^j$是保证指数的因子即使在$sigma$为半整数时也能得到正确的符号。最终有
$
  T Psi_(k,sigma) = (-1)^(j - sigma) zeta Psi_(k,-sigma)
$
现在可以重新选基
$
  Psi'_(k,sigma) = zeta^(1/2) Psi_(k,sigma)
$
从而
$
  T Psi'_(k,sigma) &= zeta^(* 1/2) T Psi_(k,sigma) = (-1)^(j - sigma) zeta^(* 1/2) zeta Psi_(k,-sigma) = (-1)^(j - sigma) zeta^(1/2) Psi_(k,-sigma) \
  &= (-1)^(j - sigma) Psi'_(k,-sigma)
$
此后省略撇号，我们就得到
$
  T Psi_(k,sigma) & = (-1)^(j - sigma) Psi_(k,-sigma) \
  T Psi_(p,sigma) & = sqrt(M/p^0) T U(L(p)) Psi_(k,sigma) = sqrt(M/p^0) U(cal(T) L(p) cal(T)^(-1)) T Psi_(k,sigma) \
                  & = (-1)^(j - sigma) sqrt(M/p^0) U(L(cal(P) p)) Psi_(k,-sigma) = (-1)^(j - sigma) Psi_(cal(P) p,-sigma)
$

#theorem(subname: [有质量正能单粒子态时间反演])[
  有质量正能单粒子态$Psi_(p,sigma)$在时间反演下的变换为
  $
    T Psi_(p,sigma) = (-1)^(j - sigma) Psi_(cal(P) p,-sigma)
  $
  这里进行了重新选基。
]

#newpara()

再次施加$T$
$
  T^2 Psi_(k,sigma) = (-1)^(j - sigma) T Psi_(k,-sigma) = (-1)^(j - sigma) (-1)^(j + sigma) Psi_(k,sigma) = (-1)^(2 j) Psi_(k,sigma)
$
从而单份自旋$j$空间上
$
  T^2 = (-1)^(2 j) 1
$

==== 无质量正能单粒子态时间反演

参考动量$k^mu=(kappa,0,0,kappa)$参考态满足
$
      H Psi_(k,sigma) & = kappa Psi_(k,sigma) \
  vb(P) Psi_(k,sigma) & = - kappa Psi_(k,sigma) \
    J^3 Psi_(k,sigma) & = sigma Psi_(k,sigma)
$
施加时间反演后
$
      H T Psi_(k,sigma) & = kappa T Psi_(k,sigma) \
  vb(P) T Psi_(k,sigma) & = - kappa T Psi_(k,sigma) \
    J^3 T Psi_(k,sigma) & = - sigma T Psi_(k,sigma)
$
在时间反演变换下变为
$
  (cal(P) k)^mu = (kappa,0,0,-kappa)
$
这里前面的额外负号，正是来自量子时间反演的反幺正性。

同样地，$R_2$旋转变换使得$J^3$变号，$R_2, T$的联合变换$U(R_2^(-1)) T Psi_(k,sigma)$具有与参考态$Psi_(k,sigma)$相同的能动量本征值和角动量$z$分量本征值。于是
$
      H U(R_2^(-1)) T Psi_(k,sigma) & = kappa U(R_2^(-1)) T Psi_(k,sigma) \
  vb(P) U(R_2^(-1)) T Psi_(k,sigma) & = - kappa U(R_2^(-1)) T Psi_(k,sigma) \
    J^3 U(R_2^(-1)) T Psi_(k,sigma) & = sigma U(R_2^(-1)) T Psi_(k,sigma)
$
从而$U(R_2^(-1)) T Psi_(k,sigma)$与参考态$Psi_(k,sigma)$只差一个相角
$
  U(R_2^(-1)) T Psi_(k,sigma) = zeta_sigma Psi_(k,sigma)
$
从而
$
  T Psi_(k,sigma) &= sqrt(kappa/p^0) T U(R(vu(p)) B(abs(vb(p))/kappa) Psi_(k,sigma) = sqrt(kappa/p^0) U(cal(T) R(vu(p)) B(abs(vb(p))/kappa) cal(T)^(-1) R_2) U(R_2^(-1)) T Psi_(k,sigma) \
  &= zeta_sigma sqrt(kappa/p^0) U(R(vu(p)) R_2 B(abs(vb(p))/kappa)) Psi_(k,sigma) = zeta_sigma e^(plus.minus i pi sigma) Psi_(cal(P) p,sigma)
$
同空间反射一样，$U(R(vu(p)) R_2)$与$U(R(-vu(p)))$的关系为
$
  U(R(vu(p)) R_2) = e^(i phi) U(R(-vu(p)))
$
得到
$
  T Psi_(k,sigma) = zeta_sigma e^(plus.minus i pi sigma) e^(i phi) Psi_(cal(P) p,sigma)
$
其中$vu(p) = (sin theta cos phi, sin theta sin phi, cos theta)$，正号对应$0<= phi < pi$，负号对应$pi <= phi < 2 pi$。最终有
#theorem(subname: [无质量正能单粒子态时间反演])[
  无质量正能单粒子态$Psi_(p,sigma)$在时间反演下的变换为
  $
    T Psi_(p,sigma) = zeta_sigma e^(plus.minus i pi sigma) e^(i phi) Psi_(cal(P) p,sigma)
  $
  其中$zeta_sigma$和$e^(plus.minus i pi sigma)$是与$sigma$相关的相位，$e^(i phi)$是与动量方向相关的相位。
]

#figure(
  table(
    columns: 3,
    table.header([比较项目], [空间反射 $P$], [时间反演 $T$]),
    [几何变换], [$(t, vb(x)) -> (t, -vb(x))$], [$(t, vb(x)) -> (-t, vb(x))$],
    [几何矩阵], [$cal(P) = diag(1, -1, -1, -1)$], [$cal(T) = diag(-1, 1, 1, 1)$],
    [算符性质], [幺正], [反幺正],
    [虚数单位], [$P i P^(-1) = i$], [$T i T^(-1) = -i$],
    [能量 $H$], [$H -> H$], [$H -> H$],
    [动量 $vb(P)$], [$vb(P) -> -vb(P)$], [$vb(P) -> -vb(P)$],
    [角动量 $vb(J)$], [$vb(J) -> vb(J)$], [$vb(J) -> -vb(J)$],
    [Boost 生成元 $vb(K)$], [$vb(K) -> -vb(K)$], [$vb(K) -> vb(K)$],
    [螺旋度 $h = vb(J) dot vb(P) / norm(vb(P))$], [$h -> -h$], [$h -> h$],
    [正能态的四动量本征值], [$(E, p) -> (E, -p)$], [$(E, p) -> (E, -p)$],
  ),
  caption: [空间反射与时间反演的基本性质],
)
特别注意：几何时间反演直接作用于四矢量得到 $cal(T) p = (-E, p)$，但反幺正时间反演作用于量子态后，其物理四动量本征值是 $(E, -p) = cal(P) p$。

#figure(
  table(
    columns: 3,
    table.header([粒子类别], [空间反射 $P$], [时间反演 $T$]),
    [有质量正能粒子 $M > 0$],
    [$P Psi_(p, sigma) = eta Psi_(cal(P) p, sigma)$],
    [$T Psi_(p, sigma) = (-1)^(j - sigma) Psi_(cal(P) p, -sigma)$],

    [自旋投影], [静止参考态的 $sigma$ 不变], [$sigma -> -sigma$],
    [无质量正能粒子 $M = 0$],
    [$P Psi_(p, sigma) = eta_sigma e^(plus.minus i pi sigma) Psi_(cal(P) p, -sigma)$],
    [$T Psi_(p, sigma) = zeta_sigma e^(plus.minus i pi sigma) Psi_(cal(P) p, sigma)$],

    [螺旋度], [$sigma -> -sigma$], [$sigma -> sigma$],
    [额外结论],
    [有质量态可定义内禀宇称 $eta = plus.minus 1$；无质量非零螺旋度若要求宇称对称，须有相反螺旋度的对应态],
    [对单份标准自旋 $j$ 表示，$T^2 = (-1)^(2 j) 1$],

    [相位说明],
    [*$eta$、$eta_sigma$* 为宇称相位；无质量态的指数符号取决于角度分段约定],
    [有质量态已通过选基消去公共相位；$zeta_sigma$ 及无质量态的指数相位与反演实现、选基有关],
  ),
  caption: [空间反射与时间反演对单粒子态的作用  ],
)

核心区别：空间反射只反转动量，不反转角动量；时间反演同时反转动量和角动量。因此两者虽然对正能态的动量作用相同，但对螺旋度的作用恰好相反。

若时间反演是幺正的，要使 $e^(-i H t)$ 变成 $e^(i H t)$ 就须把 $H$ 变成 $-H$。反幺正变换同时使 $i -> -i$，从而能反转演化方向并保留正能谱。

#exercise(count: false, subname: [1.16])[
  证明正能单粒子态满足 $T^2 Psi_(p,sigma)=(-1)^(2j)Psi_(p,sigma)$。无质量有限螺旋度态按题意取指数 $2 sigma$。
]
#solution[
  这里 $T$ 是反幺正的时间反演算符，假设它在单份粒子表示内作用，无额外简并空间的混合。$T i T^(-1)=-i$，$T vb(J)T^(-1)=-vb(J)$。二者使 $T J_+ T^(-1)=-J_-$，也使 $T$ 与有限空间转动对易。

  *一　有质量的情形*

  在静止系，$T ket(sigma)=c_sigma ket(-sigma)$ 且 $abs(c_sigma)=1$。把 $T J_+=-J_- T$ 施加于 $ket(sigma)$，第 15 题两侧的根号相同，故 $c_(sigma+1)=-c_sigma$。设 $c_j=zeta$，则
  $
    T ket(sigma)=zeta (-1)^(j-sigma) ket(-sigma)
  $
  第二次作用时须复共轭第一次的系数，
  $
    T^2 ket(sigma)
    =zeta^* zeta (-1)^(j-sigma+j+sigma) ket(sigma)
    =(-1)^(2j) ket(sigma)
  $
  $T$ 将标准推进 $L(vb(p))$ 变成 $L(-vb(p))$，故 $T^2$ 与推进对易，结论可搬到任意 $p$。

  *二　无质量的情形*

  取 $k=(kappa,0,0,kappa)$。动量和角动量同时反向，螺旋度不变。绕 $y$ 轴转 $pi$ 的 $R$ 也把 $vb(k)$ 变为 $-vb(k)$ 且保螺旋度，故在所取单份表示中
  $
    T Psi_(k,sigma)=zeta_sigma U(R) Psi_(k,sigma), quad abs(zeta_sigma)=1
  $
  因此
  $
    T^2 Psi_(k,sigma) & =zeta_sigma^* U(R)T Psi_(k,sigma)
                        =U(R)^2 Psi_(k,sigma) \
                      & =e^(-2 pi i sigma) Psi_(k,sigma)
                        =(-1)^(2 sigma) Psi_(k,sigma)
  $
  在覆盖群中绕任意轴转 $2pi$ 对应同一个中心元，因此可用绕 $vb(k)$ 方向的转动求它的相位。对一般 $p$，$T^2$ 仍与 $U(L(p))$ 对易。这里 $2 sigma$ 的奇偶性有意义，负螺旋度也适用。整个推导都不需要给无质量粒子构造静止系。
]

=== $"U"(1)$内部对称性变换

前面已经通过 Poincaré 对称性，确定了粒子的质量、自旋或螺旋度，以及它们在时空变换下的行为。现在要进一步回答：如果两个粒子的质量、自旋完全相同，为什么它们仍然可能是不同的粒子？又应该使用什么量子数区分它们？

答案就是：除了时空对称性*，粒子还可能携带由内部对称性决定的量子数*，例如电荷。

只讨论内部对称性为若干个相互独立的$"U"(1)$对称性构成的情况
$
  "U"(1) = {z in CC| abs(z) = 1}
$
与前面连续旋转的讨论一样，量子态上的连续$"U"(1)$对称变换由一参数幺正算符表示：
$
  U(theta) = e^(i theta Q), theta in RR
$
其中$Q$是Hermite生成元
$
  Q^dagger = Q
$
如果有$n$独立的$"U"(1)$因子，内部对称群是
$
  cal(G)_"int" = "U"(1)_1 times ... times "U"(1)_n
$
其变换可以用$n$个参数$theta_1, ..., theta_n$表示
$
  U(T(theta)) & = e^(i theta^a Q_a)
$
其中每个$"U"(1)$群的生成元互相对易
$
  [Q_a, Q_a'] = 0
$
#newpara()
单粒子态可以同时具有确定动量和内部荷
$
  P^mu Psi_(p,sigma) & = p^mu Psi_(p,sigma) \
   Q_a Psi_(p,sigma) & = q_a Psi_(p,sigma)
$
由于对易性，可以用$q$在适当的表示空间中选择共同本征基。由于内部荷和能量对易
$
  [H, Q_a] = 0
$
这给出了守恒的内部荷。

内部$"U"(1)$变换只产生一个相位
$
  U(T(theta)) Psi_(p,sigma) = e^(i theta^a q_a) Psi_(p,sigma)
$
不像有质量单粒子态空间旋转那样混合$sigma$。例如电子和正电子的质量、自旋相同，但电荷相反。所以内部量子数的作用，就是进一步区分 Poincaré 分类尚不能区分的粒子类型。

#note(subname: [复标量场的 $"U"(1)$ 对称性与 Noether 荷])[
  考虑自由复标量场：
  $
    cal(L) = partial_mu phi^* partial^mu phi - m^2 phi^* phi
  $
  考虑变换
  $
    phi(x) -> e^(i theta) phi(x), phi^*(x) -> e^(- i theta) phi^*(x)
  $
  从而
  $
    cal(L) -> cal(L)' = cal(L)
  $
  这是全局不变的$"U"(1)$对称性。无穷小$theta$有
  $
    delta phi = i theta phi, delta phi^* = - i theta phi^*
  $
  Noether 定理给出守恒流
  $
    j^mu = i (phi^* partial^mu phi - phi partial^mu phi^*)
  $
  满足
  $
    partial_mu j^mu = 0
  $
  因此空间积分
  $
    Q = integral dd(x, 3) j^0
  $
  在合适边界条件下守恒
  $
    dv(Q, t) = 0
  $
  量子化后，$Q$ 成为 Hilbert 空间上的Hermite算符，其本征值用来标记带不同内部荷的粒子态。
]


#note(subname: [非Abel内部对称性意味着出现相互作用吗？])[
  不意味着。这是群的代数结构与动力学之间的区别。

  考虑两个质量相同的自由复标量场：
  $
    Phi = mat(phi_1; phi_2)
  $
  其Lagrangean为
  $
    cal(L) = partial_mu Phi^dagger partial^mu Phi - m^2 Phi^dagger Phi
  $
  这里没有三次、四次相互作用项。但对于任意常数矩阵
  $
    V in "SU"(2)
  $
  作内部变换
  $
    Phi |-> V Phi
  $
  由于
  $
    V^dagger V = 1
  $
  Lagrangean不变。于是我们有一个非Abel内部对称性$"SU"(2)$，但没有相互作用。这意味着非Abel内部对称性并不必然存在粒子相互作用。

  我们经常将非Abel对称性与相互作用联系起来是因为当这个非Abel群被提升为局域规范对称性，并且引入具有非零规范耦合$g$的动力学规范场时，场强包含
  $
    F^a_(mu nu) = partial_mu A^a_nu - partial_nu A^a_mu + g f^(a b c) A^b_mu A^c_nu
  $
  最后一项来自非Abel群的结构常数$f^(a b c)$，这就产生了规范场的自相互作用。相反，Abelian$"U"(1)$规范理论虽然没有这种最低阶非Abel规范Boson自耦合，但完全可以有与带电物质的相互作用。QED 就是例子。
]

#note(subname: [有相互作用时，前面哪些粒子分类结论仍然成立？])[
  只要完整的相互作用理论仍然具有 Poincaré 对称性，十个总生成元仍满足庞加莱代数：
  $
    [P^nu, P^mu] = 0\
    [J^(rho sigma), P^mu] = i (g^(mu rho) P^sigma - g^(mu sigma) P^rho)\
    [J^(rho sigma), J^(mu nu)] = i (g^(rho mu) J^(sigma nu) - g^(rho nu) J^(sigma mu) - g^(sigma mu) J^(rho nu) + g^(sigma nu) J^(rho mu))
  $
  因此仍可以构造Casimir算符$P^2, W^2$，并且仍然可以用它们的本征值来标记粒子种类。只要相互作用不破坏Poincaré对称性，粒子仍可通过不可约表示来分类：
  $
    M, j ("有质量")\
    M=0, lambda ("无质量有限螺旋度")
  $
  如果内部$"U"(1)$还是理论的精确对称性，那么
  $
    [Q,H]=0
  $
  所以相应的内部荷仍然守恒。相互作用不会自动破坏对称群的表示理论。例如，强相互作用中稳定的复合粒子，同样能够具有明确的质量、自旋和电荷。它并不需要是一颗没有内部结构的基本粒子，才可以按照这些标签分类。
]

电子与正电子的质量、自旋相同，但换参考系不会把电荷翻转。还要给出内部对称性的量子数，才能把它们区分开来。


== 小结

=== 量子力学与狭义相对论基本原理

Hilbert23问之第6问——物理学的公理化，其五条基本原理如下

#figure(
  three-line-table[
    | 条目 | 原理 | 核心意义 |
    | 原理一 | 物理状态由 Hilbert 空间的态矢量描述；相差一个复数因子的两个态矢量描述同一物理状态 | 物理纯态是射线 |
    | 原理二 | 可观测量由厄米算符表示；测量值为相应算符的本征值 | 可观测量与谱 |
    | 原理三 | 对归一化态 $Psi$，测得归一化本征态 $Psi_n$ 对应结果的概率为 $|braket(Psi, Psi_n)|^2$ | Born 概率规则 |
    | 原理四 | 惯性参考系等价；物理规律在非齐次 Lorentz 变换下保持不变 | Poincaré 对称性 |
    | 原理五 | 光速在惯性参考系中不变；时空间隔在非齐次 Lorentz 变换下不变 | Minkowski 时空几何 |
  ],
  caption: [Hilbert23问之第6问——物理学的公理化],
)

我们在量子场论中使用的基本原理是：
$
  "态" --> "对称变换生成元" equiv "力学量" \
  --> "完备集本征态" equiv "单粒子态" --> "本征值" equiv "物理参数"
$
我们实际做的是：利用对称群的表示，在已经选定的单粒子子空间中构造合适的共同本征基。
- 原理一 + 原理四：态可以按照非齐次 Lorentz 变换的性质分类
- 原理三 + 原理四：对称性在量子态空间上由幺正或反幺正算符实现。这里还使用了保持跃迁概率的 Wigner 定理
- 原理二 + 原理四 + 原理五：可以利用时空对称性生成元的本征值标记态

=== 量子力学的五项基本原理

#figure(
  three-line-table[
    | 条目 | 原理 | 核心意义 |
    | 原理一 | 描写微观系统状态的数学量是 Hilbert 空间中的矢量，相差一个复数因子的两个矢量，描写同一状态 | 态空间 |
    | 原理二 | (1)描述可观测量 Hilbert 空间中的 Hermitian 算符\ (2)物理量测量的可能取值是相应算符的本征值 \ (3)归一化态 $Psi$ 投影到归一化本征态 $Psi_n$ 的概率为 $abs(braket(Psi_n, Psi))^2$ | 可观测量与 Born 规则 |
    | 原理三 | 每个粒子的直角坐标位置算符$X_i$和正则动量算符$P_i$ $[X_i, X_j] = 0, [P_i, P_j] = 0, [X_i, P_j] = i hbar delta_(i j)$ | 正则对易关系 |
    | 原理四 | 量子态随时间变化的规律 $i hbar pdv(, t) Psi(t) = H Psi(t)$ | Schrödinger 方程 |
    | 原理五 | 对于一对全同粒子的交换，态矢量或者对称，或者反对称；前者对应Boson，后者对应Fermion | 全同粒子的交换对称性 |
  ],
  caption: [高等量子力学的五项基本原理],
)

=== 单粒子态按 Poincaré 群不可约表示分类

同一种粒子的动量和自旋投影可以随参考系改变，质量和自旋量子数则保持不变。有质量粒子的自旋、无质量粒子的有限螺旋度都可以从保持参考动量不变的小群的表示读出。

固定这些标签，取一组在 Poincaré 变换下不可再分的态，就得到一个*不可约表示*。Poincaré 群只给出时空方面的分类。例如电子和正电子的质量、自旋相同，仍可用电荷区分。

对研究范围作出的假设
- *不讨论的态：*负能态、虚质量态、真空态
- *假设不存在的态：*负能态、零质量的连续态
这里“零质量的连续态”结合前面 little group 的讨论，指的是无质量的连续自旋表示（continuous-spin representation），不是说无质量粒子的动量只能离散取值。

连续 Poincaré 变换的总公式
$
  U(Lambda, a) Psi_(p, sigma) = sqrt((Lambda p)^0/p^0) e^(i a dot (Lambda p)) sum_(sigma') D_(sigma' sigma)(W(Lambda, p)) Psi_(Lambda p, sigma')
$ <text.red>
其中
$
  W(Lambda, p) = L^(-1)(Lambda p) Lambda L(p)
$
这就是我们前面整段小群分析最后得到的成果。它把一个复杂的时空变换拆成三个部分：
- $p -> Lambda p$：动量的变换
- $e^(i a dot (Lambda p))$：平移变换的相位
- $D(W)$：非动量标签的变化
其中
$
  D_(sigma' sigma)(W) = cases(
    (e^(i/2 Theta_(i k) (Lambda, p) J_(i k)^((j))))_(sigma' sigma) & \, "有质量"2j+1"自由度",
    e^(i theta(Lambda, p) sigma) delta_(sigma' sigma) & \, "无质量有限螺旋度"
  )
$
有Casimir 本征值为
$
                    P^2 Psi_(p,sigma) & = M^2 Psi_(p,sigma) \
                    W^2 Psi_(p,sigma) & = - M^2 j(j+1) Psi_(p,sigma) "有质量" \
                    W^2 Psi_(p,sigma) & = 0 Psi_(p,sigma) "无质量有限螺旋度" \
  (vb(P) dot vb(J))/P^0 Psi_(p,sigma) & = sigma Psi_(p,sigma) "无质量有限螺旋度"
$
以及分立变换
$
  P Psi_(p,sigma) & = eta Psi_(cal(P) p,sigma)                                  &           "有质量" \
  P Psi_(p,sigma) & = eta_sigma e^(minus.plus i pi sigma) Psi_(cal(P) p,-sigma) & "无质量有限螺旋度" \
$
$
  T Psi_(p,sigma) & = (-1)^(j - sigma) Psi_(cal(P) p,-sigma)                    &           "有质量" \
  T Psi_(p,sigma) & = zeta_sigma e^(plus.minus i pi sigma) Psi_(cal(P) p,sigma) & "无质量有限螺旋度"
$

#note(subname: [$sigma$到底是什么])[
  单粒子态的定义
  $
    Psi_(p,sigma) = sqrt(kappa/p^0) U(L(p)) Psi_(k,sigma)
  $
  - 一般运动中的$Psi_(p,sigma)$不是$J^3$的本征态，因此$sigma$也不是$J^3$的本征值
    - 它只是一个标签，标记了参考态$Psi_(k,sigma)$的$J^3$本征值
    - 在四动量确定时候，不能同时确定$J^3$
  - 有质量运动态一般是不同$J^3$本征态的线性叠加
  - 无质量粒子且$L(p)=R_2$时，$Psi_(p,sigma)$是$J^3$的本征值为$- sigma$
  - $sigma$是$Psi_(p,sigma)$退回到参考动量$k$时，参考态$Psi_(k,sigma)$的$J^3$本征值
    - 对无质量态，$sigma$是螺旋度的本征值
    - 对有质量态，$j(j+1)$是$W^2/M^2$的本征值
]

#note(subname: [为什么自然界有连续 Poincaré 对称性，却没有独立的$P,T$对称性？])[
  完整的 Poincaré 对称性包含时空平移与转动、空间反射和时间反演。

  目前的讨论假设自然界具有 Poincaré 对称性。但实验告诉我们，自然界不具有分立的空间反射和时间反演对称性，但确具有连续的时空平移和转动对称性。

  为什么对完整 Poincaré 对称性中的连续和分立对称性分别给予不平等待遇？
  - 数学层次：完整 Lorentz 群并不是连通的
    $
      "O"(1,3)
    $
    有四个连通分支。其中与恒等元连通的部分是
    $
      "SO"^+(1,3)
    $
    其连续变换可以由生成元$J^(mu nu)$通过指数构造。但空间反射和时间反演不属于这个连通部分。所以：对所有连续旋转、boost 不变并不意味对空间反射、时间反演不变。连续生成元的对易关系不能决定理论是否具有离散反射对称性。
  - 物理层次：Lorentz 不变的相互作用完全可以违反宇称

  时空几何允许某种变换不代表自然界的动力学必然在这种变换下不变。
]

- 第一，粒子不是先被定义为某个微小物体，再赋予质量、自旋等属性。 在这一章的表示理论框架中，单粒子态首先作为 Poincaré 对称性的表示被研究，质量、自旋和螺旋度成为相应的分类标签。
- 第二，群的几何作用、群在量子态上的表示，以及粒子的动力学，是三个不同层次。 例如同一个空间旋转，在普通三维矢量上是$3 times 3$矩阵，在自旋$1/2$则是$2 times 2$的$"SU"(2)$表示。又如，一个变换可以在几何上保持时空间隔，却不一定是实际相互作用的对称性。
- 第三，对称性分类并没有代替动力学。它告诉我们哪些质量、自旋、螺旋度与内部荷可以一致地存在，态如何变换，以及守恒律如何限制物理过程；但具体粒子有什么质量、哪些相互作用发生、散射振幅是多少，仍需建立具体的量子场论。

#import "@preview/mitex:0.2.7": *

#mitex(
  `
\begin{gathered}
\text{量子态属于 Hilbert 空间}\\
\Downarrow\\
\text{时空对称性由幺正或反幺正算符实现}\\
\Downarrow\\
\text{连续 Poincaré 对称性给出 }P^\mu,J^{\mu\nu}\\
\Downarrow\\
\text{选定四动量轨道及标准动量 }k\\
\Downarrow\\
\text{求保持 }k\text{ 的 little group}\\
\Downarrow\\
\begin{cases}
M>0:\ SO(3)\longrightarrow j,\\
M=0:\ ISO(2)\longrightarrow\lambda
\quad\text{（有限螺旋度分支）}
\end{cases}\\
\Downarrow\\
\text{构造单粒子态的完整连续变换规律}\\
\Downarrow\\
\text{研究空间反射、时间反演与内部量子数}\\
\Downarrow\\
\text{得到粒子分类及相互作用的对称性约束}.
\end{gathered}`,
)

以真空中的 $gamma -> e^- e^+$ 为例，电荷守恒允许这个过程，四动量守恒却要求
$
  0=k^2=(p_-+p_+)^2>=4m_e^2
$
若有两个迎头相撞的光子，总四动量的平方就可以达到阈值。守恒律能判断反应在运动学上是否允许，计算发生的概率还需要多粒子态和相互作用。
