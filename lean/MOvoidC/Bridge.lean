import MOvoidC.Cyclic
import MOvoidC.Arithmetic

/-!
# `MOvoidC.Bridge`: layer-10 definition bridges

Restatements of the local definitions and theorems under names that match the prose of the
paper (the model equation of Lemma 2.2, the 0/1 condition of Proposition 4.1(b), the
solutions coset of Proposition 4.1(a), the distance to the centre of the cube).
They connect the local definitions to the prose notions, not to a finite-field model.
-/

namespace MOvoidC

open Matrix

/-- The model equations `(T + qI) x = m(q+1) 1` of Lemma 2.2. -/
def bridge_IsSol {q : ℕ} (G : CycFrame q) (m : ℕ) (x : Fin (M q) → ℤ) : Prop :=
  G.IsSol m x

/-- The 0/1 condition on an indicator vector. -/
def bridge_IsBinary {q : ℕ} (x : Fin (M q) → ℤ) : Prop := CycFrame.IsBinary x

/-- The matrix `A = T + qI` of Section 4. -/
def bridge_A {q : ℕ} (G : CycFrame q) : Matrix (Fin (M q)) (Fin (M q)) ℤ := G.A

theorem bridge_card_of_solution {q : ℕ} (G : CycFrame q) {m : ℕ} {x : Fin (M q) → ℤ}
    (h : bridge_IsSol G m x) : (∑ i, x i) = 10 * (m : ℤ) := G.card_of_solution h

theorem bridge_A_mul_x1 {q : ℕ} (G : CycFrame q) {α β : ℤ}
    (hαβ : α * (K q : ℤ) + β * ((q : ℤ) + 1) = 1) :
    bridge_A G *ᵥ G.x1 α β = fun _ => ((q : ℤ) + 1) := G.A_mul_x1 hαβ

theorem bridge_coset_solutions {q : ℕ} (G : CycFrame q) {α β : ℤ}
    (hαβ : α * (K q : ℤ) + β * ((q : ℤ) + 1) = 1) (m : ℕ) (x : Fin (M q) → ℤ) :
    bridge_IsSol G m x ↔
      bridge_A G *ᵥ (x - (m : ℤ) • G.x1 α β) = 0 := G.coset_solutions hαβ m x

theorem bridge_cube_dist {q : ℕ} (x : Fin (M q) → ℤ) :
    (M q : ℤ) ≤ ∑ i : Fin (M q), (2 * x i - 1) ^ 2 := CycFrame.cube_dist x

theorem bridge_cube_dist_eq_iff {q : ℕ} (x : Fin (M q) → ℤ) :
    (∑ i : Fin (M q), (2 * x i - 1) ^ 2) = (M q : ℤ) ↔ bridge_IsBinary x :=
  CycFrame.cube_dist_eq_iff x

theorem bridge_coset_nearest {q : ℕ} (G : CycFrame q) (m : ℕ) (y : Fin (M q) → ℤ)
    (hy : bridge_IsSol G m y) :
    (M q : ℤ) ≤ ∑ i : Fin (M q), (2 * y i - 1) ^ 2 ∧
      ((∑ i : Fin (M q), (2 * y i - 1) ^ 2) = (M q : ℤ) ↔ bridge_IsBinary y) := by
  simpa [bridge_IsBinary, bridge_IsSol] using G.coset_nearest m y hy

theorem bridge_eigen_mult_arith {q : ℕ} {f n : ℤ} (hq : 0 < q) (hsum : f + n = 10 * q + 9)
    (htr : ((q : ℤ) ^ 2 + q + 1) + q * f + (-q) * n = (q : ℤ) ^ 2 + 10 * q + 1) :
    f = 5 * q + 9 ∧ n = 5 * q :=
  CycFrame.eigen_mult_arith hq hsum htr

theorem bridge_thm64_mult (q f c : ℤ) (hq : 3 ≤ q) (hf : 2 * f = q * (q + 1) ^ 2)
    (hc : 6 * c = q * (q + 1) * (q + 2)) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 ∧ q ≤ f - c - q ^ 2 :=
  thm64_mult q f c hq hf hc

theorem bridge_thm64_total (q f c : ℤ) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 :=
  thm64_total q f c

end MOvoidC
