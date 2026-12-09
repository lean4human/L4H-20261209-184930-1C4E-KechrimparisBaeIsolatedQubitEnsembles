# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kechrimparis–Bae question on isolated qubit ensembles

## Original statement

    Let $S=\{(q_i,\rho_i)\}_{i=1}^n$ be a finite ensemble of qubit states. A channel $\mathcal N$ is optimal measurement preserving (OMP) for $S$ if some POVM $M=(M_i)_{i=1}^n$ is optimal for minimum-error discrimination of both $S$ and $S^{(\mathcal N)}=\{(q_i,\mathcal N(\rho_i))\}_{i=1}^n$. Call the ensemble isolated if the identity channel is the only OMP channel for it. Is every finite qubit ensemble non-isolated, as Kechrimparis and Bae expected?

## Source or original work

    Spiros Kechrimparis and Joonwoo Bae, Optimal measurement preserving qubit channels, New Journal of Physics 22 (2020), 123024. DOI 10.1088/1367-2630/abcc9b. The page numbers refer to arXiv:2006.16366v2 (6 July 2020). Conclusions, p. 11, first open problem, “We expect that no isolated ensembles exist but we have not managed to establish the result in general.”

## Definitions and assumptions

    The priors satisfy $q_i>0$ and $\sum_i q_i=1$. Each $\rho_i$ is a positive semidefinite complex $2\times2$ matrix of trace one. A POVM consists of $n$ positive semidefinite effects $M_i$ with $\sum_i M_i=I_2$. It is optimal if it maximizes $\sum_i q_i\operatorname{Re}\operatorname{tr}(\rho_i M_i)$ over all such POVMs. For the output ensemble the same priors are used and $\rho_i$ is replaced by $\mathcal N(\rho_i)$. The channel ranges over all complex-linear, completely positive, trace-preserving maps on $2\times2$ complex matrices.
