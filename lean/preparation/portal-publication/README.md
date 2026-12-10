# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Bourne’s Tetranacci-type recurrence conjecture for (312, 54321 : 132)

## Original statement

    Let $a_n$ count permutations $\pi$ of $[n]=\{1,\ldots,n\}$ that avoid both $312$ and $54321$ and whose square $\pi^2=\pi\circ\pi$ avoids $132$. Does the following recurrence hold for every integer $n\ge 6$?
    $$a_n=a_{n-1}+a_{n-2}+a_{n-3}+a_{n-4}+n-1.$$

## Source or original work

    Kassie Archer and Noel Bourne posed this conjecture in Section 5, p. 14, of Pattern avoidance in compositions and powers of permutations, arXiv:2505.05218v3 (13 May 2026).

## Definitions and assumptions

    Read each permutation in one-line notation. It avoids a pattern if none of its subsequences has the same relative order as the pattern. The entries of the square in one-line notation are $\pi(\pi(1)),\ldots,\pi(\pi(n))$.
