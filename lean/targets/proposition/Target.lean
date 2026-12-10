import Mathlib

open PowerSeries

/-- An occurrence of the given label strictly earlier in row-major order. -/
def HardinA233252.earlier {n : ℕ} (A : Fin n × Fin 4 → Fin 6)
    (i : Fin n) (j : Fin 4) (d : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ A (r, k) = d

/-- The top-left value, horizontal and antidiagonal bonds, and label order. -/
def HardinA233252.legal {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ (i : Fin n) (j : Fin 3),
    A (i, j.castSucc) ≠ A (i, j.succ) ∧
      (A (i, j.castSucc)).val + (A (i, j.succ)).val ≠ 5) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n) (j : Fin 3),
    A (i, j.succ) ≠ A (⟨i.val + 1, h⟩, j.castSucc) ∧
      (A (i, j.succ)).val + (A (⟨i.val + 1, h⟩, j.castSucc)).val ≠ 5) ∧
  (∀ (i : Fin n) (j : Fin 4),
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4) →
      HardinA233252.earlier A i j 1) ∧
    (A (i, j) = 3 → HardinA233252.earlier A i j 2))

/-- Count the legal arrays. A zero-height array has no top-left cell. -/
noncomputable def HardinA233252.count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 4 → Fin 6 =>
    HardinA233252.legal A)).card

/-- The recurrence, formal generating function, and closed form of A233252. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n →
    (HardinA233252.count (n + 2) : ℤ) =
      160 * HardinA233252.count (n + 1) - 2304 * HardinA233252.count n) ∧
  ((1 - 16 * X) * (1 - 144 * X) *
    (PowerSeries.mk fun n => (HardinA233252.count n : ℤ)) =
      2 * X * (5 - 208 * X)) ∧
  (∀ n : ℕ, 9 * (HardinA233252.count (n + 1) : ℤ) =
    2 ^ (4 * n + 1) * (4 * 9 ^ (n + 1) + 9))
