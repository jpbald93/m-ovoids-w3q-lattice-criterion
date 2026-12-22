#!/bin/bash
# tests/tamper.sh — six planted statement defects for PaperMOvoidC.
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
C=MOvoidC/Cyclic.lean
check "card_of_solution_conclusion" "$C" "(∑ i : Fin (M q), x i) = 10 * (m : ℤ) := by" "(∑ i : Fin (M q), x i) = 9 * (m : ℤ) := by"
check "eigen_mult_conclusion" "$C" "f = 5 * q + 9 ∧ n = 5 * q := by" "f = 5 * q + 8 ∧ n = 5 * q := by"
check "A_mul_x1_conclusion" "$C" "G.A *ᵥ G.x1 α β = fun _ => ((q : ℤ) + 1) := by" "G.A *ᵥ G.x1 α β = fun _ => ((q : ℤ) + 2) := by"
check "coset_solutions_statement" "$C" "G.IsSol m x ↔ G.A *ᵥ (x - (m : ℤ) • G.x1 α β) = 0 := by" "G.IsSol m x ↔ G.A *ᵥ (x - (m : ℤ) • G.x1 α β) = fun _ => 1 := by"
check "cube_dist_conclusion" "$C" "(M q : ℤ) ≤ ∑ i : Fin (M q), (2 * x i - 1) ^ 2 := by" "(M q : ℤ) + 1 ≤ ∑ i : Fin (M q), (2 * x i - 1) ^ 2 := by"
check "thm64_mult_conclusion" "MOvoidC/Arithmetic.lean" "q ≤ f - c - q ^ 2 := by" "2 * q ≤ f - c - q ^ 2 := by"
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
