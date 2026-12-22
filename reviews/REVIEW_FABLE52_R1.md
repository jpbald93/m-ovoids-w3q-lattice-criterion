**Verdict: major revision** — the core theorems (2.3, 4.1, 4.2, 6.1–6.5) survive checking and the table values I recomputed agree with the formulas, but a displayed criterion is misprinted, several summary claims contradict the paper's own tables, the Lean pin and record do not match the sources shown, and some "reproduced" labels exceed the record.

**F1 (major) — §3, Proposition 3.1(b), eq. (3.1).** The printed identity "x̂(uk) = −(1/q) ζ^{−kh} τ̂(k) x̂(k)" is not what the proof derives. The derivation gives τ̂(k) x̂(−k) ζ^{−kh} = −q x̂(uk), so the right side must carry x̂(−k) = conj(x̂(k)). The proof even says "because … x̂(−k) = conj(x̂(k))" but the conjugate is missing from the display. In (c) the case "order divides q+1" then reads "x̂(k)ζ^k = x̂(k)", which would force x̂(k) = 0; the correct statement is x̂(k)ζ^k = x̂(−k), which does give k_j = k_{−1−j}. Fix: correct (3.1) and that line, and re-run the q = 13 numerical check against the corrected display.

**F2 (major) — §6.1, §1, Heuristic 4.3.** "For even m and for m = (q+1)/2 the exact numbers exceed the predictions, by up to seven orders of magnitude for m = 2" contradicts Tables 1 and 2.
- q = 13, m = 6: 22780 exact against 10^{4.5} ≈ 31600 predicted.
- q = 13, m = 7: 16280 exact against 10^{4.8} ≈ 63100 predicted.
- q = 17, m = 2: 19 exact against 10^{−11.4}, nearly 13 orders, not seven.
- "most of these solutions have a non-trivial stabiliser in Γ" is false for m = 7 (398 of 416 classes are trivial).

The same overstatement is in §1 ("for even m the exact numbers are much larger") and Heuristic 4.3 ("all even m"). Fix: restate per case; only m = 2, 4 show an excess.

**F3 (major) — Abstract, §1, §6.1 calibration.** "agree with the exact odd-m counts within a factor of about ten" is not supported by Table 3. Only two rows have non-zero exact counts (factors about 7 and 13–14). Two rows have exact count 0 against predictions 10^{1.6} ≈ 40 and 10^{1.9} ≈ 80. Fix: say "two calibrating cases, over-prediction by about 10; two cases with prediction 40–80 and no solution". Also "10^{1.6} ≈ 44" in §5 should be ≈ 40.

**F4 (major) — header, §1.1, §9, statement sheet versus VERIFICATION.md.** The paper and the sheet pin `02c9503`. The record says the battery results quoted come from the re-run at `ee29ea9`, after `thm64_total` was restated and `bridge_thm64_total` added.
- At `02c9503` the record reports two unused hypotheses and two linter warnings; the paper prints "0 unused" and "0 warnings" under that pin.
- `bridge_thm64_total` was added after the first pin, so "every Lean name … exists at the pinned commit" fails for it.
- "Bridge.lean 62" lines and the total of 356 are stale. The file shown has 66 lines; an anchor `Bridge.lean:62` for a three-line theorem cannot sit in a 62-line file.

Fix: pin `ee29ea9` throughout, and recount lines.

**F5 (major) — §9 status table versus record.** Three rows are labelled "reproduced computation" beyond what the record supports.
- Theorem 5.2 / Table 2 claims "enumerations 17 2, 17 3, 17 4 and 17 5 twice". The record lists only `enum 17 5` (twice), and defers even that to `REPRO.md`. The counts 19/6 and 466/50 of Theorem 1.2 are not reproduced.
- Table 1 rows m = 1, 6 (22780 solutions, 1009 classes, 188 trivial) and the Γ-class counts for m = 2 have no re-run listed.
- "each with a stabiliser of order 17" (Theorems 1.1, 5.1(b)) rests on `stab.py` (nauty), which is listed as not re-run. Proposition 2.7 only gives the stabiliser inside the normaliser of ⟨g⟩.

Fix: re-run these, or relabel them "computed (not reproduced)".

**F6 (major) — §5, §8, Theorem 5.2 (m = 5).** This headline negative result ("settles a case left open") is supported only by one floating-point enumerator run on two BKZ bases. Checks (ii)–(v) and (vii) are vacuous for an empty list. The line-equation and CP-SAT cross-checks were done for q = 17 only at m = 3. The heuristic expects about one Γ-orbit, so a single missed orbit would change the answer. Fix:
- run the m = 5 enumeration from the line-equation basis (`latmodel.py`);
- enumerate with radius r_m² + 1 instead of r_m² + 10^{−3}, which is free because δ is an even integer;
- or certify the Gram–Schmidt data in exact arithmetic.

Until then state the result as conditional.

**F7 (minor) — §3, proof of Proposition 3.1(a).** "a set of (q²−1)K elements" should be (q−1)K, since (q⁴−1)/M = (q−1)K. The identity should read (q−1)K + (q−1)η_c = q(q−1)τ(c). "Σ_c k_c τ(c) = G(χ_k)" is garbled; it should be Σ_c ζ^{kc} τ(c) = G(χ_k)/q. The conclusion is unaffected.

**F8 (minor) — §3, proof of Proposition 3.1(c).** Three slips, conclusions correct.
- "A character of order e | q²+1 is χ′∘N" should be e | q+1; characters factoring through the norm have order dividing q²−1.
- "G(χ′) = ±q²" should be ±q, since χ′ lives on GF(q²).
- "For e | 10 we have q ≡ −1 (mod e)" is false for e = 5 and 10 (q ≡ ±2 mod 5); the hypothesis needed is q² ≡ −1 (mod e).

**F9 (minor) — Remark 3.2.** "no power of q is −1 modulo the order …; the Gauss sums are then not pure" is an unsupported inference. Failure of the semiprimitive condition does not by itself exclude purity. Fix: say "not covered by the pure case of Stickelberger's theorem", or cite a purity criterion. Also write "an odd prime other than 5".

**F10 (minor) — §4, proof of Proposition 4.2.** The statement is right (verified against the q = 3 table) but the proof has three slips.
- "The orthogonal projection of Z_M to V₋" should be to V₋⊥.
- "A maps it onto R′" should be onto R.
- The final display should read det(R) = det(L)∏d_i = (q+1)²(2q)^{5q+9}/det(L), not "= det(R′)".

**F11 (minor) — §6.3, proof of Theorem 6.1.**
- "The map x ↦ 1ᵀx/(q+1) sends x ∈ L_B to its m" should have denominator q²+1, as in the proof of Theorem 6.4.
- In the cyclic-model paragraph, "of squared length v/(q+1)²" should be M/(q+1)² = 10/(q+1). The 2-adic bookkeeping happens to survive.
- The 2-rank g+1 of A₀ is cited to "[2, 3]". [2] is titled for the O(5,q) quadrangle and [3] is the author's unpublished draft. Give the exact statement used and how it transfers to the W(3,q) collinearity matrix.

**F12 (minor) — §6.3, proof of Proposition 6.3.** "the kernel N of A₀ on F₂^v ∩ V₊" is meaningless; N is the kernel of A₀ on F₂^v. "V₊ is the (q)-eigenspace of A₀" is wrong: A₀ has eigenvalue q−1 there, as the next clause uses. The step dim eC = M − dim eN needs one line (C = N^⊥, and e is exact because K is odd).

**F13 (minor) — §6.3, proof of Theorem 6.4.** "as f−c = q(q+1)(2q+1)/6 ≥ q" is not the inequality the invariant-factor pattern needs. The pattern needs f−c−q² ≥ 0. This is true, since 6(f−c−q²) = q(q−1)(2q−1), and it is what `thm64_mult` proves in the stronger form ≥ q. Fix the sentence.

**F14 (minor) — §2, Lemma 2.1 and Proposition 2.3.**
- The m-ovoid criterion is printed twice: an unnumbered sentence and then Lemma 2.1.
- With N₀ the line–point matrix, the identity is N₀ᵀN₀ = A+(q+1)I, not "N₀N₀ᵀ". §6.3 uses the opposite convention and then writes "N₀x = m1".
- In Proposition 2.3, "is a^i modulo q+1" should be "a modulo q+1".

**F15 (minor) — §1, question of [4].** "for q ≡ −1 (mod 5)" should be q² ≡ −1 (mod 5), as in §6.2.

**F16 (minor) — §6.3 and §1.** "we know of none [obstruction] for q ≡ 1 (mod 4)" contradicts the paper's own "no ovoids" for odd q. Table 5 gives P₀(5,1) ≈ 10^{1.0}, with "smallest m with P₀ > 1" equal to 1. The intro's "predicts (q+1)/2 − 2-ovoids for every prime q ≡ 1 (mod 4) up to 61" therefore includes q = 5, m = 1, a failed prediction. Fix: exclude m = 1 and q = 5 explicitly, and note the failure as a calibration point.

**F17 (minor) — §7, Table 6.** Row 3²: the text says d ⊕ d forces m = (q+1)/2 by [4, Theorem 1.4(b)], yet the m = 5 cell shows "10^{6.6}" as if open. Mark it "none by [4]", as in the last row. Also, "hardly to be expected" for the order-5 group sits oddly with its prediction 10^{1.6}. The symbols g and N are reused here for "g = 1 + N".

**F18 (minor) — §1, §6.2, Proposition 2.7.** "so no ansatz with more symmetry can produce such sets in this model" and "cannot be found by imposing more symmetry" overstate the result. Proposition 2.7 excludes extra symmetry only inside the normaliser of ⟨g⟩. A stabiliser Q ⋊ ⟨g⟩ not normalising ⟨g⟩ is not excluded in general. The proposition also rests entirely on the unpublished [4, Theorem 4.2, Proposition 8.6]. Fix: restrict the wording and label the dependence.

**F19 (minor) — (B) Lean ↔ paper, Lemma 2.2 label.** "partly Lean: `sum_A_mulVec`, `card_of_solution`" is wrong for Lemma 2.2. No part of the equivalence "O(D) is an m-ovoid ⇔ (T+qI)x = m(q+1)1" is formalised. The Lean lemmas prove Σx = 10m, which is the k = 0 case of Proposition 3.1(b) and the first step of 2.6(a). Fix: label Lemma 2.2 "prose" and attach the Lean names to the weight identity.

**F20 (minor) — (B) Proposition 4.1 "Lean" label and `CycFrame`.**
- `A_mul_x1` and `coset_solutions` take T² = q²I + K(q+1)J as the structure field `T_sq`. The paper proves this identity at the start of 4.1(a), not in Proposition 2.3. `T_symm` likewise comes from the paragraph before Lemma 2.2. So "the identities proved in Proposition 2.3 as fields" is inaccurate, and 4.1(a) is Lean only conditionally on `T_sq` and on the Bézout hypothesis.
- `coset_nearest` has an unused hypothesis `_hy`; it is `cube_dist ∧ cube_dist_eq_iff` and says nothing about the coset. The "Hence…" sentence of 4.1(b) is not formalised.
- The fields `hq` and `T_trace` are used by no theorem. `eigen_mult_arith` is pure integer arithmetic, not "in that frame".
- `CycFrame` is never shown inhabited, as the paper admits. An instance for one q, kernel-checked, would remove the vacuity risk.

No other domain or hypothesis mismatch was found: `cube_dist`, `cube_dist_eq_iff`, `thm64_mult`, `cor65_mult`, `thm64_total` match what the paper says of them.

**F21 (minor) — (B) Lean docstrings.** The `Arithmetic.lean` header says the Corollary 6.5 multiplicities "sum to `5q + 9`", while the theorem and the paper say 5q+10. The `Cyclic.lean` header names `A_x1`; the declaration is `A_mul_x1`.

**F22 (minor) — §9 battery table (both paper and record).**
- Layer 6 reports "38 needed, 0 unused" although `coset_nearest` carries the unused `_hy`, which the statement sheet itself notes. Explain or correct.
- Layer 8 says "14 SAT-CERTIFIED" and lists 12 names.
- Layer 5 says "9 without hypotheses" against layer 8's 12–14 hypothesis-free records.
- `thm64_mult` and `eigen_mult_arith` are left "unresolved" although witnesses are trivial (q = 3, f = 24, c = 10).
- "Layers 1–9 … do not show" in §1.2 against "Layers 1–8" in §9 and §11.

**F23 (minor) — §9 reproduction paragraph versus record.**
- "equal the shipped outputs except timing fields (196 of 204 …)": the record says three determinant JSONs differ in the set of q and one build artefact differs. That accounts for 7 of the 8 differing files, and not all are timing.
- The paper's "Not re-run" list omits `local_snf.py 17^1`, which the record lists. So the q = 17 row of the S₀ table is not reproduced.
- `detL3.py` is run but not described in §8, and only for six of the eight primes. `rank_check_model.py` is re-run for 13 and 17 only, while §6.3 cites it for "the eight cases".
- The record gives no hash for the pinned paper revision.

**F24 (minor) — (D) inventory 1.**
- §8 "the identity (1)" does not resolve; it should be (3.1).
- §9 "the 14 Appendix-A classes" and the status row "Appendix A lists" refer to a non-existent appendix; the lists are in §5.1.
- The introductory paragraph of §5.1 is printed twice.
- Lemma 2.1's label cites the Lean name `nP_eq`, which is not in the pinned tree, against the layer-11 claim.
- Theorem 1.2's counts 6 and 50 are not in the statement of Theorem 5.2, only in Table 2.
- "computer-assisted" is not one of the five declared labels.

No duplicate numbers were found; other cross-references resolve.

**F25 (minor) — §11.** "the independent checks … are numerical and formal (Lemma 2.1, weight identity, …)": Lemma 2.1 is not formalised in this development. Remove it from the list.

**F26 (minor) — §10 novelty scope.**
- "What is new" lists Lemma 2.5 and Proposition 2.7 under "verdict NONE-FOUND", but the §9 gate list does not contain them. Proposition 2.7 is a corollary of [4], and Lemma 2.5 is a routine double count.
- Theorem 6.4 is claimed new while [9] is "not read … may bear on Theorem 6.4", [8] and [18] were read at metadata level only, and [16] was "looked at briefly". The claim must be hedged at the point of claim, not only under coverage limits.
- Proposition 3.1(a) (τ̂(k) = G(χ_k)/q) and Proposition 4.2 (determinant of a kernel lattice from invariant factors) are standard; claim only their application.
- "the spectral inputs and Gauss sums are standard ([11], [7])": [11] is FLINT. Cite [5] or [8].
- [19] is the market-split preprint, yet it is cited for "Kramer–Mesner systems in design theory". Cite the design-theoretic lattice-enumeration papers themselves.
- Zero hits for "Gauss sum AND ovoid" suggest the queries were too narrow. The cyclotomic and Gauss-sum construction literature for intriguing sets and hemisystems should be searched before Proposition 3.1 is listed as new.

Lemma 2.1 is correctly presented as cited, not new. The overlap rows for [5], [6], [10], [1], [14] are consistent with the text.

**F27 (minor) — (H) apparatus.**
- The header's "blind re-formalisation (layer 13)" overstates the record: "10 statements, 0 errors, 10 sorry warnings", i.e. statements only, no proofs. Call it a blind restatement everywhere.
- §8 "written by the author and are not read by anyone else" and §11 "read by no one else" sit uneasily with §12 (an AI assistant drafted the paper) and with layer 12. State who or what read the proofs.

Otherwise the interpretation gap and the non-inhabitation of the frame are stated plainly.

**F28 (minor) — (F) presentation.**
- Z_M denotes both the cyclic group and the lattice Z^M ("L = {v ∈ Z_M : …}", "R ⊗ R").
- Mathematics mixes Unicode superscripts (10¹¹²) with caret-brace forms (10^{−0.8}, q^{N₁}, x^{q^i}).
- The header line ("Final version…", "House format…"), "References keep the draft numbering" and "revision" are process residue.
- The abstract is about 280 words by my estimate and uses T and N₁ before definition; check it against the house limit. It contains no citations.
- All references [1]–[19] are cited; spelling is British.

**F29 (informational) — dependence on unpublished drafts.** The following rest on [3] and [4] ("draft, December 2026"), which a reader cannot verify: Proposition 2.7; the "13 known classes"; the q = 9 calibration row; and the Section 7 exclusions cited to [4, Theorems 1.3, 1.4, Propositions 8.3, 9.4].

**Checked; no issue.**
- (A) Lemma 2.2, Proposition 2.3 (trace and multiplicities), the similitude conditions c_i, |Γ| = 40, Proposition 2.4, Lemma 2.5, Proposition 2.6, Proposition 4.1, the local argument and both rank arguments of Theorem 6.1, Proposition 6.2, the orders of 1 and y and the Sylow-2 type in Theorem 6.4, Corollary 6.5, and the "9q+1" count in Remark 3.2.
- (D) Table 4 determinants (all eight rows recomputed from (q+1)·2^{5q}·q^{a−1}); the S₀ table against Theorems 6.1 and 6.4 for q = 3, 5, 7, 11, 13, 17; κ = 328 and log det = 134.29 for q = 9; Table 5 determinants for q = 5, 13, 17 and P₀(13,3), P₀(13,7); P(13,5), P(13,7), P(37,17); the group orders 1.4·10¹¹ and 6.9·10⁹.
- (G) The C-invariant class counts 4/12/19 and 5/20; orbit arithmetic 14·40 = 560 and 398·40 + 18·20 = 16280; class 11 has 50 elements with the stated k_j and five per residue mod 10 (classes 1, 5, 14 also checked mod 10); the fourteen (h₀, h₁) pairs are distinct and all are multiples of 17.