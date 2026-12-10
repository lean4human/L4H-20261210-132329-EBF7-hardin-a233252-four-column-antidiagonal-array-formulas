# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence and Barker’s formulas for OEIS A233252

## Original statement

    Does the count $a(n)$ satisfy Hardin’s empirical recurrence
    $$
    a(n)=160a(n-1)-2304a(n-2)\qquad(n\ge 3)
    $$
    and both of Barker’s conjectured formulas?
    $$
    \sum_{n\ge 1}a(n)x^n=\frac{2x(5-208x)}{(1-16x)(1-144x)},\qquad
    a(n)=\frac{2^{4n-3}(4\cdot9^n+9)}{9}\quad(n\ge 1).
    $$
    The generating function is interpreted as a formal power series.

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233252 (6 December 2013). The FORMULA field gives Hardin’s empirical recurrence and Colin Barker’s conjectures dated 10 October 2018. The NAME and OFFSET fields specify the count and its starting index.

## Definitions and assumptions

    For $n\ge 1$, let $a(n)$ count the $n\times 4$ arrays with entries in $\{0,1,2,3,4,5\}$. Use zero-based row and column indices, and require the top-left entry to be $0$. For every horizontal pair $(i,j),(i,j+1)$ and antidiagonal pair $(i,j+1),(i+1,j)$ within the array, the two entries must differ and must not sum to $5$. Read rows from top to bottom, and each row from left to right. Each occurrence of $2$, $3$, or $4$ must have an earlier $1$, and each occurrence of $3$ must also have an earlier $2$. Labels may be absent. Set $a(0)=0$ for the formal series.
