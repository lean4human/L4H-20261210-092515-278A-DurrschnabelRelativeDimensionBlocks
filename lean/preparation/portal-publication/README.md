# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dürrschnabel et al., Question 4 on relative dimension and blocks of posets

## Original statement

    Does there exist a function $f\colon\mathbb{R}\to\mathbb{R}$ such that for every $d\in\mathbb{R}$ and every finite poset $P$ with connected cover graph, if $\operatorname{rdim}(B)\le d$ for every block $B$ of $P$, then $\operatorname{rdim}(P)\le f(d)$?

## Source or original work

    Dominik Dürrschnabel, Jędrzej Hodor, Piotr Micek, Gerd Stumme, and William T. Trotter, Relative Dimension of Posets, arXiv:2609.05166v1, 4 September 2026. DOI 10.48550/arXiv.2609.05166. §4, Question 4 and the immediately preceding paragraph defining blocks, p. 9 (PDF p. 9).

## Definitions and assumptions

    The cover graph of $P$ is the undirected graph whose edges are cover relations. A block is the subposet induced by an inclusion-maximal 2-connected vertex set of that graph. Here a 2-connected graph has at least three vertices and is connected both before and after deleting any one vertex. A partial linear extension $L$ is a linear extension of the subposet induced by its domain $\operatorname{dom}(L)$. A local realizer $\mathcal L$ is a finite set of partial linear extensions. Every pair of vertices, including a repeated vertex, lies together in the domain of some member of $\mathcal L$, and both orientations of every incomparable pair occur. For a nonempty poset $Q$, $\operatorname{rdim}(Q)$ is the minimum of $\bigl(\sum_{L\in\mathcal L}|\operatorname{dom}(L)|\bigr)/|Q|$ over local realizers of $Q$. For the empty poset it is $0$.
