# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rudziński–Burchardt–Życzkowski Conjecture 1 on the most classical spin-3/2 basis

## Original statement

    Let $U_4^{\mathrm c}$ be the matrix in Eq. (21).
    
    $$
    U_4^{\mathrm c}=\frac{1}{\sqrt{18(3-2\sqrt{2})}}
    \begin{pmatrix}
    1 & 1 & 1 & \tau\sqrt{3}\\
    \nu & \nu\omega_3 & \nu\omega_3^2 & 0\\
    \nu & \nu\omega_3^2 & \nu\omega_3 & 0\\
    \tau & \tau & \tau & -\sqrt{3}
    \end{pmatrix}.
    $$
    
    Here $\nu=\sqrt{3}(2-\sqrt{2})$, $\tau=3-2\sqrt{2}$ and $\omega_3=(-1+i\sqrt{3})/2=e^{2\pi i/3}$.
    
    Show that $U_4^{\mathrm c}$ is unitary and attains the global minimum of the mean one-qubit anticoherence, namely
    
    $$
    \mathcal B_1(U)\ge \frac19\qquad(U\in\mathrm U(4)),
    \qquad
    \mathcal B_1(U_4^{\mathrm c})=\frac19.
    $$

## Source or original work

    Marcin Rudziński, Adam Burchardt and Karol Życzkowski. Orthonormal bases of extreme quantumness. Quantum 8, 1234 (2024), DOI 10.22331/q-2024-01-25-1234. arXiv:2306.00532v3 (17 January 2024). §4.2, Conjecture 1, pp. 6–7.

## Definitions and assumptions

    Work in the spin-$3/2$ space $\mathcal H_4\cong\mathbb C^4$, in the angular momentum basis $|3/2,3/2-k\rangle$ for $k=0,1,2,3$. Each $U\in\mathrm U(4)$ represents an orthonormal basis whose vectors $\psi_i$ are its columns. For a unit vector $\psi$, the map $F$ of Eq. (8) sends the $k$th spin basis vector to the normalized three-qubit Dicke state with $k$ ones. For bits $a,b,c,d\in\{0,1\}$, the Dicke amplitudes and the reduced density matrix obtained by tracing out the first two qubits are given by
    
    $$
    F(\psi)_{abc}=\frac{\psi_{a+b+c}}{\sqrt{\binom{3}{a+b+c}}},
    \qquad
    \rho_1(\psi)_{cd}=\sum_{a,b\in\{0,1\}}F(\psi)_{abc}\overline{F(\psi)_{abd}}.
    $$
    
    Define the state and basis scores by
    
    $$
    \mathcal A_1(\psi)=2\bigl(1-\operatorname{tr}(\rho_1(\psi)^2)\bigr),
    \qquad
    \mathcal B_1(U)=\frac14\sum_{i=0}^3\mathcal A_1(\psi_i).
    $$
