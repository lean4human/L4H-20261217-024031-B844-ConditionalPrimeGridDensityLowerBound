# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee’s conditional lower bound for the counting function of infinite prime grids

## Original statement

    Straus’s Erdős Problem 432 asks how dense the sumset of two infinite sets of positive integers can be when its distinct elements are pairwise coprime. The optimal growth in that broader problem remains open here.
    
    Prove Sungchul Lee’s conditional Theorem 1.4. Assume the fixed-tuple quantitative Hardy–Littlewood prime-tuples conjecture stated below as Conjecture 6.1. For every function $\omega:[1,\infty)\to[1,\infty)$ with $\omega(x)\to\infty$ as $x\to\infty$, there exist infinite sets $A,B$ of positive integers forming a prime grid such that, for every real $X\ge 2$, some real $x\ge X$ satisfies
    $$
    S_{A,B}(x)\ge \frac{x}{(\log x)^{\omega(x)}}.
    $$
    The same pair $A,B$ works at all these scales for the given $\omega$. Equivalently, the inequality holds along a sequence $x_j\to\infty$.

## Source or original work

    Sungchul Lee, On the Density of Pairwise Coprime Sumsets, 23 June 2026 manuscript. Conditional Theorem 1.4, p. 3. Proof in Section 6, pp. 11–12. The hypothesis is Conjecture 6.1, p. 11.

## Definitions and assumptions

    For a fixed finite set $H\subset\mathbb Z$, write $r=|H|$. For each prime $p$, let $\nu_H(p)=|\{h\bmod p:h\in H\}|$ count the occupied residue classes. The set $H$ is admissible if $\nu_H(p)<p$ for every prime $p$. With $\mathbb P$ denoting the positive primes, define
    $$
    \pi(x;H)=\bigl|\{n\in\mathbb Z:1\le n\le x,\ n+h\in\mathbb P\text{ for all }h\in H\}\bigr|.
    $$
    Conjecture 6.1 states that for every such fixed admissible $H$,
    $$
    \frac{\pi(x;H)}{\mathfrak S(H)\operatorname{li}_r(x)}\longrightarrow 1
    \qquad (x\to\infty),
    $$
    where
    $$
    \mathfrak S(H)=\lim_{y\to\infty}\prod_{\substack{p\le y\\p\in\mathbb P}}
    \left(1-\frac1p\right)^{-r}
    \left(1-\frac{\nu_H(p)}p\right)>0,
    \qquad
    \operatorname{li}_r(x)=\int_2^x\frac{dt}{(\log t)^r}.
    $$
    Here $\log$ is the natural logarithm.
    
    A prime grid requires that every cross-sum $a+b$ be a positive prime and that the map $A\times B\to\mathbb P$ given by $(a,b)\mapsto a+b$ be injective. Write $A+B=\{a+b:a\in A,\ b\in B\}$ and $S_{A,B}(x)=|(A+B)\cap[1,x]|$, counting each sum value once.
