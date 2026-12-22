#!/bin/bash
set -u
cd ~/movoidc_repro/fresh3/m-ovoids-paper-C-supplement/ext5 || exit 1
L=$HOME/movoidc_repro/logs
python3 lat5.py basis 13 24 > $L/basis_regen_13.log 2>&1
echo "fresh basis 13 exit=$? $(date -u +%H:%M:%S)" >> $L/basis_regen.log
python3 lat5.py basis 17 40 > $L/basis_regen_17_40.log 2>&1
echo "fresh basis 17_40 exit=$? $(date -u +%H:%M:%S)" >> $L/basis_regen.log
LATFILE=lat_q17_bkz24.npy python3 lat5.py basis 17 24 > $L/basis_regen_17_24.log 2>&1
echo "fresh basis 17_24 exit=$? $(date -u +%H:%M:%S)" >> $L/basis_regen.log
python3 - <<PY >> $L/basis_regen.log 2>&1
import numpy as np
for f in ("lat_q13.npy","lat_q17.npy","lat_q17_bkz24.npy"):
    a=np.load(f); b=np.load(str.replace("~/movoidc_repro","$HOME/movoidc_repro")+"/fresh3/m-ovoids-paper-C-supplement/ext5/"+f) if False else None
PY
echo DONE >> $L/basis_regen.log
