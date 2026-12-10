# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Necessity for at Most Three Ordinary q-Integer Factors in the Connelly–Ito–Martinez–Shevchenko–Yang Conjecture 5.4

## Original statement

    Let $r\ge 2$ and $1\le k\le 3$ be integers, and let $a_1,\ldots,a_k,b$ be positive integers. Suppose the polynomial $P(q)=[a_1]_q\cdots[a_k]_q[b]_{q^r}$ has a weakly unimodal coefficient sequence.
    
    Prove that $r\mid a_i$ for some $1\le i\le k$, or that
    
    $$b\le 1+\sum_{i=1}^k\left\lfloor\frac{a_i}{r}\right\rfloor.$$

## Source or original work

    Brendan B. Connelly, Ezekiel Ito, Thomas C. Martinez, Olha Shevchenko, and Kacey Yang. Unimodality of q-Fibonomial coefficients for small cases. arXiv:2605.12822v1 (2026). §5.2, p. 14, Conjecture 5.4, final sentence restricted to 1 ≤ k ≤ 3. Corollary 4.3 on p. 10 specifies the existential divisibility condition.

## Definitions and assumptions

    For $s\ge 1$, write $[s]_q=\sum_{j=0}^{s-1}q^j$, so that $[b]_{q^r}=\sum_{j=0}^{b-1}q^{rj}$. If $P(q)=\sum_{j=0}^{D}c_jq^j$ with $D=\deg P$, weak unimodality means there is an index $0\le M\le D$ with $c_0\le\cdots\le c_M\ge\cdots\ge c_D$. Every coefficient between degrees zero and $D$ is included, with zeros at missing powers.
