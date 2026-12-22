#!/usr/bin/env python3
"""Build the frozen full-remit review prompt for PaperMOvoidC."""
from pathlib import Path
root = Path('/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperMOvoidC')
paper = (root / 'PAPER.md').read_text()
verif = (root / 'VERIFICATION.md').read_text() if (root / 'VERIFICATION.md').exists() else ''
sheet = (root / 'STATEMENT_SHEET.md').read_text()
lean = ''
for f in ('lean/MOvoidC/Cyclic.lean', 'lean/MOvoidC/Arithmetic.lean', 'lean/MOvoidC/Bridge.lean', 'lean/MOvoidC.lean'):
    lean += f'\n\n--- {f} ---\n' + (root / f).read_text()
intro = ("You are reviewing a mathematics paper for a strict, careful referee report. "
         "Read everything below and then write the report only (no preamble).\n\n"
         "This is a full review of the current revision of the paper: the whole text below is the "
         "revision under review.\n\n"
         "THE PAPER (Markdown, house format):\n\n")
what = ("\n\nVERIFICATION RECORD (verbatim):\n\n" + verif +
        "\n\nSTATEMENT SHEET (paper <-> Lean correspondence):\n\n" + sheet +
        "\n\nLEAN SOURCES (pinned commit; read the statements and check what is actually claimed):\n\n" + lean + """

YOUR REMIT — check all of it, and report findings:

(A) Mathematics. Is every numbered statement TRUE as stated, with its hypotheses? Attack the proofs of
Lemma 2.1, Lemma 2.2, Proposition 2.3, Proposition 2.4, Lemma 2.5, Proposition 2.6, Proposition 2.7,
Proposition 3.1, Remark 3.2, Proposition 4.1, Proposition 4.2, Heuristic 4.3, Theorem 5.1, Theorem 5.2,
Theorem 6.1, Proposition 6.2, Proposition 6.3, Theorem 6.4, Corollary 6.5, the tables 1–6 and the
statements of Section 7. Look for missing hypotheses (q prime, q ≡ 1 mod 4, q² ≡ −1 mod 5, q odd),
wrong quantifiers, edge cases, parity and sign slips, unsupported steps, and numbers in the tables or
prose that do not match the formulas (check for instance det(L)² = (q+1)·2^{5q}·q^{N₁} and
det(L₀)² = (q+1)·2^{q(q²+1)/2}·q^{C(q+2,3)}, the multiplicities in Theorem 6.4 and Corollary 6.5, the
N₁ definition and the table values). Check the proof of Theorem 6.1 (the factor (q²+1)/(q+1) and the
2-adic and q-adic valuations), of Theorem 6.4 (the orders of 1 and y) and of Proposition 6.3.

(B) The Lean <-> paper correspondence. Do the Lean declarations say exactly what the paper claims they
say? In particular: `sum_A_mulVec` and `card_of_solution` against the weight statement; `eigen_mult_arith`
against Proposition 2.3; `A_mul_x1` and `coset_solutions` against Proposition 4.1(a); `cube_dist`,
`cube_dist_eq_iff`, `coset_nearest` against Proposition 4.1(b); `thm64_mult`, `cor65_mult`, `thm64_total`
against the multiplicity arithmetic of Theorem 6.4 and Corollary 6.5. Does the abstract frame `CycFrame q`
carry the identities of Proposition 2.3 as fields (is that stated honestly in Sections 1.1–1.2 and 9)?
The Lean statements are the authority for what is proved; the paper must not claim more. Note any
mismatch of domain, hypotheses or conclusion.

(C) Labelling and verification record. Every numbered result must carry an accurate label (Lean,
reproduced computation, cited, prose, heuristic) in the statements, the text, and the status table in
Section 9. Is any label missing or wrong? Does Section 9 claim any layer or number that VERIFICATION.md
or the battery record does not support? Are the independent-check and reproduction claims supported by
what is described?

(D) Numbers and the two-inventory check. Inventory 1: every numbered result against every numbered
cross-reference (all references resolve to a printed statement of that number and kind; no two statements
share a number; no residual numbering of the draft survives). Inventory 2: the records against the paper
(battery counts, reproduction counts, status table, table values). Does any sentence claim more than the
records support?

(E) Prior art. Is Section 10 correctly scoped? Is any novelty claim too strong given the cited sources?
Is the overlap table (Bamberg–Kelly–Law–Penttila, Bamberg–Law–Penttila, Cossidente et al,
Abdukhalikov–Ball–Ho–Popatia, Pantangi–Sin, Sin, Brouwer–van Eijl, Chandler–Sin–Xiang, Wassermann,
Kiermaier–Schmidt–Wassermann, companion papers) accurate, and is the coverage-limits paragraph honest?
The gate marked Lemma 2.1 as EXISTS-FULL and several rows EXISTS-PARTIAL; check that the paper does not
claim them as new.

(F) Consistency and presentation. Abstract against the body (including word count and no citations),
tables against the text, references cited in the text and vice versa, the house format rules (British
spelling, Unicode mathematics in running text, no machine or host names, no version token).

(G) The computational claims. Are the stated reproduction results coherent with the supplement README and
with the text: the enumeration counts (q = 13: m = 3, 4, 5, 7; q = 17: m = 3, 4, 5), the 14 classes and
their invariants, det(L) and S₀ invariant factors, the q = 37 statements, Table 6?

(H) The interpretation gap. Does the paper say plainly what the Lean battery does not establish, and is
the blind re-formalisation / definition-bridge / review apparatus described without overclaiming?

OUTPUT FORMAT. Start with one line: "**Verdict: <accept | minor revision | major revision>**" and one
sentence. Then a numbered list of findings, each: "**F<n> (<major|minor|informational>) — <section>.**
<what is wrong> <why it matters> <the concrete fix>". Be specific and terse; quote the offending
phrase. If you find no issue in a category, say so in one line ("Checked: ...; no issue."). Do not invent
problems; do not praise.
""")
out = intro + paper.rstrip('\n') + what
(root / 'reviews').mkdir(exist_ok=True)
import sys
tag = sys.argv[1] if len(sys.argv) > 1 else 'r1'
(root / f'reviews/prompt_full_{tag}.txt').write_text(out)
print('prompt chars', len(out))
