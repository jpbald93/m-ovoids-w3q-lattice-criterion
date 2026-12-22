# NUMBERS — where each number of Paper C comes from

| number | value | source / command |
|---|---|---|
| points and t.i. lines of W(3,q) | (q+1)(q²+1) | 2380 (q=13), 5220 (q=17) — `checks/independent_check.py`, `ext5/verify.c` |
| q = 13 model | M = 140, K = 17, rank 65, log₁₀ det 25.395 | `lat5.py basis 13 24`, `detL.py 13 17`, `checks/independent_check.py` |
| q = 17 model | M = 180, K = 29, rank 85, log₁₀ det 33.724 | `lat5.py basis 17 40`, `detL.py 13 17`, `checks/independent_check.py` |
| q = 13, m = 5, order 17 | 560 solutions, 14 Γ-orbits, orbit sizes 40, stabiliser 17 | `lat5.py enum 13 5`, `post.py 13 5`, `checks/independent_check.py`; `records/repro/logs/` |
| q = 13, m = 4 | 1126 solutions, 82 orbits | `lat5.py enum 13 4`, `post.py 13 4` |
| q = 13, m = 3 | 0 solutions | `lat5.py enum 13 3` |
| q = 13, m = 7 | 16280 solutions, 416 orbits, 398 trivial stabiliser | `lat5.py enum 13 7`, `post.py 13 7` (long run, `REPRO.md`) |
| q = 13, m = 2 | 22 solutions, 6 orbits (lengths 10, 5 plus seven fixed) | `lat5.py enum 13 2`, `post.py 13 2`; independent check |
| q = 17, m = 2 / 4 | 19 solutions (6 orbits) / 466 (50 orbits) | `lat5.py enum 17 2 / 4`, `post.py`, independent check |
| q = 17, m = 3 / 5 | 0 / 0 solutions | `lat5.py enum 17 3 / 5` (m = 5 with two bases, `REPRO.md`) |
| the 14 classes of Theorem 5.1(b) | Appendix A lists, h₀,h₁ 14 different pairs | `classes_q13_m5.json`, `invariants.py 13 5`, `verify.c` on rep_q13_m5_1..14.pts, `checks/independent_check.py` |
| new class 11 k_j profile | (6,4,2,2,2,5,4,4,5,2,2,2,4,6) | `classes_q13_m5.json`, `C.txt` |
| Theorem 2.3 spectrum | q²+q+1 (1), q (5q+9), −q (5q), trace q²+10q+1 | `checks.py`, `checks/independent_check.py` |
| N₁ (q = 13, 17) | 27, 33 (a = N₁+1 = 28, 34) | `stickelberger_check.py`, `checks/independent_check.py`, Table 4 |
| det(L)² formula | (q+1)·2^{5q}·q^{N₁} | `detL.json` vs Gram determinant, `checks/independent_check.py` (exact integer equality) |
| invariant factors of T+qI, eight primes | 1^a, q^{5q+1−a}, (2q)⁸, 2q(q+1) | `detL3.py 13 17 37 53 73 97`, `stickelberger_check.py` (PASS), `checks/independent_check.py` |
| whole-quadrangle S₀, q ≤ 17 | table in §6.3 | `full_det.py 3^1 5^1 7^1`, `local_snf.py 3^1 5^1 7^1 3^2 11^1 13^1`, `local_snf.json` (q = 17 entry shipped) |
| Theorem 6.1 formula | det(L₀)² = (q+1)·2^{q(q²+1)/2}·q^{C(q+2,3)} | `full_det.json`, `local_snf.json`, `checks/independent_check.py` |
| κ for q = 9 | 328; log₁₀ det(L₀) = 134.29; P₀(9,3) ≈ 10^{30.5} | `local_snf.json` (q = 9), `full_det.py`, `stickelberger_check.py` |
| Table 3 predictions | q = 13, 17, 9, 21 cases | `lat5.py count 13 / 17`, `latmodel.py cyc_q13_j5.txt / grp_q13_DS.txt` |
| Table 4 predictions | eight primes | `lat5.py count`, `stickelberger_check.py` end |
| Table 5 predictions | q = 5 … 97 | `full_det.py`, `local_snf.py`, `stickelberger_check.py` (formula), `results.tex` (mkresults.py) |
| Table 6 groups | orbits, rank, entries | `mkgens.py`, `grpmodel.py`, `latmodel.py`, `survey13.log` |
| q = 37 | 380 classes, 170 needed, 10¹¹² subsets, 10⁴ predicted, 10³⁴ / 10²³ nodes, 220–222 | `lat5.py count 37`, `prune_est.py`, `pt_q37_m17_s101.log`, `prune_q37_e10.log` |
| q = 9 transvection | 334 orbits, rank 153, log det 58.94, counts 10^{0.0}, 10^{8.4}, 10^{12.6}, 10^{13.9} | `latmodel.py`, `survey13.log` |
| Lattice enumeration time | 47 minutes max (q = 13, m = 7) | `enum_q13_m7.log`, `MaxEnumTime` in `results.tex` |
| Lean | 356 lines (`Cyclic.lean` 252, `Arithmetic.lean` 39, `Bridge.lean` 62, `MOvoidC.lean` 3); 21 gate declarations; battery numbers | `records/battery_02c9503/`, `VERIFICATION.md` |
