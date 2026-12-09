# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual fixed points of the 21̇-machine (Yang–Shieh–Yu, Conjecture 6.2)

## Original statement

    Let $M$ be the $2\dot{1}$-machine from the assumptions below. Prove that for every integer $n\ge 1$ and every permutation $\pi\in S_n$, there is an integer $t\ge 0$ such that
    $$M^{t+1}(\pi)=M^t(\pi).$$
    Here $M^0$ is the identity map, so the equality means that the permutation reached after $t$ applications is a fixed point.

## Source or original work

    Michael Yang, Hansen Shieh, and Ashley Yu state this conjecture in Section 6, printed page 11, of Stack-Sorting with Dotted-Pattern-Avoiding Stacks, arXiv:2411.11914v2 (23 June 2025).

## Definitions and assumptions

    Write permutations in $S_n$ as lists of the numbers $1,\ldots,n$, each occurring once. A valley is an entry smaller than every entry before it, so the first entry is a valley. Split a permutation into consecutive runs starting at its valleys. The map $r$ reverses each run and concatenates the reversed runs in their original order, as in Proposition 3.5. For West's map $s$, begin with an empty stack. For each input entry, repeatedly pop the top onto the output while the top is smaller than that entry, then push the entry. After consuming the input, pop the remaining stack onto the output. One application of the machine is $M=s\circ r$.
