# LAYER 14 — restatement audit (statement by statement against the source)

Revision audited: `PAPER.md` of this deposit (revision r1 frozen before the reviews,
`records/frozen_revision_r1.txt`; sha256 in that file), Lean commit `ee29ea9`. Auditor: Genspark
(separate pass over the text and the Lean sources; model ref recorded in `records/layer14_meta.txt`).

Method: one row per numbered statement in printed order. **S** = what the source establishes
(the paper's proof, the Lean declaration, or the computation/check record); **C** = comparison of
the printed sentence with S. "Identical" means same hypotheses and same conclusion. Numerical
statements were recomputed where possible (see the last column and Section 9 of the paper).

| id | printed statement | S (source, from the source side) | C |
|---|---|---|---|
| T1.1 | Theorem 1.1 (PGSp(4,13), automorphism of order 17: counts as Table 1; 14 5-ovoids, stabiliser 17; 416 7-ovoids; no 3-ovoid) | Theorem 5.1 and Table 1; enumeration 560 solutions / 14 orbits (post.py), 16280 / 416 (post.py); verify.c on the 14 and on all 416 representatives; independent geometric check on the 2380 points | identical; "computer-assisted" correct; Table 1 numbers recomputed: 0/22/0/1126/560/22780/16280 solutions and 0/6/0/82/14/1009/416 orbits |
| T1.2 | Theorem 1.2 (PGSp(4,17), order 29: no 3- or 5-ovoid; 6 2-ovoids, 50 4-ovoids) | Theorem 5.2 and Table 2; enumerations 17 2 (19, 6 orbits), 17 4 (466, 50 orbits), 17 3 (0), 17 5 twice with two bases (0) | identical; numbers recomputed (19/6, 466/50, 0/0) |
| H1 | Heuristic paragraph and the three bullets | Heuristic 4.3 with Theorem 6.1 / Proposition 6.3 determinants; Tables 3–5; `lat5.py count`, `lat5.py enum 37` predictions, `prune_est.py`, `prune_search.py`, `pt_q37` log | identical; labelled heuristic throughout |
| L2.1 | Lemma 2.1: m-ovoid ⇔ \|P⊥ ∩ O\| = m(q+1) − qχ(P); equivalently (A+I)χ = m(q+1)1 − qχ | [5] (intriguing sets), proof given from the q+1 lines on P and N₀N₀ᵀ = A+(q+1)I; Lean form `nP_eq` in the companion paper (not this tree) | identical; cited, not claimed |
| L2.2 | Lemma 2.2: O(D) m-ovoid ⇔ (T+qI)x = m(q+1)1 | proof from B(ω^a,ω^b) = Tr(ω^{h+a+q²b}) and Lemma 2.1 applied to one point per class; Lean formalises only the row-sum/weight consequence (`sum_T_mulVec`, `sum_A_mulVec`, `card_of_solution`) | printed "partly Lean" correct; the equivalence itself is prose (frame takes the Proposition 2.3 identities as fields) |
| P2.3 | Proposition 2.3: eigenvalues q²+q+1, q, −q with multiplicities 1, 5q+9, 5q; trace q²+10q+1 | proof: quotient matrix of A+I (equitable partition), trace count by the map n = x^{q²+1}, f+n = M−1, q(f−n) = 9q; Lean `eigen_mult_arith` formalises the last arithmetic | identical; arithmetic verified numerically for q=13,17,37 (`checks.py`, independent check) |
| P2.4 | Proposition 2.4: r ≠ 5 prime divisor of K ⇒ equivalence under PGSp(4,q) = Γ-orbits | proof: Sylow r-subgroup R of ⟨g⟩ is Sylow in PGSp, Schur's lemma gives normaliser of R as stated; Γ order 40 as printed | identical; prose (not formalised) |
| L2.5 | Lemma 2.5: \|O ∩ E\| = \|O ∩ E*\| for an elliptic quadric E | double counting of pairs (P,Q), P ∈ O, Q ∈ E, P ⊥ Q using Lemma 2.1 and plane-quadric intersection 1 or q+1 | identical; the paper's hedge "may well be known" kept |
| P2.6 | Proposition 2.6: (a) every residue class mod 10 has m elements of D; (b) E_j elliptic, E_j* = E_{−1−j}, k_j = k_{−1−j} | proof: regular spread {a+i(q²+1)} of t.i. lines and 10 \| q²+1 for (a); Q(x)=Tr(εx^{q²+1}) with E_j = ω^j E₀ and tangent plane (εx^{q²})^{-1}T₀ for (b); [1] for E_j elliptic | identical; independent check confirms (a),(b) on all 560 solutions of q=13 m=5 |
| P2.7 | Proposition 2.7: m odd, m ≠ (q+1)/2 ⇒ only identity of Γ fixes D; orbit length 40; stabiliser ⟨g⟩ | proof: translations fix ⇒ involution or C case excluded by [4, Theorem 4.2, Proposition 8.6]; non-translation powers are involutions ⇒ [4, Theorem 4.2] | identical; consistent with computed orbit lengths 40 in Table 1 (m = 5: all 14 orbits length 40; m = 7: 398 of 416 length 40 and 18 of length 20, and these carry non-trivial stabiliser as the proposition requires for m odd with m ≠ (q+1)/2? m = 7 = 14−7: for q = 13, (q+1)/2 = 7! So m = 7 equals (q+1)/2 and Proposition 2.7 does not apply — consistent) |
| P3.1 | Proposition 3.1: (a) τ̂(0), τ̂(k) = G(χ_k)/q; (b) criterion (3.1) and x̂(0)=10m; (c) Gauss sums for orders dividing q+1, 5, 2, 10 and reduction to Prop. 2.6 | proof from character sums over C_c and the plane equation; (c) Davenport–Hasse and Stickelberger [7, Thm 11.6.3]; numerical check q=13 in `checks.py` | identical; numerical identity (3.1) verified on 50 solutions and the Gauss-sum values for q = 13 |
| R3.2 | Remark 3.2: remaining characters, G = −q²(5+12i)/13 for q=13 order 4; problem separates mod 5 | numerical check (`checks.py`: G/q² for order 4 equals (5+12i)/13 with minus sign as printed); algebraic reading mod 5 stated as observation | identical; prose + numerical |
| P4.1 | Proposition 4.1: (a) x₁ = α(T−qI)e₀+β1, Ax₁=(q+1)1, solutions = m x₁ + L; (b) \|x−½1\|² ≥ M/4, equality iff 0/1; (c) affine space geometry | Lean: `A_mul_x1`, `coset_solutions` (a); `cube_dist`, `cube_dist_eq_iff`, `coset_nearest` (b); (c) prose from A(p1)=m(q+1)1 and V₋ ⊥ 1 | identical; Lean (a),(b) match (x₁ sign/α β hypothesis as printed); existence of α, β is not formalised |
| P4.2 | Proposition 4.2: det(L)² = (q+1)²(2q)^{5q+9}/∏d_i; det(L₀)² = (q+1)²(2q)^f/∏d_i(S₀) | proof: R = AZ_M, R′, indices, projection determinant; standard | identical; checked against Gram determinants (q=13,17) and against Theorem 6.1 (q=3..17) |
| H4.3 | Heuristic 4.3: P(q,m) formula | volume of ball / det, r_m² = 10(q+1)p(1−p); standard Gaussian heuristic | identical (heuristic, labelled) |
| T5.1 | Theorem 5.1: q=13, order 17, (a)–(e) and Table 1 | computations: enum 13 3/4/5/7, post.py orbit counts, verify.c, invariants, Γ closure; [4, Prop. 8.3] for 13 of the 14 classes | identical; every number of Table 1 recomputed; orbit-size profile of m=7 (398×40, 18×20) consistent with "398 trivial" |
| T5.2 | Theorem 5.2: q=17, order 29, m ≤ 5, Table 2; no 3-, no 5-ovoid | computations enum 17 2/3/4/5 (m=5 twice with two bases); post.py orbit counts (6, 50) | identical; numbers recomputed; the sentence on m = 5 open in [4] matches [4, Prop. 8.5(c)] |
| T6.1 | Theorem 6.1: det(L₀)² = (q+1)·2^{q(q²+1)/2}·q^{C(q+2,3)} for odd prime q | proof: B = S₀ − uJ, valuations (6.1), Hamada rank C(q+2,3), rank₂ = g+1 using [2,3]; steps rank_check.py q ≤ 11; formula agrees with computed SNF q ≤ 17 | identical; recomputed against `full_det.json` / `local_snf.json` and independently (log₁₀ values) |
| P6.2 | Proposition 6.2: rank T mod q = N₁+1; rank(T+qI−((q+1)/10)J) mod q = N₁; N₁ = #{k: 1 ≤ k < M, s(k(q⁴−1)/M) = q−1} | proof: Fourier coordinates and Stickelberger valuation s(j)/(q−1) [7, Ch. 11]; checked q=13,17 directly (stickelberger_check.py) | identical; N₁ recomputed for the eight primes; ranks q=13,17 recomputed independently |
| P6.3 | Proposition 6.3: rank₂(T+qI−((q+1)/10)J) = 5q+1; det(L)² = (q+1)·2^{5q}·q^{N₁} for q ≡ 13,17 (mod 20) | proof: parity projection e, restriction of A₀+J to Φ, dim eN = 5q+9 (Prop 2.3); checked q=13,17 (rank_check_model.py) | identical; rank₂ = 5q+1 recomputed independently (66, 86); determinant exact equality checked for q=13,17 |
| T6.4 | Theorem 6.4: invariant factors 1, q, 2q, 2q(q+1) with multiplicities c+1, f−c−q², q²−1, 1; torsion group; equivalence for the four factors | proof via |G|, ranks mod q and 2, orders of 1 and y = 1+q1_l; steps snf_proof_check.py q=3,5,7; table q ≤ 17; Lean `thm64_mult` formalises sum = f+1 and f−c−q² ≥ q | identical; multiplicities recomputed q = 3..17; C(q+2,3)+1 etc. match |
| C6.5 | Corollary 6.5: invariant factors of T+qI are 1, q, 2q, 2q(q+1) with multiplicities N₁+1, 5q−N₁, 8, 1; G ≅ … | proof: |G|, rank mod q = N₁+1, rank mod 2 = 5q+1, order of 1 = q+1; equal to computated factors in Table 4 (eight primes); Lean `cor65_mult` formalises sum = 5q+10 | identical; sum check: (N₁+1)+(5q−N₁)+8+1 = 5q+10 non-zero invariant factors as printed in the proof; table entries equal `detL3.json` |
| §9 | Status table and verification claims | `VERIFICATION.md`, `records/battery_ee29ea9/`, `records/repro/`, `checks/independent_check.log` | identical to the records; "35 statement records" etc. as in VERIFICATION.md |

Recomputation done in this pass: the arithmetic of Table 1, Table 2, Table 4 and the multiplicity
identities; the determinant formulas from the computed invariant factors; the claims about the
new class (Appendix list is the class-11 representative of `classes_q13_m5.json`); the "13 of 14"
statement against [4, Proposition 8.3] (from the reading notes; [4] is the author's draft).

Not covered: the internal proofs of cited papers [1], [5], [6], [7] were taken as printed (except
[7]/[5] as noted); numerical assertions of §8 that require nauty or parallel tempering were not
re-run (disclosed in §9); the prose of Section 7 (Table 6) was checked against `survey13.log` and
`lm_q13_*.json` summaries but the individual model runs were not all repeated.

## Audit of revision r2 (after the Round-1 reviews)

Revision audited: `PAPER.md` r2 (`records/frozen_revision_r2.txt`), same Lean commit `ea38435`.
The audit rows above were re-walked against the r2 text; the following rows changed and were
re-compared with their source:

* **Proposition 3.1(b), (3.1)** now carries `x̂(−k)`; the proof line and the specialisation (c)
  (x̂(k) = ζ^{−k} x̂(−k) ⇒ k_j = k_{−1−j}) match the derivation from the plane equation; the
  supplement check `checks.py` already used `conj(x̂)` = x̂(−k).
* **Proposition 3.1(a), (c), Remark 3.2**: (q−1)K elements in C_c, q(q−1)τ(c), τ̂(k) = (1/q)Ση_cζ^{kc};
  nontrivial character of order e | q+1, |G(χ′)| = q, q² ≡ −1 mod e for e = 5, 10; efficiency
  of the order-4 example named; purity statement marked heuristic.
* **Proposition 4.1**: "lower bound attained exactly by the 0/1 vectors" replaces "known answer";
  Z^M for the ambient lattice; sign convention and acceptance test stated; exhaustive conditionally
  on the floating-point Gram–Schmidt computation.
* **Proposition 4.2 proof**: projection onto V₋⊥ (dual of L, determinant 1/det L), A maps it onto
  R = AZ^M, det R = [R′:R] det R′ = (∏d_i) det L — matches the statement.
* **Theorem 6.1 proof**: m = 1ᵀx/(q²+1), w = 1_{P⊥} − q e_P, V₊ = (q−1)-eigenspace of A₀,
  cyclic squared length M/(q+1)² and product of eigenvalues (5(q+1))²(10q)^{5q+9}.
* **Proposition 6.3 proof**: Φ ≅ F₂^M, N = ker_{F₂}A₀ on F₂^v, Λ/2Λ ⊂ N with equality of
  dimensions; averaging over Z_(2) stated.
* **Theorem 6.4**: order of y exactly 2(q+1) with the upper bound; f−c−q² = q(q−1)(2q−1)/6 ≥ q.
* **Theorem 5.2 / Table 2**: the 6 and 50 counts are now in the statement; the negative result is
  stated as computer-assisted (conditional on the Gram–Schmidt accuracy); the m = 5 run on two bases
  is recorded; fresh enumerations 17 2, 3, 4, 5 and 13 1, 3, 4, 5, 6, 7 were run (REPRO.md).
* **§9 status table and reproduction paragraph**: "freshly run" vs "reported, not re-run" split;
  the 196/204 comparison and detL3/rank_check_model scope stated; "computer-assisted" added to the
  labels; layer 5/8 counts explained.
* **Tables 1, 2, 6 and heuristic text**: C-invariant counts classes; q = 5 calibration failure
  named; factors 7 and 15; per-case even-m behaviour; below-1000 qualification; generic-orbit
  assumption; radius/projection for unequal orbits; theorem-based exclusions in Table 6.
* **Prior art §10**: Lemma 2.5 and Proposition 2.7 removed from the "what is new" list; 3.1(a)
  and the determinant-index argument called standard; [11] → [8] for the spectrum; [19]/[14]
  citation split; search-query narrowness stated.

All other rows are unchanged and were re-read as identical.


## Revision r3 note

Revision r3 (`records/frozen_revision_r3.txt`) applies the Round-2 fixes: the cyclic-model
paragraph of Theorem 6.1 (product (10q)^{5q+9}, B1 = 0, kernel lattice L_w), the dual statement in
Proposition 4.2 (dual in V₋⊥ = R′), Proposition 3.1(c) k ≠ 0 and the reality of G(χ′),
stabiliser order 17 only as the author's nauty datum, Table 6 3² cell, Table 5 log₁₀ P₀(5,1) = 1.0,
status rows split by sub-claim, the lemma-proof cross-references (Lemma 2.2 proof and
Proposition 2.6(b)), "−k and q²k", N₀ᵀN₀ and the frame-field provenance, and the file-count
reconciliation (202 files of ext5: 196 identical, 6 differing as listed, plus `verify`).
Re-walked against the source: all rows remain identical or are now identical; the corrected
proof passages agree with the derivations recorded in Section 9.

## Revision r5 (final) note

r5 (`records/frozen_revision_r5.txt`) applies the Round-3 findings: the weight map 1ᵀx/10 in the
cyclic paragraph of Theorem 6.1, the rank-over-localisation sentence, "attaining V/4" in §4,
"416 classes" in Theorem 1.1, the conditional labels of Theorems 1.1/1.2 and Tables 1/2, and the
corrected frame-field provenance. All rows were re-read against the source; no discrepancy remains.

## Revision r6 (final) note

r6 (`records/frozen_revision_r6.txt`) adds one factual completion: `latmodel.py cyc_q17_j5.txt 5`
(line-equation basis) finished after r5 with 0 solutions (complete, 1794 s), so the q = 17, m = 5
negative result now rests on three reduced bases. No other text changed; the r5 audit stands.
