# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Orthogonal-state reduction and monotonicity of the complete hockey-stick contraction coefficient

## Original statement

    For each such channel $\mathcal N$ and each $\gamma\ge 1$, define the complete contraction coefficient
    $$
    \eta^c_\gamma(\mathcal N)=
    \sup_{\substack{R,\rho_{RA},\sigma_{RA}\\
    \rho_R=\sigma_R,\quad 0<E_\gamma(\rho_{RA}\Vert\sigma_{RA})<\infty}}
    \frac{E_\gamma\bigl((\operatorname{id}_R\otimes\mathcal N)(\rho_{RA})\Vert
    (\operatorname{id}_R\otimes\mathcal N)(\sigma_{RA})\bigr)}
    {E_\gamma(\rho_{RA}\Vert\sigma_{RA})}.
    $$
    The supremum ranges over all finite-dimensional quantum reference systems $R$ and all joint density states satisfying the displayed conditions. Define $\eta^c_{\gamma,\perp}(\mathcal N)$ by adding $\rho_{RA}\sigma_{RA}=0$ to these conditions. This requires orthogonal supports and allows mixed states. Set either coefficient to zero if its admissible set is empty.
    
    Can the optimization always be restricted to orthogonal states? Does the unrestricted coefficient always vary nonincreasingly with $\gamma$? The two assertions are that every finite-dimensional channel $\mathcal N$ satisfies both
    $$
    \begin{aligned}
    \eta^c_{\gamma,\perp}(\mathcal N)&=\eta^c_\gamma(\mathcal N)
    &&\text{for every }\gamma\ge 1,\\
    \eta^c_{\gamma_2}(\mathcal N)&\le\eta^c_{\gamma_1}(\mathcal N)
    &&\text{for every }1\le\gamma_1\le\gamma_2.
    \end{aligned}
    $$

## Source or original work

    Christoph Hirche, Ian George, Theshani Nuradha, and Mark M. Wilde, Conditional contraction coefficients and their applications to quantum networks, arXiv preprint, first version, August twenty-seven, 2026. Section Nine, first bullet, page seventy-two. Remark Six and Proposition Eight, page forty. Definition Two, complete contraction coefficient, page eight. Remark Two, page nine. Section Five, definition of the hockey-stick divergence, page thirty-seven.

## Definitions and assumptions

    Let $A$ and $B$ be finite-dimensional complex quantum systems, and let $\mathcal N:A\to B$ be a completely positive trace-preserving linear map. A state is a positive semidefinite matrix of trace one. For $\gamma\ge 1$ define the hockey-stick divergence by
    $$
    E_\gamma(\rho\Vert\sigma)=\operatorname{Tr}\bigl[(\rho-\gamma\sigma)_+\bigr],
    $$
    where $X_+$ is the positive part of the Hermitian matrix $X$. Write $\rho_R=\operatorname{Tr}_A\rho_{RA}$ and $\sigma_R=\operatorname{Tr}_A\sigma_{RA}$ for the reference marginals.
