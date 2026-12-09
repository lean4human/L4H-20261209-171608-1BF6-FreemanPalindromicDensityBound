# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Freeman’s Conjecture 7.1 on the upper bound for m-palindromic density

## Original statement

    Let $m$ be a positive integer and let $A=(a_i)_{i\ge 0}$ be a sequence of positive integers. Suppose $A$ is $m$-palindromic and has no periodic tail. If $L_0<L_1<\cdots$ enumerates the lengths of all $m$-palindromic prefixes of $A$, its $m$-palindromic density is
    $$
    d_m([A])=\limsup_{k\to\infty}\frac{L_k}{L_{k+1}}.
    $$
    Freeman's conjectured upper bound is
    $$
    d_m([A])\le \frac{1}{\varphi},\qquad \varphi=\frac{1+\sqrt{5}}{2}.
    $$

## Source or original work

    David M. Freeman, Generalized Palindromic Continued Fractions, arXiv:1604.06755v2 (25 January 2017). §7, Conjecture 7.1, first sentence, p. 10. See §2, pp. 2–3 for m-palindromes and §6, p. 8 for density.

## Definitions and assumptions

    For a nonempty list $U$ of positive integers, $[U]$ is its finite regular continued fraction and $U^{\mathrm{rev}}$ is the reversed list. The list is $m$-palindromic if $[U]=m[U^{\mathrm{rev}}]$. The sequence $A$ is $m$-palindromic if this holds for infinitely many prefixes. Prefix length counts all digits, including $a_0$. A periodic tail means that for some $s\ge 0$ and $p>0$ one has $a_{s+t+p}=a_{s+t}$ for every $t\ge 0$.
