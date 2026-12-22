# SCOUT — prior-art search for PaperMOvoidC (A lattice criterion for m-ovoids of W(3,q))

Search date 2026-12-22, 16:36–17:05Z. Draft audited: `m-ovoids-paper-C-lattice-criterion.pdf`
(Draft, 21 December 2026, 18 pp; text `C.txt`). Companions: Paper A (`AFM/PaperMOvoidA`,
parity obstruction) and Paper B (`AFM/PaperMOvoidB`, odd-m examples and collineations). The
Paper A/B scout logs are reused where they already answer a query (same objects and same 18
arXiv `m-ovoids` records).

## 0. Dated log of what was run

- 16:36Z arXiv API (`scout/arxiv_search_c.py`, raw log `arxiv_search_c.log`, 28 queries; a
  second pass `scout/arxiv_search_c2.py`, log `arxiv_search_c2.log`, repeats the queries that
  returned HTTP 429 in the first pass): `all:"m-ovoids"` (18 records, full title list below),
  `AND all:"lattice"` (0), `all:"ovoid" AND all:"lattice enumeration"` (0), `all:"ovoids" AND
  all:"closest vector"` (0), `all:"designs" AND all:"lattice enumeration"` (0), `all:"market
  split" AND all:"lattice"` (2), `all:"Smith normal form" AND all:"polar graphs"` (0),
  `AND all:"symplectic"` (1, unrelated), `AND all:"incidence matrix"` (5, none polar),
  `all:"critical group" AND all:"polar graph"` (1: 1706.08175), `all:"invariant factors" AND
  all:"generalized quadrangle"` (0), `all:"Gauss sum" AND all:"ovoid"` (0), `all:"Gauss sums"
  AND all:"quadrangle"` (0), `all:"cyclotomic classes" AND all:"ovoid"` (1: survey 1809.03007),
  `all:"cyclic presentation" AND all:"ovoid"` (1: 2410.04126), `all:"elliptic quadric" AND
  all:"m-ovoid"` (4: 1610.00570, 2111.07350, 2207.01128, 2307.03542), `all:"m-ovoids" AND
  all:"W(3,13)"` (0), `all:"m-ovoids" AND all:"W(3,17)"` (0), plus ten further queries in the
  second pass (hemisystems/lattice, Gauss sums, tight sets/lattice, p-rank/symplectic, modular
  equality, formalization, enumeration, cyclotomic, cyclic group PG(3,q), ovoids W(3,q)).
- 16:36Z OpenAlex API (`scout/oa_search_c.py`, raw log `oa_search_c.log`, 20 queries): lattice
  enumeration m-ovoids, Smith normal form polar graphs, Smith normal form symplectic
  quadrangle, Smith normal form incidence matrices, Gauss sums m-ovoids, cyclotomic classes
  ovoids, elliptic quadrics m-ovoids, closest vector designs, lattice method 0/1 linear
  systems, W(3,13)/W(3,17) m-ovoids, symplectic quadrangle invariant factors, m-ovoids cyclic
  group, Gaussian heuristic coset, p-ranks adjacency matrices srg, Smith normal form
  adjacency symplectic graph, tight sets lattice, ovoids cyclic presentation, modular equality,
  hemisystems lattice.
- 16:38Z Full texts downloaded (`scout/<id>.pdf/.txt`, pdftotext) and searched:
  - **1706.08175** Pantangi–Sin, *Smith and critical groups of polar graphs* (JCTA 2019,
    doi 10.1016/j.jcta.2019.05.008; arXiv:1706.08175v3): Theorem 4 and Table 1 give the Smith
    normal form of the adjacency matrix `A` of every polar graph Γ^s(q,m) (W(2m−1,q)) and
    Tables 2–6 the other families; the critical group is the Laplacian. `A − sI` occurs only
    as a **tool** in the proofs (Lemma 3: `(A−rI)(A−sI)=µJ`; Lemma 8; the dimension argument
    `dim(im(A−sI)) = f+1` on p. 14). **No theorem states the Smith normal form of
    `A − sI = A0 + (q+1)I` (= `S0` in Paper C), nor a determinant of a kernel lattice.**
  - **2111.07350** *A modular equality for m-ovoids of elliptic quadrics* (Theorem 1.1: modular
    equality for m-ovoids of Q⁻(2r+1,q)): elliptic quadrics only; the Lean 4 formalisation is
    listed by OpenAlex (2 Dec 2026, no DOI, not opened); no lattice, no W(3,q) list.
  - **2410.04126** Abdukhalikov–Ball–Ho–Popatia, *Ovoids in the cyclic presentation of PG(3,q)*:
    the (q²+1)-th roots of unity form an elliptic quadric in the cyclic presentation (matches
    the paper's reference [1] for `E_j` being elliptic quadrics); no m-ovoids, no classes.
  - **2508.08702** Wassermann, *Solving the market split problem with lattice enumeration*: the
    method of reducing 0/1 linear systems to a kernel lattice + enumeration and the volume
    heuristic; no m-ovoids, no designs, no coset-nearest-centre remark.
  - **2403.11188** Kiermaier–Schmidt–Wassermann, *Designs in finite classical polar spaces*:
    computer searches for designs in polar spaces; no lattice enumeration of m-ovoids of W(3,q),
    no lists for W(3,13)/W(3,17).
- 16:40Z Mathlib at the pinned commit (v4.25.0 / `8082858424503f02081667120217604d9051f615` on the
  compute host; grep for `m-ovoid`, `generalized quadrangle`, `generalised quadrangle`,
  `closest vector` over `Mathlib/`): no file matched. (The same grep result as the A/B scout.)
- 17:00Z Three general web searches ("lattice enumeration m-ovoids W(3,q) determinant heuristic
  count" and variants): no result.
- Companion scouts `AFM/PaperMOvoidA/SCOUT.md`, `AFM/PaperMOvoidB/SCOUT.md` (2026-12-21):
  twenty arXiv queries and sixteen OpenAlex queries on m-ovoids, six full texts read, DOIs
  recorded (BKLP 2007 10.1016/j.jcta.2007.01.009; BLP 2009 10.1007/s00493-009-2179-x; CEM
  2008 10.1016/j.ffa.2006.04.001; Feng–Li–Tao 2022 10.1007/s11425-021-2060-3; Feng–Wang–Xiang
  2020 10.1016/j.jcta.2020.105279; BKLP 2024/2026 arXiv:2406.03043, doi
  10.1016/j.ejc.2026.104457; Sin 2013 10.1007/s11425-013-4643-8; Brouwer–van Eijl 1992). No
  m-ovoid lattice criterion, determinant, count or W(3,13)/W(3,17) list was found there.

## 1. Verdict rows (one per claim in GATE.md)

See `GATE.md` for the table; summary:

- **Already known / cited (EXISTS-FULL or EXISTS-PARTIAL):** Lemma 2.1 (BKLP 2007 [5],
  intriguing sets); Lemma 2.2's model (Paper B [4, §8.4], cyclic presentation [1]); the
  eigenvalues of A+I (strongly regular graph spectrum of W(3,q), Payne–Thas); Prop 4.1's method
  and the Gaussian heuristic (Wassermann [19], Kiermaier–Schmidt–Wassermann [14]); Prop 4.1(b)
  cube geometry (elementary); Prop 2.6(b) `E_j` elliptic quadrics ([1]); Prop 2.7's
  even-m/(q+1)/2 cases (Paper B Thm 4.2, Prop 8.6); Theorem 5.1's 13 known classes and Theorem
  5.2's m=3 data (Paper B Prop 8.3, 8.5); Theorem 6.4's object `A0 − sI` (Pantangi–Sin [16]
  use it as a tool; their theorems are for `A` and the Laplacian only).
- **NONE-FOUND (the new core):** Prop 2.3's quotient multiplicities; Prop 2.4 (equivalence via
  Γ); Lemma 2.5; Prop 2.6(a) and the `k_j` symmetry; Prop 3.1 (Gauss-sum criterion); Prop 4.1's
  explicit coset `x1`/nearest-centre criterion for m-ovoids; Prop 4.2 (det(L)² formula);
  Heuristic 4.3 applied to m-ovoids; Theorems 5.1/5.2's completeness and new classes
  (14th 5-ovoid, 416 classes of 7-ovoids, no 3-ovoid, q=17 m=5 none, 2-/4-ovoid counts);
  §6.2 invariant factors and Table 4; Thm 6.1 `det(L0)²`; Prop 6.2 (Stickelberger digit-sum
  rank), Prop 6.3, Cor 6.5 (SNF of `T+qI`); Table 5 predictions; §7 tables; transvection q=9;
  §8 record; Appendix A lists.

## 2. Competitor sources read in detail

- **Pantangi–Sin (arXiv:1706.08175v3, JCTA 2019)** — objects: for each polar graph Γ(V) (six
  families: Γ^s(q,m) symplectic, Γ^o, Γ^{o−}, Γ^{o+}, Γ^{ue}, Γ^{uo}) the adjacency matrix `A`
  and Laplacian `L`; theorem: elementary divisors for every prime ℓ. Quantifiers: all prime
  powers q, all m (with dimension restrictions dim V ≥ 4). Their Γ^s(q,2) is W(3,q). Read:
  Theorems 4–5, Tables 1–6 headers, §2 (Lemmas 2–3, 8), §6 start. Exact relation to Paper C:
  Paper C's `S0 = A0 + (q+1)I = A0 − sI` with `s = −(q+1)` the smallest eigenvalue of A0. In
  Pantangi–Sin `(A − rI)(A − sI) = µJ` is a tool; the Smith normal form they state is that of
  `A` (and `L`), not of `A − sI`; their tables list `e_{...}` for eigenvalues `k, r, s` of `A`
  and `t, u` of `L` — no row for `A − sI`. A kernel lattice of `A − sI` is not considered.
- **Wassermann (arXiv:2508.08702)** — reduces 0/1 systems `Ax = b` to the kernel lattice of
  `[A | −b]` (columns of a kernel basis + particular solution), LLL-reduces and enumerates;
  gives Hoelder/volume bounds for enumeration nodes. No designs or polar spaces; the heuristic
  `vol(ball)/det` is the standard Gaussian heuristic, stated in lattice textbooks.
- **Abdukhalikov–Ball–Ho–Popatia (arXiv:2410.04126)** — cyclic presentation PG(3,q): points are
  elements of GF(q⁴) mod GF(q)*; the (q²+1)-th roots of unity form an elliptic quadric. No
  m-ovoids and no cyclotomic classes.
- **Brouwer–van Eijl (J. Algebraic Combin. 1 (1992) 329–346; via reading notes)** — p-ranks of
  `A + cI` for strongly regular graphs; rank of `J − I − A` for the symplectic graph, 2-ranks
  for GQ(q,q²). Ranks only; the notes record no SNF of `A0 + (q+1)I` there.
- **Sin (Sci. China Math. 56 (2013), doi 10.1007/s11425-013-4643-8)** — survey of Smith normal
  forms of incidence matrices of PG(n,q); no `S0` of the symplectic quadrangle (searched
  OpenAlex/arXiv metadata and title-level).
- **Chandler–Sin–Xiang (J. Algebra 318 (2007) 871–892; not read)** — permutation module of
  Sp(4,q) on points in odd characteristic; may bear on the invariant factors of `T + qI`
  (a constituent module); not read (gap).
- **arXiv:2111.07350 + Lean note** — modular equality for m-ovoids of elliptic quadrics; no
  lattice/W(3,q). The OpenAlex "Lean 4 formalization" record (2 Dec 2026, no DOI) was not
  opened; no m-ovoid statements in W(3,q) can follow from an elliptic-quadric equality.
- **arXiv:2410.04126, 2508.08702, 2403.11188** — see §0.

## 3. Published mathematics with citations

- m-ovoids = intriguing sets: Bamberg–Kelly–Law–Penttila, JCTA 114 (2007) 1293–1314,
  doi 10.1016/j.jcta.2007.01.009; Bamberg–Law–Penttila, Combinatorica 29 (2009) 1–17,
  doi 10.1007/s00493-009-2179-x.
- Existence: Cossidente–Culbert–Ebert–Marino, Finite Fields Appl. 14 (2008) 76–84 for
  `m = (q+1)/2`; Bamberg–Law–Penttila for even m; Paper A for the parity obstruction.
- Odd-m examples: Paper B (5-ovoids of W(3,13), 7-ovoid of W(3,17)); Paper A (3-ovoid of W(3,9)).
- Cyclic presentation / elliptic quadrics: Abdukhalikov–Ball–Ho–Popatia (2024/2025).
- Smith groups of polar graphs: Pantangi–Sin (2019); incidence matrices of PG(n,q): Sin (2013),
  Chandler–Sin–Xiang (2007) (not read).
- Lattice enumeration for 0/1 systems: Wassermann (2025), Kiermaier–Schmidt–Wassermann (2024).
- Gauss sums: Berndt–Evans–Williams (1998); Stickelberger's theorem (standard).

## 4. Gaps of this search

- Chandler–Sin–Xiang (2007) not read (paywall; the draft's reading notes also leave it "to be
  read in full before submission"); Sin (2013) and Brouwer–van Eijl (1992) read only at
  title/abstract/notes level. These bear on whether Theorem 6.4 / Cor 6.5 can be read off from
  the modular representation of Sp(4,q) on points — treated as `EXISTS-PARTIAL` open question,
  not as a proof of prior art, because no statement of the form `SNF(A0+(q+1)I)` was seen.
- Paper B [4] and Paper A [3] are unpublished drafts of the author; they are cited as the
  author's own earlier work, not as external prior art.
- No zbMATH/Scopus citation-index search; no GitHub code search for the model (only arXiv /
  OpenAlex / web searches were run; the A/B scout ran the same set); theses/lecture notes only
  via arXiv/OpenAlex.
- Papers [6] (Bamberg–Law–Penttila 2009 full text) and [10] (Cossidente et al.) were not
  re-read; statements quoted from them are those of the draft.
- Two arXiv queries returned HTTP 429 after retries and are recorded as gaps: the second-pass
  `modular equality AND m-ovoids` (already covered by the 2111.07350 reading), and the last
  two cyclic-model queries (covered by `cyclic presentation AND ovoid` and the A/B scout).

## 5. What the paper may claim and what it may not

- May claim as new (subject to gaps): the explicit lattice criterion for the cyclic model
  (Prop 4.1 and 4.2 for this model), the determinant/Smith-normal-form formulas (Thm 6.1,
  6.4, Cor 6.5 and Props 6.2–6.3), the Gauss-sum criterion (Prop 3.1), the structural facts
  2.3–2.7, the complete lists (Thms 5.1–5.2) and the heuristic counts.
- Must cite as known: Lemma 2.1 (BKLP), the model of Section 2 (Paper B [4, §8.4], [1]), the
  eigenvalues of A+I (SRG spectrum), the elliptic-quadric nature of `E_j` ([1]), the method of
  lattice enumeration for 0/1 systems (Wassermann [19], Kiermaier–Schmidt–Wassermann [14]),
  the Gaussian heuristic (standard), the case `m=(q+1)/2` and even m ([6], [10]), the local
  facts `A0 − sI` as a tool ([16]).
- Must not use first-ness language: the draft already says "we did not find ...", "the method
  is not new as a method", "should be asked of a specialist" — keep that wording.
- No claim that Theorems 6.1/6.4 are definitely not in [16]/[9]; say "not found in the
  sources read" (as the draft does).
