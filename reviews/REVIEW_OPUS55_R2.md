**Verdict: minor revision.** The mathematics checks out at every point I recomputed, but one stabiliser claim is wrongly attributed, there are a few numerical and bookkeeping slips, and two record claims are unsupported.

**F1 (major) — §5, Theorem 5.1(b); Theorem 1.1; §11.**
- The text says "Each of them has a stabiliser of order 17 in PGSp(4,13) (by Proposition 2.4 and the length-40 Γ-orbits…)".
- Proposition 2.4 together with the orbit lengths only shows that the stabiliser *in the normaliser of ⟨g⟩* is ⟨g⟩ (this is Proposition 2.7).
- The full stabiliser S need not normalise R = ⟨g⟩. The Sylow/Frattini step in the proof of 2.4 conjugates an equivalence into N(R). It does not force S ≤ N(R).
- So the order 17 rests solely on the author's nauty run, which was not re-run (§9 status table). Theorem 1.1 states this datum unconditionally.
- Fix: label the order-17 claim "author's nauty computation (not reproduced)" in Theorems 1.1 and 5.1. Drop "by Proposition 2.4", or add an argument that S normalises R (e.g. |S| odd and r-part analysis).

**F2 (minor) — §11.**
- "The full stabiliser orders 17 and 29 are the author's nauty data."
- The paper never claims a stabiliser of order 29. Theorem 5.2 gives only counts, and there are no odd-m solutions for q = 17.
- Fix: delete "and 29", or state which q = 17 sets the claim refers to.

**F3 (minor) — §1 Heuristic paragraph and §6.1.**
- Both write "10^{1.6} ≈ 44". In fact 10^{1.6} ≈ 39.8.
- §5 correctly says "≈ 40", so the three passages disagree.
- Fix: write ≈ 40 in §1 and §6.1.

**F4 (minor) — §9 Reproduced supplement / VERIFICATION.md.**
- The record has "196 of 204 files byte-identical", which leaves 8 differing files.
- The itemised differences are 3 enum JSONs, 3 determinant JSONs and the build artefact `verify`, i.e. 7 files.
- There is a separate mismatch: SHA256SUMS lists 203 entries while 204 files are counted.
- Fix: identify the eighth differing file, or correct the count. Say explicitly that the 204th file is the unhashed build artefact.

**F5 (minor) — §9 status table, Lemma 2.1.**
- "formalised as a check in the companion paper `nP_eq`" refers to a declaration that is not in the pinned tree and is not covered by any battery record here.
- Fix: delete, or give its pin and record.

**F6 (minor) — §1.1, Cyclic.lean docstring, Statement Sheet.**
- The frame's fields are described as "the identities proved in Proposition 2.3".
- Proposition 2.3 states only the spectrum and the trace.
- Symmetry and row sums are §2 and Lemma 2.2 material. `T_sq` (T² = q²I + K(q+1)J) is derived in the proof of Proposition 4.1(a).
- Fix: say "identities established in §2, Proposition 2.3 and the proof of Proposition 4.1(a)".

**F7 (minor) — §1.1 / §9, `eigen_mult_arith`, `cor65_mult`, `thm64_total`.**
- The descriptions in §1.2 and §9 are honest, but the status-table entries "Corollary 6.5 … multiplicity arithmetic Lean (`cor65_mult`)" and "Proposition 2.3 … Lean" overstate.
- `cor65_mult` and `thm64_total` are ring tautologies for all integers.
- `eigen_mult_arith` is two linear equations with no link to T. The hypothesis `f+n = 10q+9` and the trace relation are supplied, not derived from `CycFrame`.
- Fix: in the status table write "trivial arithmetic identity in Lean (not connected to T)" for these three.

**F8 (minor) — §1.1 / §9, `coset_nearest`.**
- `coset_nearest` is listed as formalising "no point of the coset is nearer".
- Its hypothesis `_hy` is unused, so it is literally `cube_dist ∧ cube_dist_eq_iff`.
- The paper says this in §1.1, but the docstring still reads as a coset statement.
- Fix: also state it in the docstring and the status table.

**F9 (minor) — header and front matter (house format).**
- "Final version, 2026-12-22", "layers 14–15 applied" and commit hashes in the title block are process and version tokens.
- Fix: move them to the verification record.

**F10 (informational) — §11.**
- "read by no one else before this verification" sits uneasily with layer 12's "independent full-remit reviews".
- Fix: specify that the reviewers were AI model reviews, not human referees.

Checks with no issue:
- **Theorem 6.1:** the 2- and q-adic valuations are correct. Example: q = 3 gives 2^{17}·3^{10}, matching the table.
- **Theorem 6.4:** the orders of 1 and y are correct (S₀1_l = 1 + 2q1_l verified). The multiplicities match the table for q = 3 and q = 13.
- **Corollary 6.5:** |G| = (q+1)2⁹q^{5q+9−N₁} and the 2-part 2¹⁰ are correct. Multiplicities for q = 13 are (28, 38, 8, 1).
- **Determinants:** det(L) for q = 13 gives log₁₀ = 25.39, as stated.
- **Trace in Proposition 2.3:** M + 10(K−1) = q² + 10q + 1.
- **Remark 3.2:** the count 9q + 1 is correct.
- **Proposition 4.1(c):** r_m² = Mp(1−p) is correct.
- **Table 1:** orbit arithmetic is consistent (398·40 + 18·20 = 16280; 14·40 = 560).
- **Table 3:** the ratios 7 and 15 are correct.
- **Table 4 / Table 5 prose:** the ratios (0.30, 0.37, 0.42; 2.1; 2.2 → 1.7) are correct.
- **§7:** the 10¹¹ figure matches 10^{10.9}.
- **Lean ↔ paper:** coset statements are equivalent; the weight identity is correct.
- **Declaration counts:** 15 + 3 + 9 = 27 is correct.
- **Prior art:** Lemma 2.1 and the method are not claimed as new. The coverage limits are stated honestly.