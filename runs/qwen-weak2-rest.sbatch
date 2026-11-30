#!/bin/bash
#SBATCH -p u22
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH -o runs/logs/%x-%j.out
# The stages qwen-weak2.sbatch did not run, on the L0 it produced (runs/<doc>/qwen-v11-weak2/rep1; never rerun):
#   1. chain-v5 --fallback-single x3            -> runs/<doc>/qwen-chain-v5-weak2-fallback/rep1..3
#   2. graph path: graph L1 (arch) + L2 (code) x3 -> runs/<doc>/qwen-graph-weak2/rep1..3/{arch,code}
#      The graph stage rewrites the shared runs/<doc>/graph/ from the L0 run: it is backed up first and
#      restored at the end; the weak2 graph is kept in runs/<doc>/qwen-graph-weak2/graph/.
#   3. summary: fallback vs qwen-chain-v5-weak2 and qwen-chain-v5-fallback -> qwen-chain-v5-weak2-fallback/summary.md
# Usage (repo root): mkdir -p runs/logs && sbatch -J cf-weak2-rest runs/qwen-weak2-rest.sbatch N "<doc stem>" ...
set -u
N=$1; shift
module load u22/cuda/12.4
nvidia-smi --query-gpu=name,memory.total --format=csv
ROOT=/home2/akshithkandagatla/AUTOSE-Leaniers
cd $ROOT/harness
export CF_HARNESS_VERSION=v11-weak2
export CF_WEAK_ROUNDS=2

export CF_QWEN_PORT=$((8090 + N))
export CF_QWEN_BASE_URL="http://127.0.0.1:$CF_QWEN_PORT/v1"
bash ../scripts/start_qwen_server.sh > ../runs/qwen_server_weak2rest-$N.log 2>&1 & SRV=$!
restore_graphs() {
  for DOC in "$@"; do
    B="$ROOT/runs/$DOC/graph.bak-weak2rest"
    if [ -d "$B" ]; then
      [ -d "$ROOT/runs/$DOC/graph" ] && { rm -rf "$ROOT/runs/$DOC/qwen-graph-weak2/graph"; mkdir -p "$ROOT/runs/$DOC/qwen-graph-weak2";
                                          mv "$ROOT/runs/$DOC/graph" "$ROOT/runs/$DOC/qwen-graph-weak2/graph"; }
      mv "$B" "$ROOT/runs/$DOC/graph"
    fi
  done
}
trap 'kill $SRV; restore_graphs "$@"' EXIT
for i in $(seq 1 120); do curl -sf localhost:$CF_QWEN_PORT/v1/models >/dev/null && break; sleep 2; done
if grep -qE "failed to initialize CUDA|no usable GPU" ../runs/qwen_server_weak2rest-$N.log; then
  echo "no usable GPU on $(hostname): resubmit with --exclude=$(hostname)"; exit 1; fi

for DOC in "$@"; do
  L0="$ROOT/runs/$DOC/qwen-v11-weak2/rep1"
  [ -f "$L0/specs.json" ] || { echo "no weak2 L0 for $DOC, skipped"; continue; }
  echo "=== fallback chain $DOC  $(date -Is)"
  python -u main.py "../Requirements/$DOC.xml" --until chain --model qwen --repeat 3 --fallback-single \
      --l0-run "$L0" --run-name qwen-chain-v5-weak2-fallback; echo "EXIT fallback $DOC $?"
  echo "=== graph L1 + L2 $DOC  $(date -Is)"
  [ -d "$ROOT/runs/$DOC/graph.bak-weak2rest" ] || cp -a "$ROOT/runs/$DOC/graph" "$ROOT/runs/$DOC/graph.bak-weak2rest"
  python -u main.py "../Requirements/$DOC.xml" --until code --model qwen --repeat 3 \
      --l0-run "$L0" --run-name qwen-graph-weak2; echo "EXIT graph $DOC $?"
done
for DOC in "$@"; do
  RUNS=(); for R in qwen-chain-v5-weak2-fallback qwen-chain-v5-weak2 qwen-chain-v5-fallback; do
    [ -d "$ROOT/runs/$DOC/$R" ] && RUNS+=("runs/$DOC/$R"); done
  (cd $ROOT && python evaluation/summarize_e2e.py "${RUNS[@]}" -o "runs/$DOC/qwen-chain-v5-weak2-fallback/summary.md")
  echo "EXIT summary $DOC $?"
done
echo "=== all done  $(date -Is)"
