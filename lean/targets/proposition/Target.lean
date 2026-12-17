import Mathlib

def leeOccupiedClasses (H : Finset ℤ) (p : ℕ) : ℕ :=
  (H.image fun h => h % (p : ℤ)).card

def leeAdmissibleTuple (H : Finset ℤ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → leeOccupiedClasses H p < p

noncomputable def leePrimeTranslateCount (H : Finset ℤ) (x : ℝ) : ℕ := by
  classical
  exact ((Finset.Icc 1 (Nat.floor x)).filter fun n =>
    ∀ h ∈ H, 0 < (n : ℤ) + h ∧ Nat.Prime ((n : ℤ) + h).toNat).card

noncomputable def leeSingularPartialProduct (H : Finset ℤ) (y : ℕ) : ℝ :=
  ((Finset.range (y + 1)).filter Nat.Prime).prod fun p =>
    ((1 - 1 / (p : ℝ)) ^ H.card)⁻¹ * (1 - (leeOccupiedClasses H p : ℝ) / (p : ℝ))

noncomputable def leeLogarithmicIntegral (r : ℕ) (x : ℝ) : ℝ :=
  ∫ t in (2 : ℝ)..x, 1 / (Real.log t) ^ r

def leeQuantitativeHardyLittlewood : Prop :=
  ∀ H : Finset ℤ, leeAdmissibleTuple H →
    ∃ S : ℝ, 0 < S ∧
      Filter.Tendsto (leeSingularPartialProduct H) Filter.atTop (nhds S) ∧
      Filter.Tendsto
        (fun x : ℝ => (leePrimeTranslateCount H x : ℝ) / (S * leeLogarithmicIntegral H.card x))
        Filter.atTop (nhds (1 : ℝ))

def leePrimeGrid (A B : Set ℕ) : Prop :=
  (∀ a ∈ A, ∀ b ∈ B, Nat.Prime (a + b)) ∧
  Set.InjOn (fun ab : ℕ × ℕ => ab.1 + ab.2) {ab | ab.1 ∈ A ∧ ab.2 ∈ B}

noncomputable def leeGridSumCount (A B : Set ℕ) (x : ℝ) : ℕ := by
  classical
  exact ((Finset.Icc 1 (Nat.floor x)).filter fun s =>
    ∃ a ∈ A, ∃ b ∈ B, a + b = s).card

def wishpool_target_prop : Prop :=
  leeQuantitativeHardyLittlewood →
  ∀ ω : Set.Ici (1 : ℝ) → Set.Ici (1 : ℝ),
    Filter.Tendsto (fun x => (ω x : ℝ)) Filter.atTop Filter.atTop →
    ∃ A B : Set ℕ,
      A.Infinite ∧ B.Infinite ∧
      (∀ a ∈ A, 0 < a) ∧ (∀ b ∈ B, 0 < b) ∧ leePrimeGrid A B ∧
      ∀ X : ℝ, 2 ≤ X → ∃ x : Set.Ici (1 : ℝ),
        X ≤ (x : ℝ) ∧
        (x : ℝ) / Real.rpow (Real.log (x : ℝ)) (ω x : ℝ) ≤ (leeGridSumCount A B x : ℝ)
