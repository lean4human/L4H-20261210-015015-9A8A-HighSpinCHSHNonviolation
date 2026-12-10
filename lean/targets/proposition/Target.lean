import Mathlib

open scoped Matrix Kronecker ComplexOrder
open Matrix Complex

/-- Raising operator for spin n/2 in order of decreasing magnetic number. -/
noncomputable def HighSpinCHSHTarget.Jplus (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ := fun i r =>
  let s : ℝ := (n : ℝ) / 2
  let m : ℝ := s - r.val
  if i.val + 1 = r.val then (Real.sqrt (s * (s + 1) - m * (m + 1)) : ℂ) else 0

noncomputable def HighSpinCHSHTarget.Jx (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (1 / 2 : ℂ) • (HighSpinCHSHTarget.Jplus n + (HighSpinCHSHTarget.Jplus n)ᴴ)

noncomputable def HighSpinCHSHTarget.Jy (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (1 / (2 * I) : ℂ) • (HighSpinCHSHTarget.Jplus n - (HighSpinCHSHTarget.Jplus n)ᴴ)

noncomputable def HighSpinCHSHTarget.Jz (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  diagonal fun k => (((n : ℝ) / 2 - k.val : ℝ) : ℂ)

noncomputable def HighSpinCHSHTarget.spinComponent (n : ℕ) (u : Fin 3 → ℝ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (u 0 : ℂ) • HighSpinCHSHTarget.Jx n +
    (u 1 : ℂ) • HighSpinCHSHTarget.Jy n + (u 2 : ℂ) • HighSpinCHSHTarget.Jz n

def HighSpinCHSHTarget.unit (u : Fin 3 → ℝ) : Prop :=
  u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2 = 1

noncomputable def HighSpinCHSHTarget.chshOperator (n : ℕ) (a c b d : Fin 3 → ℝ) :
    Matrix (Fin (n + 1) × Fin (n + 1)) (Fin (n + 1) × Fin (n + 1)) ℂ :=
  HighSpinCHSHTarget.spinComponent n a ⊗ₖ HighSpinCHSHTarget.spinComponent n b +
    HighSpinCHSHTarget.spinComponent n a ⊗ₖ HighSpinCHSHTarget.spinComponent n d +
    HighSpinCHSHTarget.spinComponent n c ⊗ₖ HighSpinCHSHTarget.spinComponent n b -
    HighSpinCHSHTarget.spinComponent n c ⊗ₖ HighSpinCHSHTarget.spinComponent n d

/-- Local linear spin measurements satisfy the CHSH bound for every n ≥ 2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∀ ρ : Matrix (Fin (n + 1) × Fin (n + 1)) (Fin (n + 1) × Fin (n + 1)) ℂ,
      ρ.PosSemidef → ρ.trace = 1 → ∀ a c b d : Fin 3 → ℝ,
        HighSpinCHSHTarget.unit a → HighSpinCHSHTarget.unit c →
        HighSpinCHSHTarget.unit b → HighSpinCHSHTarget.unit d →
          ‖(ρ * HighSpinCHSHTarget.chshOperator n a c b d).trace‖ ≤ (n : ℝ) ^ 2 / 2
