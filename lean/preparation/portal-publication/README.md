# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sahbi’s sub-quorum coloring conjecture for rectangular grids

## Original statement

    Prove or disprove that for every pair of positive integers $m,n$, the rectangular grid satisfies
    
    $$
    \psi_{\mathrm{sq}}(G_{m,n}) = \beta_2(G_{m,n})
    = \max\!\left\{
    \left\lceil\frac{m}{2}\right\rceil\left\lceil\frac{2n}{3}\right\rceil
    + \left\lfloor\frac{m}{2}\right\rfloor\left\lfloor\frac{n}{3}\right\rfloor,
    \quad
    \left\lceil\frac{n}{2}\right\rceil\left\lceil\frac{2m}{3}\right\rceil
    + \left\lfloor\frac{n}{2}\right\rfloor\left\lfloor\frac{m}{3}\right\rfloor
    \right\}.
    $$

## Source or original work

    Rafik Sahbi proposed this conjecture on page eight of Sub-quorum colorings of graphs, after Theorem Five dot Five and Figure Three.

## Definitions and assumptions

    The vertices of $G_{m,n}$ are the pairs $(i,j)$ with $1\le i\le m$ and $1\le j\le n$. Two vertices are adjacent when one coordinate agrees and the other differs by one.
    
    A sub-quorum coloring with $k\ge 1$ colors is an onto map $f\colon S\to\{1,\ldots,k\}$ from a subset $S$ of the vertices. For every $v\in S$, at least half of the vertices in its closed neighborhood that lie in $S$ have color $f(v)$. The closed neighborhood includes $v$ itself. The maximum attainable number of colors is $\psi_{\mathrm{sq}}(G_{m,n})$.
    
    The number $\beta_2(G_{m,n})$ is the maximum size of a vertex subset whose induced subgraph has maximum degree at most one.
