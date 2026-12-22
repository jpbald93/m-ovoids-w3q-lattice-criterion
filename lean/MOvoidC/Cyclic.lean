import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# `MOvoidC.Cyclic`: the cyclic model of W(3,q) — coset and cube arithmetic

An abstract finite model of the cyclic classes: the matrix `T` of the cyclic model
(`M = 10(q+1)` classes) with the identities of Section 2, Proposition 2.3 and the proof of
Proposition 4.1(a) (`T` symmetric, row sums `q^2+q+1`, `T^2 = q^2 I + K(q+1) J`, trace `q^2+10q+1`).
Proved here:
* `sum_A_mulVec`, `card_of_solution`: every integer solution of `(T+qI)x = m(q+1)1` has
  weight `sum x = 10 m` (a weight identity for integer solutions of the frame equation);
* `eigen_mult_arith`: the multiplicities `f = 5q+9`, `n = 5q` from two scalar trace equations
  (not linked to the frame);
* `A_mul_x1` (given `T_sq` as a field): Proposition 4.1(a), the explicit solution
  `x1 = alpha (T - qI) e0 + beta 1`;
* `coset_solutions`: the integer solutions are exactly the coset `m x1 + L`, `L = ker A`;
* `cube_dist`, `cube_dist_eq_iff`, `coset_nearest`: the universal lower bound and equality
  test of Proposition 4.1(b) (no attainment claim).
-/

open Finset Matrix
open scoped BigOperators

namespace MOvoidC

/-- `M = 10(q+1)`, the number of classes. -/
def M (q : ℕ) : ℕ := 10 * (q + 1)

/-- `K = (q^2+1)/10`, the size of a class. -/
def K (q : ℕ) : ℕ := (q * q + 1) / 10

/-- A finite cyclic model of `W(3,q)` as in Section 2 of the paper: `M` classes and the
matrix `T` with the identities of Proposition 2.3. -/
structure CycFrame (q : ℕ) where
  hq : 2 ≤ q
  T : Matrix (Fin (M q)) (Fin (M q)) ℤ
  T_symm : Tᵀ = T
  T_one : T *ᵥ (fun _ => (1 : ℤ)) = fun _ => ((q : ℤ) ^ 2 + (q : ℤ) + 1)
  T_sq : T * T = (q : ℤ) ^ 2 • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)
      + (((K q : ℤ) * ((q : ℤ) + 1)) • (Matrix.of fun _ _ => (1 : ℤ)))
  T_trace : Matrix.trace T = (q : ℤ) ^ 2 + 10 * (q : ℤ) + 1

namespace CycFrame

variable {q : ℕ} (G : CycFrame q)

lemma M_pos (q : ℕ) : 0 < M q := by unfold M; omega

/-- `A = T + q I`. -/
def A : Matrix (Fin (M q)) (Fin (M q)) ℤ :=
  G.T + (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)

/-- The indicator vector `x` solves the model equations for `m`. -/
def IsSol (m : ℕ) (x : Fin (M q) → ℤ) : Prop :=
  G.A *ᵥ x = fun _ => (m : ℤ) * ((q : ℤ) + 1)

/-- `x` is a 0/1 vector. -/
def IsBinary {q : ℕ} (x : Fin (M q) → ℤ) : Prop := ∀ i, x i = 0 ∨ x i = 1

/-- The first standard basis vector (index 0), written without a `NeZero` instance. -/
def e0 (q : ℕ) : Fin (M q) → ℤ := fun i => if i.val = 0 then 1 else 0

/-- The constant-1 vector. -/
def oneVec (q : ℕ) : Fin (M q) → ℤ := fun _ => 1

lemma e0_sum (q : ℕ) : (∑ j : Fin (M q), e0 q j) = 1 := by
  rw [Finset.sum_eq_single (⟨0, by unfold M; omega⟩ : Fin (M q))]
  · simp [e0]
  · intro j _ hj
    have hj0 : j.val ≠ 0 := fun h => hj (Fin.ext h)
    simp [e0, hj0]
  · simp

lemma sum_T_mulVec (x : Fin (M q) → ℤ) :
    (∑ b : Fin (M q), (G.T *ᵥ x) b)
      = ((q : ℤ) ^ 2 + (q : ℤ) + 1) * (∑ i : Fin (M q), x i) := by
  have hcol : ∀ i : Fin (M q), (∑ b : Fin (M q), G.T b i) = (q : ℤ) ^ 2 + (q : ℤ) + 1 := by
    intro i
    have hrow := congr_fun G.T_one i
    simp only [Matrix.mulVec, dotProduct, mul_one] at hrow
    rw [← hrow]
    refine Finset.sum_congr rfl (fun b _ => ?_)
    have hh := congr_fun (congr_fun G.T_symm i) b
    simpa [Matrix.transpose_apply] using hh
  simp only [Matrix.mulVec, dotProduct]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul]
  rw [Finset.sum_congr rfl (fun i _ => by rw [hcol i])]
  rw [← Finset.mul_sum]

lemma A_one : G.A *ᵥ oneVec q = fun _ => ((q : ℤ) + 1) ^ 2 := by
  funext b
  have h1 : (G.A *ᵥ oneVec q) b = (G.T *ᵥ oneVec q) b + (q : ℤ) * (oneVec q b) := by
    simp [A, Matrix.add_mulVec, Matrix.smul_mulVec]
  rw [h1]
  have h2 : (G.T *ᵥ oneVec q) b = (q : ℤ) ^ 2 + (q : ℤ) + 1 := congr_fun G.T_one b
  rw [h2]
  simp [oneVec]
  ring

lemma sum_A_mulVec (x : Fin (M q) → ℤ) :
    (∑ b : Fin (M q), (G.A *ᵥ x) b)
      = ((q : ℤ) + 1) ^ 2 * (∑ i : Fin (M q), x i) := by
  have hsplit : ∀ b : Fin (M q), (G.A *ᵥ x) b = (G.T *ᵥ x) b + (q : ℤ) * x b := by
    intro b
    simp [A, Matrix.add_mulVec, Matrix.smul_mulVec]
  simp_rw [hsplit, Finset.sum_add_distrib]
  rw [G.sum_T_mulVec x, ← Finset.mul_sum]
  ring

/-- Lemma 2.2 + first step of Proposition 2.6(a): every integer solution of
`(T+qI)x = m(q+1)1` has `sum x = 10 m`. -/
theorem card_of_solution {m : ℕ} {x : Fin (M q) → ℤ} (h : G.IsSol m x) :
    (∑ i : Fin (M q), x i) = 10 * (m : ℤ) := by
  have hsum := G.sum_A_mulVec x
  rw [h] at hsum
  have hL : (∑ _b : Fin (M q), (m : ℤ) * ((q : ℤ) + 1))
      = ((q : ℤ) + 1) ^ 2 * (10 * (m : ℤ)) := by
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, M, nsmul_eq_mul]
    push_cast; ring
  rw [hL] at hsum
  exact mul_left_cancel₀ (by positivity : ((q : ℤ) + 1) ^ 2 ≠ 0) hsum.symm

/-- Proposition 2.3: the multiplicities of the eigenvalues `q` and `-q` of `T` from the
trace identity, with `f + n = M - 1` and `tr T = (q^2+q+1) + q f - q n`. -/
theorem eigen_mult_arith {f n : ℤ} (hq : 0 < q) (hsum : f + n = 10 * q + 9)
    (htr : ((q : ℤ) ^ 2 + q + 1) + q * f + (-q) * n = (q : ℤ) ^ 2 + 10 * q + 1) :
    f = 5 * q + 9 ∧ n = 5 * q := by
  constructor <;> nlinarith

/-- `x1 = alpha (T - qI) e0 + beta 1`, the explicit weighted 1-ovoid of Proposition 4.1(a). -/
def x1 (α β : ℤ) : Fin (M q) → ℤ :=
  α • ((G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)) *ᵥ e0 q)
    + β • oneVec q

lemma J_mulVec_e0 (q : ℕ) :
    (Matrix.of (fun (_ _ : Fin (M q)) => (1 : ℤ)) : Matrix (Fin (M q)) (Fin (M q)) ℤ) *ᵥ e0 q
      = oneVec q := by
  funext b
  simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, one_mul, oneVec]
  simpa [oneVec] using e0_sum q

lemma A_mul_x1 {α β : ℤ} (hαβ : α * (K q : ℤ) + β * ((q : ℤ) + 1) = 1) :
    G.A *ᵥ G.x1 α β = fun _ => ((q : ℤ) + 1) := by
  -- the key matrix factorisation A (T - qI) = K(q+1) J
  have hfactor : G.A * (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))
      = ((K q : ℤ) * ((q : ℤ) + 1)) • (Matrix.of fun _ _ => (1 : ℤ)) := by
    have h1 : G.T * (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))
        = G.T * G.T - (q : ℤ) • G.T := by
      rw [Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_one]
    have h2 : ((q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)) *
          (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))
        = (q : ℤ) • G.T - ((q : ℤ) ^ 2) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ) := by
      rw [Matrix.smul_mul, Matrix.one_mul, smul_sub, smul_smul]
      simp [sq]
    calc G.A * (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))
        = G.T * (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))
            + ((q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)) *
              (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)) := by
          rw [A, Matrix.add_mul]
      _ = G.T * G.T - (q : ℤ) • G.T + ((q : ℤ) • G.T - ((q : ℤ) ^ 2) • 1) := by
          rw [h1, h2]
      _ = ((K q : ℤ) * ((q : ℤ) + 1)) • (Matrix.of fun _ _ => (1 : ℤ)) := by
          rw [G.T_sq]; abel
  have hx : G.A *ᵥ G.x1 α β
      = α • ((G.A * (G.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ))) *ᵥ e0 q)
        + β • (G.A *ᵥ oneVec q) := by
    simp only [x1, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_mulVec]
  rw [hx, hfactor]
  funext b
  have hJ : ((Matrix.of (fun (_ _ : Fin (M q)) => (1 : ℤ)) : Matrix (Fin (M q)) (Fin (M q)) ℤ) *ᵥ e0 q) b = 1 := by
    rw [J_mulVec_e0 q]; rfl
  have hA1 : (G.A *ᵥ oneVec q) b = ((q : ℤ) + 1) ^ 2 := by rw [G.A_one]
  simp only [Matrix.mulVec_smul, Matrix.mulVec_add, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    Matrix.smul_mulVec, hJ, mul_one, hA1]
  linear_combination ((q : ℤ) + 1) * hαβ

/-- Proposition 4.1(a): the integer solutions are exactly the coset `m x1 + L`, `L = ker A`. -/
theorem coset_solutions {α β : ℤ} (hαβ : α * (K q : ℤ) + β * ((q : ℤ) + 1) = 1)
    (m : ℕ) (x : Fin (M q) → ℤ) :
    G.IsSol m x ↔ G.A *ᵥ (x - (m : ℤ) • G.x1 α β) = 0 := by
  have hx1 := G.A_mul_x1 hαβ
  constructor
  · intro h
    rw [Matrix.mulVec_sub, Matrix.mulVec_smul, h, hx1]
    funext b; simp
  · intro h
    have h' : G.A *ᵥ x = G.A *ᵥ ((m : ℤ) • G.x1 α β) := by
      calc G.A *ᵥ x
          = G.A *ᵥ ((m : ℤ) • G.x1 α β) + G.A *ᵥ (x - (m : ℤ) • G.x1 α β) := by
              rw [← Matrix.mulVec_add, add_sub_cancel]
        _ = G.A *ᵥ ((m : ℤ) • G.x1 α β) := by rw [h, add_zero]
    show G.A *ᵥ x = fun _ => (m : ℤ) * ((q : ℤ) + 1)
    rw [h', Matrix.mulVec_smul, hx1]
    funext b
    simp [oneVec, mul_comm, mul_left_comm]

/-! ### Proposition 4.1(b): the distance to the centre of the cube -/

lemma cube_term_ge (x : ℤ) : (1 : ℤ) ≤ (2 * x - 1) ^ 2 := by
  have h : 0 ≤ x * (x - 1) := by
    by_cases hx : 1 ≤ x
    · exact mul_nonneg (by omega) (by omega)
    · have hx2 : x ≤ 0 := by omega
      exact mul_nonneg_of_nonpos_of_nonpos hx2 (by omega)
  nlinarith

/-- `4 |x - 1/2|^2 = sum (2x_i - 1)^2 >= M` for every integer vector. -/
theorem cube_dist (x : Fin (M q) → ℤ) :
    (M q : ℤ) ≤ ∑ i : Fin (M q), (2 * x i - 1) ^ 2 := by
  calc (M q : ℤ) = ∑ _i : Fin (M q), (1 : ℤ) := by simp
    _ ≤ ∑ i : Fin (M q), (2 * x i - 1) ^ 2 :=
        Finset.sum_le_sum (fun i _ => cube_term_ge (x i))

lemma sq_eq_one_iff_binary (x : ℤ) : (2 * x - 1) ^ 2 = 1 ↔ x = 0 ∨ x = 1 := by
  constructor
  · intro h
    have h0 : x * (x - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp h0 with h1 | h1
    · left; exact h1
    · right; omega
  · rintro (rfl | rfl) <;> norm_num

/-- Equality in Proposition 4.1(b) holds exactly for 0/1 vectors. -/
theorem cube_dist_eq_iff (x : Fin (M q) → ℤ) :
    (∑ i : Fin (M q), (2 * x i - 1) ^ 2) = (M q : ℤ) ↔ IsBinary x := by
  constructor
  · intro h i
    have hnonneg : ∀ j ∈ (Finset.univ : Finset (Fin (M q))),
        (0 : ℤ) ≤ (2 * x j - 1) ^ 2 - 1 := fun j _ => by linarith [cube_term_ge (x j)]
    have hzero : ∑ j : Fin (M q), ((2 * x j - 1) ^ 2 - 1) = 0 := by
      rw [Finset.sum_sub_distrib, h]; simp
    have hi := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).mp hzero i (Finset.mem_univ i)
    have := (sq_eq_one_iff_binary (x i)).mp (by linarith)
    exact this
  · intro hb
    have h1 : ∀ i, (2 * x i - 1) ^ 2 = 1 := fun i => (sq_eq_one_iff_binary (x i)).mpr (hb i)
    simp [h1]

/-- The universal bound and equality test of Proposition 4.1(b): `Σ (2y_i-1)² ≥ M` for every
integer vector, with equality iff `y` is 0/1.  The hypothesis `_hy` (that `y` solves the model
equations) is not used; the statement does not assert attainment by a coset. -/
theorem coset_nearest (m : ℕ) (y : Fin (M q) → ℤ) (_hy : G.IsSol m y) :
    (M q : ℤ) ≤ ∑ i : Fin (M q), (2 * y i - 1) ^ 2 ∧
      ((∑ i : Fin (M q), (2 * y i - 1) ^ 2) = (M q : ℤ) ↔ IsBinary y) :=
  ⟨cube_dist y, cube_dist_eq_iff y⟩

end CycFrame

end MOvoidC
