# LAYER 15 — claim by claim against the signed prior-art gate

Gate: `GATE.md` (32-row frozen claim sheet, decision REFRAME, signed before the first Lean file;
`SCOUT.md` carries the search record). Revision audited: `PAPER.md` r1 (sha256 in
`records/frozen_revision_r1.txt`). Rows follow the printed statements of the paper.

| printed claim / statement | gate row | gate verdict and source | what the paper may say — and says |
|---|---|---|---|
| Lemma 2.1 (intriguing-set criterion) | C1 | `EXISTS-FULL` — [5] Bamberg–Kelly–Law–Penttila JCTA 2007, doi 10.1016/j.jcta.2007.01.009 (quoted by the paper; Lean form `nP_eq` in [4]) | cited as [5], no priority claim; the label says "cited [5]"; ✓ |
| Lemma 2.2 (model equivalence (T+qI)x = m(q+1)1) | C2 | `EXISTS-PARTIAL` — model [4, §8.4], [1] arXiv:2410.04126; matrix form not found (arXiv `m-ovoids ∧ lattice` 0) | the model is attributed to [4, §8.4] and [1]; the matrix equivalence is stated as new subject to the search gaps; ✓ |
| Proposition 2.3 (spectrum and multiplicities of T) | C3 | `EXISTS-PARTIAL` — eigenvalues of A+I are the SRG spectrum (Payne–Thas [11]); quotient multiplicities elementary, not found | stated with an ordinary proof; no priority claim for the spectrum; ✓ |
| Proposition 2.4 (equivalence via Γ) | C4 | `NONE-FOUND` | stated as new (Sylow + Schur proof); ✓ |
| Lemma 2.5 (\|O ∩ E\| = \|O ∩ E*\|) | C5 | `NONE-FOUND`, the paper itself says "may well be known" | hedged wording kept in Lemma 2.5 and in §10 ("elementary and may well be known"); ✓ |
| Proposition 2.6 (mod-10 classes; elliptic quadrics E_j; k_j symmetry) | C6 | `EXISTS-PARTIAL` — E_j elliptic quadrics in [1] arXiv:2410.04126; (a) and k_j symmetry not found | [1] cited for the quadrics; (a) and symmetry claimed on the gate's NONE-FOUND basis; ✓ |
| Proposition 2.7 (no Γ-fix for odd m ≠ (q+1)/2) | C7 | `EXISTS-PARTIAL` — uses [4, Thm 4.2, Prop 8.6] for the involution / C cases; the Γ conclusion not found | [4] cited in the proof; ✓ |
| Proposition 3.1 (Gauss-sum criterion) | C8 | `EXISTS-PARTIAL` — Gauss sums and Stickelberger standard [7]; the criterion not found | [7] cited for the standard inputs, the criterion derived; ✓ |
| Remark 3.2 (non-pure Gauss sums; q=13 order 4) | C9 | `NONE-FOUND` (own numerical value) | given as remark + numerical check; ✓ |
| Proposition 4.1 (coset, nearest to centre, sphere) | C10 | `EXISTS-PARTIAL` — method: [19] arXiv:2508.08702, [14] arXiv:2403.11188; cube geometry elementary; the m-ovoid criterion not found | §8 and §10 say the method is Wassermann's ([19], [14]); the m-ovoid criterion is claimed; Lean (a),(b); ✓ |
| Proposition 4.2 (det(L)² via invariant factors; H-invariant remark) | C11 | `NONE-FOUND` | stated as new; ✓ |
| Heuristic 4.3 (Gaussian count) | C12 | `EXISTS-PARTIAL` — volume/det heuristic standard ([19] §1–2) | labelled heuristic; no priority claim for the heuristic itself; ✓ |
| Theorem 1.1 / 5.1 / Table 1 (q = 13 order 17 lists) | C13, C15, C30 | `EXISTS-PARTIAL` — 13 of 14 classes and no 3-ovoid by order 17 in [4, Prop. 8.3]; completeness, 14th class, 416 7-ovoid classes, C-invariant list, 22 2-ovoids `NONE-FOUND` | §5 attributes the 13 classes to [4, Prop. 8.3] and names the 14th class; the complete lists are claimed with "computer-assisted; reproduced computation"; the supersession of [4]'s "at least 13" is stated; ✓ |
| Theorem 1.2 / 5.2 / Table 2 (q = 17 order 29) | C14 | `EXISTS-PARTIAL` — no 3-ovoid with order 29 and the 7-ovoid in [4, Prop. 8.5]; m = 5 was open there; 2-/4-ovoid counts new (`NONE-FOUND`) | [4] cited; the text says m = 5 was open in [4] and is settled here; ✓ |
| §5 remarks (invariants h₀,h₁; k_j; disjoint from 2-ovoid) | C15, C30 | `NONE-FOUND` | reproduced computation; ✓ |
| §6.1 Table 3 calibration | C16 | `NONE-FOUND` | reproduced computation; ✓ |
| §6.2 Table 4 (invariant factors, eight primes) | C17 | `NONE-FOUND` ([16] tables are for A and L, not T+qI) | reproduced computation; ✓ |
| Theorem 6.1 (det(L₀)²) | C18 | `NONE-FOUND`; the paper says ask a specialist ([16], [18], [9] not fully read) | claimed with the hedged specialist sentence kept in §6.3 and §10; ✓ |
| §6.3 remarks (S₀ − uJ, q = p^e, q = 9 κ = 328, P₀(9,3)) | C19 | `NONE-FOUND` | prose + computation; ✓ |
| Proposition 6.2 (rank mod q = N₁+1, N₁) | C20 | `EXISTS-PARTIAL` — Stickelberger [7, Ch. 11]; the rank computation not found | [7] cited; ✓ |
| Proposition 6.3 (rank mod 2 = 5q+1; det(L)²) | C21 | `NONE-FOUND` | claimed; ✓ |
| Theorem 6.4 (SNF of S₀) | C22 | `EXISTS-PARTIAL` — [16] arXiv:1706.08175 (JCTA 2019, doi 10.1016/j.jcta.2019.05.008) studies A and the Laplacian; A−sI is a tool (Lemma 3, Lemma 8) with no statement for A−sI; [18] survey | §6.3 says [16] was looked at briefly, "we do not know whether the statement for S₀ can be read off"; ✓ |
| Corollary 6.5 (SNF of T+qI) | C23 | `NONE-FOUND` | claimed with the same hedge; ✓ |
| Table 5 and §6.3 predictions | C24 | `NONE-FOUND` (heuristic) | labelled heuristic; ✓ |
| §6.2 q = 37 narrative | C25 | `NONE-FOUND` (own computation; pt.c from [4]) | reproduced computation / heuristic; ✓ |
| §7 Table 6 (other groups for q = 13) | C26 | `EXISTS-PARTIAL` — order-21 m=3,5 none in [4, Prop. 8.3]; transvection none in [4, Thm 1.3]; group 3² in [4, Thm 1.4(b)]; rest `NONE-FOUND` | the cited cells are attributed in the text and in the table caption; ✓ |
| §7 transvection for q = 9 | C27 | `EXISTS-PARTIAL` — [4, Prop. 9.4]; model, rank, det own | [4] cited; ✓ |
| §8 record and literature paragraph | C28, C29 | `NONE-FOUND` / `EXISTS-PARTIAL` (the hedged paragraph agrees with the search) | the hedge "the search was limited" is kept; ✓ |
| §9 verification record (gate, reproduction, battery, layers) | — (meta) | — | records in `VERIFICATION.md`, `REPRO.md`, `records/`; ✓ |
| §10 prior art table and "what is new" | C29, C31 | `EXISTS-PARTIAL` for the method [19],[14] and the model [4],[1]; the new statements are the gate's `NONE-FOUND` rows (C4, C5, C6(a), C8, C9, C10, C11, C13–C15, C17–C19, C20–C21, C23–C25) | the "what is new" paragraph names exactly these; Lemma 2.1, the model, the 13 classes, the method and the Gauss-sum inputs are attributed; no first-ness language; ✓ |
| Paper B supersession sentence (in §10 and §5) | C32 | consistency check with [4, Prop. 8.3, Prop. 8.5(c)] | says only that the two statements are superseded; ✓ |

**What the paper may not say, and does not.** No claim that Theorems 6.1/6.4 are definitely not in
[16]/[9]/[18] (the hedged "we do not know whether… / not found in the sources read" is kept); no
priority for the lattice-enumeration method or the Gaussian heuristic; no priority for the SRG
spectrum, Gauss sums or Stickelberger; no first-ness for Lemma 2.1 or the model.

**Coverage limits of the gate** (carried from `GATE.md` and §10): [9] not read; [18], [8] at
metadata/notes level; [16] in arXiv version only; [6], [10] not re-read; no zbMATH/Scopus,
GitHub code search or theses search beyond arXiv/OpenAlex; the Lean formalisation record of
arXiv:2111.07350 not opened (it concerns elliptic quadrics and cannot cover W(3,q)).

## Revision r2 note

After the Round-1 reviews the "what is new" paragraph was narrowed: Lemma 2.5 and Proposition
2.7 are no longer listed as new (2.7 is a corollary of [4]; 2.5 is elementary and "may well be
known"); Proposition 3.1(a) and the determinant-index argument of Proposition 4.2 are called
standard with the application claimed; Theorem 6.4/Corollary 6.5/Theorem 6.1 are hedged at the
point of claim by the [9] gap and [16]'s tool status; and the search-query coverage for the
cyclotomic/Gauss-sum literature is stated. No claim was added. Revision audited: r2
(`records/frozen_revision_r2.txt`).
