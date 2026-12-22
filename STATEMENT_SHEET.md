# STATEMENT SHEET — PaperMOvoidC (paper ↔ Lean correspondence, pin `915e21a`)

Pinned tree: `lean/` (commit `915e21a9f52f6ac6479d04ad8085160a090c76bd`; the battery ran at `ee29ea98959bae8a20cfbd3ead7aed84bfde4679`; `915e21a` is comment-only (docstrings); modules `MOvoidC.Cyclic`, `MOvoidC.Arithmetic`, `MOvoidC.Bridge`, root `MOvoidC.lean`, 361 lines in the four files). Every Lean declaration named below exists at the pinned commit; line anchors are in `PAPER.md` §9.

## Formalised (Lean)

`CycFrame q` (`Cyclic.lean:38`): an abstract cyclic model of `W(3,q)` as in Section 2 of the
paper — `M = 10(q+1)` classes (`M q`, `K q`), a matrix `T : Matrix (Fin (M q)) (Fin (M q)) ℤ`
with the identities of Section 2, Proposition 2.3 and the proof of Proposition 4.1(a) as fields: `T_symm : Tᵀ = T`, `T_one : T *ᵥ 1 = (q²+q+1)1`,
`T_sq : T * T = q² • 1 + (K(q+1)) • J`, `T_trace : trace T = q²+10q+1`; `hq : 2 ≤ q`.
`A = T + q•1` (`Cyclic.lean:54`), `IsSol m x := A *ᵥ x = m(q+1)1` (`Cyclic.lean:58`),
`IsBinary x := ∀ i, x i = 0 ∨ x i = 1` (`Cyclic.lean:62`), `e0 q` (`Cyclic.lean:65`),
`oneVec q` (`Cyclic.lean:68`), `x1 α β := α • ((T − q•1) *ᵥ e0) + β • oneVec` (`Cyclic.lean:136`).
The structure is not shown to be inhabited in Lean and no instance of `W(3,q)` is constructed.
Binder domains: `q : ℕ` with `hq : 2 ≤ q`, `m : ℕ`, vectors in `Fin (M q) → ℤ`, and α, β : ℤ; `IsSol m x` is the single equation `A *ᵥ x = m(q+1)1` (it assumes nothing about the entries of x: binary membership is a separate predicate, `IsBinary`), and “integer solutions” below ranges over nonnegative m as in the paper.

| paper item | Lean declaration | statement |
|---|---|---|
| Lemma 2.2 / weight identity | `sum_T_mulVec` (`Cyclic.lean:78`), `sum_A_mulVec` (`Cyclic.lean:105`), `card_of_solution` (`Cyclic.lean:117`) | `∑_b (A *ᵥ x)_b = (q+1)² ∑_i x_i`; `IsSol m x → ∑ x_i = 10m` |
| Proposition 2.3, multiplicities | `eigen_mult_arith` (`Cyclic.lean:130`) | `0 < q → f+n = 10q+9 → (q²+q+1)+qf−qn = q²+10q+1 → f = 5q+9 ∧ n = 5q` |
| Proposition 4.1(a) explicit x₁ | `A_mul_x1` (`Cyclic.lean:147`) | `αK + β(q+1) = 1 → A *ᵥ x1 α β = (q+1)1` |
| Proposition 4.1(a) coset | `coset_solutions` (`Cyclic.lean:183`) | `αK + β(q+1) = 1 → (IsSol m x ↔ A *ᵥ (x − m • x1 α β) = 0)` |
| Proposition 4.1(b) distance | `cube_dist` (`Cyclic.lean:213`), `cube_dist_eq_iff` (`Cyclic.lean:229`) | `M ≤ ∑ (2x_i−1)²`, equality iff `IsBinary x` |
| Proposition 4.1(b) nearest | `coset_nearest` (`Cyclic.lean:247`) | both of the above for any solution `IsSol m y` (the hypothesis is not used in the conclusion) |
| Theorem 6.4 multiplicities | `thm64_mult` (`Arithmetic.lean:20`), `thm64_total` (`Arithmetic.lean:35`) | for `3 ≤ q`, `2f = q(q+1)²`, `6c = q(q+1)(q+2)`: `(c+1)+(f−c−q²)+(q²−1)+1 = f+1` and `q ≤ f−c−q²`; `thm64_total` is the telescoping sum identity for all integers q, f, c |
| Corollary 6.5 multiplicities | `cor65_mult` (`Arithmetic.lean:30`) | `(n1+1)+(5q−n1)+8+1 = 5q+10` |
| layer 10 bridges | `bridge_IsSol` (`Bridge.lean:18`), `bridge_IsBinary` (`Bridge.lean:22`), `bridge_A` (`Bridge.lean:25`), `bridge_card_of_solution` (`Bridge.lean:27`), `bridge_A_mul_x1` (`Bridge.lean:30`), `bridge_coset_solutions` (`Bridge.lean:34`), `bridge_cube_dist` (`Bridge.lean:39`), `bridge_cube_dist_eq_iff` (`Bridge.lean:42`), `bridge_coset_nearest` (`Bridge.lean:46`), `bridge_eigen_mult_arith` (`Bridge.lean:52`), `bridge_thm64_mult` (`Bridge.lean:57`), `bridge_thm64_total` (`Bridge.lean:62`) | restatements under prose names |

## Not formalised

The construction of the cyclic model (GF(q⁴), θ, τ, T, the classes, the equivalence of Lemma 2.2);
Propositions 2.4, 2.6, 2.7; Lemma 2.5; Proposition 3.1 and Remark 3.2 (Gauss sums); the determinant-index
argument of Proposition 4.2; the existence of α, β with αK + β(q+1) = 1; the Smith normal forms
(Theorem 6.4, Corollary 6.5) and the rank computations (Propositions 6.2, 6.3, Theorem 6.1); all
numerical statements (Theorems 1.1, 5.1, 5.2, Tables 1–6) — reproduced computation, cited or heuristic;
Heuristic 4.3; Section 7; Section 8.

## Status labels used in the paper

Lean; reproduced computation; cited; prose; heuristic.
