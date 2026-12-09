# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cody–Detore Question 6.7 on the metric perfection of finite trees

## Original statement

    Is every finite tree $T$ $(k,d)$-perfect for all integers $d\ge 1$ and $2\le k\le d+1$? That is, does every nonempty induced subgraph $H$ of $T$ satisfy
    $$
    \chi^k_d(H)=\left\lceil\frac{\omega^k_d(H)}{k-1}\right\rceil
    $$
    for every such pair $(k,d)$?

## Source or original work

    Brent Cody and Rose Detore, Metric general position extensions of classical graph invariants and perfection, arXiv:2601.04351v2 (2026), DOI 10.48550/arXiv.2601.04351. Section 6, p. 21, Question 6.7. Definitions 1.1(2)–(3) and 3.1 are on pp. 2 and 8.

## Definitions and assumptions

    A bounded geodesic is a shortest path in $H$ with at most $d$ edges. The $(k,d)$-clique number $\omega^k_d(H)$ is the largest size of a vertex set whose every $k$-element subset lies on some bounded geodesic. The geodesic may depend on the subset. The $(k,d)$-chromatic number $\chi^k_d(H)$ is the least positive palette size allowing a vertex coloring in which each bounded geodesic contains fewer than $k$ vertices of any one color. The induced subgraph may be disconnected or equal to $T$.
