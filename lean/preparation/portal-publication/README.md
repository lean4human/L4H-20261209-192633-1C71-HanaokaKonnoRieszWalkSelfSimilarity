# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanaoka and Konno’s Conjecture 4.2 on self-similarity of the Riesz walk

## Original statement

    For every positive integer $n$, define
    
    $$
    T_0(n)=\{0\},\qquad T_k(n)=\left(\frac{k-1}{n},\frac{k}{n}\right]\quad(1\le k\le n).
    $$
    
    For the Riesz walk specified below, prove that every positive integer $t$ and every integer $k$ with $0\le k\le t$ satisfy
    
    $$
    \mathbb{P}\!\left(\frac{X_{2t}}{2t}\in T_k(t)\right)=\mathbb{P}\!\left(\frac{X_{8t}}{8t}\in T_k(t)\right).
    $$

## Source or original work

    Ryota Hanaoka and Norio Konno. “Return probability and self-similarity of the Riesz walk.” Quantum Information and Computation 21 (2021), 409–422. arXiv:2010.04518v3. DOI 10.26421/QIC21.5-6-5. Section 4, Conjecture 4.2 and the equivalent block sums immediately below it, arXiv:2010.04518v3, PDF p. 12.

## Definitions and assumptions

    The walk is the two-state quantum walk on $\mathbb{Z}_{\ge 0}$ from Sections 2.1–2.2. Its transition matrix $U^{(s)}$ is obtained by the Carathéodory–Schur construction for the Riesz product measure $\prod_{j=1}^{\infty}(1+\cos(4^j\theta))\,d\theta/(2\pi)$. Its initial state is $\Psi_0=(1,0)^{\mathsf T}\delta_0$, with all amplitude in the left component at the origin. At time $s$, the position $X_s$ has law $\mathbb{P}(X_s=x)=|\Psi_s^L(x)|^2+|\Psi_s^R(x)|^2$ for $x\in\mathbb{Z}_{\ge 0}$.
