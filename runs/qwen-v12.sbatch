#!/bin/bash
#SBATCH -p u22
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
# v12: the 19 November harness changes (N2 in docs/issues.tex), all switched on, on a list of SRS:
#   CF_CEX_FEEDBACK=1 (P1 counterexamples in the L2 repair prompt), CF_PO3_TACTICS=2 (P1 extra PO3
#   tactics), CF_WEAK_ROUNDS=2 (L0 weak-spec feedback twice), P10 trace proof + graph rebuild.
#   1. L0 v12 x3 (seeds 42-44, P9)                       -> runs/<doc>/qwen-v12/rep1..3
#   2. chain strict, repetition k on ITS OWN L0 rep k (P9: the spread now includes L0)
#                                                        -> runs/<doc>/qwen-chain-v12/rep1..3
#   3. ablation: chain x3 on the FROZEN v11 L0 (what the L1/L2 switches do alone; compare with
#      qwen-chain-v5), plus graph L1 x3 on the same L0 (--with-graph, P10)
#                                                        -> runs/<doc>/qwen-chain-v12-on-v11{,-graphL1}
#   4. --fallback-single, rep k on L0 rep k               -> runs/<doc>/qwen-chain-v12-fallback/rep1..3
#   5. summaries (mean (min-max)) against chain-v5.
# Usage:  sbatch -J cf-v12-N -o runs/qwen-v12-N.log runs/qwen-v12.sbatch N "<doc stem>" ["<doc stem>" ...]
# N selects the server port (8090+N), so two jobs on one node do not share a server.
# Before submitting: `cd framework && lake build`; framework/.lake/cf_core_docs.json must exist
# (see runs/qwen-v11.sbatch).
set -u
N=$1; shift
module load u22/cuda/12.4
nvidia-smi --query-gpu=name,memory.total --format=csv
ROOT=/home2/akshithkandagatla/AUTOSE-Leaniers
cd $ROOT/harness
export CF_HARNESS_VERSION=v12
export CF_CEX_FEEDBACK=1 CF_PO3_TACTICS=2 CF_WEAK_ROUNDS=2

export CF_QWEN_PORT=$((8090 + N))
export CF_QWEN_BASE_URL="http://127.0.0.1:$CF_QWEN_PORT/v1"
bash ../scripts/start_qwen_server.sh > ../runs/qwen_server_v12-$N.log 2>&1 & SRV=$!
trap "kill $SRV" EXIT
for i in $(seq 1 120); do curl -sf localhost:$CF_QWEN_PORT/v1/models >/dev/null && break; sleep 2; done
if grep -qE "failed to initialize CUDA|no usable GPU" ../runs/qwen_server_v12-$N.log; then
  echo "no usable GPU on $(hostname): resubmit with --exclude=$(hostname)"; exit 1; fi
python -c "import lean_docs; n = len(lean_docs.index()); print('lean doc entries:', n); raise SystemExit(n == 0)" \
  || { echo "no Lean doc index (framework/.lake/cf_core_docs.json): build it first"; exit 1; }

# chain_per_l0 <run name> [extra args]: repetition k (seed 41+k) reads L0 qwen-v12/rep<k>; each is run
# as a single repetition under a temporary name and moved to <run name>/rep<k>.
chain_per_l0() {
  local NAME=$1; shift
  for K in 1 2 3; do
    [ -f "$ROOT/runs/$DOC/$NAME/rep$K/l1l2.json" ] && continue
    [ -f "$ROOT/runs/$DOC/qwen-v12/rep$K/specs.json" ] || { echo "no L0 rep$K for $DOC"; continue; }
    CF_SEED=$((41 + K)) python -u main.py "../Requirements/$DOC.xml" --until chain --model qwen --repeat 1 \
        --l0-run "$ROOT/runs/$DOC/qwen-v12/rep$K" --run-name "$NAME.tmp$K" "$@"
    echo "EXIT $NAME rep$K $DOC $?"
    mkdir -p "$ROOT/runs/$DOC/$NAME"
    rm -rf "$ROOT/runs/$DOC/$NAME/rep$K"
    mv "$ROOT/runs/$DOC/$NAME.tmp$K/rep1" "$ROOT/runs/$DOC/$NAME/rep$K" && rm -rf "$ROOT/runs/$DOC/$NAME.tmp$K"
  done
}

# Most important first, so a timeout loses the fallback, not the headline numbers.
for DOC in "$@"; do
  echo "=== L0 + strict $DOC  $(date -Is)"
  if [ ! -f "$ROOT/runs/$DOC/qwen-v12/rep3/specs.json" ]; then
    CF_SEED=42 python -u main.py "../Requirements/$DOC.xml" --until check --model qwen --repeat 3 --on-l0-fail loop
    echo "EXIT L0 $DOC $?"
  fi
  chain_per_l0 qwen-chain-v12
done
for DOC in "$@"; do
  echo "=== ablation + graph L1 $DOC  $(date -Is)"
  CF_SEED=42 python -u main.py "../Requirements/$DOC.xml" --until chain --model qwen --repeat 3 \
      --l0-run "$ROOT/runs/$DOC/qwen-v11/rep1" --run-name qwen-chain-v12-on-v11 --with-graph
  echo "EXIT chain-ablation $DOC $?"
done
for DOC in "$@"; do
  echo "=== fallback $DOC  $(date -Is)"
  chain_per_l0 qwen-chain-v12-fallback --fallback-single
done
for DOC in "$@"; do
  RUNS=(); for R in qwen-chain-v12 qwen-chain-v12-on-v11 qwen-chain-v12-fallback qwen-chain-v5 qwen-chain-v5-fallback; do
    [ -d "$ROOT/runs/$DOC/$R" ] && RUNS+=("runs/$DOC/$R"); done
  (cd $ROOT && python evaluation/summarize_e2e.py "${RUNS[@]}" -o "runs/$DOC/qwen-chain-v12/summary.md")
  echo "EXIT summary $DOC $?"
done
echo "=== all done  $(date -Is)"
