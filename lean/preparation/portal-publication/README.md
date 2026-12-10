# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peng’s Remark 3.4 on inverse limits of shifts of finite type with surjective bonding maps

## Original statement

    Does every compact zero-dimensional metric dynamical system $(X,f)$ with the shadowing property admit a topological conjugacy to the inverse limit of a sequence of one-sided shifts of finite type with surjective bonding maps? Each bonding map $p_n\colon Y_{n+1}\to Y_n$ must be continuous and satisfy $p_n\circ\sigma_{n+1}=\sigma_n\circ p_n$, where $\sigma_n$ is the left shift on $Y_n$. The conjugacy is a homeomorphism $h\colon X\to\varprojlim (Y_n,p_n)$ that intertwines $f$ with the shift acting coordinatewise on the inverse limit.

## Source or original work

    Dekui Peng, Shadowing in Dynamical Systems: Zero-Dimensional Extensions and Inverse Limits, arXiv:2606.14435v3 [math.DS], 2 August 2026. §3, Remark 3.4, p. 14. Restated in the final paragraph of Example 3.5, p. 15.

## Definitions and assumptions

    The metric space $(X,d)$ is compact and has a basis of clopen sets. The map $f\colon X\to X$ is continuous. Shadowing means that for every $\varepsilon>0$ there is a $\delta>0$ such that each sequence $(z_i)_{i\ge 0}$ with $d(f(z_i),z_{i+1})<\delta$ for all $i\ge 0$ admits an $x\in X$ with $d(f^i(x),z_i)<\varepsilon$ for all $i\ge 0$. Time and the inverse sequence are indexed by $\mathbb N=\{0,1,2,\ldots\}$.
