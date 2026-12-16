import Mathlib

def erdos670SeparatedDistances {d : ℕ}
    (A : Finset (EuclideanSpace ℝ (Fin d))) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, ∀ e ∈ A,
    a ≠ b → c ≠ e → s(a, b) ≠ s(c, e) →
    1 ≤ |dist a b - dist c e|

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∀ A : Finset (EuclideanSpace ℝ (Fin d)),
        A.card = n → erdos670SeparatedDistances A →
          (1 - ε) * (n : ℝ) ^ 2 ≤ Metric.diam (A : Set (EuclideanSpace ℝ (Fin d)))
