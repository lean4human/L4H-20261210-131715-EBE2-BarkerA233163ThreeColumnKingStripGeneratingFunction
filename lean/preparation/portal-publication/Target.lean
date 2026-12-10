import Mathlib

private abbrev A233163Row := Fin 3 → Fin 8

private def a233163RowLegal (c : A233163Row) : Prop :=
  ∀ j : Fin 2, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 7

private def a233163RowBonds (c d : A233163Row) : Prop :=
  (∀ j, c j ≠ d j ∧ (c j).val + (d j).val ≠ 7) ∧
    (∀ j : Fin 2,
      (c j.castSucc ≠ d j.succ ∧ (c j.castSucc).val + (d j.succ).val ≠ 7) ∧
      (c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 7))

private instance (c : A233163Row) : Decidable (a233163RowLegal c) := inferInstanceAs (Decidable (∀ _, _ ∧ _))
private instance (c d : A233163Row) : Decidable (a233163RowBonds c d) :=
  inferInstanceAs (Decidable ((∀ _, _ ∧ _) ∧ (∀ _, (_ ∧ _) ∧ (_ ∧ _))))

private def A233163Normal {n : ℕ} (A : Fin n × Fin 3 → Fin 8) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4 ∨ A p = 5 ∨ A p = 6) →
      ∃ q, 3*q.1.val + q.2.val < 3*p.1.val + p.2.val ∧ A q = 1) ∧
    ((A p = 3 ∨ A p = 4 ∨ A p = 5) →
      ∃ q, 3*q.1.val + q.2.val < 3*p.1.val + p.2.val ∧ A q = 2) ∧
    (A p = 4 → ∃ q, 3*q.1.val + q.2.val < 3*p.1.val + p.2.val ∧ A q = 3)

private def A233163Legal {n : ℕ} (A : Fin n × Fin 3 → Fin 8) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ i, a233163RowLegal (fun j => A (i,j))) ∧
  (∀ (i : Fin n) (h : i.val+1<n), a233163RowBonds (fun j => A (i,j))
    (fun j => A (⟨i.val+1,h⟩,j))) ∧ A233163Normal A

private instance {n : ℕ} (A : Fin n × Fin 3 → Fin 8) : Decidable (A233163Normal A) :=
  inferInstanceAs (Decidable (∀ _, (_ → _) ∧ (_ → _) ∧ (_ → _)))
private instance {n : ℕ} (A : Fin n × Fin 3 → Fin 8) : Decidable (A233163Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

private def a233163Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 3 → Fin 8 => A233163Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
    (PowerSeries.mk fun n => (a233163Count n : ℚ)) =
      X*(3-64*X+288*X^2)*((1-8*X)*(1-16*X))⁻¹
