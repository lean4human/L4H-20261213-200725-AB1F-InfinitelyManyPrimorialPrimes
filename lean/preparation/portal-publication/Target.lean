import Mathlib

def wishpool_target_prop : Prop :=
  let primorial : ℕ → ℕ := fun n => (Finset.range n).prod (Nat.nth Nat.Prime)
  Set.Infinite {q : ℕ | Nat.Prime q ∧
    ∃ n : ℕ, q = primorial n + 1 ∨ q + 1 = primorial n}
