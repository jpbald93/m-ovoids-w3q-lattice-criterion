```lean
import Mathlib

open BigOperators Matrix

structure CyclicModel (q : ℕ) where
  hq : q ≥ 2
  hdiv : 10 ∣ (q ^ 2 + 1)
  T : Matrix (Fin (10 * (q + 1))) (Fin (10 * (q + 1))) ℤ
  symm : T.IsSymm
  row_sum : T *ᵥ (fun _ => 1) = (((q : ℤ) ^ 2 + (q : ℤ) + 1) • (fun _ => (1 : ℤ)))
  sq_eq : T * T = ((q : ℤ) ^ 2) • (1 : Matrix (Fin (10 * (q + 1))) (Fin (10 * (q + 1))) ℤ) +
    ((((q : ℤ) ^ 2 + 1) / 10) * ((q : ℤ) + 1)) • Matrix.of (fun _ _ => (1 : ℤ))
  trace_eq : Matrix.trace T = (q : ℤ) ^ 2 + 10 * (q : ℤ) + 1

namespace CyclicModel

variable {q : ℕ} (C : CyclicModel q)

abbrev M (q : ℕ) : ℕ := 10 * (q + 1)

def K (q : ℕ) : ℤ := ((q : ℤ) ^ 2 + 1) / 10

def ones (q : ℕ) : Fin (M q) → ℤ := fun _ => 1

def A : Matrix (Fin (M q)) (Fin (M q)) ℤ :=
  C.T + (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)

def IsSolution (m : ℕ) (x : Fin (M q) → ℤ) : Prop :=
  C.A *ᵥ x = ((m : ℤ) * ((q : ℤ) + 1)) • ones q

def IsBinary {n : ℕ} (x : Fin n → ℤ) : Prop :=
  ∀ i, x i = 0 ∨ x i = 1

def e0 (q : ℕ) : Fin (M q) → ℤ :=
  fun i => if i.val = 0 then 1 else 0

def x1 (α β : ℤ) : Fin (M q) → ℤ :=
  α • ((C.T - (q : ℤ) • (1 : Matrix (Fin (M q)) (Fin (M q)) ℤ)) *ᵥ e0 q) + β • ones q

-- blind_1 weight of a solution
theorem blind_1 (m : ℕ) (x : Fin (M q) → ℤ) :
    (∑ i, (C.A *ᵥ x) i = ((q : ℤ) + 1) ^ 2 * ∑ i, x i) ∧
    (C.IsSolution m x → ∑ i, x i = 10 * (m : ℤ)) := by sorry

-- blind_2 eigenvalue multiplicities
theorem blind_2 (q : ℕ) (hq : q ≥ 2) (f n : ℤ)
    (h1 : f + n = 10 * (q : ℤ) + 9)
    (h2 : ((q : ℤ) ^ 2 + (q : ℤ) + 1) + (q : ℤ) * f - (q : ℤ) * n = (q : ℤ) ^ 2 + 10 * (q : ℤ) + 1) :
    f = 5 * (q : ℤ) + 9 ∧ n = 5 * (q : ℤ) := by sorry

-- blind_3 the explicit solution x1
theorem blind_3 (α β : ℤ) (hαβ : α * K q + β * ((q : ℤ) + 1) = 1) :
    C.A *ᵥ C.x1 α β = ((q : ℤ) + 1) • ones q := by sorry

-- blind_4 solutions form a coset
theorem blind_4 (α β : ℤ) (hαβ : α * K q + β * ((q : ℤ) + 1) = 1) (m : ℕ) (x : Fin (M q) → ℤ) :
    C.IsSolution m x ↔ C.A *ᵥ (x - (m : ℤ) • C.x1 α β) = 0 := by sorry

-- blind_5 distance to the centre of the cube
theorem blind_5 (q : ℕ) (x : Fin (M q) → ℤ) :
    ∑ i : Fin (M q), (2 * x i - 1) ^ 2 ≥ (M q : ℤ) := by sorry

-- blind_6 equality
theorem blind_6 (q : ℕ) (x : Fin (M q) → ℤ) :
    ∑ i : Fin (M q), (2 * x i - 1) ^ 2 = (M q : ℤ) ↔ IsBinary x := by sorry

-- blind_7 nearest points
theorem blind_7 (m : ℕ) (y : Fin (M q) → ℤ) (hy : C.IsSolution m y) :
    (∑ i : Fin (M q), (2 * y i - 1) ^ 2 ≥ (M q : ℤ)) ∧
    (∑ i : Fin (M q), (2 * y i - 1) ^ 2 = (M q : ℤ) ↔ IsBinary y) := by sorry

-- blind_8 multiplicities of the Smith normal form
theorem blind_8 (q f c : ℤ) (hq : 3 ≤ q)
    (hf : 2 * f = q * (q + 1) ^ 2) (hc : 6 * c = q * (q + 1) * (q + 2)) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 ∧ f - c - q ^ 2 ≥ q := by sorry

-- blind_9 multiplicities of the cyclic model
theorem blind_9 (q n1 : ℤ) :
    (n1 + 1) + (5 * q - n1) + 8 + 1 = 5 * q + 10 := by sorry

-- blind_10 total count
theorem blind_10 (q f c : ℤ)
    (hf : 2 * f = q * (q + 1) ^ 2) (hc : 6 * c = q * (q + 1) * (q + 2)) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 := by sorry

end CyclicModel
```

A few minor ambiguities in the text were resolved as follows: (1) Since $T^2$ is an integer matrix and $K = (q^2+1)/10$ appears in both the integer matrix equation for $T^2$ and the integer Bézout relation $\alpha K + \beta(q+1) = 1$, $K$ is modeled as an integer `((q : ℤ)^2 + 1) / 10` accompanied by the divisibility hypothesis `10 ∣ (q^2 + 1)` in the model structure. (2) Statements 1 and 7 each contain two clauses ("... Consequently, ..." and "... and equals ... if and only if ..."), which are combined into single theorems using conjunction (`∧`) to preserve the exact 1-to-10 numbering. (3) The vector `e0` with entry 1 at index 0 is defined by checking `i.val = 0` on `Fin (10 * (q + 1))`.