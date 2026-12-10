# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ernst et al., Problem 8.3 on margins of sign-alternating matrices in Wₙ

## Original statement

    Let $n$ be a nonnegative integer and let $R,S\in\{-1,0,1\}^{n}$. Write $W_n$ for the class of $n\times n$ matrices with entries in $\{-1,0,1\}$, with nonzero entries alternating in sign in every row and column, and with every row sum and column sum in $\{-1,0,1\}$. Which pairs $(R,S)$ occur as the row and column sums of a single matrix in $W_n$? Establish the following characterization.
    
    $$
    \begin{aligned}
    &\biggl(\exists X\in W_n,\quad \bigl(\forall i,\ \sum_{j=1}^{n}X_{ij}=R_i\bigr) \land \bigl(\forall j,\ \sum_{i=1}^{n}X_{ij}=S_j\bigr)\biggr)\\
    &\qquad\Longleftrightarrow\quad \sum_{i=1}^{n}R_i=\sum_{j=1}^{n}S_j.
    \end{aligned}
    $$

## Source or original work

    Alena Ernst, Stefano Lia, Cian O’Brien, John Sheekey, and Jens Zumbrägel, Generalising Latin square orthogonality and Frobenius–König with alternating sign matrices, arXiv:2606.25884v1 (24 June 2026). §8, printed and PDF p. 27, Problem 8.3, under “Existence problems in Wₙ”. The class Wₙ is defined in §4, pp. 12–13.

## Definitions and assumptions

    The indices of rows and columns are in their natural order. A line alternates when its nonzero entries in that order have alternating signs. Either sign may occur first or last. An all-zero line is allowed. At $n=0$ use the empty matrix and take empty sums to be $0$.
