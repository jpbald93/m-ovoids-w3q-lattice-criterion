# REVIEW_TRIAGE — PaperMOvoidC

## Round 1 (frozen revision r1, 2026-12-22 17:22:31Z; `records/frozen_revision_r1.txt`: PAPER.md sha `7cd7b095…`, PDF `a943aea6…`, prompt `reviews/prompt_full_r1.txt`, 112 992 chars)

All families were dispatched concurrently at 17:23Z on the same prompt and the same frozen text;
each received the full remit (A)–(H). Timestamps are in `reviews/dispatch_*_r1_time.txt`.

| family | model ref | started | finished | report |
|---|---|---|---|---|
| Astra | `gpt-6.2-astra`, medium effort, 24k max tokens | 17:23:00Z | 17:24:36Z | `reviews/REVIEW_ASTRA_R1.md` (14 496 chars): **major revision** |
| Opus 5.5 | `claude-opus-5-5`, low effort, 32k max tokens | 17:23:01Z | 17:24:17Z | `reviews/REVIEW_OPUS55_R1.md` (6 535 chars): **major revision** |
| Argon | `gemini-4-argon` via Gemini proxy, 24k output, 8k thinking | 17:23:02Z | 17:23:29Z | `reviews/REVIEW_FULL_R1_ARGON.md` (5 051 chars): **minor revision** |
| Fable 5.2 | `claude-fable-5-2`, medium effort, 128k max tokens | 17:23:02Z | 17:32:35Z | `reviews/REVIEW_FABLE52_R1.md` (15 731 chars; 573 s): **major revision** |

Three reports were in hand within two minutes; Fable 5.2 was still running when the r2 fixes were
prepared (its report is recorded below when it landed, as a Round-1 report on the same frozen r1
text).

### Main mathematical finding (Astra F1 / Opus F5)

**Equation (3.1) lost a conjugation.** The Fourier relation derived from the plane equation is
x̂(uk) = −q⁻¹ ζ^{−kh} τ̂(k) x̂(−k), not x̂(uk) = … x̂(k). The supplement's own check
(`checks.py`: it compares with `conj(x̂)`) had always used the correct x̂(−k). Applied: (3.1),
the proof sentence, the specialisation (c), the order-dividing-(q+1) paragraph (now
x̂(k) = ζ^{−k} x̂(−k) ⇒ k_j = k_{−1−j}), and the §8 mention. The displayed conversion for
e | 10 is unaffected (x̂(−k) = 0 is equivalent to x̂(k) = 0).

### Astra findings

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 (3.1) conjugation | major | **applied** | (3.1) and proof corrected; specialisation (c) and order-(q+1) step rewritten; §8 names (3.1) with x̂(−k) |
| F2 Prop 3.1(a,c)/R3.2: \|C_c\| = (q−1)K; final sum; norm-lift e \| q+1; \|G(χ′)\| = q; q² ≡ −1 mod 5, 10; order-2 overlap; Remark 3.2 purity | major | **applied** | (q−1)K and q(q−1)τ(c); τ̂(k) = (1/q)Ση_cζ^{kc}; nontrivial character of order e \| q+1, G(χ′) magnitude q, q² ≡ −1 mod e for e ∈ {5,10} (by hypothesis for 5, q odd for 10), trivial character τ̂(0) noted, order-2 overlap stated; Remark 3.2 purity claim marked as heuristic; order-4 character named |
| F3 exhaustedness of the enumeration; stabiliser = normaliser? | major | **applied** | §1/§4/§8/§9 say "exhaustive if the floating-point Gram–Schmidt computation is accurate", returned-point even-gap argument distinguished from discarded branches, no completeness certificate (Limits); stabiliser order 17: Proposition 2.4 + length-40 Γ-orbits, author's nauty data noted |
| F4 "known answer for the distance"; Z_M vs Z^M; sign; tolerance | major | **applied** | "known lower bound, attained exactly by 0/1 vectors; if no 0/1 vector the closest are farther"; Z^M throughout; sign convention and acceptance test stated; squared radius and tolerance position fixed |
| F5 Prop 4.2 proof (projection onto V₋⊥; image R; index) | major | **applied** | proof rewritten: π onto V₋⊥ has dual L, det π = 1/det L, A maps π Z^M onto R = AZ^M, det R = (∏d_i)det R′ with det R′ = det L |
| F6 Thm 6.1: map should be /(q²+1); w = 1_{P⊥} − q e_P; §6.3 N₀ᵀN₀; cyclic squared length M/(q+1)² | major | **applied** | corrected as stated; cyclic product of eigenvalues (5(q+1))²(10q)^{5q+9} and squared length M/(q+1)² |
| F7 Prop 6.3: Φ ≅ F₂^M, N = ker_{F₂} A₀ on F₂^v, V₊ = (q−1)-eigenspace, purity, averaging | major | **applied** | proof rewritten (N = Λ/2Λ via dim f = v−(g+1), averaging over Z_(2)); N₁ ≤ 5q added in Cor 6.5 |
| F8 Thm 6.4 order of y upper bound; f−c−q² ≥ q needed | minor | **applied** | 2(q+1)y ∈ S₀Z^v shown; f−c−q² = q(q−1)(2q−1)/6 ≥ q stated |
| F9 N₀ᵀN₀; centred vector in eigenspace; a mod q+1 | minor | **applied** | N₀ᵀN₀ (in §2 and §6.3); centred vector wording; "a modulo q+1" |
| F10 r ≠ 5 in intro; Prop 2.4 lift/normaliser; Prop 2.7 normaliser; q² ≡ −1 mod 5 | minor | **applied** | all four phrases corrected; Prop 2.4 paragraph expanded |
| F11 pin mismatch; 35 records vs 27 declarations; "38 needed" wording | major | **applied** | pins `ea38435` (battery at `ee29ea9`, first pin `02c9503` in VERIFICATION), history recorded; 27 distinct / 35 records stated; test-outcome wording with `_hy` |
| F12 labels (Lemma 2.2, eigen_mult, x1, coset, cube, thm64_total, cor65_mult, bridges, blind) | minor | **applied** | Lemma 2.2 "prose; related weight consequence in Lean"; text says arithmetic only, bridges aliases, blind = statement comparison |
| F13 reproduction inventory | major | **applied** | fresh runs q=13 m=3,4,5,6,7 and q=17 m=2,3,4,5 (twice) added; categories ("freshly run" / "reported, not re-run") stated; verify count 850 on 2380 ambient points; Table 6 not freshly re-run; `local_snf 17^1` and `stab.py` listed; nodes/timing distinction |
| F14 tables/heuristics | major | **applied** | factors 7 and 15; five zero cases incl. 10^{1.6}, 10^{1.9}; even m up to 13 orders; C-invariant counts classes; Table 5 q=5 ovoids noted; below-1000 qualification; generic-orbit assumption stated |
| F15 §6.2/§7 | minor | **applied** | "neither search proves absence"; Table 6 labels separated; 10^{16.7} vs none; 3² m=5 "none by [4]"; radius/projection and unequal-orbit explanation for latmodel |
| F16 cross-refs/prior art/format | minor | **applied (mostly) / declined (provenance line)** | Appendix A → Section 5.1; identity (3.1); duplicate paragraph deleted; [11] → spectral inputs [8]; [16] reading stated; abstract trimmed; the italic provenance line is required by the house format, is not printed in the PDF (build strips it) |

### Opus 5.5 findings

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 Prop 4.2 proof | major | **applied** | same as Astra F5 (projection onto V₋⊥, R vs R′, det R = [R′:R] det R′ = ∏d_i det L) |
| F2 pin | major | **applied** | pin `ea38435`, battery `ee29ea9`, history in VERIFICATION |
| F3 docstrings `A_x1`, `5q + 9` | minor | **applied** | both fixed in a docstring-only commit `ea38435`; gate/tamper re-run at it (battery stays at `ee29ea9`, unchanged files) |
| F4 content-free integer identities; `coset_nearest` unused hypothesis; unresolved due to uninhabited frame | minor | **applied** | §1.1/§9 state the integer-identity nature, the unused `_hy`, the 21/35 unresolved records |
| F5 Σ_c k_c τ(c); order-2 overlap | minor | **applied** | τ̂(k) = (1/q)Ση_cζ^{kc}; order-2 both descriptions agree |
| F6 a^i | minor | **applied** | "a modulo q+1" |
| F7 kernel N on F₂^v ∩ V₊ | minor | **applied** | N = ker_{F₂}A₀ on F₂^v; V₊ = (q−1)-eigenspace |
| F8 identity (1) | minor | **applied** | (3.1) |
| F9 §5.1 duplicated paragraph | minor | **applied** | deleted |
| F10 C-invariant column unit | minor | **applied** | captions: counts classes |
| F11 factor 13 | minor | **applied** | 7 and 15 (10^{5.7}/34560 ≈ 14.5) |
| F12 Table 5 q = 5 | info | **applied** | q = 5 ovoid prediction named as a calibration failure |
| F13 [11] | minor | **applied** | [8] for the spectrum, [7] for Gauss sums |
| F14 novelty (Lemma 2.5; "not found in the sources read") | major | **applied** | "what is new" reworded as "sources read"; Lemma 2.5 removed from the new list (elementary, may be known); Theorem 6.4/6.5 qualified by the [9] gap and [16]'s tool status |
| F15 header/§9 format; abstract | minor | **partly declined** | provenance line kept (required by house format, not printed); abstract trimmed to 253 words (within 130–300); "compute host" is generic, no host name |
| F16 Proposition 2.7 input | info | **applied** | parenthetical on [4, Theorem 4.2] classification added |

### Argon findings (minor revision)

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 pin `02c9503` vs `ee29ea9` | minor | **applied** | pin `ea38435`, battery `ee29ea9`; history in VERIFICATION |
| F2 duplicated §5.1 paragraph | minor | **applied** | deleted |
| F3 Appendix A / identity (1) | minor | **applied** | Section 5.1 and (3.1) |
| F4 docstrings `A_x1`, `5q + 9` | minor | **applied** | fixed and committed (`ea38435`) |
| F5 a^i | minor | **applied** | a modulo q+1 |
| F6 Σ_c k_c τ(c) | minor | **applied** | τ̂(k) = (1/q)Ση_cζ^{kc} |
| F7 w = Σ_P⊥ − qΣ_P | minor | **applied** | w = 1_{P⊥} − q e_P |
| F8 [11] for spectral inputs | minor | **applied** | [8] (with [7] for Gauss sums) |


### Fable 5.2 findings (major revision; landed 17:32:35Z, same frozen r1 text)

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 (3.1) conjugation and (c) line | major | **applied** | same correction as Astra F1 |
| F2 even-m / (q+1)/2 overstatement; m=6 below prediction; m=7 398/416 trivial | major | **applied** | §1, §6.1 and Heuristic 4.3 restated per case: excess only at m = 2, 4 (up to ~13 orders), m = 6 and m = 7 below prediction |
| F3 calibration "factor ten"; 10^{1.6} ≈ 44 | major | **applied** | abstract and §6.1 say factors 7 and 15 (two positive rows), two zero rows with prediction 40–80; 10^{1.6} ≈ 40 in §5 |
| F4 pin mismatch; line counts | major | **applied** | pin `ea38435` (battery `ee29ea9`); counts 252/38/66/3 = 359 |
| F5 status table beyond record (17 2/3/4; 13 6; stabiliser) | major | **applied** | fresh enumerations 17 2, 3, 4, 5 (twice) and 13 1, 3, 4, 5, 6, 7 run (REPRO.md); Table 1/2 rows supported; stabiliser order 17 marked as author's nauty datum with Proposition 2.4 corroboration |
| F6 q=17 m=5 negative result conditional; line-equation check; radius | major | **applied (conditional wording; line check started)** | §5/§9 state the result as computer-assisted conditional on Gram–Schmidt accuracy; no completeness certificate; two bases; `latmodel.py cyc_q17_j5.txt 5` started (estimated 10^{10.6} nodes, not finished at hand-back; m=3 takes 13 s) — recorded in REPRO.md |
| F7 C_c size, final sum | minor | **applied** | (q−1)K, q(q−1)τ(c), τ̂(k) = (1/q)Ση_cζ^{kc} |
| F8 norm-lift, G(χ′) magnitude, q² ≡ −1 mod e | minor | **applied** | all three corrected |
| F9 Remark 3.2 purity inference | minor | **applied** | "not pure" → "not covered by the pure case; heuristic indication"; "an odd prime other than 5" |
| F10 Prop 4.2 proof | minor | **applied** | same as Astra F5 |
| F11 Thm 6.1: /(q²+1); M/(q+1)²; 2-rank citation | minor | **applied** | corrected; 2-rank sentence now names [2] for O(5,q), [3] for W(3,q), rank_check.py q ≤ 11 and rank_check_model.py q = 13, 17 |
| F12 Prop 6.3: N = ker A₀ on F₂^v; V₊ is (q−1)-eigenspace; one line for dim eC | minor | **applied** | rewritten; C = N^⊥ and exact idempotent stated |
| F13 Thm 6.4 f−c−q² ≥ 0 sentence | minor | **applied** | f−c−q² = q(q−1)(2q−1)/6 ≥ q |
| F14 duplicate criterion; N₀ᵀN₀; a mod q+1 | minor | **applied** | duplicate sentence removed; N₀ᵀN₀; a modulo q+1 |
| F15 q² ≡ −1 mod 5 | minor | **applied** | corrected in §1 |
| F16 q = 5 ovoid prediction; "none for q ≡ 1 mod 4" | minor | **applied** | q = 5 row named as calibration failure; final sentence reworded (the known no-ovoid obstruction is invisible to the count) |
| F17 Table 6 3² m=5 "none by [4]"; g/N reuse; order-5 row | minor | **applied** | caption note, "none by [4]" for 3² at m=5 and last row 10^{16.7} vs none; order-5 row explained |
| F18 Prop 2.7 overstatement | minor | **applied** | wording restricted to the normaliser; dependence on [4] stated in §6.2 and §11 |
| F19 Lemma 2.2 label | minor | **applied** | "prose; related weight consequence in Lean" |
| F20 CycFrame field origin; unused `_hy`; hq/T_trace unused; inhabited? | minor | **applied** | §1.1 says identities from §2 and §4 proof; hq/T_trace carried but unused; no instance constructed (stated); `_hy` noted |
| F21 docstrings | minor | **applied** | fixed in `ea38435` |
| F22 layer counts (38 needed vs `_hy`; 14 records / 12 names; layer 5 no-hyp 9; trivial witnesses; layers 1–9 vs 1–8) | minor | **applied** | notes in §9: test outcome, 14 records / 12 distinct, layer 5 per statement, witness examples q=3 f=24 c=10 and n=15, "battery (layers 1–9)" everywhere |
| F23 196/204; local_snf 17^1; detL3 six primes; rank_check_model 13/17; pinned hash | minor | **applied** | §9 reproduction paragraph rewritten; hash in `records/frozen_revision_r2.txt` |
| F24 inventory (identity (1), Appendix A, duplicate, nP_eq, Thm 5.2 counts, computer-assisted label) | minor | **applied** | all six fixed |
| F25 §11 Lemma 2.1 in formal list | minor | **applied** | removed |
| F26 novelty scope (Lemma 2.5, Prop 2.7, 3.1(a), 4.2, [11], [19], query narrowness) | minor | **applied** | what-is-new narrowed; 3.1(a) and determinant-index argument called standard; [11]→[8]; [19]/[14] split; query coverage note in §10 |
| F27 layer-13 wording; "read by no one else" | minor | **applied** | "blind restatement"; §8/§11 reworded |
| F28 Z_M/Z^M; mixed notation; provenance residue; abstract | minor | **partly applied / declined** | Z^M for the ambient lattice; abstract 263 words (within 130–300), no citations; provenance line required by house format and stripped from the PDF; "References keep the draft numbering" kept as in [3], [4] |
| F29 dependence on unpublished drafts | info | **applied** | sentence added in §11 |


## Round 2 (frozen revision r2, 2026-12-22 17:50:05Z; `records/frozen_revision_r2.txt`: PAPER.md sha `4e163d2a…`, PDF `18aebee4…`, prompt `reviews/prompt_full_r2.txt`, 123 892 chars)

Dispatched concurrently at 17:50Z on the same r2 prompt, full remit:

| family | model ref | started | finished | report |
|---|---|---|---|---|
| Astra | `gpt-6.2-astra`, medium, 24k | 17:50:11Z | 17:52:0xZ | `reviews/REVIEW_ASTRA_R2.md` (13 979 chars): **major revision** |
| Opus 5.5 | `claude-opus-5-5`, low, 32k | 17:50:11Z | 17:51:29Z | `reviews/REVIEW_OPUS55_R2.md` (5 246 chars): **minor revision** |
| Argon | `gemini-4-argon`, 24k/8k | 17:50:12Z | 17:51:19Z | `reviews/REVIEW_FULL_R2_ARGON.md` (2 915 chars): **accept** |
| Fable 5.2 | `claude-fable-5-2`, medium, 128k | 17:50:12Z | 17:59:31Z | `reviews/REVIEW_FABLE52_R2.md` (12 853 chars; 559 s): **major revision** |

**Astra r2 (major).** New main findings (the r1 findings were confirmed fixed): F1 exactness /
completeness language for Theorems 1.1/1.2/5.1/5.2 must be conditional (applied: abstract and the
statements say "computer-assisted"; the conditional wording of §5/§9 and Limits strengthened,
including "no completeness certificate" and the two-bases statement); F2 full stabiliser 17
cannot be deduced from Proposition 2.4 and orbit lengths (applied: attribution changed to the
author's nauty computation, not re-run; Proposition 2.7 limited to the normaliser; "and 29"
removed in §11); F3 the cyclic-model product in the proof of Theorem 6.1 (applied: rewritten
with B1 = 0, no constant-space factor, kernel lattice L_w, squared covolume
det(L)²·M/(q+1)², product (10q)^{5q+9}, valuations away from 5 and Proposition 4.2 excluding 5);
F4 dual of the projected lattice in Proposition 4.2 (applied: dual in V₋⊥ is R′);
F5 Proposition 3.1(c) nontrivial k, reality of G(χ′) for the sign, order-10 root of unity
argument (applied); F7 "attaining the bound" wording in abstract (applied); F9 fixed point space
of the point module F₂^v and e(Λ⊗Z_(2)) (applied); F10 heuristic overclaims for symmetry/genericity
(applied: genericity and vanishing-part statements marked as assumptions about the volume
quotient); F11 Table 5 log₁₀ P₀(5,1) = 1.0 wording, Table 3 zero provenance, m = 0/q+1 "nontrivial"
(applied); F12 Table 6 3² m=5 cell marked "none by [4]", order-5 m = 3 prediction given (applied);
F13–F14 labels/scope (applied: status table entries for `eigen_mult_arith`, `cor65_mult`,
`coset_nearest`); F15 file-count reconciliation (applied: 202 files of ext5: 196 identical, 3
timing, 3 determinant-subset, plus `verify`; parent files unchanged); F17 "only looked briefly"
(applied: read statements, not proofs); F18 abstract (shortened to 255 words, scope of "no
3-ovoid with such an automorphism", conditional language).

**Opus r2 (minor).** F1 stabiliser order 17 attribution (applied: nauty data, not re-run; no
Proposition 2.4 inference); F2 "and 29" removed; F3 10^{1.6} ≈ 40 (applied in §1/§6.1);
F4 196/204 count explained (applied); F5 `nP_eq` removed from the status table; F6 fields
described as §2, Proposition 2.3 and the proof of Proposition 4.1(a) (applied); F7 status table
wording for `cor65_mult`/`thm64_total`/`eigen_mult_arith` (applied); F8 `coset_nearest` docstring
fixed in commit `ea38435` (comment-only) and status table (applied); F9 provenance line: kept
(required by the house format, stripped from the printed PDF); F10 wording of the independent
reviews as AI model reviews (applied in §11).

**Argon r2: accept** (no major/minor finding; two informational: mention `detL3.py` in §8 —
applied; `K` natural-number division — no change needed).

**Fable r2 (major).** Confirmed the r1 findings fixed, then raised: F1 full stabiliser 17 still
not proved (applied: attribution to the author's nauty computation only; Proposition 2.7
restricted to the normaliser; "and 29" deleted); F2 cyclic-model product wrong (applied:
10q^{5q+9}, B1 = 0, argument written out; see Astra F3); F3 2-rank of A₀ locator (applied:
[2] for O(5,q), [3] for W(3,q), rank_check.py q ≤ 11 and rank_check_model.py q = 13, 17;
labelled as cited/re-derived rather than proved in general); F4 Prop 4.2 dual in V₋⊥ (applied);
F5 G(χ′) = ±q for the sign (applied: real character, χ′(−1) = 1, pure Gauss sum);
F6 log₁₀ P₀(5,1) = 1.0 (applied); F7 10^{1.6} ≈ 40 consistency (applied); F8 Lemma 2.2 proof
structure (applied: definitions above; Prop 2.6(b) cites the definitions, not Lemma 2.2);
F9 "−k and q²k" in §1 (applied); F10 frame-field provenance and floor-division/emptiness remark
(applied); F11 status labels (applied: Lemma 2.2, Prop 4.1, Lemma 2.1, `coset_nearest`);
F12 counts/layer-5 convention/not-run vs not-done split (applied); F13 status rows split by
sub-claim and "author's computation, not re-run" for Table 6, q = 9, W(3,3), Table 5 beyond the
formula, structural clauses of Theorem 5.1 (applied; 13 2 re-enumerated fresh: 22 solutions,
6 orbits); F14 Table 6 cell and order-5 wording (applied); F15 abstract qualifier "left open in
a companion draft" and conditional wording (applied); F16 [5]/[6] overlap row, p-rank literature
addendum (OpenAlex title search found `The p-rank of the Sp(4,p) Generalized Quadrangle` (2000),
metadata only, recorded in SCOUT.md), Fincke–Pohst [20] (applied); F17 notation and grammar
(applied: GF(13²), pruning bounds, §1.2 parenthesis, direction space, abstract 255 words);
provenance line and "references keep the draft numbering" kept (house format, [3], [4]).


## Round 3 (frozen revision r3; `records/frozen_revision_r3.txt`)

The r2 fixes were applied after the r2 reports (text sha recorded in `frozen_revision_r3.txt`),
plus the comment-only Lean commit `ea38435` (`coset_nearest` docstring; line anchors unchanged
except `Cyclic.lean:246`). A final check on r3 was requested from Argon (full) and Fable 5.2
(delta); disposition appended below.

### Round 3 results

| family | model ref | started | finished | report |
|---|---|---|---|---|
| Argon | `gemini-4-argon`, 24k/8k | 18:04:25Z | 18:04:49Z | `reviews/REVIEW_FULL_R3_ARGON.md`: **accept** (2 minor doc points: VERIFICATION file-count phrasing, 13 2/13 6 in VERIFICATION, "sampling" wording, frame-field phrasing — all applied) |
| Opus 5.5 | `claude-opus-5-5`, low, 32k | 18:04:24Z | 18:05:36Z | `reviews/REVIEW_OPUS55_R3.md`: **minor revision** (F1 44 → 40; F2/F3 frame-field provenance and docstrings → Lean header docstring commit `915e21a`, §9/§11 wording; F4 layer-8 list of 15 declarations; F5 layer-6 structure fields/underscore hypotheses not submitted; F6 rank over Z_(q)/Z_(2); F7 "416 classes"; F8 duplicate [10] merged; F9 [3] dependency in §11; F10 abstract/header — provenance line kept) |
| Fable 5.2 | `claude-fable-5-2`, medium, 64k, delta on r3 | 18:04:29Z | 18:06:13Z | `reviews/REVIEW_FABLE52_R3.md`: **minor revision** (F1 weight map 1ᵀx/(q+1) → 1ᵀx/10 in the cyclic paragraph — applied; F2 44 → 40 — applied; F3 §9/§11 "identities of Proposition 2.3" — applied; F4 rank_check_model citation and [3] dependence — applied; F5 "sampling found nothing" — applied; F6 13 2 command named in §9, abstract parenthetical, duplicate [10] row — applied) |
| Astra | `gpt-6.2-astra`, medium, 24k | 18:04:23Z | 18:06:18Z | `reviews/REVIEW_ASTRA_R3.md`: **major revision** (F1 completeness condition into the statements and table legends — applied, including the label of Theorems 1.1/1.2; F2 weight map → applied; F3 2-rank input and dependence on [3] — applied in the proof and in §11 (the rank input is not transferred from [2] by duality); F4 informational; F5 minor phrasing; F6–F7 added the rank-over-localisation and "attaining V/4" sentences; F12 status row and k = 0 wording; F14 abstract/provenance line kept) |

Revision r5 (final, `records/frozen_revision_r5.txt`: PAPER.md sha `88db6ccb…`, PDF `9a7f0bcc…`,
Lean commit `915e21a` (comment-only docstring header), battery at `ee29ea9`) applies the Round-3
findings: the weight map 1ᵀx/10, 10^{1.6} ≈ 40 everywhere, frame-field provenance in §9/§11 and in
the Lean header docstring, rank-over-localisation sentence, "attaining V/4" for general H,
"416 classes", Table 5 log₁₀ value, layer-6/8 notes, the explicit list of the 15 unresolved
declarations, the conditional labels of Theorems 1.1/1.2 and Tables 1/2, the [3] dependence in §11,
and the merged [10] row. After r5, no further review findings remain open; the residual disputed
points (the completeness assumption of the floating-point enumeration; the use of the unpublished
companions [3], [4]) are disclosed in the statements, the table legends, §9 and §11.

### Revision r6 (final)

After r5, the line-equation cross-check of q = 17, m = 5 (`latmodel.py cyc_q17_j5.txt 5`) finished:
0 solutions (complete), 1794 s. This factual addition (Theorem 5.2 paragraph, §9, REPRO.md) is the
only change in r6 (`records/frozen_revision_r6.txt`); it was not re-reviewed (no claim changed).

## Round 4 (Astra 6.3, full remit, on the frozen final r6 text; 2026-12-22 18:21:22Z → 18:26:59Z)

Dispatched on Josh's word (DM 24122930: "Yes run though Astra 6.3 and make that the new standard") after the
r6 hand-back. Frozen text: r6 (`records/frozen_revision_r6.txt`, PAPER.md sha `3be80c3c…`); prompt built from
the frozen r6 text: `reviews/prompt_full_r6.txt` (133 933 chars, sha `37c3e8f9…`); model `gpt-6.3-astra`,
effort high, max tokens 32 000 (46 950 prompt tokens, 13 885 completion tokens in 337 s). Report
`reviews/REVIEW_ASTRA63_R6.md` (22 986 B). Verdict: **major revision**.

The review found one new substantive mathematical error (Remark 3.2: the "not pure" assertion is false
for order 20; checked numerically for q = 13 here: order 20 has G/q² = ±i, the orders 4, 28, 35, 70, 140 do
not) and several overstatements of what the records support. Every finding was dispositioned; revision r7
applies the text fixes below. The review was a single family (Astra 6.3) and, like all post-handback
broadside checks, did not re-run the supplement or the battery; F6 about the deposit reflects that the
review prompt carries the paper + verification record + statement sheet + Lean sources, not the deposit zip.

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 completeness hypothesis wording | major | **applied (wording)** | "floating-point arithmetic of the enumeration — the Gram–Schmidt coefficients, the centre distances and the branch bounds derived from them — is accurate" in abstract, Thm 1.1/1.2 labels, §4, §8, §11; the computational-finding labels and the §11 statement of what the checks do not remove stand |
| F2 unpublished [3] input for rank₂(A₀) | major | **applied** | refs [3], [4] now cite their public repositories (jpbald93/parity-obstruction-m-ovoids-w3q; jpbald93/m-ovoids-w3q-odd-m-examples-classification); Thm 6.1 proof cites [3, Corollary 2.11] (proved for every odd prime power q); "unpublished" wording removed in §6.2, §10, §11 |
| F3 supplied binary-rank argument | major | **not adopted** | the reviewer's affine character argument was not inserted (not independently checked); the dependency is on [3, Corollary 2.11], now publicly cited |
| F4 Remark 3.2 purity of Gauss sums (real error) | major | **applied** | remark rewritten: semiprimitive criterion does not apply; purity is a Stickelberger digit-sum question; for q ≡ 13, 17 (mod 20) the order-20 sum is pure (⟨q⟩ = {1,9,13,17}, both cosets digit sum 40, valuation 2); q = 13 numerical check: orders 4, 28, 35, 70, 140 not pure, order 20 pure |
| F5 stabiliser / generic-orbit predictions | major | **applied** | §6.3 bullets restated: the count predicts labelled m-ovoids; reading them as classes without symmetry is an assumption on typical stabilisers; the "filled family must have structure" sentence is marked a speculative reading only; §6.2 wording aligned |
| F6 reproducibility / availability | major | **partially applied** | deposit sentence added to §9 (contents + SHA256SUMS); a repository/archive identifier can only be added at publication (Josh's call); the review prompt did not include the deposit zip |
| F7 normaliser action sentence | minor | **applied** | "a ↦ q^i a + c with c ≡ c_i (mod q+1)" |
| F8 Prop 2.7 without the r ≠ 5 hypothesis | minor | **applied** | hypothesis "K has a prime divisor r ≠ 5, as in Proposition 2.4" added to the statement |
| F9 remaining geometric/character arguments | inf | no change | checked clean by the reviewer |
| F10 §1 "both statements hold for any group" | minor | **applied** | sentence restricted: cube inequality holds for any H; coset description rests on symmetry of T and x₁ |
| F11 Prop 4.1/4.2 | inf | no change | checked clean |
| F12 "10 is a unit in Z_(2)" | minor | **applied** | sentence rewritten: (q+1)/10 = ((q+1)/2)/5 with (q+1)/2 odd, integral at 2; 10 a unit at q |
| F13 determinant calculations | inf | no change | checked clean |
| F14 closed form for N₁ | inf | noted | 17t+10 (q = 10t+3), 17t+16 (q = 10t+7) matches all eight Table 4 values; not added to the paper |
| F15 Thm 6.4 / Cor 6.5 | inf | no change | checked clean (dependency F2 noted) |
| F16 Thm 5.1 label, Thm 5.2 "In particular" | minor | **applied** | Thm 5.1 label split (enumerations reproduced; stabilisers/structural clauses author's computation, see §9); "In particular" → "Furthermore" |
| F17 full stabiliser order 17 / stab.py | minor | **not applied** | the stabiliser datum is the author's nauty computation, disclosed in §11 and in the status table; the reviewer's group-theoretic route was not inserted (not checked) |
| F18 Heuristic 4.3 caveats | minor | **applied** | boundary/no-relative-error-control sentence added to Heuristic 4.3; "approximately" and the calibration subset in abstract and §6.1 |
| F19 extrapolation and orbit granularity | minor | **applied** | "labelled solutions" for q = 53 (§1, §6.2, with the orbit-size note); "sampling is expected to be ineffective" |
| F20 Tables 1–5 numbers | inf | no change | checked clean |
| F21 Table 3 status row; "enumeration or sampling" | minor | **applied** | row added to the §9 status table; wording fixed |
| F22 order-21 second model generator | minor | **applied** | Table 6 row and text: the subgroup of order 21 of a Singer cycle of GL(2,13) on ⟨e₀,e₂⟩ (mkgens.py, gens_q13_Z.json) |
| F23 Lean correspondence | inf | no change | checked clean |
| F24 Lean binder domains; IsSol docstring | minor | **partially applied** | binder domains stated in STATEMENT_SHEET; the Lean docstring edit (comment-only) was not made (it would move the pin for a comment) |
| F25 pin prefix in statement sheet | minor | **applied** | STATEMENT_SHEET pin corrected to the full `915e21a9f52f6ac6479d04ad8085160a090c76bd` |
| F26 VERIFICATION reproduction inventory | minor | **applied** | contradiction fixed (q = 17 m ≥ 6 and q = 37: not done anywhere, searches only); "reproduced byte-identically (including files copied unchanged) vs regenerated" wording fixed |
| F27 §9 status legend, rank_check wording | minor | **applied** | legend redefined (mixed rows; formula check ≠ rerun); "rank_check.py for the primes 3, 5, 7, 11"; battery totals read from the shipped records |
| F28 numbering/reference inventory | inf | no change | checked clean |
| F29 prior art wording ("new core") | minor | **applied** | §9 and §10 list the standard ingredients separately (cube bound [5], determinant–index [19,14], Gauss sums [7], spectrum [8], lattice method [14,19,20]); NONE-FOUND rows named as such |
| F30 abstract/house format | minor | **partially applied** | "approximately" + calibration subset applied; the italic provenance line stays in PAPER.md and is stripped from the PDF by the house build (checker requires it in PAPER.md); abstract 261 words < 300 |
| F31 move layer history to an appendix | minor | **declined** | §9 verification with the layer map is the house-format structure; the layer records stay in the deposit |

Residual disclosed points after r7 (unchanged): the floating-point completeness assumption of the
enumerations (F1), the two companion papers [3], [4] as earlier sources, and Chandler–Sin–Xiang [9] not read.
Final r7 text: PAPER.md sha `77d20a76…`, paper.pdf `40f50b5b…` (27 pp), paper.tex `6ec5e4a6…`; format gate
0/0, namecheck 0; `records/frozen_revision_r7.txt`.
