# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Low temperature susceptibility of the quantum Heisenberg ferromagnet in arbitrarily weak fields

## Original statement

    Fix an integer $d\ge3$, a spin $S\in\{1/2,1,3/2,\ldots\}$ and a finite range ferromagnetic coupling $J$ as specified below on $\mathbb Z^d$. In the quantum Heisenberg ferromagnet, let $\chi(\beta,h)=\partial_h^2 p(\beta,h)$ be the longitudinal susceptibility at inverse temperature $\beta$ and field $h>0$. Put $D=\frac S2\sum_v J(v)vv^{\mathsf T}$ and $L(\beta,h)=\frac{\beta^{1-d/2}}{(4\pi)^{d/2}\sqrt{\det D}}\sum_{n=1}^{\infty}\frac{e^{-n\beta h}}{n^{(d-2)/2}}$. For every $\varepsilon>0$ there exists $B>0$ such that whenever $\beta\ge B$ and $h>0$, one has $|\chi(\beta,h)-L(\beta,h)|\le\varepsilon L(\beta,h)$.

## Source or original work

    Dave Goel states this conjecture after proving estimates that control the relative error above a field cutoff. His first version asked what happens below that scale. Christoph P. Hofmann derived the cubic case prediction by effective field theory. Shuo Zhang studies the first field derivative at zero field on the simple cubic lattice.

## Definitions and assumptions

    Assume $J:\mathbb Z^d\to[0,\infty)$ satisfies $J(0)=0$ and $J(-v)=J(v)$. Its positive support is finite and generates $\mathbb Z^d$ over the integers. In $\Lambda_N=\{-N,\ldots,N\}^d$ use one irreducible spin $S$ at each site, in units $\hbar=1$, with free boundaries. Set $H_N=-\frac12\sum_{x,y\in\Lambda_N}J(y-x)\,\mathbf S_x\cdot\mathbf S_y$ and $M_N=\sum_{x\in\Lambda_N} S_x^3$. At each fixed $\beta,h>0$ take $p(\beta,h)=\lim_{N\to\infty}\frac{\log\operatorname{Tr}\exp(\beta(hM_N-H_N))}{\beta|\Lambda_N|}$. Take both field derivatives after this limit.
