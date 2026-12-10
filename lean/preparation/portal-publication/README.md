# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s conjecture on the exact halting time of Wolfram machine 3626

## Original statement

    For each positive integer $n$, start Wolfram’s two-state, two-symbol Turing machine 3626 on the binary representation of $n$. Bala conjectured that the machine halts for every such input and that its exact number $a(n)$ of transitions through the halting move is given by
    
    $$
    a(n)=\sum_{d\mid n}m(d)^2\varphi(d),
    \qquad
    m(d)=\sum_{e\mid d}(-1)^{e+1}\mu(e).
    $$
    
    Here $\mu$ is the Möbius function, $\varphi$ is Euler’s totient function, and both sums are over positive divisors. The sums are evaluated in $\mathbb{Z}$.

## Source or original work

    Peter Bala, OEIS A393210, rev. 18, COMMENTS, second paragraph (11 September 2026).

## Definitions and assumptions

    The tape has a fixed right edge and extends indefinitely to the left. The head starts in state $A$ at the rightmost cell, which holds the least significant bit of $n$. Cells farther left than the most significant bit initially hold $0$. The transition rules are
    
    $$
    A0\to A0L,\qquad A1\to B1R,\qquad B0\to A1L,\qquad B1\to B0R.
    $$
    
    In each rule, the symbols on the right give the new state, the bit to write, and the move direction. Reading, writing, changing state and moving together count as one transition. The first move off the right edge halts the machine and is included in $a(n)$. The input and run length are unrestricted within these conventions, with $n\ge 1$.
