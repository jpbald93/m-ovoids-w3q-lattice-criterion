#!/bin/bash
set -u
cd ~/movoidc_repro/fresh2/m-ovoids-paper-C-supplement/ext5 || exit 1
L=$HOME/movoidc_repro/logs
echo "long run start $(date -u +%H:%M:%S)" >> $L/long_summary.log
python3 lat5.py basis 13 24 > $L/basis13_fresh.log 2>&1
echo "basis13 exit=$? $(date -u +%H:%M:%S)" >> $L/long_summary.log
python3 lat5.py basis 17 40 > $L/basis17_fresh40.log 2>&1
echo "basis17_40 exit=$? $(date -u +%H:%M:%S)" >> $L/long_summary.log
LATFILE=lat_q17_bkz24.npy python3 lat5.py basis 17 24 > $L/basis17_fresh24.log 2>&1
echo "basis17_24 exit=$? $(date -u +%H:%M:%S)" >> $L/long_summary.log
nohup python3 lat5.py enum 13 7 > $L/enum13_7.log 2>&1 &
echo "enum13_7 pid $!" >> $L/long_summary.log
nohup python3 lat5.py enum 17 5 > $L/enum17_5.log 2>&1 &
echo "enum17_5 pid $!" >> $L/long_summary.log
nohup env LATFILE=lat_q17_bkz24.npy OUTFILE=enum_q17_m5_run2.json python3 lat5.py enum 17 5 > $L/enum17_5_run2.log 2>&1 &
echo "enum17_5_run2 pid $!" >> $L/long_summary.log
wait
echo "long runs done $(date -u +%H:%M:%S)" >> $L/long_summary.log
