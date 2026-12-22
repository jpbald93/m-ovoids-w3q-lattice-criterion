**Verdict: minor revision.** The mathematics I could check is consistent, and the scoping of the Lean and computational claims is mostly honest; several local inaccuracies, one circularity in the formal frame and a few small overclaims need fixing.

**F1 (minor) — §1 Heuristic, §6.1 vs §5.** The value of 10^{1.6} is given two ways. The Introduction and §6.1 write "10^{1.6} ≈ 44". §5 writes "10^{1.6} ≈ 40". Since 10^{1.6} = 39.8, the value 44 is wrong. This is the calibration figure for the headline negative result, so it should be stated once and correctly. Fix: replace "≈ 44" by "≈ 40" throughout.

**F2 (minor) — §1.1, §2/§4, Lean `CycFrame`.** The frame takes `T_sq : T·T = q²I + K(q+1)J` as a field. This is exactly the step the prose proof of Proposition 4.1(a) derives from the spectrum, and §1.1 itself says it comes "from the proof of Proposition 4.1(a)". The Lean `A_mul_x1` therefore assumes the only non-trivial step of 4.1(a); what remains formally is the linear algebra after it.

The labelling is also inconsistent. §9 says the frame carries "the identities of Proposition 2.3 as fields", and the Lean docstring says "identities proved in Proposition 2.3". Proposition 2.3 does not state T² = q²I + K(q+1)J.

Fix:
- State in §1.1, §9 and the status row for 4.1(a) that the Lean proves 4.1(a) *given* the identity T² = q²I + K(q+1)J as a hypothesis.
- Correct "identities of Proposition 2.3" to "identities of §2, Proposition 2.3 and the first line of the proof of Proposition 4.1(a)".
- Correct the docstring accordingly.

**F3 (minor) — Lean docstrings vs paper.** The module docstring claims `card_of_solution` is "Lemma 2.2 + the first arithmetic step of Proposition 2.6(a)", and that `coset_nearest` is "the nearest-point-to-the-cube-centre statement". Neither theorem touches the geometric equivalence of Lemma 2.2. `coset_nearest` ignores its coset hypothesis, as the paper concedes elsewhere. The comment-only commit `ea38435` was the chance to align these. Fix: reword the docstrings to "weight identity for integer solutions of the frame equation" and "universal cube bound".

**F4 (minor) — §9 layer 8 row.** The row reads "21 unresolved records (15 distinct declarations: the bridge theorems carrying `G : CycFrame q`, `thm64_mult`, and the weight and coset lemmas)". The verification record's own list of 15 includes `bridge_eigen_mult_arith` and `bridge_thm64_mult`. Neither carries a `G` binder, and both are omitted from the paper's description. The paper's description also omits `eigen_mult_arith`, `sum_T_mulVec` and `A_one`. Fix: list the 15 declarations explicitly, as VERIFICATION.md does.

**F5 (minor) — §9 layer 6.** The paper reports "38 hypotheses reported needed, 0 unused". In the same paragraph it records that `hq` and `T_trace` are used by no theorem and that `_hy` is unused. The row is technically qualified, but a reader will take "0 unused" as a claim. Fix: state that structure fields and underscore-named hypotheses were not submitted to ablation.

**F6 (minor) — Proposition 6.2 and §6.1 proof (cyclic part).** The matrix T + qI − ((q+1)/10)J is not integral; for example, (q+1)/10 = 7/5 at q = 13. "Rank modulo q" is therefore defined only because 10 is a unit modulo q (q ≠ 2, 5). Likewise, the 2-adic reading in Proposition 6.3 uses (q+1)/10 ∈ Z_(2). Fix: add one sentence stating that the rank is taken over Z_(q) (respectively Z_(2)), where the matrix is integral.

**F7 (minor) — Theorem 1.1 wording.** The statement says "exactly 416 such 7-ovoids". The 416 are classes, not sets: there are 16280 solutions. Fix: write "416 classes of such 7-ovoids", as in Theorem 5.1(e).

**F8 (informational) — §10 overlap table.** Cossidente–Culbert–Ebert–Marino [10] appears in two rows. The first row says "no lattice criterion or list found"; the second says "not read in full". Fix: merge the two rows into one entry with a single coverage statement.

**F9 (informational) — §6.3, Theorem 6.1 proof.** The 2-rank input ρ₂ = g + 1 for W(3,q) is taken from the unpublished companion [3] and from computations for q ≤ 17 only. The O(5,q) result [2] transfers only via duality to the dual quadrangle, which the proof does not spell out. Theorem 6.1 and Theorem 6.4 for general odd prime q thus rest on [3]. Fix: either give the duality argument or label the dependence on [3] in the statement, as is done for Proposition 2.7.

**F10 (informational) — Abstract/header (house format).** The abstract is substantially over the usual length. The header carries process metadata ("Final version, 2026-12-22", layer list, commit hashes), which the house rules appear to exclude ("no version token"). Fix: trim the abstract and move the pin and layer metadata to §9.

Checked, no issue:
- **Mathematics:**
  - Corollary 6.5 gives det(L)² = (q+1)·2^{5q}·q^{N₁}, consistent with Proposition 4.2.
  - log₁₀ det(L) = 25.39 at q = 13 (a = 28).
  - Theorem 6.4 multiplicities match the S₀ table for q = 3 and q = 13 (456, 650, 168, 1).
  - The orders of 1 and y in Theorem 6.4.
  - The 2-part argument in Corollary 6.5.
  - The trace count in Proposition 2.3.
  - Lemma 2.1 converse; w as a weighted 1-ovoid.
  - Calibration ratios ≈ 7 and ≈ 15.
  - The 14 (h₀, h₁) pairs are pairwise distinct.
  - Table 1 orbit lengths are consistent with the status row.
- **Cross-references (inventory 1):** all numbered references resolve; no duplicate numbering.
- **Declaration counts (inventory 2):** 15 + 3 + 9 = 27 declarations match the Lean source. SAT and unresolved counts match VERIFICATION.md, apart from F4.
- **Section 1.2 / §11 interpretation-gap statements:** adequately scoped.
- **Prior art:** Lemma 2.1 is cited, not claimed; the method is credited to [19, 14].