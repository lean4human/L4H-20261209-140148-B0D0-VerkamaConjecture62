# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Inversion lower bound for 2-connected 351624-avoiding permutations (Verkama, Conjecture 6.2)

## Original statement

    Let \(\pi\in S_n\) avoid the classical pattern \(351624\). If the inversion graph \(G_\pi\) is vertex-2-connected, prove that
    \[
    \operatorname{inv}(\pi)\ge \frac{7}{4}n-3.
    \]

## Source or original work

    Emil Verkama, Permutation patterns and higher connectivity in inversion graphs, arXiv:2611.17237v1 (2026). §6, “Weaker forcing conditions,” Conjecture 6.2, printed p. 26. The preliminaries on p. 4 define the inversion graph and classical pattern avoidance.

## Definitions and assumptions

    Classical avoidance means there are no six increasing positions whose entries have relative order \(3,5,1,6,2,4\). The vertices of \(G_\pi\) are labeled by the values of \(\pi\). The two values in an inversion form an edge, and \(\operatorname{inv}(\pi)\) counts pairs \(i<j\) with \(\pi(i)>\pi(j)\). Vertex-2-connectivity means \(n\ge 3\), \(G_\pi\) is connected, and deleting any one vertex leaves a connected induced graph. The inequality is taken in \(\mathbb{Q}\).
