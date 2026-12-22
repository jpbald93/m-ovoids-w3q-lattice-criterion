---
paper: PaperMOvoidC
gate_version: 1
claims_frozen_at: 2026-12-22T16:35:30Z
prior_art_started_at: 2026-12-22T16:36:00Z
prior_art_finished_at: 2026-12-22T16:39:30Z
formalization_started_at: 2026-12-22T16:46:00Z
decision: REFRAME
---

# GATE — PaperMOvoidC: A lattice criterion for m-ovoids of W(3,q)

**Timing disclosure.** Pre-formalisation gate. The draft (`m-ovoids-paper-C-lattice-criterion.pdf`,
Draft 21 December 2026, 18 pp; text `C.txt`) and its supplement (`ext5/`, 204 files) predate this
gate; no `.lean` file for this paper existed before the gate (`formalization_started_at` is `null`
at freeze time). The claim sheet was transcribed from `C.txt` (all numbered items, Sections 1–8
and Appendix A) and `ext5/README_C.md` before any search; the searches (`scout/arxiv_search_c.log`,
`scout/oa_search_c.log`, the papers downloaded to `scout/`, the Mathlib grep) ran from 16:36Z and
the verdicts were recorded after the freeze. The gate audits the paper's own priority and
literature statements as rows (C29, C31, C33).

**Scope.** Rows per numbered statement and computation record of Paper C. `lean name` is the
planned declaration (or `—` where the row is cited / reproduced computation / prose / open, not
a Lean target). Companion papers: Paper A (`AFM/PaperMOvoidA`, [3] here) and Paper B
(`AFM/PaperMOvoidB`, [4] here) are the author's own earlier drafts.

## Claim sheet (frozen at `claims_frozen_at`)

| id | claim (hypotheses as the statement has them) | lean name (planned) | relies on |
|----|----------------------------------------------|---------------------|-----------|
| C1 | **Lemma 2.1 ([5]).** O ⊆ points of W(3,q) is an m-ovoid ⇔ for every point P, \|P⊥ ∩ O\| = m(q+1) − q[P ∈ O]; and by N0 N0ᵀ = A + (q+1)I the condition is (A+I)χ = m(q+1)1 − qχ | — (cited [5]; formalised already in Paper B `nP_eq`) | [5], [4] |
| C2 | **Lemma 2.2.** With τ(c), T(b,d) = τ(d + h + ub) symmetric, and O(D) the union of the classes D ⊆ Z_M: O(D) is an m-ovoid ⇔ (T + qI)x = m(q+1)1 for the indicator x of D | `sol_iff_model`, `T_symm_aux` | cyclic model [4, §8.4], [1]; C1 |
| C3 | **Proposition 2.3.** T has eigenvalues q²+q+1, q, −q with multiplicities 1, 5q+9, 5q; trace T = q²+10q+1 | `eig_mult_arith` | T matrix axioms; SRG spectrum [11] |
| C4 | **Proposition 2.4.** K has a prime divisor r ≠ 5 ⇒ D, D′ give PGSp(4,q)-equivalent sets ⇔ D′ = γ(D), γ ∈ Γ (order 40) | — (prose; Sylow + Schur) | finite group theory |
| C5 | **Lemma 2.5.** E an elliptic quadric, E* the points P with P⊥ tangent to E: \|O ∩ E\| = \|O ∩ E*\| for every m-ovoid O | — (prose counting, cf. C1) | C1 |
| C6 | **Proposition 2.6.** (a) every residue class modulo 10 contains exactly m elements of D; (b) E_j are elliptic quadrics, E_j* = E_{−1−j}, and k_j = k_{−1−j} | `residue_class_card` | C2, [1] for (b) |
| C7 | **Proposition 2.7.** O(D) an m-ovoid, m odd, m ≠ (q+1)/2 ⇒ no non-identity element of Γ fixes D; the Γ-orbit has 40 elements; stabiliser of O(D) in the normaliser of ⟨g⟩ is ⟨g⟩ | — (prose; uses [4] Thm 4.2, Prop 8.6) | [4], C4 |
| C8 | **Proposition 3.1.** (a) τ̂(0) = q²+q+1, τ̂(k) = G(χ_k)/q (k ≠ 0), \|τ̂(k)\| = q; (b) O(D) is an m-ovoid ⇔ x̂(0) = 10m and x̂(uk) = −q⁻¹ ζ^{−kh} τ̂(k) x̂(k) for all k ≠ 0; (c) for orders dividing q+1, 5, 2, 10 the Gauss sums are −q², q², −q², −q² and (1) reduces to Prop 2.6 | — (prose; Gauss sums standard [7]) | [7], C2 |
| C9 | **Remark 3.2.** remaining characters: G not pure; q = 13, order 4: G = −q²(5+12i)/13; problem separates mod 5 | — (prose + numerical check) | C8 |
| C10 | **Proposition 4.1.** (a) αK + β(q+1) = 1, x₁ = α(T−qI)e₀ + β1 ⇒ Ax₁ = (q+1)1 and integer solutions of Ax = m(q+1)1 are the coset mx₁ + L; (b) \|x − ½1\|² ≥ M/4 with equality iff x ∈ {0,1}^M; (c) mx₁ + V₋ ⊇ p1, orthogonal to 1, solutions on sphere of radius r_m | `coset_param`, `cube_dist`, `coset_param_sol` | C2, T axioms |
| C11 | **Proposition 4.2.** A = T + qI, d₁,…,d_{5q+10} the non-zero invariant factors: det(L)² = (q+1)²(2q)^{5q+9}/∏d_i; likewise det(L₀)² = (q+1)²(2q)^f/∏d_i(S₀), f = q(q+1)²/2; and the H-invariant remark | — (prose; index/determinant argument) | C2 |
| C12 | **Heuristic 4.3.** Gaussian count P(q,m) = π^{n/2} r_m^n / (Γ(n/2+1) det L), n = 5q, r_m² = 10(q+1)p(1−p), p = m/(q+1); uses only order of magnitude | — (heuristic; standard Gaussian heuristic) | C11 |
| C13 | **Theorem 5.1 and Table 1 (computer-assisted).** W(3,13), order 17: (a) no m-ovoid for m=3 (and 1); (b) 560 solutions m=5, 14 Γ-orbits of length 40, each stabiliser order 17; (c) C-invariant solutions are exactly the seven unions E_j ∪ E_{−1−j}, no C-invariant 7-ovoid; (d) 22 2-ovoids = seven + two orbits (lengths 10, 5); (e) 16280 solutions m=7 in 416 orbits, 398 trivial stabiliser, one class halves of the spread; all as in Table 1 | — (reproduced computation) | ext5/lat5.py, post.py, export.py, verify.c |
| C14 | **Theorem 5.2 and Table 2 (computer-assisted).** W(3,17), order 29, m ≤ 5: no m=3; 19 2-ovoids (6 orbits), 466 4-ovoids (50 orbits), no m=5; m ≥ 13 by complements | — (reproduced computation) | ext5/lat5.py, post.py |
| C15 | **§5 remarks.** 13 of 14 classes are [4, Prop 8.3], the 14th is the printed D; invariants h₀,h₁ are (6,4,2,2,2,5,4,4,5,2,2,2,4,6) and 119/663 lines; the 14 classes are separated by them; two of the 14 are disjoint from a 2-ovoid; k_j pattern from classes_q13_m5.json | — (reproduced computation) | C13, invariants.py |
| C16 | **§6.1, Table 3.** Calibration of P against exact numbers for q=9 (model of [4, Prop 9.1]: rank 81, log det 28.96, 34560 solutions) and q=13,17,21; ratios/factors as printed | — (computation) | C12, [4] |
| C17 | **§6.2 and Table 4.** For the eight primes q ≤ 137 (13,17,37,53,73,97,113,137) the non-zero invariant factors of T+qI are 1 (a times), q (5q+1−a), 2q (8), 2q(q+1) (1), with a as in Table 4; det(L)² = (q+1)² 5^{5q} q^{a−1}; log10 det and P values in Table 4 | — (reproduced computation) | detL3.py, local_snf.py |
| C18 | **Theorem 6.1.** q odd prime: det(L₀)² = (q+1)^{q+2} 2^{q(q²+1)/2} q^{C(q+2,3)} | `thm61_exponents` (arithmetic part only) | C11, Hamada rank, ρ₂ = g+1 |
| C19 | **§6.3 remarks.** S₀ − uJ invariant factors 1, 2, q, 2q outside (q²+1)/2; for q = p^e, κ = ef − Σv_p(dᵢ), det(L₀)² = (q+1)^{q+2} 2^{q(q²+1)/2} p^κ; q=9: table, κ = 328, P₀(9,3) ≈ 10^{30.5}, 10^{21} classes | — (proof remark + computation) | C18, local_snf |
| C20 | **Proposition 6.2.** For the cyclic model, rank T mod q = N₁ + 1 and rank(T + qI − (q+1)/10 J) mod q = N₁ where N₁ = #{k : 1 ≤ k < M, s(k(q⁴−1)/M) = q−1} | — (prose; Stickelberger [7]) | [7] |
| C21 | **Proposition 6.3.** rank(T + qI − (q+1)/10 J) mod 2 = 5q+1; hence for prime q ≡ 13, 17 (mod 20) det(L)² = (q+1)² 5^{5q} q^{N₁} | — (prose) | C20, C18's proof |
| C22 | **Theorem 6.4.** q odd prime: non-zero invariant factors of S₀ = A₀ + (q+1)I are 1, q, 2q, 2q(q+1) with multiplicities c+1, f−c−q², q²−1, 1, c = C(q+2,3); G ≅ (Z/q)^{f−c} × (Z/2)^{q²−1} × Z/2(q+1); steps checked for q = 3,5,7 | — (prose; cf. [16]) | C18 |
| C23 | **Corollary 6.5.** For prime q ≡ 13, 17 (mod 20): non-zero invariant factors of T+qI are 1, q, 2q, 2q(q+1) with multiplicities N₁+1, 5q−N₁, 8, 1 | — (prose) | C20, C21, C22 |
| C24 | **Table 5 and §6.3 predictions.** P₀(q,m) from det(L₀) of Thm 6.1; intervals; q ≤ 67 for P₀(q,(q+1)/2) > 1; (q+1)/2−2 predicted for q = 13,17,29,37,41,53,61; P₀(13,3) ≈ 10^{15.5}, P₀(17,3) ≈ 10^{−106}, P₀(17,5) ≈ 10^{91}; q=7,3 numbers and 432 two-ovoids | — (heuristic + reproduced computation) | C18, C12, full_enum.py |
| C25 | **§6.2 narrative for q = 37.** 380 classes, 170 needed, ~10^{112} subsets, ~10^{4} solutions; parallel tempering stays at 220–222; prune estimates 10^{34}, 10^{23}; heuristic answer (probably q=37, perhaps 53, not larger); prune_search finds q=13 5-ovoid and q=17 7-ovoid in 0.1 s | — (reproduced computation) | ext5/pt.c, prune_search.py |
| C26 | **§7 and Table 6.** For q = 13, the listed odd subgroups H of PGSp(4,13): orbits, rank, m=3/m=5 entries (none; no integer solution; predictions; two c entries verified); order-21 group lists 496, 4128, 20032 for m=4,6,7 and none for m=1,2,3,5; transvection by [4, Thm 1.3]; group 3² by [4, Thm 1.4(b)] | — (reproduced computation) | ext5/mkgens.py, latmodel.py, [4] |
| C27 | **§7 transvection for q = 9.** Model of [4, §9]: 334 orbits, rank 153, log10 det 58.94; counts 10^{0.0}, 10^{8.4}, 10^{12.6}, 10^{13.9} for m=2,3,4,5; m=2 none, m=5 exists [4, Prop 9.4]; m=3 undecided; [4, Cor 9.3] consequence | — (reproduced computation) | ext5/latmodel.py |
| C28 | **§8 computations and checks (i)–(vii).** All programs in ext5; checks (line equations, CP-SAT, integer equations, Γ-closure, verify.c, nauty, Section 5 vs [4]); node counts; general statements numeric checks (spectrum q=13,17,37; identity (1); det against Gram determinant) | — (reproduced computation) | ext5/README_C.md |
| C29 | **§8 Literature / priority paragraph.** The method is Wassermann's; not found applied to m-ovoids; "we did not find ... the lists, the invariant factors of S₀; but the search was limited"; [6],[10] not re-read; [16],[1] briefly; [9] not read; page numbers from memory | — (claim about the literature; audit row) | C1–C28, [16], [19], [14], [7] |
| C30 | **Appendix A.** The 14 classes of Theorem 5.1(b): each printed D, h₀, h₁; class 11 is the one not found in [4]; k_j vector of class 11 | — (reproduced computation) | C13, export.py, invariants.py |
| C31 | **§1 positioning.** "This note does not find a family"; "what is added here is its use for m-ovoids, where the solutions are the points nearest to the centre of the cube, the determinant of the lattice, and the count"; the three kinds (proved, computed, heuristic); question of [4] | — (framing; audit row) | C1–C30 |
| C32 | **reading_notes.md supersession.** Paper C supersedes two Paper B statements: W(3,13) order 17 5-ovoids "at least 13" → "exactly 14"; q = 17, m = 5, order 29 left open in [4, Prop 8.5(c)] → now none | — (audit row; consistency with C13, C14) | C13, C14 |

## Verdicts

Sources searched 2026-12-22 16:36–16:39Z (plus the A/B scout logs of 2026-12-21); full log and
read papers in `SCOUT.md`.

| id | verdict | locator | consequence |
|----|---------|---------|-------------|
| C1 | `EXISTS-FULL` | [5] Bamberg–Kelly–Law–Penttila, JCTA 114 (2007) 1293–1314, doi 10.1016/j.jcta.2007.01.009 (m-ovoid = intriguing set); quoted by the paper; proved as `nP_eq` in Paper B | cited; no priority claim; may be stated as a check (already in B) |
| C2 | `EXISTS-PARTIAL` | cyclic model: [4, §8.4, §12] (Paper B, same field and ω, line equations); [1] arXiv:2410.04126 (cyclic presentation); arXiv query `all:"m-ovoids" AND all:"lattice"` 0 | the matrix form (T+qI)x = m(q+1)1 for this model is new to the sources read; cite [4],[1]; formalise the algebra |
| C3 | `EXISTS-PARTIAL` | eigenvalues of A+I of W(3,q) are the SRG spectrum (Payne–Thas [11]; standard): k=q(q+1), r=q−1, s=−q−1 | quotient multiplicities elementary; formalise arithmetic; no priority claim |
| C4 | `NONE-FOUND` | arXiv/OpenAlex queries in SCOUT §0; [4] uses Γ-classes only by computation (classify_cyc) without the Sylow proof | formalise is not planned (prose); claim with the Sylow proof |
| C5 | `NONE-FOUND` | arXiv `all:"elliptic quadric" AND all:"m-ovoid"` (4: 1610.00570 relative, 2111.07350 modular equality, 2207.01128 W(5,2), 2307.03542 Q+(7,q)); none contains this identity; paper itself says "elementary and may well be known" | prose; no priority claim (hedged) |
| C6 | `EXISTS-PARTIAL` | (b) `E_j` elliptic quadrics: [1] arXiv:2410.04126 (cyclic presentation; (q²+1)-th roots form an elliptic quadric); (a) and k_j symmetry not found | cite [1] for (b); formalise (a) |
| C7 | `EXISTS-PARTIAL` | uses [4, Thm 4.2, Prop 8.6] for the involution / C cases (Paper B); the Γ-fix conclusion not found | cite [4]; prose |
| C8 | `EXISTS-PARTIAL` | Gauss sums and Stickelberger: Berndt–Evans–Williams [7] (standard); the criterion (1) for this model not found (arXiv queries Gauss sum/ovoid = 0) | cite [7] for the standard inputs; criterion new; prose (not formalised) |
| C9 | `NONE-FOUND` | own computation (checks.py); Gauss sum order 4 value | numerical check; prose |
| C10 | `EXISTS-PARTIAL` | (b) elementary cube geometry (standard); the method lattice enumeration of 0/1 systems: [19] arXiv:2508.08702 (Wassermann), [14] arXiv:2403.11188 (Kiermaier–Schmidt–Wassermann); explicit coset x₁ / nearest-centre criterion for m-ovoids not found (arXiv `all:"m-ovoids" AND all:"lattice"` 0; `closest vector` 0) | cite [19],[14] for the method; formalise the coset algebra and cube distance; claim the m-ovoid criterion |
| C11 | `NONE-FOUND` | arXiv/OpenAlex queries above; [16] studies SNF of A and L (not kernel lattices) | formalise is not planned (index argument prose); claim det formula |
| C12 | `EXISTS-PARTIAL` | Gaussian heuristic vol(ball)/det is standard (lattice enumeration literature, e.g. [19] §1-2); the m-ovoid count P(q,m) not found | cite as standard; heuristic only |
| C13 | `EXISTS-PARTIAL` | 13 of the 14 classes and the no-3-ovoid-by-order-17 statement: [4, Prop 8.3] (Paper B); completeness (14th class, 416 7-ovoid classes, C-invariant list, 22 2-ovoids) not found | reproduced computation; cite [4] for the 13; claim the complete lists |
| C14 | `EXISTS-PARTIAL` | m=3 none and the existence of a 7-ovoid: [4, Prop 8.5(a),(b)]; m=5 none was **open** in [4, Prop 8.5(c)]; 2-/4-ovoid counts new | reproduced computation; cite [4]; state that C settles the open case |
| C15 | `NONE-FOUND` | own computation (invariants.py, classes json) | reproduced computation; prose |
| C16 | `NONE-FOUND` | own calibration (q=9 from [4, Thm 9.2]) | computation; prose |
| C17 | `NONE-FOUND` | own computation (local_snf.py, detL3.py); [16] tables are for A and L, not T+qI | reproduced computation |
| C18 | `NONE-FOUND` | not found in [16],[18],[9] (read/metadata; SCOUT §2–4); the paper says "should be asked of a specialist" | claim with the hedged wording; formalise only arithmetic part |
| C19 | `NONE-FOUND` | own remarks/computation (local_snf, q=9) | prose + computation |
| C20 | `EXISTS-PARTIAL` | Stickelberger's theorem [7, Ch. 11] (standard); the rank computation for this T not found | cite [7]; prose |
| C21 | `NONE-FOUND` | as C20 | prose; claim |
| C22 | `EXISTS-PARTIAL` | [16] Pantangi–Sin arXiv:1706.08175v3 (JCTA 2019, doi 10.1016/j.jcta.2019.05.008): Smith normal form of A and Laplacian for all polar graphs; `A − sI` occurs as a tool (Lemma 3, Lemma 8), no statement for A − sI; [18] Sin 2013 survey (incidence matrices of PG(n,q)); no SNF of S₀ found | the statement for S₀ is not in the sources read; cite [16]; keep "should be asked of a specialist" |
| C23 | `NONE-FOUND` | as C22 | claim with the hedged wording |
| C24 | `NONE-FOUND` | heuristic, own computation | heuristic; state as heuristic |
| C25 | `NONE-FOUND` | own computation (pt.c from [4], prune_search.py) | reproduced computation; heuristic |
| C26 | `EXISTS-PARTIAL` | the `none` for order-21 m=3,5 is [4, Prop 8.3]; transvection none is [4, Thm 1.3]; group 3² is [4, Thm 1.4(b)]; the rest own computation | reproduced computation; attribute cited cells |
| C27 | `EXISTS-PARTIAL` | [4, Prop 9.4] (m=2 none, m=5 exists); model and rank/det own | reproduced computation; cite [4] |
| C28 | `NONE-FOUND` | own record; agrees with the A/B reproduction records | reproduced computation; §13 must match VERIFICATION.md |
| C29 | `EXISTS-PARTIAL` | hedged paragraph agrees with what was found: [16] verified (C22), [19] verified (C10), [14] verified; [9] not read, [6],[10] not re-read (gaps) | keep the hedged wording; no first-ness claims |
| C30 | `EXISTS-PARTIAL` | class 11 is the new one; the other 13 are [4, Prop 8.3]; Appendix A lists not found in the literature | reproduced computation; claim the lists with [4] attribution |
| C31 | `EXISTS-PARTIAL` | the method is Wassermann's (C10/C12); the three-way division and the nearest-centre remark not found | keep the draft wording; no first-ness for the method |
| C32 | `NONE-FOUND` | consistency check against [4, Prop 8.3, Prop 8.5(c)] (Paper B files) | audit only; must match Paper B's text |

## Gaps of this search

- Chandler–Sin–Xiang, J. Algebra 318 (2007) 871–892: not read (paywalled; the reading notes also
  leave it to be read before submission); it concerns the permutation module of Sp(4,q) on
  points in odd characteristic and may bear on Theorem 6.4 / Corollary 6.5.
- Sin, Sci. China Math. 56 (2013) and Brouwer–van Eijl (1992) read only at metadata/notes
  level; [16] read in the arXiv version (v3, 2017) not the journal pagination.
- Paper B [4] was not re-read as prior art (own draft); its Prop 8.3/8.5 statements are cited
  from the reading notes and B.txt.
- arXiv queries returning HTTP 429 after retries (`modular equality AND m-ovoids`,
  `ovoid AND cyclic group AND PG(3,`; `ovoids AND W(3,q)`): covered by the downloaded paper
  2111.07350 and the A/B scout logs.
- No zbMATH/Scopus, no GitHub code search, no theses search beyond arXiv/OpenAlex.
- The OpenAlex "Lean 4 formalization of arXiv:2111.07350" record (2 Dec 2026, no DOI) was not
  opened; it cannot contain W(3,q) statements (the source paper is on elliptic quadrics).

## Decision

**REFRAME.** No new row is `EXISTS-FULL`. The rows that are `EXISTS-FULL` are known inputs the
paper already cites: C1 (Lemma 2.1, BKLP). `EXISTS-PARTIAL` rows overlap with work the paper
already cites or acknowledges: the cyclic model (C2, Paper B [4] and [1]), the SRG spectrum
(C3), the elliptic quadrics (C6(b), [1]), the involution/C-inputs (C7, [4]), Gauss sums and
Stickelberger (C8, C20, [7]), the lattice-enumeration method and Gaussian heuristic (C10, C12,
[19], [14]), the 13 known 5-ovoids and q=17 order-29 data (C13, C14, C15, [4]), and the Smith
normal form of `A − sI` as a tool (C22–C23, [16]). For these the paper keeps its "not found in
the sources read / should be asked of a specialist" wording and attributes them; no first-ness
is claimed for them. The new core — Prop 2.3 multiplicities, Prop 2.4, Lemma 2.5, Prop 2.6(a),
Prop 3.1, Prop 4.1–4.2, Heuristic 4.3, Thm 5.1–5.2 completeness and new classes, Thm 6.1, Props
6.2–6.3, Cor 6.5, Table 5 — is `NONE-FOUND` subject to the gaps above. Formalisation may
start on the elementary algebraic core (C2, C3, C6(a), C10, C18 arithmetic).
