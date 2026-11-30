#!/bin/bash
#SBATCH -p u22
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH -o runs/logs/%x-%j.out
# Weak-spec repair WITH grounding (CF_WEAK_ROUNDS=2 + CF_WEAK_GROUND=1), measured end to end. Same as
# qwen-weak2.sbatch except: a weak-spec repair that adds constants the requirement does not state (P8,
# harness/grounding.py) is sent back once; if the accepted spec still adds some, L0 keeps the spec from
# before the weak finding (weak, not invented; recorded as `ground_fallback` in specs.json).
#   1. L0, 1 run, seed 42, --on-l0-fail loop   -> runs/<doc>/qwen-v11-weak2g/rep1   (new folder)
#   2. chain-v5 strict x3 on that L0           -> runs/<doc>/qwen-chain-v5-weak2g
#   3. summary against qwen-chain-v5-weak2 and qwen-chain-v5
# Compare (repo root):
#   python evaluation/p8_headline.py --l0 qwen-v11-weak2 --chain qwen-chain-v5-weak2 \
#                                    --l0 qwen-v11-weak2g --chain qwen-chain-v5-weak2g
#   python evaluation/p8_grounding.py --run-name qwen-v11-weak2g
# L0 runs once per arm, so differences include L0 sampling noise (P9).
# Usage (repo root): sbatch -J cf-weak2g-N runs/qwen-weak2g.sbatch N "<doc stem>" ...   (port 8090+N)
# Before submitting: `cd framework && lake build` and the lean_docs index (see qwen-weak2.sbatch).
set -u
N=$1; shift
module load u22/cuda/12.4
nvidia-smi --query-gpu=name,memory.total --format=csv
ROOT=/home2/akshithkandagatla/AUTOSE-Leaniers
cd $ROOT/harness
export CF_HARNESS_VERSION=v11-weak2g
export CF_WEAK_ROUNDS=2
export CF_WEAK_GROUND=1

export CF_QWEN_PORT=$((8090 + N))
export CF_QWEN_BASE_URL="http://127.0.0.1:$CF_QWEN_PORT/v1"
bash ../scripts/start_qwen_server.sh > ../runs/qwen_server_weak2g-$N.log 2>&1 & SRV=$!
trap "kill $SRV" EXIT
for i in $(seq 1 120); do curl -sf localhost:$CF_QWEN_PORT/v1/models >/dev/null && break; sleep 2; done
# A node whose GPU fails to initialise runs the model on the CPU (~10x slower): stop instead.
if grep -qE "failed to initialize CUDA|no usable GPU" ../runs/qwen_server_weak2g-$N.log; then
  echo "no usable GPU on $(hostname): resubmit with --exclude=$(hostname)"; exit 1; fi

python -c "import lean_docs; n = len(lean_docs.index()); print('lean doc entries:', n); raise SystemExit(n == 0)" \
  || { echo "no Lean doc index (framework/.lake/cf_core_docs.json): build it first, see the header"; exit 1; }

for DOC in "$@"; do
  echo "=== L0 + chain $DOC  $(date -Is)"
  L0="runs/$DOC/qwen-v11-weak2g/rep1"
  if [ ! -f "$ROOT/$L0/specs.json" ]; then
    python -u main.py "../Requirements/$DOC.xml" --until check --model qwen --repeat 1 --on-l0-fail loop \
        --run-name qwen-v11-weak2g
    echo "EXIT L0 $DOC $?"
  fi
  python -u main.py "../Requirements/$DOC.xml" --until chain --model qwen --repeat 3 \
      --l0-run "$ROOT/$L0" --run-name qwen-chain-v5-weak2g; echo "EXIT chain $DOC $?"
done
for DOC in "$@"; do
  RUNS=(); for R in qwen-chain-v5-weak2g qwen-chain-v5-weak2 qwen-chain-v5; do
    [ -d "$ROOT/runs/$DOC/$R" ] && RUNS+=("runs/$DOC/$R"); done
  (cd $ROOT && python evaluation/summarize_e2e.py "${RUNS[@]}" -o "runs/$DOC/qwen-chain-v5-weak2g/summary.md")
  echo "EXIT summary $DOC $?"
done
echo "=== all done  $(date -Is)"
