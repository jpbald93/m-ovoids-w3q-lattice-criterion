# PaperMOvoidC deposit

*A lattice criterion for m-ovoids of W(3,q): lists for q = 13, 17 under a cyclic group, and a
heuristic count, with a Lean 4 core* (house format of the manuscript of 21 December 2026; pinned
Lean commit `915e21a` (battery at `ee29ea9`); gate 32 rows).

* `PAPER.md`, `paper.pdf`, `paper.tex` — the paper and its LaTeX source.
* `GATE.md`, `SCOUT.md` — the stage-0 prior-art gate on the frozen 32-row claim sheet and its search log.
* `STATEMENT_SHEET.md` — every numbered result and its label (Lean, reproduced computation, cited, prose, heuristic) and its Lean declaration.
* `VERIFICATION.md` — the Lean battery (layers 1–9), layers 10–15, reproduced computations and what was not re-run.
* `REPRO.md`, `records/repro/` — reproduction of the supplement from a fresh unpack, logs and SHA-256.
* `LAYER13_BLIND.md`, `layer13/`, `records/PaperMOvoidCBlind.lean` — the blind restatement (writer: a model that wrote neither the Lean nor the paper; extract, prompt, reply, timing).
* `LAYER14.md`, `LAYER15_CLAIMS.md` — restatement audit and claim-by-claim table from the gate.
* `REVIEW_TRIAGE.md`, `reviews/` — the overlapping reviewer reports (rounds 1–3: Astra 6.2, Opus 5.5, Argon, Fable 5.2; round 4 on the final r6 text: Astra 6.3), prompts and logs, and the disposition of every finding.
* `lean/` — Lean 4 sources at the pinned commit: `MOvoidC/Cyclic.lean`, `MOvoidC/Arithmetic.lean`, `MOvoidC/Bridge.lean`, `MOvoidC.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `gate.sh`, `tests/tamper.sh`, `Check.lean`.
* `checks/` — independent re-implementation `independent_check.py` and its log.
* `records/` — battery report and raw records (`records/battery_ee29ea9/`), reproduction logs.
* `scout/` — the arXiv / OpenAlex query logs and the downloaded prior-art texts.
* `supplement/` — the supplement zip as shipped (`m-ovoids-paper-C-supplement.zip`).
* `NUMBERS.md` — every number in the paper with the command that produced it.

Verify from a fresh unpack:

```
sha256sum -c SHA256SUMS
cd lean && bash gate.sh && bash tests/tamper.sh     # needs Lean 4.25.0 + Mathlib at the pinned rev
cd .. && python3 namecheck.py
python3 scripts/check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf
```
