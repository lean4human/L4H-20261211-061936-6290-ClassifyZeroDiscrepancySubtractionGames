# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which subtraction games have zero discrepancy under both tie-breaking conventions?

## Original statement

    Classify the nonempty subtraction sets $S\subseteq\mathbb{Z}_{>0}$ for which the two players' ordered payoffs agree under friendly and antagonistic tie-breaking at every initial heap. The class to determine is
    $$\left\{S\subseteq\mathbb{Z}_{>0}:S\ne\varnothing,\ \forall h\in\mathbb{Z}_{\ge 0},\ o^{\mathrm{FvF}}_S(h)=o^{\mathrm{AvA}}_S(h)\right\}.$$
    
    The Lean target asks for an effective criterion for this class. Find a computable function $B\colon\mathbb{Z}_{\ge 0}\to\mathbb{Z}_{\ge 0}$ with $B(m)\ge m$ for every $m$, such that the following test is necessary and sufficient for membership. For every nonnegative integer $H$, put $T_H=S\cap\{1,\ldots,H\}$ and $m_H=\max(T_H\cup\{0\})$. Check
    $$o^{\mathrm{FvF}}_{T_H}(h)=o^{\mathrm{AvA}}_{T_H}(h)\qquad\text{for all }0\le h\le\min\{H,B(m_H)\}.$$
    In particular, for a finite nonempty rule set with maximum $m$, this criterion amounts to a single finite test on $S$ through heap $B(m)$.

## Source or original work

    Anjali Bhagat, Tanmay Kulkarni, Urban Larsson, and Divya Murali, Tie-breaking in self interest cumulative subtraction games, version two. Section Six, Problem Four, page thirteen. The discrepancy is defined in Section One, subsection One, and the outcome function in Section Two, Definition Two.

## Definitions and assumptions

    Two players alternate on a single heap of $h$ pebbles. A move removes $s\in S$ with $1\le s\le h$ and adds $s$ to the mover's cumulative payoff. The outcome is ordered as the mover's payoff followed by the other player's payoff. With no legal move the continuation outcome is $(0,0)$. If the outcome at heap $h-s$ is $(a,b)$ in that order, the candidate outcome for removing $s$ is $(s+b,a)$, since the next mover is the other player. At each heap, first retain the candidates with the largest first coordinate. In $\mathrm{FvF}$, choose the largest second coordinate among those candidates. In $\mathrm{AvA}$, choose the smallest. Both players use the named rule at every turn. At heap zero the set of legal moves is empty, including when the truncated set is empty.
