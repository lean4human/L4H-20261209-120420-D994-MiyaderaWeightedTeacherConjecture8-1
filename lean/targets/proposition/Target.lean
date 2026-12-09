import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open scoped BigOperators

def miyaderaAdmissible {n : ℕ} (q : Fin n → Bool) : Prop :=
  ¬ [true, true, true] <:+: List.ofFn q ∧
  ¬ [false, false, false] <:+: List.ofFn q

def miyaderaDecidableAdmissible {n : ℕ} (q : Fin n → Bool) :
    Decidable (miyaderaAdmissible q) := by
  unfold miyaderaAdmissible
  infer_instance

def miyaderaSurplus {n : ℕ} (q : Fin n → Bool) : ℤ :=
  ∑ i : Fin n, if q i then 1 else -1

def miyaderaKeys (n : ℕ) : Finset (Fin n → Bool) := by
  letI : DecidablePred (@miyaderaAdmissible n) := fun q => miyaderaDecidableAdmissible q
  exact Finset.univ.filter fun q => miyaderaAdmissible q ∧ 0 < miyaderaSurplus q

def miyaderaSign (b : Bool) : ℝ := if b then 1 else -1

noncomputable def miyaderaMarginal {n : ℕ} (w : ℕ → ℝ) (i : Fin n) : ℝ :=
  ∑ q ∈ miyaderaKeys n, w (miyaderaSurplus q).toNat * miyaderaSign (q i)

noncomputable def miyaderaTotalWeight (w : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ q ∈ miyaderaKeys n, w (miyaderaSurplus q).toNat

noncomputable def miyaderaWeightedScore {n : ℕ} (w : ℕ → ℝ) (g : Fin n → Bool) : ℝ :=
  ∑ q ∈ miyaderaKeys n, w (miyaderaSurplus q).toNat * ∑ i : Fin n, (if q i = g i then 1 else 0)

noncomputable def miyaderaExpectedScore {n : ℕ} (w : ℕ → ℝ) (g : Fin n → Bool) : ℝ :=
  miyaderaWeightedScore w g / miyaderaTotalWeight w n

def miyaderaPattern (n : ℕ) : Fin n → Bool :=
  fun i => decide (i.val ≠ 2 ∧ i.val ≠ n - 3)

/-- Ryohei Miyadera, arXiv:2612.00079v1, §8, Conjecture 8.1. -/
def wishpool_target_prop : Prop :=
  ∀ w : ℕ → ℝ, (∀ d, 0 < d → 0 ≤ w d) → (∃ d, 0 < d ∧ w d ≠ 0) →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 7 ≤ n →
      (∃ i : Fin n, miyaderaMarginal w i ≠ 0) →
      ∀ g : Fin n → Bool, miyaderaExpectedScore w g ≤ miyaderaExpectedScore w (miyaderaPattern n)
