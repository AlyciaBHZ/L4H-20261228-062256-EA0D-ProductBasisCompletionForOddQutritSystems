# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Product basis completion across bipartitions of the odd qutrit construction of He, Shi and Zhang

## Original statement

    For each odd $N\ge3$, consider the He, Shi and Zhang construction for $N$ qutrits. For every nonempty proper subset $A$ of the sites, its orthogonal complement $V$ defined below contains no family of $2^N$ pairwise orthogonal nonzero vectors that are all products across $A\mid A^c$. Equivalently, the construction cannot be completed to an orthogonal product basis across this cut.

## Source or original work

    Yiyun He, Fei Shi and Xiande Zhang pose this conjecture. Fei Shi and coauthors had established the three party case. Xiao-Fan Zhen and coauthors also study three parties. Zicheng Han and coauthors treat full product extensions. Mao-Sheng Li and a later team led by Fei Shi construct different families that exclude even a single product extension across any cut.

## Definitions and assumptions

    Label sites cyclically modulo $N$ and write a vector as a complex array on $X=\{0,1,2\}^N$ with the usual Hermitian inner product. For each $c\in\{0,2\}^N$ let $T_c$ consist of the words obtained from $c$ by independently replacing any subset of the entries with $c_i\ne c_{i-1}$ by $1$. Let $V$ consist of the arrays constant on each $T_c$ and satisfying $\sum_{x\in X}v(x)=0$. The remaining word $(1,\ldots,1)$ enters this sum. A product across the cut has the form $v(x)=f(x|_A)g(x|_{A^c})$ for arbitrary complex arrays on the two groups of sites. Each vector can use its own factors.
