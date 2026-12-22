# Lean statement audit (compute host)

Generated 2026-12-22 17:16 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 35, "mut": 143, "killed": 141, "surv": 2, "tout": 0, "contra": 0, "sat": 14, "unres": 21, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## movoidc_lean
- theorems: 35
- step 1 mutants: 143 | killed 141 | killed-timeout 0 | SURVIVED 2 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 26 | no-hyp 9 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 14 | unresolved 21 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - SURVIVED detail: 
  - SURVIVOR `M_pos` [lit0->1@1]: `0 < M q` -> `1 < M q`
  - SURVIVED detail: own proof compiled; downstream errors at lines [216, 233]
  - SURVIVOR `cube_term_ge` [lit2->3@12]: `(1 : ℤ) ≤ (2 * x - 1) ^ 2` -> `(1 : ℤ) ≤ (3 * x - 1) ^ 2`
  - needs manual satisfiability check: `bridge_card_of_solution` (unresolved)
  - needs manual satisfiability check: `bridge_A_mul_x1` (unresolved)
  - needs manual satisfiability check: `bridge_coset_solutions` (unresolved)
  - needs manual satisfiability check: `bridge_coset_nearest` (unresolved)
  - needs manual satisfiability check: `bridge_eigen_mult_arith` (unresolved)
  - needs manual satisfiability check: `bridge_thm64_mult` (unresolved)
  - needs manual satisfiability check: `thm64_mult` (unresolved)
  - needs manual satisfiability check: `bridge_card_of_solution` (unresolved)
  - needs manual satisfiability check: `bridge_A_mul_x1` (unresolved)
  - needs manual satisfiability check: `bridge_coset_solutions` (unresolved)
  - needs manual satisfiability check: `bridge_coset_nearest` (unresolved)
  - needs manual satisfiability check: `bridge_eigen_mult_arith` (unresolved)
  - needs manual satisfiability check: `bridge_thm64_mult` (unresolved)
  - needs manual satisfiability check: `sum_T_mulVec` (unresolved)
  - needs manual satisfiability check: `A_one` (unresolved)
  - needs manual satisfiability check: `sum_A_mulVec` (unresolved)
  - needs manual satisfiability check: `card_of_solution` (unresolved)
  - needs manual satisfiability check: `eigen_mult_arith` (unresolved)
  - needs manual satisfiability check: `A_mul_x1` (unresolved)
  - needs manual satisfiability check: `coset_solutions` (unresolved)
  - needs manual satisfiability check: `coset_nearest` (unresolved)

