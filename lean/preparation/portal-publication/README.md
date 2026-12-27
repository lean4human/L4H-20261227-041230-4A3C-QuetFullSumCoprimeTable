# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first seventy terms of Quet’s cumulative sum coprimality sequence

## Original statement

    For Quet’s sequence using the reduced residues of the sum of all previous terms, the ordered values $a(1),\ldots,a(70)$ are
    $$\begin{gathered}
    1, 2, 3, 4, 5, 9, 6, \\
    8, 16, 12, 11, 7, 14, 28, \\
    18, 24, 21, 27, 32, 31, 81, \\
    10, 20, 13, 169, 22, 33, 19, \\
    17, 39, 26, 49, 37, 44, 36, \\
    48, 54, 64, 25, 35, 40, 29, \\
    41, 15, 45, 30, 50, 80, 58, \\
    52, 60, 72, 47, 1369, 42, 56, \\
    98, 59, 57, 38, 76, 62, 116, \\
    128, 75, 87, 23, 115, 46, 91
    \end{gathered}$$

## Source or original work

    Leroy Quet introduced the sequence in December 2006. Ray Chandler extended the table that month and supplied the program. Michael De Vlieger provided a longer table in April 2024.

## Definitions and assumptions

    Start with $a(1)=1$. At every integer $n\ge2$ form the sum of all preceding terms and its reduced residues
    $$s=\sum_{i=1}^{n-1}a(i),\qquad R(s)=\{r\in\mathbb Z:1\le r\le s,\ \gcd(r,s)=1\}.$$
    Let $a(n)$ be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that $\gcd(r,k)=1$ for every $r\in R(s)$. Only $r$ is bounded by $s$. The candidate $k$ may share factors with $s$. A prime larger than $s$ is always available.
