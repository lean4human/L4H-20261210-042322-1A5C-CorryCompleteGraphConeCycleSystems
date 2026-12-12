# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Corry et al.’s Question 6.3 on cycle systems of complete graphs

## Original statement

    For an integer $n\ge 5$, let $K_n$ be the complete simple graph on $n$ vertices. For each $v\in V(K_n)$, let $\mathcal C_v$ be the family of edge sets of all triangles through $v$.
    
    $$\mathcal C_v=\bigl\{\{vu,uw,wv\}:u,w\in V(K_n)\setminus\{v\},\ u\ne w\bigr\}.$$
    
    Here $xy$ is the unordered edge with endpoints $x$ and $y$. Is it true that for every such $n$ and every unordered family $\mathcal C$ of edge sets of $K_n$, the family $\mathcal C$ is a cycle system of the graphic matroid of $K_n$ if and only if $\mathcal C=\mathcal C_v$ for some vertex $v$? A positive answer gives exactly $n$ cycle systems on the fixed graph and one orbit under vertex permutations.

## Source or original work

    Scott Corry, Anton Dochtermann, Solís McClain, David Perkinson, and Lixing Yi. Cycle Systems, Coparking Functions, and h-Vectors of Matroids. arXiv:2509.11460v1, 14 September 2025. DOI 10.48550/arXiv.2509.11460. §6.1, Question 6.3, p. 22 (printed and PDF page).

## Definitions and assumptions

    A circuit of the graphic matroid is the edge set of a simple cycle in $K_n$. A matroid cycle is a union of circuits. A cycle system is an unordered family $\mathcal C$ of matroid cycles of size equal to the corank $\binom{n}{2}-(n-1)=\binom{n-1}{2}$. For every nonempty subfamily $\mathcal S\subseteq\mathcal C$, its unique union, the set of edges in exactly one member of $\mathcal S$, must contain a circuit.

## Source attribution

Authors: Scott Corry, Anton Dochtermann, Solís McClain, David Perkinson, Lixing Yi

Location: §6.1, Question 6.3, p. 22 (printed and PDF page).

The authors prove that every cone vertex gives a cycle system in §3.1 (3) and record the classification for K5 in §6.4.

Previous manuscript commit: `d3dfe1d4f21ab794246ffc6078007d33a1d404df`

## 中文题面

设 $n\ge 5$ 为整数，$K_n$ 为有 $n$ 个顶点的完全简单图。对每个 $v\in V(K_n)$，令 $\mathcal C_v$ 为所有经过 $v$ 的三角形的边集组成的族。

$$\mathcal C_v=\bigl\{\{vu,uw,wv\}:u,w\in V(K_n)\setminus\{v\},\ u\ne w\bigr\}.$$

其中 $xy$ 表示端点为 $x$ 与 $y$ 的无向边。是否对每个这样的 $n$ 和 $K_n$ 的任意无序边集族 $\mathcal C$，$\mathcal C$ 是 $K_n$ 的图拟阵的环系，当且仅当存在顶点 $v$ 使 $\mathcal C=\mathcal C_v$？若断言成立，则给定的 $K_n$ 恰有 $n$ 个环系，并且它们在顶点置换下构成一个轨道。
