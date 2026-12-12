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

## Source attribution

Authors: Dekui Peng

Location: §3, Remark 3.4, p. 14. Restated in the final paragraph of Example 3.5, p. 15.

Dekui Peng posed the question in Remark 3.4. Theorem 3.1 provides the factor representation with surjective bonding maps. The Good–Meddaugh theorem, quoted as Theorem 1.2, provides the conjugate representation with the Mittag-Leffler condition. Example 3.5 exhibits the failure of arbitrarily small scales $\varepsilon$ at which every $\varepsilon$-pseudo-orbit is $\varepsilon$-shadowed for its given ultrametric. The example itself has a surjective inverse-limit representation by finite systems.

Previous manuscript commit: `0a0d256bcb5a3800e0d928027a9cdcb6cc49179c`

## 中文题面

每个具有影随性的紧致零维度量动力系统 $(X,f)$，是否都与某个由单边有限型移位组成、连接映射均为满射的逆序列的逆极限拓扑共轭？每个连接映射 $p_n\colon Y_{n+1}\to Y_n$ 须连续并满足 $p_n\circ\sigma_{n+1}=\sigma_n\circ p_n$，其中 $\sigma_n$ 是 $Y_n$ 上的左移。这里的共轭是指存在同胚 $h\colon X\to\varprojlim (Y_n,p_n)$，使 $f$ 对应于逆极限上的逐坐标左移。
