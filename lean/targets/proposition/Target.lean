import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

abbrev HszWord (n : ℕ) := Fin n → Fin 3

def hszTile {n : ℕ} (c : Fin n → Bool) (x : HszWord n) : Prop :=
  ∀ i, x i = (if c i then 2 else 0) ∨
    (x i = 1 ∧ ∃ j : Fin n, (j.val + 1) % n = i.val ∧ c j ≠ c i)

def hszComplement {n : ℕ} (v : HszWord n → ℂ) : Prop :=
  (∑ x, v x) = 0 ∧
    ∀ (c : Fin n → Bool) (x y : HszWord n), hszTile c x → hszTile c y → v x = v y

def hszProduct {n : ℕ} (A : Finset (Fin n)) (v : HszWord n → ℂ) : Prop :=
  ∃ (f : ({i : Fin n // i ∈ A} → Fin 3) → ℂ)
    (g : ({i : Fin n // i ∉ A} → Fin 3) → ℂ),
    ∀ x, v x = f (fun i => x i.val) * g (fun i => x i.val)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → n % 2 = 1 →
    ∀ A : Finset (Fin n), A.Nonempty → (∃ i, i ∉ A) →
    ¬ ∃ v : Fin (2 ^ n) → HszWord n → ℂ,
      (∀ k, v k ≠ 0 ∧ hszComplement (v k) ∧ hszProduct A (v k)) ∧
      ∀ k l, k ≠ l → (∑ x, star (v k x) * v l x) = 0
