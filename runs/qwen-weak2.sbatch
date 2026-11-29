#!/bin/bash
#SBATCH -p u22
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH -o runs/logs/%x-%j.out
# Weak-spec repair loop with the copy witness as feedback (CF_WEAK_ROUNDS=2), measured end to end.
#   1. L0 (v11 code + CF_WEAK_ROUNDS=2: a copy-satisfiable spec is sent back twice with the witness
#      in the spec's own names and "state how o.<field> depends on the input", then accepted and
#      kept as weak), 1 run, seed 42, --on-l0-fail loop      -> runs/<doc>/qwen-v11-weak2/rep1
#      (a NEW folder: runs/<doc>/qwen-v11/rep1 is the frozen L0 every chain run reads; never overwrite it)
#   2. chain-v5 strict x3 on that L0                        -> runs/<doc>/qwen-chain-v5-weak2
#   3. summary against qwen-chain-v5 (same chain code on the v11 L0, which had 1 weak round)
# Compare: weak specs per SRS (L0) and "end to end, non-trivial or copy-ok spec (headline)" / "verified
# against a weak spec" (chain). Differences from the v11 L0: CF_WEAK_ROUNDS (1 -> 2), the weak feedback text,
# and the copy-ok rule (main verb), which decides which weak specs get feedback at all (on the v11 specs: 3 more
# skip it, 7 more get it). The L0 prompt hash does not cover the feedback text: identify the run by the commit
# (run meta: git hash) and by CF_HARNESS_VERSION=v11-weak2. L0 runs once per arm, so a difference in weak
# counts between qwen-v11 and qwen-v11-weak2 includes L0 sampling noise (P9).
# Also check after the run that fewer weak specs did not cost invented constants:
#   python evaluation/p8_grounding.py --run-name qwen-v11-weak2   (vs --run-name qwen-v11)
# Usage (from the repo root; the -o path is relative):  mkdir -p runs/logs && sbatch -J cf-weak2-N runs/qwen-weak2.sbatch N "<doc stem>" ["<doc stem>" ...]
# N selects the server port (8090+N), so two jobs on one node do not share a server.
# Time: L0 v10.1 took ~5.3 h and one chain pass (x3) ~6 h of model time for all 18 SRS, so ~12 h + the
# extra weak round: split the 16 SRS that reach L1 over 3 jobs (24 h limit each).
# Before submitting: `cd framework && lake build`, then once:
#   cd harness && python -c "import lean_docs, lean_runner; lean_docs.index(); lean_runner.core_names()"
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
bash ../scripts/start_qwen_server.sh > ../runs/qwen_server_weak2-$N.log 2>&1 & SRV=$!
trap "kill $SRV" EXIT
for i in $(seq 1 120); do curl -sf localhost:$CF_QWEN_PORT/v1/models >/dev/null && break; sleep 2; done
# A node whose GPU fails to initialise runs the model on the CPU (~10x slower): stop instead.
if grep -qE "failed to initialize CUDA|no usable GPU" ../runs/qwen_server_weak2-$N.log; then
  echo "no usable GPU on $(hostname): resubmit with --exclude=$(hostname)"; exit 1; fi

python -c "import lean_docs; n = len(lean_docs.index()); print('lean doc entries:', n); raise SystemExit(n == 0)" \
  || { echo "no Lean doc index (framework/.lake/cf_core_docs.json): build it first, see the header"; exit 1; }

for DOC in "$@"; do
  echo "=== L0 + chain $DOC  $(date -Is)"
  L0="runs/$DOC/qwen-v11-weak2/rep1"
  if [ ! -f "$ROOT/$L0/specs.json" ]; then
    python -u main.py "../Requirements/$DOC.xml" --until check --model qwen --repeat 1 --on-l0-fail loop \
        --run-name qwen-v11-weak2
    echo "EXIT L0 $DOC $?"
  fi
  python -u main.py "../Requirements/$DOC.xml" --until chain --model qwen --repeat 3 \
      --l0-run "$ROOT/$L0" --run-name qwen-chain-v5-weak2; echo "EXIT chain $DOC $?"
done
for DOC in "$@"; do
  RUNS=(); for R in qwen-chain-v5-weak2 qwen-chain-v5; do
    [ -d "$ROOT/runs/$DOC/$R" ] && RUNS+=("runs/$DOC/$R"); done
  (cd $ROOT && python evaluation/summarize_e2e.py "${RUNS[@]}" -o "runs/$DOC/qwen-chain-v5-weak2/summary.md")
  echo "EXIT summary $DOC $?"
done
echo "=== all done  $(date -Is)"
