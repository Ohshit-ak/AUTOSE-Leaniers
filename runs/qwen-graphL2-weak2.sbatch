#!/bin/bash
#SBATCH -p u22
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH -o runs/logs/%x-%j.out
# Graph L2 only (--until code) on the graph L1 already in runs/<doc>/qwen-graph-weak2/rep1..3/arch, after the
# coder prompt fix (per-operation context, code_lean.op_prompt_context). L1 is not rerun (arch/ exists).
#   -> runs/<doc>/qwen-graph-weak2/rep1..3/code   (kept: code-v1-crashed/ = whole Arch.lean prompt;
#      code-v2-noautoprove/ = per-op prompt, model proofs only; code/ = + harness PO3 tactics, op_auto_prove)
# main.py rebuilds the shared runs/<doc>/graph/ on every L1/L2 run: backed up and restored as in qwen-weak2-rest.sbatch.
# Usage (repo root): sbatch -J cf-graphL2 runs/qwen-graphL2-weak2.sbatch N "<doc stem>" ...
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
bash ../scripts/start_qwen_server.sh > ../runs/qwen_server_graphL2-$N.log 2>&1 & SRV=$!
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
if grep -qE "failed to initialize CUDA|no usable GPU" ../runs/qwen_server_graphL2-$N.log; then
  echo "no usable GPU on $(hostname): resubmit with --exclude=$(hostname)"; exit 1; fi

for DOC in "$@"; do
  L0="$ROOT/runs/$DOC/qwen-v11-weak2/rep1"
  [ -d "$ROOT/runs/$DOC/qwen-graph-weak2/rep1/arch" ] || { echo "no graph L1 for $DOC, skipped"; continue; }
  echo "=== graph L2 $DOC  $(date -Is)"
  [ -d "$ROOT/runs/$DOC/graph.bak-weak2rest" ] || cp -a "$ROOT/runs/$DOC/graph" "$ROOT/runs/$DOC/graph.bak-weak2rest"
  python -u main.py "../Requirements/$DOC.xml" --until code --model qwen --repeat 3 \
      --l0-run "$L0" --run-name qwen-graph-weak2; echo "EXIT graphL2 $DOC $?"
done
echo "=== all done  $(date -Is)"
