import Mathlib

/-- Each positive row length is a natural power of the base. -/
def DFL512.IsMAry (m : ℕ) (diagram : YoungDiagram) : Prop :=
  ∀ row : ℕ, 0 < diagram.rowLen row → ∃ exponent : ℕ, diagram.rowLen row = m ^ exponent

/-- Both the partition and its conjugate are m-ary. -/
def DFL512.IsCMP (m : ℕ) (diagram : YoungDiagram) : Prop :=
  DFL512.IsMAry m diagram ∧ DFL512.IsMAry m diagram.transpose

/-- Dietz, Flowers and Lockard, Question 5.12, p. 404. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m → Even m →
    IsLeast {e : ℕ | Odd e ∧ ∃ diagram : YoungDiagram,
      diagram.card = m ^ e ∧ DFL512.IsCMP m diagram ∧ diagram.transpose = diagram} (m + 1)
