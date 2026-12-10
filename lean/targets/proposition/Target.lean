import Mathlib

open scoped BigOperators

/-- Consecutive nonzero entries in the natural order have different signs. -/
def signedMarginAlternates {n : ℕ} (v : Fin n → ℤ) : Prop :=
  ∀ a b, a < b → v a ≠ 0 → v b ≠ 0 →
    (∀ c, a < c → c < b → v c = 0) → v a ≠ v b

def signedMarginEntry (x : ℤ) : Prop := x = -1 ∨ x = 0 ∨ x = 1

/-- The source class, without imposing a particular first or last sign. -/
def signedMarginMatrices (n : ℕ) : Set (Matrix (Fin n) (Fin n) ℤ) :=
  {X | (∀ i j, signedMarginEntry (X i j)) ∧
    (∀ i, signedMarginAlternates (X i)) ∧
    (∀ j, signedMarginAlternates (fun i => X i j)) ∧
    (∀ i, signedMarginEntry (∑ j, X i j)) ∧ (∀ j, signedMarginEntry (∑ i, X i j))}

def wishpool_target_prop : Prop := ∀ n : ℕ, ∀ R S : Fin n → ℤ,
  (∀ i, signedMarginEntry (R i)) → (∀ j, signedMarginEntry (S j)) →
  ((∃ X ∈ signedMarginMatrices n, (∀ i, ∑ j, X i j = R i) ∧
    (∀ j, ∑ i, X i j = S j)) ↔ ∑ i, R i = ∑ j, S j)
