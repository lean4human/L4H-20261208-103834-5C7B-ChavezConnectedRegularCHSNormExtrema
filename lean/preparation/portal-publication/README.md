# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete homogeneous symmetric norm extrema of connected regular graphs (Chávez et al., Problem 3)

## Original statement

    Let $n\ge 3$ and $m\ge 1$ be integers. For a simple graph $G$ on $n$ vertices, let $\lambda_1(G),\ldots,\lambda_n(G)$ be the real eigenvalues of its adjacency matrix, counted with multiplicity, and let $h_{2m}$ be the complete homogeneous symmetric polynomial of degree $2m$. Define the CHS norm of $G$ by
    
    $$\|G\|_{2m}=h_{2m}(\lambda_1(G),\ldots,\lambda_n(G))^{1/(2m)}.$$
    
    Show that the cycle $C_n$ and the complete graph $K_n$ are connected and regular, and that every connected regular simple graph $G$ on $n$ vertices satisfies
    
    $$\|C_n\|_{2m}\le \|G\|_{2m}\le \|K_n\|_{2m}.$$
    
    Thus the minimum is $\|C_n\|_{2m}$, attained by $C_n$, and the maximum is $\|K_n\|_{2m}$, attained by $K_n$.

## Source or original work

    Ángel Chávez, Sarah Fullerton, Sam LaFortune, Keyron Linarez, Nethmin Liyanage, Justin Son, and Tyler Ting, Extremal Polynomial Norms of Graphs, arXiv:2311.04689v3, 29 June 2026, DOI 10.48550/arXiv.2311.04689. §8, Problem 3, p. 15 (PDF p. 15), regular graph branch restricted to connected simple graphs of fixed order. Problem 3 asks about regular, unicyclic, and complete multipartite graphs. Its regular graph clause leaves connectivity unspecified. Section 2 uses “connected” to mean having no isolated vertices, which also allows disconnected regular graphs such as $2K_2$. In this wider domain the cycle need not attain the minimum. Proposition 5.14(a) gives $\|2K_2\|_2^2=2<4=\|C_4\|_2^2$. With degree zero allowed, the edgeless graph has norm zero.

## Definitions and assumptions

    Graphs are finite, undirected, and simple. Connectedness means every two vertices are joined by a walk. The vertex count $n\ge 3$ and the positive even norm degree $2m$ are fixed for each comparison. The common vertex degree of a regular graph may vary across the family.
