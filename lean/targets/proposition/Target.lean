import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Convex.Hull
import Mathlib.Data.Set.Card

abbrev CTPoint := ℝ × ℝ

def ctDet (a b c : CTPoint) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

def ctArea {I : Type} (p : I → CTPoint) (S : Set I) : Set CTPoint :=
  convexHull ℝ (p '' S)

def ctMesh {I : Type} (p : I → CTPoint) (R : Set CTPoint) (T : Set (Set I)) : Prop :=
  Function.Injective p ∧
  (∀ S ∈ T, ∃ a b c, S = {a,b,c} ∧ ctDet (p a) (p b) (p c) ≠ 0) ∧
  (∀ i, ∃ S ∈ T, i ∈ S) ∧
  (∀ x, x ∈ R ↔ ∃ S ∈ T, x ∈ ctArea p S) ∧
  ∀ S ∈ T, ∀ U ∈ T, ctArea p S ∩ ctArea p U = ctArea p (S ∩ U)

def ctGeneral {I : Type} (p : I → CTPoint) : Prop :=
  Function.Injective p ∧
  ∀ i j k, i ≠ j → j ≠ k → k ≠ i → ctDet (p i) (p j) (p k) ≠ 0

def ctBoundary {I : Type} (p : I → CTPoint) : Set I :=
  {i | ∃ u v : ℝ, (u ≠ 0 ∨ v ≠ 0) ∧
    ∀ j, u * (p j).1 + v * (p j).2 ≤ u * (p i).1 + v * (p i).2}

def ctCompatible {I : Type} (p q : I → CTPoint) : Prop :=
  ∃ T, ctMesh p (convexHull ℝ (Set.range p)) T ∧
    ctMesh q (convexHull ℝ (Set.range q)) T

def ctSide {n : ℕ} (p : Fin n → CTPoint) (i j : Fin n) : Prop :=
  i ≠ j ∧ ∀ k, k ≠ i → k ≠ j → 0 < ctDet (p i) (p j) (p k)

def ctAdjacent {n : ℕ} (p : Fin n → CTPoint) (i j : Fin n) : Prop :=
  ctSide p i j ∨ ctSide p j i

def ctChains {n : ℕ} (p : Fin n → CTPoint) : Prop :=
  ∃ (m : Fin n → Fin n → ℕ) (a : Fin n → Fin n → ℕ → Fin n),
    (∀ i j, ctSide p i j →
      a i j 0 = i ∧ a i j (m i j + 1) = j ∧
      (∀ r, 0 < r → r ≤ m i j → a i j r ∉ ctBoundary p) ∧
      (∀ r s t, r < s → s < t → t ≤ m i j + 1 →
        ctDet (p (a i j r)) (p (a i j s)) (p (a i j t)) < 0) ∧
      (∀ r, r ≤ m i j → ∀ T, ctMesh p (convexHull ℝ (Set.range p)) T →
        ∃ S ∈ T, a i j r ∈ S ∧ a i j (r + 1) ∈ S)) ∧
    (∀ k, k ∉ ctBoundary p → ∃! d : Fin n × Fin n,
      ctSide p d.1 d.2 ∧ ∃ r, 0 < r ∧ r ≤ m d.1 d.2 ∧ a d.1 d.2 r = k)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (p q : Fin n → CTPoint), 3 ≤ n →
    ctGeneral p → ctGeneral q →
    (ctBoundary p).ncard = (ctBoundary q).ncard →
    ctChains p →
    ∀ g : Fin n ≃ Fin n,
      (∀ i, i ∈ ctBoundary p ↔ g i ∈ ctBoundary q) →
      (∀ i j, ctAdjacent p i j ↔ ctAdjacent q (g i) (g j)) →
      ∃ f : Fin n ≃ Fin n, (∀ i ∈ ctBoundary p, f i = g i) ∧
        ctCompatible p (q ∘ f)