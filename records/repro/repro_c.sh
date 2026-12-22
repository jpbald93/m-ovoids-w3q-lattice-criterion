#!/bin/bash
set -u
cd ~/movoidc_repro/fresh/m-ovoids-paper-C-supplement/ext5 || exit 1
L=$HOME/movoidc_repro/logs; mkdir -p "$L"
if [ ! -d "$HOME/movoidc_repro/orig/ext5" ]; then mkdir -p "$HOME/movoidc_repro/orig"; cp -r . "$HOME/movoidc_repro/orig/ext5"; fi
run() { name=$1; shift; echo "=== $name: $* start $(date -u +%H:%M:%S)" >> "$L/summary.log"; "$@" > "$L/$name.log" 2>&1; echo "$name exit=$? end $(date -u +%H:%M:%S)" >> "$L/summary.log"; }
run checks python3 checks.py
run enum13_3 python3 lat5.py enum 13 3
run enum13_4 python3 lat5.py enum 13 4
run post13_4 python3 post.py 13 4
run enum13_5 python3 lat5.py enum 13 5
run post13_5 python3 post.py 13 5
run export13_5 python3 export.py 13 5
gcc -O2 -o verify verify.c > "$L/gcc.log" 2>&1
: > "$L/verify_reps.log"
for n in $(seq 1 14); do ./verify 13 5 rep_q13_m5_$n.pts >> "$L/verify_reps.log" 2>&1 || echo "FAIL rep $n" >> "$L/verify_reps.log"; done
echo "=== verify_reps done $(date -u +%H:%M:%S)" >> "$L/summary.log"
run invariants13_5 python3 invariants.py 13 5
run detL python3 detL.py 13 17
run detL3 python3 detL3.py 13 17 37 53 73 97
run local_snf python3 local_snf.py 3^1 5^1 7^1 3^2 11^1 13^1
run full_det python3 full_det.py 3^1 5^1 7^1
run stickelberger python3 stickelberger_check.py
run snf_proof_check python3 snf_proof_check.py 3 5 7
run rank_check python3 rank_check.py 3 5 7 11
run rank_check_model python3 rank_check_model.py 13 17
run latmodel_j5 python3 latmodel.py cyc_q13_j5.txt 2
run count13 python3 lat5.py count 13
run count17 python3 lat5.py count 17
echo "ALL DONE $(date -u +%H:%M:%S)" >> "$L/summary.log"
