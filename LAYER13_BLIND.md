# LAYER 13 — blind re-formalisation (writer: gemini-4-argon)

The writer read only `layer13/blind_extract.txt` (a 10-item prose extract of the formalised
core, written from the Lean definitions without any Lean identifier, paper citation or code),
and produced a single Lean file restating the items as `blind_1` … `blind_10` with
`:= by sorry` (`layer13/BLIND_RESTATEMENT_ARGON.raw.md`, 3,857 chars, 26 s, started and
finished 2026-12-22; timings in `layer13/argon_times.txt`). The code block was extracted to
`records/PaperMOvoidCBlind.lean` (86 lines) and type-checked on the compute host: 10
`declaration uses 'sorry'` warnings, 0 errors.

The writer had not written the Lean, the paper or any review of them before this run.

## Pairing (by inspection)

| blind | Lean declaration | comparison |
|---|---|---|
| blind_1 | `sum_A_mulVec` ∧ `card_of_solution` | same two clauses conjoined; `C.A` is `A = T + q•1`, `IsSolution` is `IsSol`; `• ones` is the constant vector `fun _ => c`; equivalent |
| blind_2 | `eigen_mult_arith` | same implication; the blind statement quantifies `q : ℕ` explicitly and assumes `2 ≤ q` where the Lean theorem assumes `0 < q` (a stronger hypothesis, harmless) |
| blind_3 | `A_mul_x1` | same `x1 = α(T − qI)e0 + β1`; `e0` defined by the same `i.val = 0` test; `• ones` equal to `fun _ => q+1` |
| blind_4 | `coset_solutions` | same equivalence `IsSol m x ↔ A *ᵥ (x − m • x1 α β) = 0` under the same `αK + β(q+1) = 1` hypothesis |
| blind_5 | `cube_dist` | same inequality `Σ (2x_i − 1)² ≥ M` |
| blind_6 | `cube_dist_eq_iff` | same equality iff `IsBinary`; the blind `IsBinary` is stated for any `Fin n` (same meaning) |
| blind_7 | `coset_nearest` | same conjunction for a solution `y`; the blind statement keeps the hypothesis `hy` in the type as in the Lean one |
| blind_8 | `thm64_mult` | same two conclusions under `3 ≤ q`, `2f = q(q+1)²`, `6c = q(q+1)(q+2)` |
| blind_9 | `cor65_mult` | same identity `(n1+1)+(5q−n1)+8+1 = 5q+10` |
| blind_10 | `thm64_total` | same sum identity (without the `3 ≤ q` hypothesis, as in the Lean theorem) |

## Recorded differences

* The blind `CyclicModel` carries an extra divisibility field `10 ∣ (q²+1)` and defines `K` by
  integer division; the Lean `K` is the natural-number division `(q*q+1)/10`. On the family of
  the paper (q ≡ 13, 17 (mod 20)) the two agree; the Lean frame is defined for every `q ≥ 2`
  and the `T_sq` field uses the natural-number `K`. This is an ambient-definition difference,
  not a difference in any of the ten statements.
* The blind structure writes `row_sum` with scalar multiplication of the constant vector; the
  Lean `T_one` writes the function `fun _ => q²+q+1`. Definitionally the same.
* Statements 1 and 7 each contain two clauses; the writer conjoined them (∧) to keep the
  1–10 numbering. Presentational.
* `hq : 2 ≤ q` is in the blind model (and in blind_2) and is not needed by any of the ten
  statements; the Lean declarations are correspondingly slightly more general.

Compared by inspection of the statements; the blind file is not proved (all `sorry`) and is
not part of the pinned tree. It shows that a reader working only from the extract arrives at
statements with the same hypotheses and conclusions.
