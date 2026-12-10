# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A rank-three orientable matroid with no characteristic-zero representation

## Original statement

    Does there exist a finite orientable matroid $M$ of rank $3$ that is linearly representable over some finite field and has no linear representation over any field of characteristic $0$?

## Source or original work

    Santiago Morales, Orientable matroids representable only in characteristic p, arXiv:2612.14131v1, 9 December 2026. Section 5, Question 5.1, second sentence, p. 11.

## Definitions and assumptions

    Write $E$ for the finite ground set. A representation over a field $K$ assigns vectors $w_e$ in a $K$-vector space so that each subset $I\subseteq E$ is independent in $M$ exactly when the indexed family $(w_e)_{e\in I}$ is linearly independent. In rank $3$, the vectors of a representation span a space of dimension $3$, so the finite-field witness may be taken in $K^3$.
    
      Orientability means there is a nonzero alternating map $\chi:E^3\to\{-1,0,1\}$ whose nonzero tuples are exactly the orderings of bases. For every $a,b,c,d,e\in E$, the three values
      $$\chi(a,b,c)\chi(a,d,e),\qquad -\chi(a,b,d)\chi(a,c,e),\qquad \chi(a,b,e)\chi(a,c,d)$$
      are all zero or include both signs.
