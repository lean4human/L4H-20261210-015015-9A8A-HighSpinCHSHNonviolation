# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanotel–Loubenets question on Clauser–Horne–Shimony–Holt (CHSH) nonviolation for high-spin linear measurements

## Original statement

    For every spin $s\in\{1,\tfrac32,2,\tfrac52,\ldots\}$, let $n=2s$ and let $\rho$ be an arbitrary density matrix on $\mathbb{C}^{n+1}\otimes\mathbb{C}^{n+1}$. For each real unit direction $u=(u_0,u_1,u_2)$, use the linear spin observable $S_u=u_0J_x+u_1J_y+u_2J_z$ in the spin-$s$ representation defined below. For arbitrary unit directions $a,c$ for Alice and $b,d$ for Bob, set
    
    $$\mathcal{B}=S_a\otimes S_b+S_a\otimes S_d+S_c\otimes S_b-S_c\otimes S_d.$$
    
    Prove or disprove the assertion that for every such $s,\rho,a,c,b,d$,
    
    $$\left|\operatorname{tr}(\rho\mathcal{B})\right|\le 2s^2=\frac{n^2}{2}.$$
    
    This is the nonviolation assertion for the CHSH inequality under local linear spin measurements. Equivalently, the spin-$s$ CHSH parameter in equation (7) of the source is at most one for every such state.

## Source or original work

    Louis Hanotel and Elena R. Loubenets, Nonviolation of the CHSH inequality under local spin-1 measurements on two spin qutrits, Physica Scripta 100, 055115 (2025), DOI 10.1088/1402-4896/adcc66, arXiv:2503.05172v2 (13 April 2025). §1, printed and PDF p. 4, paragraph beginning “However, up to the moment the problem whether or not the CHSH inequality is violated under Alice and Bob high spin s ≥ 1 measurements is still open”. Equations (2), (5)–(7), pp. 2–3, give the CHSH operator and spin-s criterion. §5, p. 17, gives the spin-1 conjecture and its consequences (70)–(72).

## Definitions and assumptions

    The spin index $n$ is a natural number with $n\ge 2$. In the magnetic basis indexed by $k=0,\ldots,n$, put $(J_z)_{kk}=n/2-k$ and $(J_+)_{k,k+1}=\sqrt{(k+1)(n-k)}$ for $0\le k<n$. All other entries of the respective matrices are zero. Define $J_x=(J_++J_+^\dagger)/2$ and $J_y=(J_+-J_+^\dagger)/(2i)$, where $i$ denotes the imaginary unit and $\dagger$ denotes conjugate transpose. The two local spaces have equal dimension $n+1$. The density matrix satisfies $\rho\succeq0$ and $\operatorname{tr}\rho=1$, so pure and mixed states are included. Each direction $u\in\{a,c,b,d\}$ belongs to $\mathbb{R}^3$ and satisfies $u_0^2+u_1^2+u_2^2=1$.
