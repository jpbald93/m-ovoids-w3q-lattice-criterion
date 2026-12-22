**Verdict: major revision** — I found no numbered result to be false and the formulas and tables reproduce by hand, but one headline clause (stabiliser order 17) rests on an invalid inference plus a computation that was not re-run, two proof steps are wrong as written, a load-bearing rank citation has no locator, and several status labels and counts claim more than the record supports.

**F1 (major) — Theorem 5.1(b), Theorem 1.1, §11.** "Each of them has a stabiliser of order 17 in PGSp(4,13) (by Proposition 2.4 and the length-40 Γ-orbits…)" does not follow.
- Propositions 2.4 and 2.7 give only that the stabiliser S meets N(⟨g⟩) in ⟨g⟩, i.e. N_S(R) = R. By Burnside's transfer theorem this yields S = Q ⋊ R with Q a 17′-group, not Q = 1.
- The only other support is the author's nauty run, which §9 records as not re-run. So this clause of a headline theorem has neither a valid proof nor a reproduced computation, yet carries the label "reproduced computation".
- Fix: re-run `stab.py`, or add an argument that no subgroup Q ⋊ 17 with Q ≠ 1 and C_Q(R) = 1 exists (via the subgroups of PGSp(4,13) containing an irreducible element of order 17). Until then, state "stabiliser in N(⟨g⟩) is ⟨g⟩" and label the full-stabiliser claim "author's computation, not reproduced".
- §11 also mentions "full stabiliser orders 17 and 29"; no order-29 stabiliser is claimed anywhere in the paper. Delete or explain.
- §6.1 "for odd m ≠ (q+1)/2 this cannot happen (Proposition 2.7)" needs the same restriction to the normaliser.

**F2 (major) — Theorem 6.1, cyclic-model paragraph.** "the product of the non-zero eigenvalues of 5B is (5(q+1))²(10q)^{5q+9}" is wrong.
- B = T + qI − ((q+1)/10)J kills 1, so the only non-zero eigenvalue of 5B is 10q, with multiplicity 5q+9, and the product is (10q)^{5q+9}. This is the analogue of (2qD)^f in (6.1).
- With the printed product the valuation count does not give det(L)² = (q+1)·2^{ρ₂−1}·q^{ρ_q}; with the corrected product it does (I checked the 2-, q-, 5- and ℓ | q+1 valuations).
- Propositions 6.3 and Corollary 6.5 depend on this paragraph. Fix: correct the product and write the argument out rather than "the same argument applies".

**F3 (major) — Theorems 6.1, 6.4, Proposition 6.3, Corollary 6.5.** The 2-rank of A₀, "(q³+q+2)/2 = g+1 [2, 3]", is load-bearing for all four results but has no theorem locator.
- [2] treats the O(5,q) quadrangle, the dual of W(3,q); the paper does not say which statement is used or how it transfers to the point graph of W(3,q). [3] is an unpublished draft.
- [2] and [13] appear nowhere in §10 (neither the "read" list nor the coverage limits).
- Only rank₂(A₀) ≤ g+1 is immediate (A₀ ≡ A₀ − (q−1)I, of rational rank g+1). The lower bound is supported in the paper only by computation for q ≤ 11 and by the table up to q = 17.
- Fix: give the exact statement and locator, or a proof of the lower bound, or label the general-q results conditional on it.
- Likewise "(this rank is also stated in [8])" attributes specific content to a source §10 says was read only "at metadata/notes level". Verify or delete.

**F4 (minor) — Proposition 4.2, proof.** "The orthogonal projection π of Z^M onto V₋⊥ is a lattice whose dual is Z^M ∩ V₋ = L" is false. The dual of π(Z^M) is Z^M ∩ V₋⊥ = R′. The conclusion det(πZ^M) = 1/det(L) survives because det(R′) = det(L). This proof is listed in §8 as already corrected. Fix the sentence.

**F5 (minor) — Proposition 3.1(c), proof.** "G(χ) = −G(χ′)², where … G(χ′) … has magnitude q" gives only |G(χ)| = q². The claim G(χ_k) = −q² needs G(χ′) = ±q. Fix: invoke Stickelberger's pure-Gauss-sum theorem for e | q+1 over GF(q²), as is done for e = 5, 10.

**F6 (minor) — §6.3 and Table 5.** "P₀(5,1) ≈ 1.0" contradicts the table, where log₁₀ P₀(5,1) = 1.0, i.e. P₀ ≈ 10. I recomputed 0.99 for the logarithm. Fix the text.

**F7 (minor) — §1, §5, §6.1.** 10^{1.6} is given as "≈ 44" in §1 and §6.1 and as "≈ 40" in §5. The unrounded exponent is 1.64 (I recomputed), so 44 is the value and "10^{1.6} ≈ 44" is not an identity. Print 10^{1.64} or use one value throughout. §1 also says "where sampling found nothing" for two cases that the paper itself settles by enumeration.

**F8 (minor) — Lemma 2.2 and cross-references.** The proof of Lemma 2.2 proves "the first statement" and the symmetry of T, neither of which is in the printed lemma. Proposition 2.6(b) cites "⟨ω^b⟩⊥ = ω^{−h−q²b}T₀ by Lemma 2.2", which is in the preceding paragraph, not the lemma. This is residual draft structure. Fix: restore the statements to the lemma or re-point the references.

**F9 (minor) — §1 against (3.1).** "pairs the Fourier coefficients of D at k and q²k" should read −k and q²k. §8 says this correction was applied to (3.1); the introduction was not updated.

**F10 (minor) — §1.1, §9, Lean docstring: provenance of the frame fields.** "the identities proved in Proposition 2.3 as fields (`T_symm`, `T_one`, `T_sq`, `T_trace`)" is inaccurate.
- `T_symm` is from §2 / Lemma 2.2, `T_one` from Σ τ(c) = q²+q+1, and `T_sq` is proved in Proposition 4.1(a). Only the trace is Proposition 2.3.
- `T_trace` is used by no proof. `eigen_mult_arith` takes the trace equation as a free hypothesis and does not mention the frame, so "In that frame" (§1.1) and "derives … from the trace equation" (§9) overstate the link.
- The frame has no primality or congruence hypothesis, and `K` is floor division. `T_one` with `T_sq` forces 10 | q²+1, so the frame is empty otherwise; say so.
- Otherwise the non-inhabitation disclosure is honest.

**F11 (minor) — status table and labels (Lean ↔ paper).**
- "Lemma 2.2 | partly Lean" is wrong. The lemma is the equivalence, which is entirely prose. `card_of_solution` is the k = 0 case of Proposition 3.1(b). It is not a step of the printed proof of Proposition 2.6(a), which uses spread lines, despite "the weight step behind Proposition 2.6(a)".
- "Proposition 4.1 | (a),(b) Lean": the second sentence of (b), "the sets D for which O(D) is an m-ovoid are exactly…", depends on Lemma 2.2 and is prose. The Lean gives only the cube inequality and the equality test (§1.1 says this; the table does not).
- "Lemma 2.1 | … formalised as a check in the companion paper `nP_eq`": no such declaration exists in the pinned tree. This contradicts layer 11's "every Lean name … in this paper exists at the pinned commit". Remove it or mark it external and unverified.
- Otherwise the statements of `sum_A_mulVec`, `card_of_solution`, `A_mul_x1`, `coset_solutions`, `cube_dist`, `cube_dist_eq_iff`, `coset_nearest`, `thm64_mult`, `cor65_mult` and `thm64_total` match what §1.1 says. The declaration counts (15 + 3 + 9 = 27), the spot-checked anchors (`Cyclic.lean:37`, the three `Arithmetic.lean` anchors, `Bridge.lean:18/22/25`) and the line counts (359) are correct.

**F12 (minor) — §9 counts against the record.**
- "196 of 204 files byte-identical": the listed differences are 3 + 3 + 1 = 7, which gives 197. Either an eighth differing file is unlisted or the count is wrong. The same figure is in VERIFICATION.md.
- Layer 5: "26 probed ok, 9 without hypotheses (these counts are per theorem statement…)" sums to 35, the record count, not 27 statements. "9 without hypotheses" also disagrees with layer 8's 12 hypothesis-free declarations (14 records). Reconcile.
- "Reported in the supplement and checked against its stored output, but not freshly run: the q = 17, m ≥ 6 and q = 37 enumerations (not done in the supplement either)" is self-contradictory.
- §11 says "layers 1–8"; elsewhere it is "layers 1–9".
- The proof of Theorem 6.1 says ρ₂, ρ_q hold "in the eight cases of Table 4 (rank_check_model.py)"; the record ran that script for q = 13, 17 only.

**F13 (minor) — "reproduced computation" is too broad.** The following are not in the reproduction record.
- Table 6 entries other than order-21, m = 5; and the order-21, m = 3 row of Table 3.
- Table 5 (not mentioned in the record; my spot checks of q = 5 and q = 13 agree).
- The q = 9 data (log det 28.96, 58.94, 134.29) and the W(3,3) count of 432.
- The Table 1 m = 2 class structure and Theorem 5.1(c),(d): "two orbits of lengths 10 and 5".
- Theorem 5.1(e), "exactly one class … halves of spread lines", and the two "7-ovoid minus 2-ovoid" classes.
- Fix: split the status rows "§6.2 Table 4, §6.3 Table 5, §7 Table 6 | reproduced computation / heuristic as marked" and "Theorem 5.1" by sub-claim, with "author's computation, not re-run" where applicable.

**F14 (minor) — Table 6 and §7.**
- The caption says the 3² row at m = 5 carries "none by [4]", but the cell shows only 10^{6.6}.
- "a 3-ovoid … with such an automorphism is hardly to be expected" is said of the order-5 row, where the prediction is 10^{1.6} ≈ 40. The same size is elsewhere treated as inconclusive. Reword.
- "none known (no finite multiplicative error is meaningful); none is known" is a duplicate.

**F15 (minor) — dependence on unpublished [3], [4].** Proposition 2.7, the "13 → 14" claim, the q = 9 calibration row (one of only two positive calibration points) and "settles a case left open before" (abstract) all rest on the author's own unpublished drafts. §11 says so; the abstract and Theorem 1.2 do not. Add the qualifier there. "Exactly" and "settles" in the abstract should also carry the floating-point condition that the body states.

**F16 (minor) — §10 prior art.**
- The scope is mostly honest and Lemma 2.1 is not claimed as new.
- The overlap row "[5]; [6] … existence for even m and (q+1)/2" conflicts with §1, which attributes (q+1)/2 to [10].
- "[16]; [18]; [8]; [9] (not read)" is ambiguous against the coverage paragraph.
- The literature on p-ranks of the W(3,p) point–line incidence matrix was not searched beyond [9], which was not read. I recall de Caen–Moorhouse on the p-rank of the Sp(4,p) quadrangle; please check. Since S₀ = N₀ᵀN₀, this bears directly on the NONE-FOUND verdict for Theorems 6.1 and 6.4, which should stay explicitly provisional.
- The "standard tool" is cited only to a 2025 preprint [19]. Wassermann's earlier journal papers on market split and t-designs, and Fincke–Pohst, should be cited (I recall these exist; please verify).

**F17 (informational) — notation and format.**
- Symbols are reused: C (group; image in Proposition 6.3), N (number of points; kernel; nilpotent), D (subset; (q²+1)/2; 5), g (element; rank), u (q² mod M; (q+1)/(q²+1); unipotent), a (rank; 2-adic exponent), B (form; matrix).
- Subsections 6.1–6.3 and equation (6.1) collide with Theorem 6.1 and Propositions 6.2–6.3. The S₀ table in §6.3 is unnumbered.
- "GF(13)²" should be GF(13²). "R_k = (k/n)²R₂" is undefined.
- The §1.2 parenthesis "(the field GF(q⁴), … is prose, and the frame takes…)" is ungrammatical.
- "References keep the draft numbering" is a draft residue.
- Exponent styles are mixed (10¹⁵·⁵ against 10^{15.5}); unify under the Unicode rule.
- The header line and §9 carry pipeline jargon; "Final version", commit hashes and "fpylll 0.6.4" should be checked against the no-version-token rule.
- The abstract is about 280 words with no citations; check against the house limit.
- Proposition 4.1(c), "is orthogonal to 1", should say its direction space is.

**Checked; no issue.**
- (A) Model and structure: the §2 arithmetic (K odd, h ≡ 1, u, Γ of order 40, c_i), Lemma 2.1, the trace and multiplicities of Proposition 2.3, Proposition 2.4, Lemma 2.5, Proposition 2.6 (including E_j* = E_{−1−j} and the 2-ovoids), Proposition 3.1(a),(b) and the reductions in (c), the count 9q+1 and the q = 13 quartic value in Remark 3.2, Proposition 4.1.
- (A) Determinants and Smith forms: the valuation bookkeeping of Theorem 6.1 for L₀ (the factor (q²+1)/(q+1), ρ_q = C(q+2,3), ρ₂ − 1 + v₂(q+1)); Proposition 6.2; Proposition 6.3 (the exactness of e and N = Λ/2Λ); Theorem 6.4 (orders of 1 and y, 2-Sylow type, f−c−q² = q(q−1)(2q−1)/6); Corollary 6.5. I did not recompute N₁.
- (D, G) Numbers: the S₀ table for q = 3, …, 17 against Theorem 6.4, and κ = 328 with log det 134.29 for q = 9; all eight log det(L) values and the root determinants in Table 4; all of Table 1's predictions, Table 2's predictions, and the spot-checked entries of Tables 4 and 5; the C-invariant class counts (4, 12, 19; 5, 20); 398·40 + 18·20 = 16280.
- (G) Section 5.1 and Table 6: the k_j vector, the mod-10 distribution and the size of class 11; the mod-10 distribution of classes 1 and 14 and the symmetry of the k_j of class 14; pairwise distinctness of the (h₀, h₁) pairs; the orbit counts in Table 6 (120, 52, 340, 352, 352, 476, 284, 196) and 334; the group orders 1.4·10¹¹ and 6.9·10⁹.
- (F) Every reference [1]–[19] is cited in the text.
- (H) §1.2, §9 and §11 state the interpretation gap plainly: the frame is uninhabited, the bridges are aliases, layer 13 is a `sorry` comparison, unresolved is recorded as unresolved, and `_hy` is unused. No overclaim beyond F10–F11.