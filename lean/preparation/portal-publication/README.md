# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Graphs attaining the independence-number bound for the triameter in Hak–Kozerenko’s Question 1 with k equal to one

## Original statement

    Let \(G\) be a finite simple connected undirected graph with at least three vertices. Write \(\alpha(G)\) for its independence number and \(\operatorname{tr}(G)\) for the maximum, over all triples of vertices, of the sum of their three pairwise distances. Characterize the graphs for which \(\operatorname{tr}(G)=4\alpha(G)-1\). Prove that this equality holds exactly when the following description applies.
    
    For each \(i\in\{0,1,2\}\), choose an integer \(q_i\ge 0\). Partition the vertex set into nonempty layers \(L_{i,d}\) for \(0\le d\le 2q_i\). The three layers \(L_{i,0}\) together form a central clique. For each \(i\) and \(1\le t\le q_i\), the union \(L_{i,2t-1}\cup L_{i,2t}\) is a clique. For each \(i\) and \(0\le t<q_i\), there is at least one edge between \(L_{i,2t}\) and \(L_{i,2t+1}\). Every edge between distinct cliques joins two layers of one of these pairs.

## Source or original work

    Artem Hak and Sergiy Kozerenko, Triameter, distance packings, and vertex connectivity, arXiv:2611.17259v1 (2026). Section Seven, Question One at packing parameter one (printed page nineteen).

## Definitions and assumptions

    Distances are shortest-path lengths in edges. The three vertices in a triple may repeat. The independence number is the largest cardinality of an independent vertex set. Any \(q_i\) may be zero. The edge set at each specified pair of layers may be any nonempty subset of the possible edges between those layers.

## Source attribution

Authors: Artem Hak, Sergiy Kozerenko

Location: Section Seven, Question One at packing parameter one, on printed page nineteen of the cited preprint. Theorem One point One gives the packing bound in inequality number one. Corollary Five point One gives the independence-number specialization in inequality number five.

Artem Hak and Sergiy Kozerenko posed Question One and gave the distances for a triametral triple in the equality case, as well as examples attaining the independence-number bound. Trureturing contributors proved both directions of the complete split clique-chain classification for packing parameter one.

Previous manuscript commit: `bbe52bc92b0b41069908cd64bede9de1d99559a0`

## 中文题名

三直径达到独立数上界的图（Hak–Kozerenko 问题 1，参数 k 为一）

## 中文题面

设 \(G\) 是至少有三个顶点的有限连通无向简单图。记 \(\alpha(G)\) 为 \(G\) 的独立数，\(\operatorname{tr}(G)\) 为顶点三元组的三项两两距离之和的最大值，即 \(G\) 的三直径。刻画满足 \(\operatorname{tr}(G)=4\alpha(G)-1\) 的图。证明该等式成立当且仅当 \(G\) 具有以下结构。

对每个 \(i\in\{0,1,2\}\)，选取整数 \(q_i\ge 0\)。把顶点集划分为非空层 \(L_{i,d}\)，其中 \(0\le d\le 2q_i\)。三个 \(L_{i,0}\) 合成一个中心团。对每个 \(i\) 和 \(1\le t\le q_i\)，\(L_{i,2t-1}\cup L_{i,2t}\) 构成一个团。对每个 \(i\) 和 \(0\le t<q_i\)，\(L_{i,2t}\) 与 \(L_{i,2t+1}\) 之间至少有一条边。不同团之间的每条边都连接上述某一对层。

## 中文假设

距离按最短路径所含的边数计。三元组允许重复顶点。独立数是独立顶点集的最大基数。每个 \(q_i\) 都可以取零。指定层对之间的边可取该层对全部可能边的任意非空子集。

## 中文来源说明

Artem Hak and Sergiy Kozerenko, Triameter, distance packings, and vertex connectivity, arXiv:2611.17259v1 (2026). 第七节问题一中距离打包参数为一的情形（印刷第十九页）。
