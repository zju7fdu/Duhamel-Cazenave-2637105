# Duhamel–Cazenave 猜想 2637105 的一个反例

将两个七顶点完全图 $K_7$ 合并一个顶点，得到一张直径为 2 的图。它的邻接矩阵第二大特征值为 5，拉普拉斯矩阵第二大特征值为 7。猜想在这张图上要求 $5\le 7\ln 2$，而 $7\ln 2<5$。

[英文论文（PDF）](paper/counterexample.pdf) · [论文源文件](paper/counterexample.typ) · [绘图代码](scripts/plot_counterexample.py) · [SymPy 验证](scripts/verify_2637105.py) · [Lean 证书](lean/Certificate.lean)

## 猜想

设 $G$ 是至少有两个顶点的有限简单连通无向图，$A$ 是邻接矩阵，$D$ 是度对角阵，$L=D-A$ 是普通拉普拉斯矩阵。将两个实对称矩阵的特征值分别按降序排列，按重数计，记第二大值为 $\lambda_2(A)$ 和 $\mu_2(L)$。编号 2637105 的条目提出

$$
\lambda_2(A)\leq \ln\bigl(\operatorname{diam}(G)\bigr)\,\mu_2(L).
$$

$\ln$ 是自然对数。条目出自 Duhamel–Cazenave 自动生成的猜想库。Cazenave 于 2026 年 11 月发布的配套索引中，`index_conjectures.csv` 的 `id=2637105` 行将其标记为 `ouverte`（开放）。[生成方法](https://www.lamsade.dauphine.fr/~cazenave/papers/SpectralGraphTheoryConjectureGeneration.pdf) · [后续论文 §8](https://arxiv.org/abs/2611.03879) · [作者数据包](https://www.lamsade.dauphine.fr/~cazenave/papers/preuves_spectrales.zip)

## 具体反例

取顶点集 $\{0,\ldots,12\}$。分别在 $\{0,1,\ldots,6\}$ 和 $\{0,7,\ldots,12\}$ 内连接所有无序顶点对。两侧只共享顶点 0。所得图有 13 个顶点、42 条边。顶点 1 和 7 不相邻，但任意两个顶点最多经两步连通，故直径恰为 2。

![两个七顶点完全图共享顶点 0；顶点 1 至 6 在左侧，顶点 7 至 12 在右侧。](figures/counterexample.png)

## 如何证伪

从 $A$ 和 $L$ 中删去顶点 0 对应的行和列。令 $J_6$ 为全 1 矩阵。按柯西交错定理，原矩阵第二大特征值夹在主子矩阵最大的两个特征值之间。两个数在本例中恰好相等。[交错定理，Spielman §4.3](https://cs-www.cs.yale.edu/homes/spielman/sagt/sagt.pdf)

| 原矩阵 | 主子矩阵的两个对角块 | 主子矩阵最大的两个特征值 | 原矩阵第二大特征值 |
|---|---|---|---|
| $A$ | 均为 $J_6-I_6$ | $5,5$ | $5$ |
| $L$ | 均为 $7I_6-J_6$ | $7,7$ | $7$ |

拉普拉斯主子矩阵保留原图的度数 6，因此每一块是 $6I_6-(J_6-I_6)$。常数向量和坐标和为零的向量给出上述两种块的全部特征值。

由指数函数的级数展开，

$$
e^{7/10}>1+\frac7{10}+\frac{(7/10)^2}{2}+\frac{(7/10)^3}{6}
=\frac{12013}{6000}>2.
$$

因此 $7\ln 2<49/10<5$。这个严格不等式给出反例，全程无需用小数判定符号。

## 反例族和失效原因

对 $m\ge 3$，同样合并两个 $K_m$ 的一个顶点。交错定理给出 $\lambda_2=m-2$、$\mu_2=m$，直径始终为 2。因此猜想要求 $1-2/m\le\ln 2$。左端随 $m$ 增大趋近 1，而 $2/3<\ln 2<5/7$。所以**在这个图族内，恰好所有 $m\ge7$ 都给出反例**。论文另给出完整特征多项式和阈值的精确推导。

## 复现

在仓库根目录执行以下命令。验证脚本使用整数和有理数运算，从边集独立重建矩阵；绘图脚本在 `figures/` 生成 PNG、SVG 和矢量 PDF。

~~~sh
python -m pip install -r requirements.txt
python scripts/verify_2637105.py
python scripts/plot_counterexample.py
~~~

使用 Lean 4.8.0（仓库已提供 `lean-toolchain`）核验具体图的证书。此文件仅依赖随 Lean 分发的库。

~~~sh
lean lean/Certificate.lean
~~~

Lean 核验邻接关系、度数、直径的有限见证，以及整数矩阵恒等式 $AS=SB_A$、$LS=SB_L$、$TS=12I$。最后一个恒等式保证换基矩阵 $S$ 在实数上可逆。两个分块矩阵给出论文使用的谱。关于实对数的推理、特征值排序和任意 $m$ 的一般证明见论文。具体图的有限证书已经通过 Lean 内核检查。

使用 Typst 0.15 从源码重建论文。先运行绘图脚本，或直接使用仓库中的 SVG。

~~~sh
typst compile --root . paper/counterexample.typ paper/counterexample.pdf
~~~
