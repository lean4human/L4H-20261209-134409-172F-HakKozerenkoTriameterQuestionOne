# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Graphs attaining the independence bound for the triameter (Hak–Kozerenko, Question 1 at k = 1)

## Original statement

    Let \(G\) be a finite simple connected undirected graph with at least three vertices. Write \(\alpha(G)\) for its independence number and \(\operatorname{tr}(G)\) for the maximum, over all triples of vertices, of the sum of their three pairwise distances. Characterize the graphs for which \(\operatorname{tr}(G)=4\alpha(G)-1\). Prove that this equality holds exactly when the following description applies.
    
    For each \(i\in\{0,1,2\}\), choose an integer \(q_i\ge 0\). Partition the vertex set into nonempty layers \(L_{i,d}\) for \(0\le d\le 2q_i\). The three layers \(L_{i,0}\) together form a central clique. For each \(i\) and \(1\le t\le q_i\), the union \(L_{i,2t-1}\cup L_{i,2t}\) is a clique. For each \(i\) and \(0\le t<q_i\), there is at least one edge between \(L_{i,2t}\) and \(L_{i,2t+1}\). Every edge between distinct cliques joins two layers of one of these pairs.

## Source or original work

    Artem Hak and Sergiy Kozerenko, Triameter, distance packings, and vertex connectivity, arXiv:2611.17259v1 (2026). Section 7, Question 1, the case k = 1 (printed p. 19).

## Definitions and assumptions

    Distances are shortest-path lengths in edges. The three vertices in a triple may repeat. The independence number is the largest cardinality of an independent vertex set. Any \(q_i\) may be zero. The edge set at each specified pair of layers may be any nonempty subset of the possible edges between those layers.
