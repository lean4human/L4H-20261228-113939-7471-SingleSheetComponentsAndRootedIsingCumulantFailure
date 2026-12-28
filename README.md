# Single-sheet components and failure of strict rooted Ising cumulant comparison on random lifts

## Original statement

For each fixed finite connected loopless multigraph $G=(V,E)$ of cycle rank $|E|-|V|+1\ge 2$, take a random $m$-sheeted lift $\pi:H\to G$. Let $S_m$ be the event that some connected component of $H$ maps isomorphically to $G$ under $\pi$. Let $F_m$ be the event that strict rooted cumulant comparison fails for at least one choice of the data below. Is $\displaystyle\lim_{m\to\infty}\frac{\Pr(F_m)}{\Pr(S_m)}=1$?

## Source or original work

Xu Cao and Wenxuan Xiao ask about the leading failure probability in Section 8. Their first theorem concerns strict comparison at every root. Yusuke Watanabe had described a weak comparison allowing repeated marks.

## Definitions and assumptions

At each $m\ge 1$, replace each vertex by $m$ copies. Match the two fibres of each edge independently by a uniform permutation, keeping parallel edges distinct. Allow disconnected lifts. Assign finite couplings $J_e>0$ on $G$ and pull them back to $H$. For $X=G,H$ use spins $\sigma_v\in\{-1,1\}$ with zero-field probability proportional to $\exp(\sum_{e=uv}J_e\sigma_u\sigma_v)$, and write $\kappa_X$ for joint cumulants. Put $T_b=\sum_{\pi(y)=b}\sigma_y$. Strict comparison requires the following inequality simultaneously for every coupling vector, integer $k\ge 1$, list $a,b_2,\ldots,b_{2k}$ of base vertices with repetitions allowed and lift $x$ of $a$.
$$(-1)^{k-1}\kappa_H(\sigma_x,T_{b_2},\ldots,T_{b_{2k}}) > (-1)^{k-1}\kappa_G(\sigma_a,\sigma_{b_2},\ldots,\sigma_{b_{2k}}).$$

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section eight, the leading probability of failure of strict rooted comparison

https://zenodo.org/records/25270017/files/ising-cumulants-on-random-lifts.pdf

Paper 6b324212c7d3ca8cc5de7376 / 3 / failure

SHA-256: dc75d73ac2469d542fb0b0225a6ddefe0ba752f47f57b73a07eab12f6f68eeb6

Section 8, page 18, second paragraph, first question on isolated one-sheet components

Do isolated one-sheet components account for the leading failure probability of strict rooted comparison at every rank?
