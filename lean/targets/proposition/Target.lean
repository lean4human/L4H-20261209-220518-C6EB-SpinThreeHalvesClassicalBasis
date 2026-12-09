import Mathlib

open scoped BigOperators Matrix ComplexOrder
open Matrix Complex

-- Definitions aligned with D5.S3.Quantum.Measurement.SpinThreeHalvesClassicalBasis.claim at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
/-- The normalized three-qubit Dicke embedding, with the number of ones as spin index. -/
noncomputable def SpinThreeHalvesClassicalBasis.dicke (ψ : Fin 4 → ℂ) (x : Fin 2 × Fin 2 × Fin 2) : ℂ :=
  ψ ⟨x.1.val + x.2.1.val + x.2.2.val, by omega⟩ /
    (Real.sqrt (Nat.choose 3 (x.1.val + x.2.1.val + x.2.2.val) : ℝ) : ℂ)

/-- Trace over the first two qubits. -/
noncomputable def SpinThreeHalvesClassicalBasis.reducedState (ψ : Fin 4 → ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  fun c d => ∑ a : Fin 2, ∑ b : Fin 2,
    SpinThreeHalvesClassicalBasis.dicke ψ (a, b, c) * star (SpinThreeHalvesClassicalBasis.dicke ψ (a, b, d))

noncomputable def SpinThreeHalvesClassicalBasis.anticoherence (ψ : Fin 4 → ℂ) : ℝ :=
  2 * (1 - (SpinThreeHalvesClassicalBasis.reducedState ψ * SpinThreeHalvesClassicalBasis.reducedState ψ).trace.re)

noncomputable def SpinThreeHalvesClassicalBasis.basisAnticoherence (U : Matrix (Fin 4) (Fin 4) ℂ) : ℝ :=
  (1 / 4) * ∑ i, SpinThreeHalvesClassicalBasis.anticoherence (fun k => U k i)

/-- The matrix in Eq. (21), with the algebraic expression for the cube root of unity. -/
noncomputable def SpinThreeHalvesClassicalBasis.classicalBasis : Matrix (Fin 4) (Fin 4) ℂ :=
  let ν : ℂ := (Real.sqrt 3 : ℂ) * (2 - (Real.sqrt 2 : ℂ))
  let τ : ℂ := 3 - 2 * (Real.sqrt 2 : ℂ)
  let ω : ℂ := (-1 + I * (Real.sqrt 3 : ℂ)) / 2
  (1 / (Real.sqrt (18 * (3 - 2 * Real.sqrt 2)) : ℂ)) •
    !![1, 1, 1, τ * (Real.sqrt 3 : ℂ);
       ν, ν * ω, ν * ω ^ 2, 0;
       ν, ν * ω ^ 2, ν * ω, 0;
       τ, τ, τ, -(Real.sqrt 3 : ℂ)]

def wishpool_target_prop : Prop :=
  (∀ U ∈ Matrix.unitaryGroup (Fin 4) ℂ, 1 / 9 ≤ SpinThreeHalvesClassicalBasis.basisAnticoherence U) ∧
    SpinThreeHalvesClassicalBasis.classicalBasis ∈ Matrix.unitaryGroup (Fin 4) ℂ ∧
    SpinThreeHalvesClassicalBasis.basisAnticoherence SpinThreeHalvesClassicalBasis.classicalBasis = 1 / 9
