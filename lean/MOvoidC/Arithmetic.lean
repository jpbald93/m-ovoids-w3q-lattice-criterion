import Mathlib.Tactic

/-!
# `MOvoidC.Arithmetic`: integer identities for the Smith normal forms

The paper's invariant-factor theorems are stated multiplicatively.  Their discrete content is
the arithmetic of the multiplicities, collected here:

* Theorem 6.4: the non-zero invariant factors of `S_0 = A_0 + (q+1) I` have multiplicities
  `c+1`, `f - c - q^2`, `q^2 - 1`, `1`, with `f = q(q+1)^2/2`, `c = C(q+2,3)`; they sum to
  `f+1` and the middle multiplicity is at least `q`.
* Corollary 6.5: the multiplicities `N_1 + 1`, `5q - N_1`, `8`, `1` of `1, q, 2q, 2q(q+1)`
  sum to `5q + 10`.
-/

namespace MOvoidC

/-- Theorem 6.4 multiplicity arithmetic: `(c+1) + (f-c-q^2) + (q^2-1) + 1 = f + 1` and
`f - c - q^2 >= q` for odd `q >= 3`. -/
theorem thm64_mult (q f c : ℤ) (hq : 3 ≤ q) (hf : 2 * f = q * (q + 1) ^ 2)
    (hc : 6 * c = q * (q + 1) * (q + 2)) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 ∧ q ≤ f - c - q ^ 2 := by
  constructor
  · ring
  · have h6 : 6 * (f - c - q ^ 2) = q * (q - 1) * (2 * q - 1) := by nlinarith
    nlinarith [h6, hq]

/-- Corollary 6.5 multiplicity arithmetic: the multiplicities sum to the `5q+10`
non-zero invariant factors of `T + qI`. -/
theorem cor65_mult (q n1 : ℤ) :
    (n1 + 1) + (5 * q - n1) + 8 + 1 = 5 * q + 10 := by ring

/-- The multiplicities of Theorem 6.4 sum to the `f+1` non-zero invariant factors: a
telescoping identity (it holds for all integers `q, f, c`). -/
theorem thm64_total (q f c : ℤ) :
    (c + 1) + (f - c - q ^ 2) + (q ^ 2 - 1) + 1 = f + 1 := by ring

end MOvoidC
