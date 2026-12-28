# Low temperature susceptibility of the quantum Heisenberg ferromagnet in arbitrarily weak fields

## Original statement

Fix an integer $d\ge3$, a spin $S\in\{1/2,1,3/2,\ldots\}$ and a finite range ferromagnetic coupling $J$ as specified below on $\mathbb Z^d$. In the quantum Heisenberg ferromagnet, let $\chi(\beta,h)=\partial_h^2 p(\beta,h)$ be the longitudinal susceptibility at inverse temperature $\beta$ and field $h>0$. Put $D=\frac S2\sum_v J(v)vv^{\mathsf T}$ and $L(\beta,h)=\frac{\beta^{1-d/2}}{(4\pi)^{d/2}\sqrt{\det D}}\sum_{n=1}^{\infty}\frac{e^{-n\beta h}}{n^{(d-2)/2}}$. For every $\varepsilon>0$ there exists $B>0$ such that whenever $\beta\ge B$ and $h>0$, one has $|\chi(\beta,h)-L(\beta,h)|\le\varepsilon L(\beta,h)$.

## Source or original work

Dave Goel states this conjecture after proving estimates that control the relative error above a field cutoff. His first version asked what happens below that scale. Christoph P. Hofmann derived the cubic case prediction by effective field theory. Shuo Zhang studies the first field derivative at zero field on the simple cubic lattice.

## Definitions and assumptions

Assume $J:\mathbb Z^d\to[0,\infty)$ satisfies $J(0)=0$ and $J(-v)=J(v)$. Its positive support is finite and generates $\mathbb Z^d$ over the integers. In $\Lambda_N=\{-N,\ldots,N\}^d$ use one irreducible spin $S$ at each site, in units $\hbar=1$, with free boundaries. Set $H_N=-\frac12\sum_{x,y\in\Lambda_N}J(y-x)\,\mathbf S_x\cdot\mathbf S_y$ and $M_N=\sum_{x\in\Lambda_N} S_x^3$. At each fixed $\beta,h>0$ take $p(\beta,h)=\lim_{N\to\infty}\frac{\log\operatorname{Tr}\exp(\beta(hM_N-H_N))}{\beta|\Lambda_N|}$. Take both field derivatives after this limit.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 8. Conjecture 8.3 on susceptibility in arbitrarily weak fields

https://hexagonmath.org/pdf/2612.03284v3

Paper 6b31f29305bc58848664e78a / 3 / weak

SHA-256: bb648fba7e5cc4a58f9f53f63089bba6ab0df3a42a3b26d781f2190c4a3a8565

Section 8, page 28, Conjecture 8.3, Susceptibility in arbitrarily weak fields

For every $d \ge 3$, every spin, and every coupling as in (1.1), $$\chi_{S,J}(\beta,h) = \kappa_{S,J}\,\beta^{1-d/2}\operatorname{Li}_{\frac{d-2}{2}}(e^{-\beta h})\,\bigl(1+o(1)\bigr) \qquad (\beta\to\infty),$$ uniformly for all $h>0$.
