import Mathlib

universe u v

def moralesRankThreeGPValues {E : Type*} (f : E → E → ℤ) (b c d e : E) : Prop :=
  let x := f b c * f d e
  let y := -(f b d * f c e)
  let z := f b e * f c d
  (x = 0 ∧ y = 0 ∧ z = 0) ∨
    ((x = 1 ∨ y = 1 ∨ z = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1))

def moralesRankThreeChirotope {n : ℕ} (M : Matroid (Fin n))
    (s : Fin n → Fin n → Fin n → ℤ) : Prop :=
  (∀ a b c, s a b c = -1 ∨ s a b c = 0 ∨ s a b c = 1) ∧
  (∃ a b c, s a b c ≠ 0) ∧
  (∀ a b c, s a b c = -s b a c) ∧
  (∀ a b c, s a b c = -s a c b) ∧
  (∀ a b c,
    let t : Fin 3 → Fin n := ![a, b, c]
    s a b c ≠ 0 ↔ Function.Injective t ∧ M.IsBase (Set.range t)) ∧
  (∀ a b c d e, moralesRankThreeGPValues (s a) b c d e)

def moralesRankThreeRepresents {n : ℕ} (M : Matroid (Fin n))
    (K : Type u) [Field K] (V : Type v) [AddCommGroup V] [Module K V]
    (w : Fin n → V) : Prop :=
  ∀ I : Set (Fin n), I ⊆ M.E → (M.Indep I ↔ LinearIndepOn K w I)

def moralesRankThreeRepresentableOverFiniteField {n : ℕ} (M : Matroid (Fin n)) : Prop :=
  ∃ (F : Type) (field : Field F), Finite F ∧
    (letI : Field F := field
     ∃ w : Fin n → (Fin 3 → F), moralesRankThreeRepresents M F (Fin 3 → F) w)

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (M : Matroid (Fin n)),
    M.E = Set.univ ∧ M.eRank = 3 ∧
    (∃ s : Fin n → Fin n → Fin n → ℤ, moralesRankThreeChirotope M s) ∧
    moralesRankThreeRepresentableOverFiniteField M ∧
    (∀ (K : Type u) [Field K] (V : Type v) [AddCommGroup V] [Module K V]
      (w : Fin n → V), moralesRankThreeRepresents M K V w → ringChar K ≠ 0)
