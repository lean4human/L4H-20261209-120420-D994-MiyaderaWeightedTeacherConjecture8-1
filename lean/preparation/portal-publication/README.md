# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Miyadera’s Conjecture 8.1 on eventual optimality for weighted teachers

## Original statement

    Let $A_n$ be the set of length-$n$ words $\varepsilon\in\{-1,1\}^n$ with no three consecutive equal entries. Write $d(\varepsilon)=\sum_{j=1}^n\varepsilon_j$ and $K_n=\{\varepsilon\in A_n:d(\varepsilon)>0\}$. A teacher with weight $w$ samples $\varepsilon\in K_n$ with probability proportional to $w(d(\varepsilon))$. Define the signed marginal at position $i$ by
    $$
    D_i^w(n)=\sum_{\varepsilon\in K_n}w(d(\varepsilon))\varepsilon_i.
    $$
    
    For $n\ge 7$, pattern (1) guesses $-1$ at the one-based positions $3$ and $n-2$, and $1$ elsewhere. Prove or disprove that for every nonnegative weight $w$ on the positive integers with $w(d)>0$ for some positive integer $d$, there is a threshold $N(w)\ge 7$ such that at every length $n\ge N(w)$ with $D_i^w(n)\ne 0$ for some $i$, pattern (1) maximizes the expected number of correct guesses among all words in $\{-1,1\}^n$.

## Source or original work

    Ryohei Miyadera, A Habit of a Teacher: An Exact Formula for a Weighted Version and a Computer-Assisted Proof of the Original Puzzle, arXiv:2612.00079v1 (2026), DOI 10.48550/arXiv.2612.00079. §8, Conjecture 8.1, printed p. 12. Pattern (1) is in §1, p. 1. Definition 2.1 and the sampling rule are in §2, p. 2. Equation (2) is in §2.1, p. 3.

## Definitions and assumptions

    The sampled key has positive surplus. Guess words range over all sign words of length $n$. At each length covered by the conjecture, the nonzero marginal and nonnegative weights give $\sum_{\varepsilon\in K_n}w(d(\varepsilon))>0$, so the expected score is defined. A zero marginal at an individual position permits either guess there.
