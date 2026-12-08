# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lyudogovskiy’s Problem 8.4 on the local simplex dimension jump in the partition graph

## Original statement

    For each positive integer $n$, let $G_n$ be the graph of the integer partitions of $n$. Write $d(\lambda)$ for the maximum dimension of a simplex containing $\lambda$ in the clique complex of $G_n$. Determine the least uniform upper bound on $|d(\lambda)-d(\mu)|$ over all $n\ge 1$ and all edges $\lambda\sim\mu$ of $G_n$. Is this bound $2$?

## Source or original work

    Fedor B. Lyudogovskiy, Simplex Layers and Phase Boundaries in the Partition Graph, arXiv:2603.29988v1, 31 March 2026. Problem 8.4 is in §8.3, p. 21. §§2.1–2.2, p. 4, define the graph and local simplex dimension. The earlier uniform boundedness question is Problem 6.4(iii), p. 13, of arXiv:2603.23228v1.

## Definitions and assumptions

    A partition is a multiset of positive parts summing to $n$. Two distinct partitions are adjacent when one is obtained from the other by moving one unit from a donor part to a distinct part occurrence, allowing a new part by transfer to a virtual zero recipient. A donor of size one disappears after the transfer, and the parts are reordered. A simplex is a clique and has dimension one less than its cardinality. The clique defining $d(\lambda)$ must contain $\lambda$. The difference of the two dimensions is taken in $\mathbb{Z}$.
