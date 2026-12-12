# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone Conjecture 5.7 on eventual constancy of fixed-avoider counts

## Original statement

    For each pattern $\sigma\in\{213,132\}$ and each positive integer $k$, there exist nonnegative integers $N$ and $C$ such that $f_n^k(\sigma)=C$ for every $n\ge N$.
    
    The conjecture also gives the following exact values for every $n\ge 8$ and every $1\le k\le 14$.
    
    $$
    \begin{array}{c|rrrrrrr}
    k & 1 & 2 & 3 & 4 & 5 & 6 & 7 \\
    \hline
    f_n^k(213) & 2 & 4 & 7 & 9 & 2 & 9 & 8 \\
    f_n^k(132) & 2 & 3 & 6 & 7 & 2 & 7 & 8
    \end{array}
    $$
    
    $$
    \begin{array}{c|rrrrrrr}
    k & 8 & 9 & 10 & 11 & 12 & 13 & 14 \\
    \hline
    f_n^k(213) & 9 & 8 & 7 & 2 & 16 & 2 & 10 \\
    f_n^k(132) & 7 & 7 & 5 & 2 & 13 & 2 & 9
    \end{array}
    $$

## Source or original work

    Kassie Archer and Robert P. Laudone, Pattern avoidance and the fundamental bijection, arXiv:2407.06338v1, 2024. Section 5, page 19, Conjecture 5.7 and its accompanying table.

## Definitions and assumptions

    For a nonnegative integer $n$, let $S_n$ be the set of permutations of $\{1,\ldots,n\}$. In one-line notation, $\pi=\pi_1\cdots\pi_n$ with $\pi_i=\pi(i)$. A permutation avoids the pattern $\sigma=\sigma_1\sigma_2\sigma_3$ if there are no indices $1\le i_1<i_2<i_3\le n$ such that $\pi_{i_r}<\pi_{i_s}$ if and only if $\sigma_r<\sigma_s$ for all $r,s\in\{1,2,3\}$.
    
    The fundamental bijection $\theta:S_n\to S_n$ starts each disjoint cycle of $\pi$ at its largest element, orders the cycles by increasing largest element, and concatenates them to obtain the one-line notation of $\theta(\pi)$. The count $f_n^k(\sigma)$ is the number of $\pi\in S_n$ that avoid $\sigma$ in one-line notation and satisfy $\theta^k(\pi)=\pi$, where $\theta^k$ is the composition of $k$ copies of $\theta$.

## Source attribution

Authors: Kassie Archer, Robert P. Laudone

Location: Section 5, page 19, Conjecture 5.7 and the accompanying table

Kassie Archer and Robert P. Laudone proposed the eventual constancy and the tabulated values. Theorems 5.1 and 5.5 in their paper establish the cases for the first and second iterates, respectively.

Previous manuscript commit: `257734d8322087287d813badc68e35279a5b9d55`

## 中文题面

对每个模式 $\sigma\in\{213,132\}$ 和每个正整数 $k$，存在非负整数 $N$ 和 $C$，使得对所有 $n\ge N$ 都有 $f_n^k(\sigma)=C$。

猜想还给出了对所有 $n\ge 8$ 和 $1\le k\le 14$ 成立的以下精确数值。

$$
\begin{array}{c|rrrrrrr}
k & 1 & 2 & 3 & 4 & 5 & 6 & 7 \\
\hline
f_n^k(213) & 2 & 4 & 7 & 9 & 2 & 9 & 8 \\
f_n^k(132) & 2 & 3 & 6 & 7 & 2 & 7 & 8
\end{array}
$$

$$
\begin{array}{c|rrrrrrr}
k & 8 & 9 & 10 & 11 & 12 & 13 & 14 \\
\hline
f_n^k(213) & 9 & 8 & 7 & 2 & 16 & 2 & 10 \\
f_n^k(132) & 7 & 7 & 5 & 2 & 13 & 2 & 9
\end{array}
$$
