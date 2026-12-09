import Mathlib

open scoped BigOperators

/-- A classical occurrence of the one-line pattern 351624. -/
def VerkamaConjecture62.contains351624 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∃ f : Fin 6 ↪o Fin n, ∀ i j,
    (![3, 5, 1, 6, 2, 4] : Fin 6 → ℕ) i < ![3, 5, 1, 6, 2, 4] j ↔
      (π (f i)).val + 1 < (π (f j)).val + 1

/-- The inversion graph with each vertex labeled by its value in the permutation.
    In the paper the vertex corresponding to u has label u.val + 1. -/
def VerkamaConjecture62.inversionGraph {n : ℕ} (π : Equiv.Perm (Fin n)) :
    SimpleGraph (Fin n) where
  Adj u v := (((u.val : ℤ) + 1) - ((v.val : ℤ) + 1)) *
    ((((π.symm u).val : ℤ) + 1) - (((π.symm v).val : ℤ) + 1)) < 0
  symm := ⟨by
    intro u v huv
    have h :
        (((v.val : ℤ) + 1) - ((u.val : ℤ) + 1)) *
          ((((π.symm v).val : ℤ) + 1) - (((π.symm u).val : ℤ) + 1)) =
        (((u.val : ℤ) + 1) - ((v.val : ℤ) + 1)) *
          ((((π.symm u).val : ℤ) + 1) - (((π.symm v).val : ℤ) + 1)) := by ring
    rwa [h]⟩
  loopless := ⟨by intro u; simp⟩

/-- Count the pairs of increasing positions whose values decrease. -/
def VerkamaConjecture62.inversionCount {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  ∑ i ∈ (Finset.univ : Finset (Fin n)), ∑ j ∈ (Finset.univ : Finset (Fin n)),
    if i < j ∧ π j < π i then 1 else 0

/-- Verkama, Conjecture 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (π : Equiv.Perm (Fin n)), 3 ≤ n →
    ¬ VerkamaConjecture62.contains351624 π →
    (VerkamaConjecture62.inversionGraph π).Connected →
    (∀ v, ((VerkamaConjecture62.inversionGraph π).induce {v}ᶜ).Connected) →
    (7 / 4 : ℚ) * n - 3 ≤ (VerkamaConjecture62.inversionCount π : ℚ)
