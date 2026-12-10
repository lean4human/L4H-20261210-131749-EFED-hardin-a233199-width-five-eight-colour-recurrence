import Mathlib

def Hardin233199Target.bond (x y : Fin 8) : Prop :=
  x ≠ y ∧ x.val + y.val ≠ 7

def Hardin233199Target.rowLegal (c : Fin 5 → Fin 8) : Prop :=
  ∀ j : Fin 4, Hardin233199Target.bond (c j.castSucc) (c j.succ)

def Hardin233199Target.bonds (c d : Fin 5 → Fin 8) : Prop :=
  (∀ j : Fin 5, Hardin233199Target.bond (c j) (d j)) ∧
    ∀ j : Fin 4, Hardin233199Target.bond (c j.succ) (d j.castSucc)

def Hardin233199Target.prior {n : ℕ} (f : Fin n → Fin 5 → Fin 8)
    (i : Fin n) (j : Fin 5) (d : Fin 8) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

def Hardin233199Target.normal {n : ℕ} (s : Bool × Bool × Bool)
    (f : Fin n → Fin 5 → Fin 8) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4 ∨ f i j = 5 ∨ f i j = 6) →
    s.1 = true ∨ Hardin233199Target.prior f i j 1) ∧
    ((f i j = 3 ∨ f i j = 4 ∨ f i j = 5) →
      s.2.1 = true ∨ Hardin233199Target.prior f i j 2) ∧
    (f i j = 4 → s.2.2 = true ∨ Hardin233199Target.prior f i j 3)

def Hardin233199Target.legal {n : ℕ} (A : Fin n × Fin 5 → Fin 8) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, Hardin233199Target.rowLegal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n), Hardin233199Target.bonds (fun j => A (i, j))
      (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    Hardin233199Target.normal (false, false, false) (fun i j => A (i, j))

noncomputable def Hardin233199Target.a (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 5 → Fin 8 => Hardin233199Target.legal A)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 12 ≤ n →
    (Hardin233199Target.a n : ℤ) =
      736 * Hardin233199Target.a (n - 1) - 203776 * Hardin233199Target.a (n - 2)
      + 33062912 * Hardin233199Target.a (n - 3) - 3665821696 * Hardin233199Target.a (n - 4)
      + 270851375104 * Hardin233199Target.a (n - 5) - 10685878632448 * Hardin233199Target.a (n - 6)
      - 116548232544256 * Hardin233199Target.a (n - 7) + 35184372088832000 * Hardin233199Target.a (n - 8)
      - 1423137482249076736 * Hardin233199Target.a (n - 9) + 18446744073709551616 * Hardin233199Target.a (n - 10)
