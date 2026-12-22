# REPRO — PaperMOvoidC supplement reproduction

Supplement: `m-ovoids-paper-C-supplement.zip`, sha256 `d2014ce3d4b5e14b6558463180ca14b80b4bdef1459b688ffc8ae93da8203744`
(paper PDF sha256 `7e8145ece4dc742d8969…`). Unpacked: `ext5/` + `reading_notes.md` + `SHA256SUMS`
(204 files, 203 hashed entries; the zip has 206 entries including the directory and itself).

## Fresh unpack and integrity

- Fresh unpack on a compute host into `~/movoidc_repro/fresh/m-ovoids-paper-C-supplement/`.
- `sha256sum -c SHA256SUMS`: **203/203 OK, 0 failures** (`records/repro/logs/compare_shipped.log`,
  the `sha256sum_check.log` in the compute-host copy; local copy of the check log is in this directory).
- A second and third fresh unpack were used for the long enumerations and for basis regeneration.

## Shipped check (README "Check commands")

Run in the fresh `ext5/` directory, Python 3 with numpy 2.x, fpylll 0.6.4, python-flint 0.7,
ortools, pynauty (pynauty not needed for these commands and not installed — `stab.py` only):

| command | result | log (`records/repro/logs/`) |
|---|---|---|
| `python3 checks.py` | **ALL CHECKS PASSED** (40 PASS lines: T symmetry/rows/trace/T², spectrum, plane profile, Γ-invariance of T, character identity, Gauss sums, identity (3.1) on 50 solutions, stored lists closed under Γ, determinant vs Gram) | `checks.log` |
| `python3 lat5.py enum 13 3` | 0 solutions, 3 s | `enum13_3.log` |
| `python3 lat5.py enum 13 4` + `post.py 13 4` | 1126 solutions, 82 orbits, 34 s | `enum13_4.log`, `post13_4.log` |
| `python3 lat5.py enum 13 5` + `post.py 13 5` | **560 solutions, 14 orbits of Γ, stabiliser trivial in 14, 216.4 s** (shipped log: 246.8 s); orbit sizes all 40 | `enum13_5.log`, `post13_5.log` |
| `python3 export.py 13 5`; `gcc -O2 -o verify verify.c`; `./verify 13 5 rep_q13_m5_<n>.pts` (n=1..14) | all 14 **VERIFIED: the set is a 5-ovoid of W(3,13)**, 2380 points, 2380 t.i. lines each, counts 5:2380 | `verify_reps.log`, `gcc.log` |
| `python3 invariants.py 13 5` | 14 different invariants (h₀,h₁) among 14 classes | `invariants13_5.log` |
| `python3 detL.py 13 17` | det(L) values and invariant factors as shipped (common entries equal) | `detL.log` |
| `python3 detL3.py 13 17 37 53 73 97` | invariant factors one prime at a time; **PASS**; common q-entries equal to shipped | `detL3.log` |
| `python3 local_snf.py 3^1 5^1 7^1 3^2 11^1 13^1` | common entries q≤13 equal to shipped (incl. 13^1, 1.5 min) | `local_snf.log` |
| `python3 full_det.py 3^1 5^1 7^1` | W(3,3),(3,5),(3,7): invariant factors and log det equal to shipped | `full_det.log` |
| `python3 stickelberger_check.py` | **PASS** (N₁ values, determinant identity, Cor 6.5 invariant factors for the eight primes) | `stickelberger.log` |
| `python3 snf_proof_check.py 3 5 7` | **PASS** (orders q+1 and 2(q+1) of 1 and y; Smith normal form as in Theorem 6.4) | `snf_proof_check.log` |
| `python3 rank_check.py 3 5 7 11` | rank_q(J−H) = C(q+2,3), rank_q(H), rank_2(A0), rank_2(A0+J) as printed | `rank_check.log` |
| `python3 rank_check_model.py 13 17` | ρ₂ = 5q+1 (66, 86), ρ_q = a−1 (27, 33) | `rank_check_model.log` |
| `python3 latmodel.py cyc_q13_j5.txt 2` | 22 two-ovoids from the line equations | `latmodel_j5.log` |
| `python3 prune_search.py cyc_q17_j5.txt 7 0.7` | finds a 7-ovoid of the q=17 model at once | `prune_q17_j5.log` |
| `python3 latmodel.py grp_q13_DS.txt 5` | group of order 21, m=5: 0 solutions (complete) | `latmodel_DS5.log` |
| `python3 lat5.py count 13` / `count 17` | Gaussian predictions as in Tables 1, 2, 4 | `count13.log`, `count17.log` |

## Fresh lattice bases

A third fresh unpack with the three stored `.npy` bases removed:
`lat5.py basis 13 24`, `lat5.py basis 17 40`, `LATFILE=lat_q17_bkz24.npy lat5.py basis 17 24`,
each a few seconds (basis 13: rank 65, log10 det 25.395, det^(1/65) 2.4586). The regenerated bases are
**byte-identical** to the stored `lat_q13.npy`, `lat_q17.npy`, `lat_q17_bkz24.npy`
(sha256 compare in the record; logs `basis_regen*.log`).

## Output comparison with the shipped outputs

All 204 files compared (`compare_shipped.log`): 196 byte-identical; 3 JSONs
(`enum_q13_m3.json`, `enum_q13_m4.json`, `enum_q13_m5.json`) differ only in the timing/nodes
fields; `detL.json`, `detL3.json`, `local_snf.json` differ only because the fresh runs covered a
subset of the q values (all common q entries equal ignoring `seconds`); the only other
differences are the build artifact `verify` and `__pycache__`.

## Long enumerations (fresh unpack `fresh2`)

Started 16:47:55Z on the compute host with the stored (and byte-identically regenerated) bases:

- `lat5.py enum 13 7`: 16280 solutions in 1167.5 s; `post.py 13 7`: 416 Γ-orbits (398 of size 40, 18 of size 20), class lists equal to the shipped json; `export.py 13 7` + `verify.c`: 416/416 VERIFIED as 7-ovoids.
- `lat5.py enum 17 5` and the second run with `LATFILE=lat_q17_bkz24.npy OUTFILE=enum_q17_m5_run2.json`: both 0 solutions (2288 s, 2197 s).


## Freshly run enumerations (fresh unpack `fresh2`; logs in `records/repro/logs/`)

All with the stored (byte-identically regenerated) reduced bases, in the freshly unpacked copy:

| command | result |
|---|---|
| `lat5.py enum 13 1` | 0 solutions |
| `lat5.py enum 13 3` | 0 solutions (already in the first pass) |
| `lat5.py enum 13 4` + `post.py 13 4` | 1126 solutions, 82 orbits |
| `lat5.py enum 13 5` + `post.py 13 5` | 560 solutions, 14 orbits of length 40 |
| `lat5.py enum 13 6` + `post.py 13 6` | **22780 solutions, 1009 orbits** (188 of size 40, 19 C-invariant classes) |
| `lat5.py enum 13 7` + `post.py 13 7` | **16280 solutions, 416 orbits** (398 of size 40, 18 of size 20); class lists equal to the shipped `classes_q13_m7.json` |
| `export.py 13 7` + `verify.c` on all 416 representatives | **416/416 VERIFIED** as 7-ovoids |
| `lat5.py enum 17 1` | 0 solutions |
| `lat5.py enum 17 2` + `post.py 17 2` | **19 solutions, 6 orbits** (C-invariant 5) |
| `lat5.py enum 17 3` | 0 solutions (7.1 s) |
| `lat5.py enum 17 4` + `post.py 17 4` | **466 solutions, 50 orbits** (C-invariant 20) |
| `lat5.py enum 17 5` | **0 solutions**, 2288 s (basis `lat_q17.npy`) |
| `LATFILE=lat_q17_bkz24.npy OUTFILE=enum_q17_m5_run2.json lat5.py enum 17 5` | **0 solutions**, 2197 s (second basis) |

`latmodel.py cyc_q17_j5.txt 5` (the line-equation basis cross-check suggested in review) was run on
the compute host: **0 solutions (complete: True), 1794.3 s**, estimated nodes 10^{10.6} (m = 3 takes 13 s).
With the two `lat5.py` bases this gives three independent reduced bases arriving at 0 solutions for
q = 17, m = 5.

## Independent re-implementation (`checks/independent_check.py`)

Local, no import of any supplement module: own GF(q⁴) power table from the printed polynomials
(q=13: [7,3,0,6]; q=17: [3,8,4,11]), own trace-zero plane, own `T` and Γ; outcomes
(`checks/independent_check.log`): **ALL INDEPENDENT CHECKS PASSED** —

- q=13,17: T symmetric, row sums q²+q+1, trace q²+10q+1, T² = q² I + K(q+1) J; spectrum
  multiplicities 1, 5q+9, 5q (numpy eig); rank_q T = N₁+1; rank_q(T+qI−(q+1)/10 J) = N₁;
  rank₂(T+I+J) = 5q+1; x₁ from Prop 4.1 satisfies A x₁ = (q+1)1.
- Geometric check on all 2380 points of W(3,13): the 14 Appendix-A classes satisfy
  |P⊥ ∩ O| = 5·14 − 13·[P ∈ O]; class 11's printed list is among the 14 class representatives;
  the 560 solutions split into 14 Γ-orbits of length 40 (independently coded Γ); all 560 meet
  Prop 2.6(a),(b).
- Stored lists q=13 m=2,4 and q=17 m=2,4: integer equations hold, complete, counts 22/1126/19/466,
  Γ-orbits 6/50 for q=17 m=2/4.
- Exact integer Gram determinant of the reduced bases: det(L)² = (q+1)·2^{5q}·q^{N₁} exactly
  (q=13: 50.790 log10, q=17: 67.448 log10); basis rank 5q, A·basis = 0.
- N₁ and Table 4 (a = N₁+1, 1^a q^{5q+1−a} (2q)^8 2q(q+1)); Theorem 6.1 log10 det(L₀) formula
  matches `full_det.json` and `local_snf.json`; Theorem 6.4 multiplicities c+1, f−c−q², q²−1, 1
  match the computed invariant factors for q=3..17 and satisfy the arithmetic identities.

## What was not reproduced

- q=17, m ≥ 6 and q=37 enumerations: not run in the supplement either (out of reach); the
  paper says so.
- `stab.py` (nauty) and `pt.c` parallel tempering were not re-run (pynauty build not installed;
  the paper's stabiliser statements are reproduced indirectly by Γ-stabilisers in `post.py` and
  by the orbit sizes 40).
- The whole-quadrangle `local_snf.py 17^1` run (56 min in the supplement) was not repeated; the
  q=17 entry was checked at the level of the printed invariant factors in the independent check.
