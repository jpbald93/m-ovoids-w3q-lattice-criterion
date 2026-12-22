# VERIFICATION — PaperMOvoidC

Pinned revision: `PAPER.md` of revision r6 (final; sha256 in `records/frozen_revision_r6.txt`);
Lean tree commit `915e21a9f52f6ac6479d04ad8085160a090c76bd` (battery at `ee29ea98959bae8a20cfbd3ead7aed84bfde4679`,
records `records/battery_ee29ea9/`; `915e21a` is a comment-only docstring commit (after `354a496`, which fixed the `A_mul_x1`
and `5q+10` docstrings, and the coset_nearest docstring) on which `gate.sh` and `tests/tamper.sh` were re-run; earlier pin history:
first pin `02c95037453f2ea6acb3888968b8ff299f590b7f` 16:52–17:03 UTC, where layer 6 reported two
unused hypotheses of `thm64_total` and layer 7 two linter warnings; `thm64_total` was restated
without hypotheses, `bridge_thm64_total` added, and the full battery re-run at `ee29ea9`
17:05–17:19 UTC). Lean 4.25.0 with Mathlib
v4.25.0; modules `MOvoidC`, `MOvoidC.Cyclic`, `MOvoidC.Arithmetic`, `MOvoidC.Bridge`; 361 lines
in four files (`Cyclic.lean` 254, `Arithmetic.lean` 38, `Bridge.lean` 66, `MOvoidC.lean` 3;
27 distinct theorem/lemma declarations, 21 required gate declarations; 361 lines).

## Lean (layers 1–9; `records/battery_ee29ea9/`)

| check | result |
|---|---|
| `lake build MOvoidC` | exit 0, modules `MOvoidC`, `MOvoidC.Cyclic`, `MOvoidC.Arithmetic`, `MOvoidC.Bridge` |
| `gate.sh` | PASS (21 declarations, standard axioms only); sweep of all `MOvoidC` constants standard |
| axioms of the headline declarations | `propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx` |
| `tests/tamper.sh` (six planted statement defects) | 6/6 rejected, tree restored |
| theorem statements audited | 35 statement records = 27 distinct theorem/lemma declarations plus 8 bridge lemmas listed twice by the statement builder |
| conclusion mutations (layer 4) | 143 mutants: 141 rejected by error, 0 by heartbeat timeout, **2 SURVIVED**, 0 unattributed: `M_pos` (`0 < M q` → `1 < M q`, still true) and `cube_term_ge` (`1 ≤ (2x−1)²` → `1 ≤ (3x−1)²`, still true); both benign, the mutated conclusions are true statements |
| contradiction probe (layer 5) | no contradictions detected: 0 contradictory, 26 probed ok, 9 without hypotheses, 0 invalid, 0 timeout |
| hypothesis ablation (layer 6) | 38 jobs: 38 needed, 0 unused, 0 skipped, 0 timeout, bad controls 0 |
| linter (layer 7) | 0 warnings in 4 files (library and scratch) |
| satisfiability (layer 8) | 35 statement records: 14 SAT-CERTIFIED (hypothesis-free: `cor65_mult`, `thm64_total`, `bridge_thm64_total`, `cube_dist`, `cube_dist_eq_iff`, `bridge_cube_dist`, `bridge_cube_dist_eq_iff`, `sq_eq_one_iff_binary`, `cube_term_ge`, `M_pos`, `e0_sum`, `J_mulVec_e0`), 21 unresolved (15 distinct declarations: the bridge theorems carrying a `G : CycFrame q` binder, `thm64_mult`, `sum_T_mulVec`, `A_one`, `sum_A_mulVec`, `card_of_solution`, `eigen_mult_arith`, `A_mul_x1`, `coset_solutions`, `coset_nearest`), 0 stmt-invalid; unresolved is recorded as unresolved, not as a pass |
| bridge inventory (layer 9) | 12 notions, 1 flagged has-bridge, 11 flagged no-bridge by the heuristic (which does not see the explicit `Bridge.lean` bridges) |

**What the Lean development proves.** `CycFrame q` (`Cyclic.lean:38`) carries `M = 10(q+1)`
classes, the matrix `T` over ℤ with the identities of Section 2, Proposition 2.3 and the proof of Proposition 4.1(a) as fields (the 2-rank input rank₂(A₀)=g+1 is taken from [3] for general q) (`T_symm`,
`T_one`, `T_sq`, `T_trace`), `A = T + q•1`, `IsSol m x := A *ᵥ x = m(q+1)1`, `IsBinary`,
`e0`, `oneVec` and `x1 α β`. Proved: `sum_T_mulVec` and `sum_A_mulVec` (the row-sum identity
Σ_b (A x)_b = (q+1)² Σ x), `card_of_solution` (Σ x = 10m for any integer solution — the weight
step); `eigen_mult_arith` (f = 5q+9, n = 5q from the trace equation); `A_mul_x1` (x₁ satisfies
A x₁ = (q+1)1) and `coset_solutions` (the solutions are the coset m x₁ + ker A) — Proposition
4.1(a); `cube_dist`, `cube_dist_eq_iff`, `coset_nearest` (Σ(2x_i−1)² ≥ M with equality iff x is
0/1) — Proposition 4.1(b); `thm64_mult` and `thm64_total` (Theorem 6.4 multiplicities sum to
f+1 and f−c−q² ≥ q), `cor65_mult` (Corollary 6.5 multiplicities sum to 5q+10). `Bridge.lean`
gives the layer-10 bridges (3 definitions and 9 bridge lemmas).

**What is not proved in Lean.** No instance of the cyclic model or of W(3,q) is constructed and
no satisfiability witness for `CycFrame q` is given; the construction of GF(q⁴), τ, T and the
classes and the equivalence of Lemma 2.2 are prose; Propositions 2.4, 2.6, 2.7 and Lemma 2.5 are
prose; Proposition 3.1 and Remark 3.2 (Gauss sums) are prose; the determinant-index argument
(Proposition 4.2) is prose; the existence of α, β with αK + β(q+1) = 1 is a hypothesis; the
Smith normal forms (Theorem 6.4, Corollary 6.5) and the rank computations (Theorem 6.1,
Propositions 6.2, 6.3) are prose — only the multiplicity arithmetic is formalised; all numerical
statements are reproduced computation, cited or heuristic.

## Reproduced computations (`records/repro/`, `REPRO.md`, `NUMBERS.md`)

- Supplement zip sha256 `d2014ce3…` freshly unpacked: `SHA256SUMS` 203/203 OK (204 files).
- `checks.py`: ALL CHECKS PASSED (40 checks). `rank_check.py` was run for the primes 3, 5, 7, 11 `lat5.py enum 13 2` (22 solutions, 6 orbits), `13 3` (0 solutions, 3 s), `13 4`
  (1126 solutions, 82 orbits, 34 s), `13 5` (560 solutions, 14 Γ-orbits of length 40, 216 s);
  `post.py`; `export.py 13 5`; `verify.c` on the 14 representatives (all VERIFIED);
  `invariants.py 13 5` (14 different invariants); `detL.py 13 17`, `detL3.py 13 17 37 53 73 97`,
  `local_snf.py 3^1 5^1 7^1 3^2 11^1 13^1`, `full_det.py 3^1 5^1 7^1` (all PASS; common entries
  equal to the shipped files); `stickelberger_check.py` PASS; `snf_proof_check.py 3 5 7` PASS;
  `rank_check.py 3 5 7 11`; `rank_check_model.py 13 17`; `latmodel.py cyc_q13_j5.txt 2` (22
  two-ovoids); `latmodel.py grp_q13_DS.txt 5` (0 solutions complete); `prune_search.py
  cyc_q17_j5.txt 7 0.7` (finds a 7-ovoid).
- Fresh lattice bases (stored `.npy` removed): regenerated bases byte-identical to the stored ones.
  the fresh copy reproduces 196 of the 202 files in ext5 byte-identically (including files copied
  unchanged); 3 enum JSONs were regenerated and differ only in timing/nodes fields, and 3 determinant
  JSONs were regenerated for a subset of q (common entries equal); the fresh copy adds the build artifact `verify`; the 2 parent files
  (SHA256SUMS, reading_notes.md) are unchanged (204 files in all).
- Freshly run enumerations: q = 13 m = 2, 3, 4, 5, 6, 7; q = 17 m = 2, 3, 4, 5 (m = 5 twice, two
  bases). Orbit counts matched (13 4: 82; 13 5: 14; 13 6: 1009; 13 7: 416; 17 2: 6; 17 4: 50).
  Reported in the supplement, not freshly run: `stab.py` (nauty), the parallel tempering runs,
  `local_snf.py 17^1`, the model runs behind Table 6. Not done in the supplement and not here:
  the q = 17, m ≥ 6 and q = 37 enumerations (for q = 37 the supplement records searches and
  estimates only).
- Long enumerations on the compute host: `lat5.py enum 13 7` → 16280 solutions, 416 Γ-orbits
  (398 of size 40, 18 of size 20), 1167 s, class lists equal to the shipped `classes_q13_m7.json`;
  `export.py 13 7` and `verify.c` on all 416 representatives → 416/416 VERIFIED (7-ovoid, 2380
  lines). `lat5.py enum 17 5` and `lat5.py enum 17 5` with `LATFILE=lat_q17_bkz24.npy` → both 0 solutions
  (2288 s, 2197 s); `latmodel.py cyc_q17_j5.txt 5` (line-equation basis) → 0 solutions complete
  (1794 s).
- Independent re-implementation `checks/independent_check.py` (no supplement import): ALL
  INDEPENDENT CHECKS PASSED — the 14 classes satisfy the point-⊥ criterion on all 2380 points;
  560 solutions in 14 Γ-orbits; q=13,17 ranks/N₁; exact integer Gram determinant = (q+1)·2^{5q}·q^{N₁};
  Table 4; Theorem 6.1 and 6.4 formulas against `full_det.json`/`local_snf.json`.
- Not re-run: the q=17, m ≥ 6 and q=37 enumerations (not in the supplement either); `stab.py`
  (nauty) and the parallel tempering runs; `local_snf.py 17^1` (56 min; the q=17 invariant
  factors are checked from the shipped table in the independent check).

## Layers 10–15

Layer 10: `Bridge.lean` — 3 definitions (`bridge_IsSol`, `bridge_IsBinary`, `bridge_A`) and 9
bridge lemmas. Layer 11: `namecheck.py` exit 0 (31 line anchors resolve to declaration lines, all
backticked Lean names exist at the pin; `STATEMENT_SHEET.md`). Layer 12: independent full-remit
reviews by other model families on one frozen revision, concurrently dispatched;
`REVIEW_TRIAGE.md` (rounds 1–3 on r1–r3; round 4: Astra 6.3 on the final r6 text, `reviews/REVIEW_ASTRA63_R6.md`). Layer 13: blind restatement from a prose extract by an independent model
(`LAYER13_BLIND.md`, `layer13/`, `records/PaperMOvoidCBlind.lean`: 10 statements, 0 errors, 10
sorry warnings). Layer 14: `LAYER14.md`. Layer 15: `LAYER15_CLAIMS.md`.
