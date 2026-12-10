# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin's conjectured OEIS A233199 recurrence for width-five eight-colour arrays

## Original statement

    Prove that the following empirical recurrence for the normalized eight-colour array count $a(n)$ holds for every integer $n\ge 12$, with the equality interpreted in $\mathbb{Z}$.
    
    $$\begin{aligned}
    a(n)={}&736a(n-1)-203776a(n-2)+33062912a(n-3)\\
    &-3665821696a(n-4)+270851375104a(n-5)\\
    &-10685878632448a(n-6)-116548232544256a(n-7)\\
    &+35184372088832000a(n-8)-1423137482249076736a(n-9)\\
    &+18446744073709551616a(n-10).
    \end{aligned}$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233199 (2013). OEIS A233199, NAME (array definition), OFFSET 1,1, FORMULA (the line beginning “Empirical:” and ending “for n>11”). AUTHOR gives R. H. Hardin, Dec 05 2013.

## Definitions and assumptions

    For every positive integer $n$, let $a(n)$ be the number of arrays $A:\{0,\ldots,n-1\}\times\{0,\ldots,4\}\to\{0,\ldots,7\}$ satisfying all of the following conditions.
    
    - $A(0,0)=0$.
    - The colours at the two cells of each contained horizontal bond $(i,j),(i,j+1)$, vertical bond $(i,j),(i+1,j)$ and antidiagonal bond $(i,j+1),(i+1,j)$ must be distinct and must not sum to $7$.
    - In strict row-major order (the order of $5i+j$), every occurrence of a colour in $\{2,3,4,5,6\}$ has an earlier $1$, every occurrence of a colour in $\{3,4,5\}$ has an earlier $2$, and every occurrence of $4$ has an earlier $3$. Colours need not all occur.
