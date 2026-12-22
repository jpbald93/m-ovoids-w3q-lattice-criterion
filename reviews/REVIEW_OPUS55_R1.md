**Verdict: major revision.** The numerical results and formulas I could test are consistent. However, the proof of Proposition 4.2 is wrong as written, the Lean pin cited in the paper is not the commit at which the reported battery passed, and several novelty and labelling statements claim more than the records support.

**F1 (major) — §4, Proposition 4.2 proof.** The proof says "The orthogonal projection of Z_M to V₋ is a lattice of determinant 1/det(L), and A maps it onto R′", and concludes "det(L)∏d_i = det(R′)".
- A vanishes on V₋, so the projection onto V₋ cannot be the right object; it must be the projection onto V₋⊥.
- The image of that projection under A is R = AZ_M, not R′.
- The index relation is det(R) = det(R′)·∏d_i. The written "det(L)∏d_i = det(R′)" contradicts the preceding sentence "det(R′) = det(L)".

The stated formula is correct: det(L)²∏d_i equals the product of the non-zero eigenvalues. But Theorem 6.1, Theorem 6.4 and Corollary 6.5 rest on this proof. Fix: rewrite the argument as det(R) = vol(A·π_{V₋⊥}Z_M) = (q+1)²(2q)^{5q+9}/det(L), together with det(R) = det(L)∏d_i. Apply the same correction to the DB version in (6.1).

**F2 (major) — header, §1.1, §9, Statement Sheet (Lean pin).** The paper, §1.1 and the statement sheet all pin `02c9503`.
- VERIFICATION.md says the battery first ran at `02c9503`. There, layer 6 reported two unused hypotheses of `thm64_total` and layer 7 reported two linter warnings.
- `thm64_total` was then restated and `bridge_thm64_total` added. The battery, including "38 needed, 0 unused" and "0 warnings", was re-run at `ee29ea9`.
- The statement sheet lists `bridge_thm64_total` "at the pinned commit `02c9503`", where it did not exist.

Fix: re-pin the paper, the sheet and all `File.lean:NN` anchors to `ee29ea9`, re-run `namecheck.py` at that commit, and record the battery history.

**F3 (minor) — `Arithmetic.lean` docstring.** The module docstring says the Corollary 6.5 multiplicities "sum to `5q + 9`", but `cor65_mult` proves `= 5 * q + 10`. The `Cyclic.lean` docstring names `A_x1`, which does not exist (the declaration is `A_mul_x1`). Fix both docstrings.

**F4 (minor) — §1.1, §9 (scope of the Lean content).** `thm64_total` and `cor65_mult` are `ring` identities that hold for all integers. `eigen_mult_arith` is pure arithmetic with no link to `G.T` or to trace and eigenspaces. "Theorem 6.4 … multiplicity arithmetic Lean" and "Proposition 2.3 (Lean: arithmetic part)" are accurate only in that narrow sense. Two further points need stating:
- `coset_nearest` does not use its hypothesis, as the sheet itself concedes.
- Layer 8 leaves `eigen_mult_arith`, `card_of_solution` and `coset_solutions` unresolved, because `CycFrame q` is never shown to be inhabited.

Fix: say plainly in §1.1 that these declarations are content-free beyond integer algebra. Say that the frame results are conditional on an uninhabited structure, whose fields are exactly what Proposition 2.3 proves in prose.

**F5 (minor) — §3, Proposition 3.1(a) proof.** "Σ_c k_c τ(c) = G(χ_k)" should read Σ_c ζ^{kc}τ(c) = G(χ_k)/q. In (c), the order-2 character falls under both cases ("divides q+1" and "order 2"). State which case applies; both give the same result, since k = −k there.

**F6 (minor) — §2, Proposition 2.3 proof.** "the class of n … modulo GF(q)* is a^i modulo q+1" is garbled; it should presumably read "is determined by a mod q+1". Also justify that the GF(q)-subspace condition singles out exactly one coset of GF(q)* in GF(q²)*.

**F7 (minor) — §6.3, Proposition 6.3 proof.** "the kernel N of A₀ on F₂^v ∩ V₊" is not well defined: V₊ is a real eigenspace. Define N as the kernel of A₀ mod 2, and then show N = Λ/2Λ as is done afterwards.

**F8 (minor) — §8, "the identity (1)".** No equation (1) exists; the reference should be (3.1). This is an inventory-1 failure.

**F9 (minor) — §5.1.** The introductory paragraph ("Each class is given by the lexicographically least set …") is printed twice. Delete one copy.

**F10 (minor) — Table 1 and Table 2, "C-invariant" column.** Theorem 5.1(c) speaks of seven C-invariant 2-ovoids (sets), while the table gives 4, apparently counting classes. State the unit of the column.

**F11 (minor) — §6.1.** "too large by a factor of 7 and of 13" does not match the tabulated values: 10^{5.7}/34560 ≈ 14.5. Report the ratio from unrounded values or quote ≈14.

**F12 (informational) — Table 5, q = 5.** The table gives a smallest m with P₀ > 1 of 1, i.e. it predicts ovoids of W(3,5). There are none for q odd. This is a second calibration failure besides P₀(7,3) and W(3,3), and it bears directly on "we know of none [obstruction] for q ≡ 1 (mod 4)". Mention it explicitly.

**F13 (minor) — §10, "spectral inputs and Gauss sums are standard ([11], [7])".** [11] is FLINT. Replace it with a reference for the spectrum of the symplectic GQ collinearity graph.

**F14 (major) — §10, novelty claims.**
- Theorem 6.4, Corollary 6.5 and Theorem 6.1 are listed as NONE-FOUND. Yet Chandler–Sin–Xiang [9] was "not read" and is flagged as possibly bearing on Theorem 6.4. Pantangi–Sin [16] was read "briefly", and it uses A − sI as a tool.
- Lemma 2.5 is listed as new, but the text itself calls it "a case of a general fact". Such counting identities for m-ovoids against intriguing sets are standard in [5], [6].

Fix: downgrade these to "not found in the sources read". Remove Lemma 2.5 from the new list or justify its inclusion. Do not assert novelty of the Smith normal forms until [9] has been read.

**F15 (minor) — header and §9 (house format).** "Final version, 2026-12-22", the layer bookkeeping in the header, and "re-run on the compute host" breach the no-version-token and no-host rules. The abstract is also long. Fix: remove these and trim the abstract.

**F16 (informational) — §2, Proposition 2.7.** The argument depends on [4, Theorem 4.2] covering involutions of both types, i.e. those from i = 2 and squares of i = 1, 3. This cannot be checked against unpublished drafts. Quote the exact statement used.

Checked, no issue:
- Theorem 6.1 for q = 3, 13, 17 against the table: c+1 = 11, 456, 970; f−c−q² = 5, 650, 1496.
- Table 4 log₁₀ det(L) at q = 13 (25.39) and Table 5 log₁₀ det(L₀) at q = 13 (420.3).
- Corollary 6.5 multiplicities and the 2-part 2¹⁰.
- The orbit arithmetic 398·40 + 18·20 = 16280 and 14·40 = 560.
- The group orders and class estimates in §6.3.
- The declaration counts (27 = 15 + 3 + 9) and the 9 bridge lemmas.
- The interpretation-gap statements in §1.2 and §11 are adequately candid.