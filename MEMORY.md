# MEMORY.md — Project State & Decisions

A running log of where ContractForge stands, why things are the way they are,
and what comes next. Update it whenever you finish a piece of work or make a
decision someone else would need to know.

## Status (2026-11-30, weak2 run)

**2026-11-30: `CF_WEAK_ROUNDS=2` evaluated with the model** (`runs/qwen-weak2.sbatch`, jobs 107581–107583, ~7 h each,
logs `runs/logs/cf-weak2-{1,2,3}-1075*.out`; L0 rep1 seed 42 → `qwen-v11-weak2/rep1`, chain-v5 strict ×3 →
`qwen-chain-v5-weak2`, summary vs `qwen-chain-v5` in `qwen-chain-v5-weak2/summary.md`; 16 SRS; all EXIT lines 0;
outputs not committed). Results, sums over 16 SRS (baseline reproduces exactly):
- Weak accepted L0 specs **215 / 517 (42 %) → 182 / 518 (35 %)** (checked: 232 → 207).
- Chain strict: **headline 201.3 → 229.7** (+28.4); verified against a weak spec 189.0 → 156.3; all end to end
  390.3 → 386.0 (so the gain is mostly specs moving out of the weak row, not more verified code). Biggest gains:
  gemini 10.7 → 22.0, tcs 19.0 → 25.7, peppol 12.0 → 15.7; qheadache 3.0 → 1.0. No fallback-single chain was run,
  so there is no weak2 counterpart to 208.0.
- **P8 grounding got worse: 125 / 517 (24 %) → 142 / 518 (27 %) specs with invented constants** (231 → 266 constants).
  The cause is the repair itself: of the 59 specs weak in v11 and strong in weak2, 8 were ungrounded before and **23
  after** (14 % → 39 %); strong-in-both barely moved (78 → 80). Typical: invented status strings (`"acknowledged"`,
  `"default"`), unstated thresholds (tcs `1.2.2/S4`: 10, 5, 2). The "state how `o.<f>` depends on the input"
  feedback often makes the model invent a value instead of the real dependency, so part of the +28.4 is code
  verified against invented values. L0 ran once per arm: per-SRS differences include sampling noise (32 specs went
  strong → weak).
- **Headline × P8** (`evaluation/p8_headline.py` → `docs/analysis/p8_headline_weak2.md`): headline 201.3 = 133.3
  grounded + 68.0 ungrounded (34 %); weak2 229.7 = 155.0 + 74.7 (33 %). So of the +28.4, **+21.7 is grounded and
  +6.7 ungrounded**; the ungrounded share does not grow. The 59 repaired (weak → strong) specs give 42.0 headline:
  27.0 from the 36 grounded, 15.0 from the 23 that invented a constant.
- **CF_WEAK_GROUND (default on, uncommitted)**: P8 moved into `harness/grounding.py` (evaluation/p8_grounding.py
  re-exports it; same numbers). In `spec_checks.loop_checks`, a spec accepted after a weak finding that has
  constants the pre-repair spec did not have is sent back once (`invented_problem`); if the final spec still adds
  some, `run_spec` keeps the pre-repair spec (weak, grounded; `ground_fallback` in specs.json). Recorded in
  main.SWITCHES. Run: `runs/qwen-weak2g.sbatch` on **gamma j and video search only** (user's choice): job 108467
  (gamma j; it was started with 5 SRS and is cancelled after gamma j's chain), job 108488 (video search) →
  `qwen-v11-weak2g/rep1`, `qwen-chain-v5-weak2g`. Leftovers of the cancelled 16-SRS split (job 108468):
  complete qheadache weak2g L0 + chain, partial microcare L0, not part of the comparison (the 1-second gemini start of 108467 was deleted).
  **Result (2 SRS, `docs/analysis/p8_headline_weak2g.md`; L0 once per arm, so noisy):** headline weak2 41.7 →
  weak2g 34.3 (v11: 40.7); grounded part 23.7 → 23.0, **ungrounded part 18.0 → 11.3** (43 % → 33 %); ungrounded L0
  specs 29 → 23 (v11: 24); weak gamma j 13 → 17, video search 5 → 4. The fallback fired only twice (gamma j CI-1,
  CI-2: invented message strings); the rest came from the one feedback round. Reading: the grounding check removes
  the invented part of the weak2 gain and keeps the grounded part; on these 2 SRS weak2g ≈ v11 in headline but
  not better. Not yet run on the other 14 SRS (user chose these two).
- **Graph L2 with harness PO3 tactics (job 108446, `rep*/code/`):** gamma j ProductSys 15/22 ops proved in each
  repetition (before 0–1), 2 of 9 components (CreditCard, Category) complete; video search ResultSys 3/6, 2/5, 6/9
  ops, ElapseMicroSys 0/1 (unsatisfiable). **Still every group rejected:** a group needs all components, each
  component all its ops. The remaining op failures are model code (Lean 3 syntax `rw h`, `{ … }` blocks,
  unknown lemmas) whose implementation the tactics cannot prove. ~34 min per gamma j repetition (was ~18).
- Git: the unpushed v12 commit 1d336b5 was rebased onto origin/main as 74e1eea (old state: branch
  `backup/main-1d336b5`); with it the MR-E3 test passes, so the "pre-existing failure" below is fixed on local main.
- **Rest of the pipeline on the weak2 L0, gamma j + video search only** (job 107899, `runs/qwen-weak2-rest.sbatch`,
  1 h 48 min on a 2080 Ti; the job backs up and restores the shared `runs/<doc>/graph/`, weak2 graph kept in
  `qwen-graph-weak2/graph/`). Fallback chain ×3 (`qwen-chain-v5-weak2-fallback`): gamma j headline 36.3 (strict
  weak2 36.0, old fallback 34.0), end to end 48.3; video search headline 4.7 (strict weak2 5.7, old fallback 5.7).
  Fallback adds ~nothing on these two. Graph L1 ×3 (`qwen-graph-weak2/rep*/arch`): gamma j 1 group (ProductSys)
  accepted-degraded (2–7 ops degraded; v12 on v11 L0: 9–14); video search ElapseMicroSys accepted, ResultSys
  accepted / accepted-degraded. **Graph L2 (`--until code`) does not work with Qwen:** the coder prompt contains the
  whole Arch.lean (gamma j 437 KB → ~130k tokens, video search ResultSys ~27k) and llama-server's context is
  16384, so the request is refused (verdict `crashed: BadRequestError … exceeds the available context size`; the
  job still exits 0). The one group that fit (ElapseMicroSys) failed on the **model's** proof (`unfold <pre>`
  after `intro`), not a harness bug; and its contract REQ-1#3 is unsatisfiable (pre `True`, post needs output
  ≤ 5,000,000 and (= input ∨ input = 0)), so it can never pass.
- **Graph L2 fixes (2026-11-30, uncommitted):** (1) per-operation coder prompt `code_lean.op_prompt_context`
  (0.5–1.7 KB instead of up to 434 KB; Lean still checks against the whole Arch.lean); (2) prompt hint about
  `unfold <pre>` after `intro`; (3) **harness PO3 tactics for graph L2** (`coding_agent.op_auto_prove` /
  `op_po3_proof`, the `auto_prove` hook of generate_verified; unfolds only that op's pre/post/impl, all
  alternatives in one Lean run). Graph L2 never had the chain's harness tactics (`chain_coder.po3_proofs`).
  Rerun with (1)+(2) only (job 108222, `runs/qwen-graphL2-weak2.sbatch`, → `rep*/code-v2-noautoprove/`): prompts
  fit, but **every group rejected, 1 of 40 attempted ops proved**, all on model proofs (`split` on a conjunction, `simp`
  made no progress, unknown lemma names). Offline, (3) proves **31 of those 39 failed ops** with the model's own
  implementations (all compiled); left: gamma j Account 3.1.3/S1 ×3, Password 5.3/R5 ×1, ElapseMicro ×3
  (unsatisfiable), Result REQ-1#2 ×2. Note run_component_coder stops a component at its first failing op, so
  later ops were never attempted. Rerun with (3): job 108446 → `rep*/code/`.
- Cluster: per-user QOS `medium` caps at 4 GPUs / 40 CPUs / 125 GB, so at most 3 weak2-sized jobs (32 GB) run at once;
  `ihub` / `plafnet2` / `rrc` were all draining or full. L0 with 2 weak rounds ran at ~1–1.3 min per requirement.

## Status (2026-11-30)

**2026-11-30 (branch `weak-spec-headline`, no model run):** weak vs legitimately simple specs.
(1) `spec_checks.copy_ok` now decides by the **main verb** (first word after the modal, skipping "be able to",
"allow X to"; copy verbs = `COPY_VERBS` + "capture"; no coordinated compute verb, no condition/number/bound). On the
235 copy-satisfiable v11 specs (215 accepted) it tags 8 copy-ok (old verb rule: 12; 7 dropped were not copies,
3 added). Widening the verbs does not find many more: most weak specs really are under-specified. P8 sheet has new
columns `weak_r1`/`weak_r2` (under-specified | simple; `n/a` on strong rows), `kappa.py --weak` estimates over 215.
(2) `CF_WEAK_ROUNDS` default **2** (was 1); feedback shows the witness in the spec's own names and asks "State how
`o.<f>` depends on the input"; `spec_agent` weak fallback re-checks until the rounds are used up. Not evaluated with
the model: job `runs/qwen-weak2.sbatch` (new folders `qwen-v11-weak2`, `qwen-chain-v5-weak2`).
(3) Headline = "end to end, non-trivial or copy-ok spec": **201.3 strict / 208.0 fallback** (model wrote code
67.0 / 73.7); "verified against a weak spec" is its own row (189.0 / 192.7). See `results.md`. `metrics.py` on the
unmerged `metrics-impl` branch has its own headline and is not changed.
Pre-existing test failure on `main`: `test_mr_e3_the_strength_row_does_not_depend_on_which_repetition_has_a_chain`.

## Status (2026-11-29)

**2026-11-29 (branch `metrics-impl`, no model run):** `evaluation/metrics.py` built: the headline numbers of the **latest runs
only** (L0 v11, chain-v5 strict, chain-v5 fallback, and the re-verification after the PO3 merge). Older runs (chain-v3/v4, L0
v1–v10.1, the v10.1 ablation, the graph path, the CEX experiment) are left out on purpose. It reuses `summarize_e2e.metrics` /
`failures` and `funnel.doc_row`, so the counts are the published ones. Run (from the repo root, harness venv, because it imports
`summarize_e2e`): `python evaluation/metrics.py [--runs runs] [--out-dir docs/analysis]` → `docs/analysis/metrics.md` and
`metrics.json`; stored runs only (no model, no Lean, no GPU) and deterministic.
How it counts: each seed's total over the 16 projects, then mean (min–max) over the 3 seeds. A difference between strict and
fallback is **real** only if the seed ranges do not overlap (the rule of `compare_runs.py`); otherwise it is noise, and per
project only the real ones are listed. L0 v11 is a single run per project, so it has no spread.
**Result:** verified end to end, strict 390.33 (388–393) against fallback 400.67 (398–403), **real**, +10.3 (75.5 % against
77.5 % of 517 specs); non-trivial 193.33 against 200.00 (real, +6.7); model wrote code 64.00 against 70.67 (real, +6.7; these
are the corrected figures, the 63.0 / 69.6 in `results.md` were wrong); weak specs 215 in both. Two-component splits and every
L2 failure class (po3 101 against 105, syntax, unknown-field, type-error, unknown-name) are noise; the L1 "fell back to single"
classes exist only in fallback by construction. Only 3 of 16 projects differ beyond the spread: gemini +2.0, tcs +2.3,
eirene sys 15 +3.0. L0 v11: 718 entries, 609 compile, 517 pass L0.5 (64 flagged, 137 failed).
**Re-verification after PO3** (framework fingerprint `12206ab9a4d4b124` for both settings): strict **1,171 of 1,171** stored
verified results confirmed, fallback **1,202 of 1,202**, 0 regressions. The strict reports were made for this
(`runs/<doc>/qwen-chain-v5/reverify-after-po3/`); the fallback ones date from 2026-11-28.
Tests: `harness/tests/test_metrics.py`, 25 tests (synthetic runs for the sums, the spread and the real-or-noise rule; the
re-verification section; the CLI; and a class that recomputes the published totals, 390.33 / 400.67 / 193.33 / 200.0 and
718 → 609 → 517, from the real runs). Run with `python -m unittest tests.test_metrics`.
Next: a second benchmark (`benchmark/bank_ledger/`), then Lean → Python. Still open on the graph branch: the L2 context fix
(`run_op_coder` puts the whole `Arch.lean`, about 143,000 tokens, in the prompt; the model window is 16,384).

## Status (2026-11-28)

**2026-11-28 (PR #3 `fix/po3-tactics-skeleton` + merged `fix/n1-p1-p2-l05`):** P1 PO3 + L0.5 improvements across `framework/ContractForge/Tactics.lean` (`discharge_po3_list` + List/Option lemmas, `lake build` clean), `harness/agents/chain_coder.py` (`CF_CEX_FEEDBACK=1` and `CF_PO3_TACTICS=2` on by default, fast closers + `Option` splits + 1-field extensionality in `po3_proofs`, counterexample retention in `strategy_hint`), `harness/skeleton.py` (`_neq_val`/`_neq_all`/`_default_expr` for `↔`, guarded `=` splitting, `List.filter`/`List.map` refinements, safe disjunctive equalities, `isNone`/`isEmpty`/non-empty list handling, pending substitution), `harness/spec_checks.py` (`CF_REALIZABILITY=1` on by default), `harness/validate.py` (hard L0.5 `fail` on `unrealizable_inputs`), and `harness/config.py` (optional `QWEN_API_KEY`).
- **Stored strict PO3 benchmark (`runs/*/qwen-chain-v5`, 303 failures / 162 distinct → `docs/analysis/po3_experiments.md`):** resolved **77 / 303 (25.4%, 40 / 162 distinct)** (`proved_tactics` 18 → 43, `proved_skeleton` 21 → 59); **0 / 20** regressions on historical passes; `python -m unittest tests.test_v11_fixes -v` **28 / 28 OK**.
- **L0.5 realizability (`validate.review`, `CF_REALIZABILITY=1`):** caught **21 / 48 (43.8%)** distinct `unsatisfiable-spec` entries from `docs/analysis/po3_triage.json`.
- **Live 1-SRS chain run (`0000 - cctns`, `qwen/qwen-2.5-72b-instruct` via OpenRouter):** **L1 13 / 13**, **end-to-end 10 / 13 (76.9%)** (up from `8 / 13` without PR #3 fixes, and above `9.67 / 13` `qwen-chain-v5` strict mean).
- **Strict suite impact (Lean-only on 522.0 components/rep):** PO3 failures `101.0` → **`75.3`**, total L2 failures `113.3` → **`87.7`** (`85.9%` PO3), components proved `408.7` (`78.3%`) → **`434.3` (`83.2%`)**.
- **Next:** merge PR #3, then run GPU / live model L0 + L1/L2 re-run (`--until spec` → `--until chain`) with `CF_WEAK_ROUNDS=2` so L0.5 realizability and L2 PO3 fixes apply together.

**2026-11-28 (branch `reverify-impl`, no model run):** `harness/reverify.py` built: it re-checks the stored chain-path
results from scratch (Lean only, no model). For every spec whose file claims `system_ok` it checks (1) no loophole
(`sorry`/`admit`/`native_decide`/`axiom` outside comments; exactly one `def Spec` and one `theorem system_ok`), (2) the
L0 section of `l1l2/<id>.lean` equals the spec in the L0 run's `specs.json`, (3) the final claim equals
`chain_pipeline.system_theorem(contracts)` and the PO1/PO2/PO3 statements have the harness's form, (4) the file
compiles again with `#print axioms system_ok` appended and only `propext`, `Classical.choice`, `Quot.sound` appear. It
then compares with the stored `full_check`: `confirmed`, `regression`, `unexpected-pass`, `still-failing`,
`not-claimed` (no `system_ok`: L1 or L2 failed), `missing-file`. Text after the final claim or a second `def Spec` is
flagged on purpose.
Run (from `harness/`): `python reverify.py "../runs/<doc>/qwen-chain-v5-fallback" --jobs 8` (a run folder with `rep*/`, or one
rep folder; `--l0-run` if `chain_meta.json` has no `l0_run`; `--only ID…`; `--out DIR`). Output per run folder:
`reverify/reverify.json` and `reverify.md` (one record per spec, totals, Lean version, a fingerprint of
`framework/ContractForge/*.lean`, git commit). Exit status 0 / 1 (regression or missing file) / 2 (nothing readable).
**Result on the best published setting** (`qwen-chain-v5-fallback`, 16 SRS × 3 seeds, 1,551 specs): **1,202 stored as
verified, 1,202 confirmed, 0 regressions**, 349 not claimed; per-seed mean 400.7 = the published headline. Lean 4.29.1,
framework fingerprint `0f79b534ec9b93a4`, about 1–2 s per file (23 min of Lean time, about 4 min wall-clock with 8 jobs).
Reports: `runs/<doc>/qwen-chain-v5-fallback/reverify/`, `runs/2009 - video search/qwen-chain-v5/rep1/reverify/` (first
smoke test), log `runs/reverify-fallback-all.log`. The strict run (`qwen-chain-v5`) and the older chain-v3/v4 runs were
not re-verified at scale.
**Re-checked after merging PR #3 (branch `main-plus-po3`, merge commit `45a0f40`, new `Tactics.lean`; no model run):** all 16
projects of `qwen-chain-v5-fallback` again, **1,202 of 1,202 stored results still confirmed, 0 regressions**, 349 not claimed
(per-seed mean 400.7). The framework fingerprint changed from `0f79b534ec9b93a4` to `12206ab9a4d4b124` (so the library really was
different), Lean 4.29.1, git `45a0f40` (clean). `lake build` was rerun first; the 41 `test_reverify` tests and Vivek's 28
`test_v11_fixes` tests also pass on the merged branch. Reports: `runs/<doc>/qwen-chain-v5-fallback/reverify-after-po3/` (the
pre-merge ones stay in `reverify/`). This checks that old proofs still hold under the new proof scripts; it does not measure
whether PR #3 verifies more specs in a new run.
Tests: `harness/tests/test_reverify.py`, 41 tests (37 text-only, 4 with real Lean: a real result is confirmed, and an
added `sorry`, a wrong program and a changed spec are caught). Run with `python -m unittest tests.test_reverify`; the
pytest `conftest.py` needs `hypothesis`, which `~/venvs/contractforge-py310` does not have.
**Limits:** chain path only (the graph path has no L2 output to re-verify yet); the same Lean binary does the re-check,
so this shows reproducibility, not an independent proof checker; it says nothing about whether a spec matches its
requirement. Re-run it after any change to `framework/` (the fingerprint in the report shows what changed).
Next: a second benchmark, then Lean → Python (`evaluation/metrics.py` done 2026-11-29).

## Status (2026-11-19, later)

**v12 GPU run started** (commit 1d336b5, `runs/qwen-v12.sbatch`, logs `runs/qwen-v12-{0..6}.log`): all 18 SRS with
`CF_CEX_FEEDBACK=1 CF_PO3_TACTICS=2 CF_WEAK_ROUNDS=2`: L0 ×3 (`qwen-v12/rep1..3`), chain rep k on L0 rep k
(`qwen-chain-v12`, P9), chain ×3 + graph L1 on frozen v11 L0 (`qwen-chain-v12-on-v11{,-graphL1}`), fallback per L0
(`qwen-chain-v12-fallback`); summary in `qwen-chain-v12/summary.md`. Test suite: 1452 pass (fixed MR-E3: strength
mean printed as int). **Bad GPU nodes:** gnode011, gnode042, gnode066 (CUDA init fails; gnode011 seen 2026-11-30), gnode069 (jobs die at 0 s): exclude them.

## Status (2026-11-19)

**2026-11-19 (no model run, uncommitted):** P1 PO3 triage done (`evaluation/po3_triage.py`, job 92324 →
`docs/analysis/po3_triage.md/.json`): 618 failures / 214 distinct = **80 wrong-code, 77 unsatisfiable-spec, 55 tactics
(12 proved by `CF_PO3_TACTICS=2`), 2 unevaluable**. Only 16 SRS have data (peering, get real 0.2: 0 accepted specs).
Also P3–P6, P8 (grounding, gold, 60-spec rater CSV, raters blank) and P11 (strength payoff) analyses in
`docs/analysis/`. Harness switches added, default off, **not yet run with a model**: `CF_CEX_FEEDBACK=1`
(`harness/counterexample.py`), `CF_PO3_TACTICS=2`, `CF_WEAK_ROUNDS=n`; P10 trace proof unfolds L0 helpers
(fixes the free-variables error), graph rebuilt on every L1 run, `--with-graph`; run meta records `CF_*` switches.
**Corrections:** the H1 "63.0 / 69.6" figure was wrong (CI-1 was already `harness_only`); 64.0 / 70.7 is right, now fixed in results.md.
gamma j strength scores look broken (N1). `docs/issues.tex` is updated but `issues.pdf` is not rebuilt (no LaTeX on the node).
**Gotcha:** `evaluation/*` scripts that `os.chdir(harness/)` must resolve CLI paths first (fixed in po3_triage.py
after the first triage job crashed writing its output).
Next: commit, run tests, then GPU: chain-v5 with `CF_CEX_FEEDBACK=1 CF_PO3_TACTICS=2` ×3, `CF_WEAK_ROUNDS=2`,
graph L1, L0 ×3 (P9); fill P8 rater columns (humans only).

## Status (2026-11-18)

**2026-11-18 (no model run):** harness defects H1–H7 from the property-based/metamorphic suite fixed (see
`docs/issues.tex`, section "Fixed on 18 November"); parser P7 change; P6 funnel (`evaluation/funnel.py`);
"model wrote code" unchanged by H1 (64.0 / 70.7, see 2026-11-19); per-SRS `summary.md` regenerated (H2). All open issues: `docs/issues.tex`.
GPU follow-up (P9 L0 ×3 paired, CF_SKELETON=0 ablation, counterexample feedback, graph L1, escalation) not run yet.


| Part | State |
|------|-------|
| `framework/` (Lean library) | Done for v0. Builds with `lake build`; `Test.lean` smoke test passes. |
| `harness/config.py` | Done. Models, keys, retries, timeouts, API retry count (`CF_API_RETRIES`). |
| `harness/llm.py` | Done. DeepSeek / Groq / Gemma / local Qwen. Retries transient API errors (429, 5xx, network) with exponential backoff (10s → max 120s). |
| `harness/lean_runner.py` | Done. `sorry` detection fixed 2026-10-31 (see *v7*). |
| Repo-root Lake workspace | Added 2026-10-31 (committed in c77afe4): `lakefile.lean` (`require contractforge from "framework"`), `lean-toolchain`, `lake-manifest.json`, so editors resolve `import ContractForge` for files under `runs/`. |
| `harness/req_parser.py` | Done (2026-10-28). SRS XML → requirements JSON, deterministic, no LLM. Tests in `harness/tests/`. |
| `harness/agents/spec_agent.py` (L0) | **v11** (2026-11-13; run with Qwen on 18 SRS 2026-11-14). v10.1 kept as the frozen baseline. Builds prompts from parser JSON (`spec_prompts`, `run_spec_from_json`). |
| `harness/agents/` L1 (`architect_agent.py`, `arch_tools.py`) | **Done, L1-v1 (2026-11-04)**, branch `l1-graph-contracts`. Pipeline mode (default) and agent mode; graph and `--no-graph`. Run with Qwen 2026-11-06 on gamma j, 3 seeds (`runs/qwen-L1-v1.sbatch`; PO2 proved in no run). Not rerun since graph v2 and degrading. See *L1*. |
| `harness/req_graph.py` | Graph version 2 (2026-11-12, see *Graph v2*). Deterministic, no LLM; spaCy `en_core_web_sm` 3.8. The committed `runs/0000 - gamma j/graph/` is still version 1: rebuild with `--until graph`. |
| `harness/arch_lean.py` | Done (L1-v1). All L1 Lean the harness writes (message type, SystemSpec, contracts, statements, auto-proofs). |
| `framework/ContractForge/Chain.lean` | Done (L1-v1). `compat_seq`, `chain3_sound`; existing definitions unchanged. |
| `framework/ContractForge/Tactics.lean` | `discharge_po1`, `discharge_po2`, `discharge_po3` added 2026-11-12 (`discharge_po` unchanged). Run `lake build` in `framework/` after pulling. |
| `harness/agents/coding_agent.py` (L2) | Merged from `feat/l2-coding-agent` (PR #1): `code` stage in `main.py`, `code_lean.py`, tests. Not run through `main.py` yet. |
| `harness/main.py` | Single entry point. Stages `parse` → `spec` → `check` (L0) → `graph` → `arch` (L1); `--until graph/arch` read the frozen L0 run and never rerun L0. `code` (L2) reads the accepted L1 architectures. Auto-starts the Qwen server. |
| `harness/agents/chain_architect.py`, `chain_coder.py` (per-spec L1/L2) | **chain-v5 (2026-11-13), run with Qwen 2026-11-14 on all 18 SRS** (3 seeds, strict + fallback + ablation on L0 v10.1; see *v11 / chain-v5 → Qwen results* and `results.md`). chain-v3 and chain-v4 were run on 2026-11-13. The model writes definitions only; the harness states and proves PO1/PO2/PO3. v2 was run end to end 2026-11-06 (see *L1/L2 end-to-end*). |
| `harness/chain_checks.py`, `chain_failures.py`, `po.py`, `skeleton.py` | Done (chain-v3; chain-v4: routing by intermediate result, constant-result check, PO1 repair, weak-spec flag; chain-v5: `Mid` carrying, not-decomposable mode, spec-directed L2 skeleton; see *chain-v4*, *v11*). Static checks + strength record + PO diagnosis; failure classes; PO code shared by both L1/L2 paths. |
| `harness/chain_pipeline.py`, `main.py --until chain` | Done (chain-v3). The chain path is a `main.py` stage with `--repeat`; `e2e_l1l2.py` is a thin CLI over the same code (shards). Job files: `runs/qwen-chain-v3.sbatch`, `runs/qwen-chain-v4.sbatch`, `runs/qwen-v11.sbatch` (L0 v11 + chain-v5; all run). |
| `harness/reverify.py` | **Done (2026-11-28).** Re-checks stored chain-path results with fresh Lean, no model; 1,202 of 1,202 stored results of `qwen-chain-v5-fallback` confirmed, before and after merging PR #3. Tests: `tests/test_reverify.py`. See *Status (2026-11-28)*. |
| `benchmark/gammaj/` | `GammaJ_L0.lean`: hand-written gold L0 (25 specs `Spec_<id>` (16 data dictionary, 3 cart, 4 use case, 1 business rule, 1 security), all with `_sat` witnesses, ambiguities marked), compiles. `Domain.lean`: **DRAFT, needs human review**, extracted from it (`Product`, `CartLine`, `Cart`, `Account`, `Order`, `qtyOf`, `itemCount`, `totalCost`; adds `deriving DecidableEq, Repr`). |
| `evaluation/compare_runs.py` | Done (v10; arch mode L1-v1). Compares two runs over repetitions, mean (min–max), verdict only beyond the spread. L1 folders get the arch report (now with `accepted-degraded` and degraded operations). |
| `evaluation/summarize_e2e.py` | Rewritten 2026-11-12. Chain runs: results by mode, failure classes for L1 and L2, the cause of every "one of two components" spec, mean (min–max) over `rep*/`. Works on the v2 runs too. 2026-11-18 (H2): rows are the union over repetitions; "strength of chain architectures" is averaged only over repetitions that have chains ("in k of 3 repetitions"), never filled with 0. |
| `evaluation/funnel.py` | Added 2026-11-18 (P6). L0 → end-to-end funnel with all L0 entries as denominator, per SRS → `docs/analysis/funnel.md`. |
| `evaluation/metrics.py` | **Added 2026-11-29.** Headline numbers of the latest runs only (L0 v11, chain-v5 strict / fallback, reverify after PO3), with the real-or-noise rule, → `docs/analysis/metrics.md` and `metrics.json`. Tests: `tests/test_metrics.py`. See *Status (2026-11-29)*. |
| `evaluation/po3_triage.py` | Added 2026-11-19 (P1). Stored PO3 failures → wrong-code / unsatisfiable-spec / tactics / unevaluable, Lean only (`harness/counterexample.py`). CPU job `runs/po3-triage.sbatch`. |
| `evaluation/analyze_p3_p4_p5_p6.py`, `p8_grounding.py`, `p8_gold_compare.py`, `kappa.py`, `strength_score.py` | Added 2026-11-19. P3–P6, P8, P11 analyses over stored runs → `docs/analysis/`. `strength_score.py` gamma j output is suspect (N1). |
| `framework/ContractForge/Strings.lean` | Done (v10), frozen. String-format helpers over `List Char`. |
| `requirements.txt` | Created 2026-11-12 (`pip install -r requirements.txt`). |

## L0 results so far (input: `Requirements/0000 - gamma j.xml`)

The parser yields 75 entries: 35 requirements, 20 data constraints, 20 use cases (219 statements dropped, each with its reason).

| Model | Entries | Lean-checked | Result | Where | Notes |
|-------|---------|--------------|--------|-------|-------|
| Qwen 2.5 7B (local) | 75 | **No** (`--skip-lean`) | **0/75 compile** (checked by hand 2026-10-30) | removed from the tree 2026-10-31 (still in 2373f8e) | Old prompt, no repair loop. Errors: Lean 3 syntax (`λ x,`, `begin…end`, `refl`), redefining `Contract` with one type parameter (→ "Function expected at `Contract Nat`"), `Spec x y` applied as a function, unsolved goals. |
| Qwen 2.5 7B on ada, prompt v1 | 75 | Yes | **30/75 (40%)**: requirements 20/35, data constraints 1/20, use cases 9/20 | `runs/0000 - gamma j/qwen-baseline/` | 2026-10-30 hardened prompt, old repair loop. 28/30 passes on attempt 1; repairs almost never helped. |
| Qwen 2.5 7B on ada, prompt v2 + new repair loop | 75 | Yes | **55/75 (73%)**: requirements 29/35, data constraints 10/20, use cases 16/20 | `runs/0000 - gamma j/qwen-v2/` | 2026-10-31. 42 pass on attempt 1, 13 after repair. 32 newly pass, 7 regress vs v1. ~18 min, peak 43% GPU memory. Remaining errors: invented API (`List.nodup`, `String.last`, `String.toInt`, `Char.isAlphabetic`), example values that make the spec false, fields missing from `Input`, `!`/`exists` syntax. 9/45 non-data passes have `pre := True`. |
| Qwen 2.5 7B on ada, v3: staged repair + L0.5 | 75 | Yes + L0.5 | **58/75 compile; L0.5: 37 pass, 21 flagged, 17 fail** (v2 under the same checks: 55 compile, 38 pass) | `runs/0000 - gamma j/qwen-v3/` | 2026-10-31. Name errors 8→2, syntax 4→2; 10 newly compile, 7 regress (single run each, so partly noise). 2 entries crashed: request > 8192-token context (bigger prompt + repair history). Money fields still parsed from strings: the data-field template says `raw : String`, which conflicts with the "money → Nat cents" rule. |
| Qwen 2.5 7B on ada, v4: fixes to v3 | 75 | Yes + L0.5 | **65/75 compile** (requirements 29/35, data 17/20, use cases 19/20); **L0.5: 45 pass, 20 flagged, 10 fail** | `runs/0000 - gamma j/qwen/` (+ `l05_report.md`, `review.json`) | 2026-10-31. Server context 16384 (no more overflow crashes); numeric data fields use `value : Nat` (money in cents); harness witness search found example values 9 times; use cases with preconditions must not have `pre := True`. 10 newly compile, 3 regress. Remaining: 4 type errors, 3 invented names/fields, 2 vacuous `post`, 1 proof. 15 flags are `pre := True` (mostly performance requirements, which really have no precondition). |
| Qwen 2.5 7B on ada, `qwen-v5/` and `run-02/` | 75 | Yes + L0.5 | same as v4 (65/75; 45/20/10) | `runs/0000 - gamma j/qwen-v5/`, `run-02/` | **Not v5.** Same Lean files as v4 and no `compiles`/`rejects_bad_example` fields, so they came from the v4 code (seed 42 makes reruns deterministic). |
| Qwen 2.5 7B on ada, v6: v5 code (negative check, empty-reply retry) | 75 | Yes + L0.5 + negative check | **64/75 compile, 60/75 checked** (requirements 30/35, data 17/20, use cases 17/20 by compile); **L0.5: 42 pass, 18 flagged, 15 fail**; **`rejects_bad_example` null for all 75** | `runs/0000 - gamma j/qwen-v6/` | 2026-10-31, job 50923 on gnode007 (1080 Ti), 24 min of model time vs 15 for v4, 2.29 attempts per entry vs 1.92. 4 newly pass (1.4/I3, 1.4/S3, CI-1, sales-person login), 9 regress (5.3/R1, 5.3/R5, 5.5/R2, 5.5/R5, customer login, add-to-cart, remove-user, change-user-properties, remove-plug-ins). The negative check never gave a verdict, so it added cost without catching anything. Cause (diagnostic on 8 entries, `runs/negdiag/`): Qwen keeps `IN`/`OUT` as literal names and binds them with `let IN := {…}` inside the proof, so `negative._bad_values` (which only accepts `Spec.post {…} {…}` inline) finds no values and every reply counts as `bad_example`. |
| Qwen 2.5 7B on ada, v7: harness fixes (single Lean block, best attempt returned, `sorry` detection, contradiction checks, self-containing-structure rules) | 75 | Yes + L0.5 + negative check | **64/75 compile, 57/75 checked** (requirements 30/35, data 17/20, use cases 17/20; same as v6); **L0.5: 42 pass, 15 flagged, 18 fail** (v6: 42/18/15); `rejects_bad_example` still null for all 75 | `runs/0000 - gamma j/qwen-v7/` | 2026-10-31, job 51118 (1080 Ti), 28 min of model time (v6 24), 2.60 attempts per entry (v6 2.29). No duplicate `Input`/`Output`/`Spec` declarations any more. Compile: 6 newly compile (3.2.3/S1, 5.3/R5, 5.5/R5, DD-shipping-date, add-to-cart, change-user-properties), 6 regress (1.4/I3, 3.3.3/S3, 3.5.3/S2, DD-item-name, checkout, sales-person login). 11 newly pass L0.5, 11 no longer pass. **All 7 L0.5 failures that aren't compile errors are false alarms** (3.1.3/S2, 3.2.3/S2, 3.4.3/S1, 5.3/R1, 5.5/R2, add-user, remove-plug-ins), and so are all 4 in v6: a vacuity-check bug, see *Gotchas*. With that fixed, about 64/75 would pass every check (v6 about 64 too), and every remaining failure is a compile error. The false alarms are also fed back into the repair loop, which probably explains part of the extra attempts and some regressions. Of the 11 that don't compile, 3 are logins that use `i.accounts` without declaring an `accounts` field in `Input` (3.1.3/S3, customer login, sales-person login), 3 use APIs that don't exist (`Function.sum`, `String.substring`, `List.nth`), 3 are type errors (`LE (Nat × Nat)`, `HAppend` with a proof-dependent `Option.get` plus `//` comments, `String.split ','` compared with a list), 2 reference fields that were never declared, and 1 is a `decide` failure on `String.all`. |
| Qwen 2.5 7B on ada, v8: vacuity fix, negative-check parsing, fixups, hints, prompt | 75 | Yes + L0.5 + negative check | **68/75 compile, 58/75 checked** (requirements 30/35, data 19/20, use cases 19/20); **L0.5: 56 pass, 11 flagged, 8 fail** (v7 re-reviewed with v8 checks: 53/11/11); **`rejects_bad_example`: 47 true, 1 false, 27 null** (v7: 75 null) | `runs/0000 - gamma j/qwen-v8/` | 2026-10-31, job 51236 (1080 Ti), 32 min of model time, 2.47 attempts per entry. 9 newly compile (3.1.3/S3, 3.3.3/S3, 3.5.3/S2, DD-item-name, DD-credit-card-expiry-date, DD-location, customer login, checkout, sales-person login: the accounts hint and `s.all` fixup worked), 5 regress (1.4/S4 recursion/termination, 3.1.3/S2 `Input.signedIn`, 5.3/R5 `a.failedAttempts` again, DD-shipping-date, register-customer `decide`). The only L0.5 fail that compiles is 3.5.3/S2, and it's a real one (`post` accepts an empty result list). **New problem: the negative check blocks correct data specs.** DD-item-name, DD-city and DD-order-no are right, but Qwen's "forbidden" example is valid (`"a"` for max 50 alpha, a 9-char alphanumeric for "9 characters"), so they end up unchecked. CI-2 and both logins are blocked by real catches or near-catches. 2 use cases fail `check_example_inputs` (different pre/post records). |
| Qwen 2.5 7B on ada, v9: search/filter/sort prompt section + template, parser keeps filter/sort/limit sentences and drops scope/overview prose, `Nat ≥ 0` rejected, per-mutant vacuity check | 74 | Yes + L0.5 + negative check | **67/74 compile, 59/74 checked**; **L0.5: 53 pass, 13 flagged, 8 fail** (v8: 56/11/8); **`rejects_bad_example`: 48 true, 26 null** | `runs/0000 - gamma j/qwen-v9/` (+ `comparison.md` vs v8) | 2026-11-02, 30.5 min of model time, 2.38 attempts per entry. Parser now drops `1.4/I3` (scope section). Mixed result: 6 improve (1.4/S4, 3.1.3/S2, 5.3/R5, register-customer now compile and pass), 11 regress, mostly ✅ → ⚠️ (`pre` is `True`, or no field types to vary) plus 4 new compile failures (3.3.3/S2, DD-credit-card-expiry-date, DD-location, update-product-attributes). Net is within run-to-run noise on gamma j; the v9 changes target search-style requirements (see video search below). |
| Qwen 2.5 7B on ada, **v8 code ×3** (baseline, seeds 42–44, `qwen-v8x3`) | 75 | Yes + L0.5 + negative check | mean (min–max): **67.3 (67–68) compile, 57.3 (56–58) checked**; **L0.5 53.3 (51–56) pass, 13.3 (11–16) flag, 8.3 (8–9) fail**; 2.58 attempts | `runs/0000 - gamma j/qwen-v8x3/rep1..3` | 2026-11-02. Run from a worktree at 6fedcde, llama-server restarted per seed. The spread between reps (5 L0.5 passes) is larger than most single-run deltas we reported before. |
| Qwen 2.5 7B, **v10 ×3** (seeds 42–44, prompt hash `a4ace6f72b38`) | 74 | Yes + L0.5 + negative check | **65 (65–65) compile, 62 (60–63) checked**; **L0.5 60 (57–63) / 4 (2–6) / 10 (9–11)**; 2.17 attempts | `runs/0000 - gamma j/qwen-v10/` (+ `comparison.md` vs v8x3) | 2026-11-02, ~27 min per rep. Compiles **worse** than v8 beyond the spread: `3.3.3/S2` failed 5/5 attempts in every rep on `i.items.sum (fun …)`, because fix 3 removed the `Function.sum`/`Function.map` usage advice and "Function expected" always blamed `Spec`. Fixed in v10.1. |
| Qwen 2.5 7B, **v10.1 ×3** (= v10 + function-misuse hints; L0 frozen here) | 74 | Yes + L0.5 + negative check | **67 (66–68) compile, 63.3 (59–67) checked**; **L0.5 61 (57–63) pass, 4.3 (3–5) flag, 8.7 (6–12) fail**; 2.16 attempts | `runs/0000 - gamma j/qwen-v10.1/` (`comparison.md` vs v8x3, `comparison-vs-v10.md`) | 2026-11-02. vs v8x3: compiles within noise, L0.5 pass +7.7 and flag −9 **better**, fail within noise, attempts −0.42 better. **Caveat:** most of the pass/flag change is fix 9 (no `pre is True` flag when the requirement states no precondition): 9–12 of v8's flags per rep were that flag. Scored the same way, pass rates are about equal (~64 vs 61). `3.3.3/S2` compiles 3/3. Always failing in every version: `5.5/R1`, `DD-shipping-date`; `DD-credit-card-expiry-date`, `DD-location`, `UC-customer-checkout-an-order` fail in 2/3. |
| Gemma (`gemma-4-31b-it`) | 4 (`1.4/I3`, `1.4/S2`, `1.4/S3`, `1.4/S4`) | Yes | 4/4 pass, mean 1.5 attempts, 2–5.5 min each | removed from the tree in dd67bca (still in 61ac8dc) | First run with the hardened prompt. Slow because of API retries. Compile ≠ correct: S2 ignores "initial", I3 doesn't say which orders get confirmed. |

## L0 results: `Requirements/2009 - video search.xml` (held-out SRS)

Second document, used to check that harness changes generalise beyond gamma j. Requirements only (no data dictionary or use cases).

| Run | Entries | Result | Where | Notes |
|-----|---------|--------|-------|-------|
| Qwen 2.5 7B, v8 code | 19 | **19/19 compile, 15/19 checked**; **L0.5: 7 pass, 9 flagged, 3 fail**; `rejects_bad_example` 10 true, 1 false, 8 null | `runs/2009 - video search/qwen-v8/` | 2026-11-02, 6.4 min. Compiles everywhere, but most specs were weak: 9 flagged, and three `1.3/S*` scope sentences were kept as requirements. This review motivated the v9 changes. |
| Qwen 2.5 7B, v9 code | 21 | **17/21 compile, 13/21 checked**; **L0.5: 9 pass, 4 flagged, 8 fail**; `rejects_bad_example` 9 true, 1 false, 11 null | `runs/2009 - video search/qwen-v9/` (+ `comparison.md` vs v8) | 2026-11-02, 10 min, 2.71 attempts per entry. Parser change: 3 scope sentences dropped, 5 filter/sort/limit requirements added (REQ-6, REQ-8, REQ-4#3, REQ-6#3, REQ-7#3), and all 5 fail L0.5 (2 don't compile, 3 have a `post` that doesn't constrain the output). On the 16 entries in both runs: checked 13 → 13, L0.5 pass 5 → 9, fail 2 → 3. So the prompt makes the specs stronger, but the new sort/filter/"display N" requirements are still not solved. |
| Qwen 2.5 7B, v10 (seed 42, single run) | 21 | **19/21 compile, 16/21 checked**; **L0.5 15 pass, 1 flag, 5 fail**; `rejects_bad_example` 10 true | `runs/2009 - video search/qwen-v10/rep1` (+ `comparison.md` vs v8) | 2026-11-02. **Not truly held out**: this SRS was looked at while writing v9. Single run, so no spread; differences to v8 (7/9/3) cannot be called real. |
| Qwen 2.5 7B, v10.1 (seed 42, single run) | 21 | **19/21 compile, 16/21 checked**; **L0.5 15 / 1 / 5** | `runs/2009 - video search/qwen-v10.1/rep1` (+ `comparison.md` vs v8) | 2026-11-02. Same totals as v10. Same caveats (seen during v9, single run). |

## L1: requirements graph → contracts (L1-v1, 2026-11-04)

Branch `l1-graph-contracts`. Reads the frozen L0 run `runs/0000 - gamma j/qwen-v10.1/rep1`;
L0, the parser and `Strings.lean` are unchanged. Qwen results: see *Results*
below. `benchmark/gammaj/Domain.lean` is REVIEWED (2026-11-06).

> **Changed 2026-11-12** (details in *chain-v3*, item 5, and *Graph v2*): the graph is version 2
> (entities also from the L0 specs, cycles broken instead of merged, new split rule), and a
> failing operation is degraded to its L0 conditions instead of blocking PO2. The text and
> numbers in this section describe L1-v1 as it was run; where they differ it is marked.

### Design: the graph decides the proof obligations

| Graph (`req_graph.py`) | Lean (`arch_lean.py`, written by the harness) |
|---|---|
| shared entity (Domain.lean structures + fields, data dictionary, glossary, actors, synonyms) | vocabulary for mapping fields; Domain.lean is in the locked context (namespace `Domain`) |
| operation = one compiling L0 spec | `namespace L0_<op>` (spec without its `example`); `req_<op>`/`res_<op>` constructors of `<G>Msg` |
| group = connected part of the operation–entity projection (+ use-case links) | one system: `<G>Msg`, locked `<G>SystemSpec : Contract Msg Msg` (one `match` case per L0 spec = their conjunction) |
| component (group, or recursive Louvain seed 42 above `CF_GRAPH_MAX_COMPONENT`=8 ops) | `<C>Contract : Contract Msg Msg`: owned requests use the model's `<C>_pre_<op>`/`<C>_post_<op>`, anything else passes through unchanged |
| L0 specs in a component | trace obligations `trace_pre/post_<C>_<op>`: `pre` assumes no more than the L0 `pre`; under it `post` implies the L0 `post` |
| topological order of the components | the chain `((c₁.seq c₂).seq c₃)…`; PO1 `po1_<A>_<B>` per consecutive pair; PO2 `po2_<G>` |
| cycles between components | listed in graph.json. v1: each strongly connected set merged into one component. v2 (default): components kept, chain order with the least backward dataflow, backward edges recorded as `feedback_edges` (`CF_GRAPH_CYCLES=merge` for v1) |
| requirement → L0 spec → component → contract | `arch.json` (operations, owner, obligations) for re-verification |

Every statement (trace, PO1, PO2, `system_sound_<G>`) is written by the harness; the model
only writes the two definitions per operation (and proof bodies if the harness's own proofs
fail). PO1/PO2 auto-proofs are generated per message constructor from the ownership map and
use only definitional steps (`cases`/`obtain`/`exact`) plus the trace lemmas, so they scale:
all 67 compiling gamma-j specs as one system check in ~12 s.

### Tools (`agents/arch_tools.py`, deterministic, no LLM)
`get_graph_summary`, `get_component`, `get_l0_spec`, `get_domain_types`, `lookup_name`,
`check_lean`, `check_contract` (compiles; satisfiable and `pre` true on the L0 example's own
literals; not vacuous = rejects some mutated output that the L0 `post` rejects; one Lean run),
`check_trace` (batched per component), `check_po1`, `check_po2`, `submit_architecture` (re-hashes
the locked context, discards earlier results and reruns everything, compiles the whole
`Arch.lean`). Model code may only add `def`s named `<C>_…`: no `sorry`/`admit`/`axiom`/
`native_decide`, no structures/instances/namespaces/options/macros, no reference to `L0_*.Spec`.
Operations the model never got right: in L1-v1 they got placeholder defs (`False`), were
reported, and made the verdict "rejected". Since 2026-11-12 they are degraded (their contract
is the L0 `pre`/`post`, written by the harness), as is any operation whose contract check or
trace fails; the verdict is then "accepted-degraded". `CF_ARCH_DEGRADE=0` gives the old behaviour.

### Modes
- **pipeline (default, `CF_ARCH_MODE`)**: per component in chain order, per operation:
  `generate_verified` with `check_contract` + `check_trace` as validator (only that operation's
  L0 spec as context, so cost does not grow with component size), then batched traces, model
  proof attempts if needed (`CF_ARCH_PROOF_RETRIES`=2), PO1, PO2, submit.
- **agent (`--arch-mode agent`)**: the model calls the tools (`llm.call_llm_tools`); needs
  llama-server with `--jinja` (`CF_QWEN_JINJA=1`). Budget `CF_ARCH_MAX_TOOL_CALLS`=40 (agent mode
  only). 3 malformed calls or the same call 3× → falls back to pipeline (`mode_used` records it).
- **no-graph (`--no-graph`)**: the model gets all L0 specs of the group (fields + requirement
  sentence) and returns a JSON decomposition; checked (every operation exactly once, ≥ 2
  components, CamelCase names), then the same pipeline and checks.

Prompt hash (`architect_agent.prompt_hash()`) and graph sha are in `arch.json` `meta`.

### Graph on gamma j (provisional; **graph version 1**, see *Graph v2* for the current numbers)
- With `benchmark/gammaj/Domain.lean` (committed `runs/0000 - gamma j/graph/`): **47.2% of fields
  mapped (116/246), 8 groups, 9 components, 6 cycles, 1 merged set**, 184 edges (178 dataflow,
  6 use-case). Main group 52 operations → `Account` (47, merged from the Account/Order/Product/
  Password cycle) → `Account2` (5: the sales-person product use cases + CI-1; named after
  account because their `name` field maps to `Account.name`, the only `name` in the domain).
  The other 7 groups are single data-dictionary fields (L1 skips groups with < 2 compiling
  specs). 15 operations isolated (performance specs, plug-in/patch use cases). Synonyms: 6.
  (Without Domain.lean: 36.2% mapped; with a scratch domain: 48.8%.)
- Real cycles exist (checkout writes an order, profile 3.1.3/S1 reads purchase history;
  checkout's precondition needs login). Unmapped fields are mostly session state (`signedIn`,
  `cookie`, `logged`) that no Domain type holds.

### Validation without a model
- Tests: `test_req_graph.py` (10: determinism across hash seeds, write→read edge, copies are
  reads, Bool results, unmapped fields, type/synonym mapping, Louvain size, cycle merge, order,
  precondition link `log in` ≠ `log out`), `test_arch.py` (12: every tool on a toy shop, a correct
  2-component architecture passes everything, rejects a changed Domain, a vacuous contract, an
  unprovable PO1, a single-component decomposition, placeholders). Whole suite: 98 tests pass.
- Dry run on the real rep1 specs with a fake model that copies each L0 `pre`/`post`: main group
  accepted, 98/98 obligations, 5.4 min; `Arch.lean` compiles standalone from the repo root
  (99 theorems). No-graph with a fake half/half split: accepted, 98/98. This tests the
  plumbing only.

### Results
Run 2026-11-06 on a GTX 1080 Ti (gnode004) with the local Qwen 2.5 7B Instruct Q4_K_M, pipeline mode,
seeds 42–44, group `AccountSys` (48 operations; the other 7 groups have < 2 compiling specs).
No smoke test and no agent-mode run were done. Full table: `runs/0000 - gamma j/qwen-L1-v1/comparison.md`.
Compare: `python evaluation/compare_runs.py "runs/0000 - gamma j/qwen-L1-v1-nograph" "runs/0000 - gamma j/qwen-L1-v1"`.

| | graph (B) | no-graph (A) |
|---|---|---|
| verdict | rejected ×3 | rejected ×1, "no valid decomposition" ×2 |
| `Arch.lean` compiles | 3/3 | 1/3 |
| components | 2 (Account, Account2) | 1.33 (0–4); rep3 chose 4 (Inventory, Accounts, ShoppingCart, Payment) |
| contracts satisfiable / non-vacuous | 100 % | 33 % (0–100) |
| trace proved | 99 % | 33 % (0–99) |
| PO1 proved | 100 % (1 pair) | 33 % (0–100) |
| PO2 proved | 0/3 | 0/3 |
| mean attempts per operation | 1.12 (1.10–1.15) | 0.36 (0–1.08) |
| failed attempts, `check` stage | 6.33 (5–7) | 0.67 (0–2) |
| minutes per run | 12.2 (11.4–13.2) | 4.6 (0.9–11.8) |

- **Graph mode:** 96/98 obligations proved every time. In each repeat exactly one `trace_post` fails and
  PO2 fails with it (it needs every trace first): `Account:3.5.3/S2` in rep1 and rep3, `Account:3.1.3/S1`
  in rep2. The error on `3.5.3/S2` is `Expected type must not contain free variables` (cause not yet investigated).
- **No-graph mode:** reps 1 and 2 returned a decomposition the harness rejected (60 s and 55 s, nothing
  proved). Rep3 was valid, 4 components, 98/100 proved, and failed the same obligation `Accounts:3.5.3/S2`, plus PO2.
- Graph mode is more reliable (compiles 3/3 vs 1/3, trace 99 % vs 33 %). The comparison tool calls this
  "within noise" because it is 3 repeats with a bimodal baseline, so treat it as indicative.
  The `check`-stage failures are higher with the graph (6.3 vs 0.7), but the no-graph runs mostly stopped early.
- PO2 is proved in no run, so by the plan Gemma should be run once (`--model gemma --run-name gemma-L1-v1`);
  this needs an API key in `.env`. Not done.
- Not done: agent mode (needs the tool-call check, which we skipped by choice).
- Open: why `3.5.3/S2` (and once `3.1.3/S1`) breaks the harness's own proof. Since 2026-11-12 the group is no longer
  blocked by it: replaying rep1 and rep2 with degrading gives `accepted-degraded`, 98/98, PO2 proved, that one operation degraded.

### Changes from the L1 task prompt (agreed with Akshith where marked)
1. (agreed) Contracts are over a harness-generated message type, not a shared `World` record:
   one `World → World` step cannot satisfy conflicting operations (login/logout), a start-to-end
   conjunction breaks down a chain, and lifting L0 types to `World` needs model-written maps that
   would shape `SystemSpec`. Domain types are the graph's vocabulary, not contract types.
2. (agreed) `SystemSpec` is harness-generated from the L0 specs (conjunction as a `match`).
3. (agreed) An output field only copied from the input (`o.f = i.f`) is a read.
4. (agreed) Cyclic component groups are merged, not stopped: stopping left gamma j nothing to run.
   **Revisited 2026-11-12 (not yet discussed with the team):** graph v2 breaks cycles by default and keeps
   the components, because merging put 47 of 52 operations into one component. `CF_GRAPH_CYCLES=merge` restores this.
5. A write needs entity-level evidence (field name/type names the entity); `Bool` results and
   attribute-only matches are results. Without this most edges were spurious (`emailSent`).
6. PO1 is proved for consecutive chain pairs (what soundness needs), not per graph edge; edges
   and their reasons stay in graph.json.
7. Contracts may not reference `L0_*.Spec` (else every contract is a trivial copy).
8. The harness tries its own proofs first; PO1/PO2 then follow mechanically from the traces,
   so PO1/PO2 % mostly measure trace %.
9. `--component` selects a group (a system); outputs are per group: `arch/<group>/`.

### Open problems
- A contract equal to the L0 conditions makes all obligations easy; nothing yet rewards a
  contract that says more than the requirement or relates operations to each other.
- 7 L0 specs do not compile (incl. checkout) and are excluded from L1.
- ~~Graph quality depends on Domain.lean and the synonyms file; session state has no entity.~~ Graph v2: entities
  also come from the L0 specs (helper structures, state fields); 73 % of gamma j fields map with neither file.
- ~~Louvain splits only groups > 8 operations, and merging cycles can undo most of the split.~~ Graph v2: split from
  4 operations when modularity ≥ 0.1; cycles broken, not merged. New open point: the state entities are not reviewed by hand.
- PO2 with degrading is only as strong as the non-degraded contracts; a run should report how many operations were degraded.

## L1/L2 end-to-end (2026-11-06, Qwen 2.5 7B, on v10.1-code specs)

| Run | Entries into L1 | L1 (PO1+PO2) | L2 (PO3) | Where | Notes |
|-----|-----------------|--------------|----------|-------|-------|
| e2e v1, gamma j | 61 (of 74; `checked` + accepted) | **0/61** | not run | `runs/0000 - gamma j/qwen-e2e/` | 5/5 attempts on every entry, ~56 min. L0 in this run: 67/74 compile, 64 checked, L0.5 63/3/8. |
| e2e v1, video search | 14 (of 21) | **0/14** | not run | `runs/2009 - video search/qwen-e2e/` | ~13 min. L0: 18/21 compile, 15 checked, L0.5 14/1/6. |
| e2e v2, video search | 14 | **9/14** (2.50 attempts) | **16/18 components**; **7/14 fully end to end** (L1 + every L2 + whole file re-checked in Lean) | `runs/2009 - video search/qwen-e2e-v2/` | 12 min, job 62032. Same specs as v1 (copied), new L1/L2 code. 3 of the 7 have a pass-through first component (`m.x = i.x` only: `REQ-3`, `REQ-3#2`, `REQ-4#2`), so they verify but don't really decompose. L1 fails: `REQ-1`, `REQ-4`, `REQ-7#2`, `REQ-4#3`, `REQ-5#3`. `REQ-1`: the second contract uses `i.query`, which it cannot see; `Mid` must carry every field the second component needs (prompt rule not added yet). |
| e2e v2, gamma j | 61 | **29/61** (3.18 attempts) | **48/58 components**; **19/61 fully end to end** (requirements 12/27, use cases 7/17, data constraints 0/17) | `runs/0000 - gamma j/qwen-e2e-v2/` (`summary.txt`; results split over `l1l2.json` + shard files `l1l2.<a>-<b>.json`, `evaluation/summarize_e2e.py` merges them) | 65 min of model time, run as 5 shards in parallel (jobs 62033, 62047–62050, 62064–62065) to finish before the mid-submission. Same specs as v1. **12 of the 19 have a pass-through first component**, so only ~7 are real decompositions. **All 17 data constraints fail L1**: a data constraint is one validity check (`valid ↔ conditions`), and the model moves the check into the second component's `pre` and sets `o.valid = true`, so PO2 is false. Fix: skip L1 (or allow one component) for single-step specs. Most L2 failures are 1/2 (one component implemented and proved, the other not). |

Why v1 failed (all 75):
1. Every reply re-declared `Input`/`Output`/`Spec` (the harness prepends the spec as context, so a repeat can never compile). Cause: the repair rules say "return the COMPLETE file" and the prompt showed the spec in a ```lean block. 263 "already declared" errors buried the real ones.
2. Component types didn't chain (`seq` needs `Contract Input Mid` then `Contract Mid Output`); only 33/61 did. Some used `Spec` as a component.
3. Prompt allowed 2–4 components, but PO2 / `system_sound` only cover two.
4. `intros` on `Compatible`/`Refines` without unfolding; `simp [Spec.pre]`.
5. **`discharge_po` could never close PO1/PO2**: it unfolds `Compatible`/`Refines`/`seq` but not the user's contracts, so `pre`/`post` stay opaque and it falls through to `decide` (fails to synthesize `Decidable`).
6. **L1 hit the L0 "write only a new example" path**: `split_example` treats the first `theorem` as the example, so a failing PO proof made the harness ask for an `example … unfold Spec; decide`.

v2 fixes (commits efaeef8..): `discharge_po [A, B, Spec]` unfolds named defs; `base.strip_redeclared` drops top-level declarations already in the context; example-only path only without context; L1 prompt: exactly two contracts, `Input → Mid → Output`, no copy-of-Spec/identity components, Lean-checked worked example; harness proof search (`agents/autoprove.py`) tries generic unfold + `simp_all`/`grind`/`omega` scripts on each PO when only the theorems fail; L0.5 report flags (not passes) a spec whose in-loop checks failed (`checked=False`, e.g. `3.4.3/S2`, `UC-administrator-manage-plug-in-options` in the e2e run).

Still open for L1/L2 as of v2 (known failures for the mid-submission report). **All five are addressed in code by
chain-v3 (2026-11-12, next section); measured with Qwen 2026-11-13 (see *chain-v3 → Qwen results*).**
- No semantic L1 validator: 15 of 26 end-to-end passes (both SRS) have a pass-through first component (`m.x = i.x` only). They verify but do not decompose. → chain-v3 item 1 (the v3 check finds more: 37 of the 38 accepted architectures are single-step or identity).
- Single-step specs (all data constraints) cannot be split into two components; L1 should skip them or allow one.
- `Mid` must carry every `Input` field the second component needs (video search `REQ-1` refers to `i.query` in the second contract). Not yet in the prompt. → chain-v3 item 3 (prompt rule + a check that names the field).
- L2 often proves only 1 of 2 components; L2 failures not yet analysed.
- Single runs (seed 42), so no spread yet; not wired into `main.py`. → chain-v3 items 8 and 9 (`main.py --until chain --repeat N`); 3-seed runs done 2026-11-13.

## chain-v3 (2026-11-12): fixes to the per-spec L1/L2 path. **Run with Qwen 2026-11-13** (results below)

There is no Qwen model on the machine this was written on. Everything below was checked with
Lean, unit tests with a scripted model, and by replaying the 75 architectures and 76
implementations Qwen wrote in the v2 runs. New Qwen numbers need `sbatch runs/qwen-chain-v3.sbatch`.

### What the v2 replay showed (this changes how to read the v2 table)
- **Proofs were never the bottleneck.** With the model's theorems thrown away, the harness's own
  tactics prove PO1+PO2 for all 38 architectures v2 accepted, and PO3 for all 64 implementations
  v2 accepted. For the 28 rejected architectures whose definitions compile, PO1 or PO2 is false:
  the design is wrong (e.g. the second `pre` is `m.logged = true`, which the first contract never
  guarantees), not the proof.
- **v2's accepted architectures are mostly not decompositions.** Under the v3 static check the 38
  are: 21 single-step specs (v3 does not split them), 16 identity / copy-of-`Spec` splits, **1 real
  decomposition** (video search `REQ-5`). The earlier estimate "15 of 26 pass-through" only looked
  at the first component.
- **"One of two components proved" has two causes** (12 failed components): 6 implementations
  written backwards (`def ValidateContractImpl (m : Mid) : Input`), and contracts that cannot be
  implemented: the first `post` copies an `Input` field and then claims a fact about it
  (`m.value = i.value ∧ m.value ≤ 9999`), which no function can guarantee.

### Changes (by issue)
1. **Identity rule is checked, not only prompted** (`chain_checks.static_check`). Rejected before
   Lean: a first `post` made of copies (`m.f = i.f`) and restated preconditions, a second `post`
   made of copies (`o.f = m.f`), a contract equal to `Spec` up to variable names and spacing, a
   second contract that never reads what the first computes.
2. **Single-step specs are not split** (`chain_checks.single_step`): a data constraint, or a `post`
   with one top-level condition. Their architecture is `Spec` itself, PO2 is `Refines Spec Spec`,
   no model call, and L2 implements `SpecImpl`. `--split always|never` overrides.
   `--fallback-single` (off by default) keeps `Spec` whole when a split fails; those are
   `mode: single-fallback` and counted separately.
3. **Field visibility is checked before Lean.** A contract may only read fields of its own two
   records. An `Input` field read by the second contract gives: "Add `f : T` to `structure Mid`
   and `m.f = i.f` to the `post` of `<A>`" (also when it wrote `i.f`). The prompt states the rule.
4. **Strength record** per architecture (`l1.strength`): first does work, second does work, second
   uses the first's result, not a copy of `Spec`, second states an interface assumption (score of
   5; the first four are required). Plus a Lean check that the first contract is realizable: a
   fact about a copied field must follow from its `pre`.
5. **Graph L1 degrades per operation** (`ArchSession.degrade`, `CF_ARCH_DEGRADE=1` default): an
   operation with a failed contract check or unproved trace keeps its L0 conditions as its
   contract, so PO1/PO2 are proved for the group; verdict `accepted-degraded`, operations listed in
   `arch.json`. Replaying the stored Qwen L1 runs (model code from `arch.json`, same locked hash):
   rep1 (`rejected`, 96/98, PO2 blocked by `3.5.3/S2`) and rep2 (blocked by `3.1.3/S1`) both become
   **`accepted-degraded`, 98/98, PO2 proved, 1 of 48 operations degraded.** Why those two traces
   fail is still not investigated.
6. **Graph v2**: see *Graph v2* below.
7. **Failure classes** (`chain_failures.classify`), stored as `error_class` and counted by
   `summarize_e2e.py`; `root_cause` explains failed L2 components (backwards, not implementable).
8. **Repetitions**: `main.py --until chain --repeat N` → `runs/<doc>/<model>-chain-v3/rep<k>/`,
   seeds 42+k−1; `summarize_e2e.py` prints mean (min–max). **Not run** (needs the GPU node).
9. **One entry point, shared PO code**: stage `chain` in `main.py`; `po.py` (forbidden words,
   PO statements, one-Lean-run batches with errors attributed per theorem) is used by the chain
   path, `arch_lean.py` and `coding_agent.py`. The end-to-end file now ends with a harness-written
   `theorem system_ok : Spec.Satisfies (<B>Impl ∘ <A>Impl)` from `Contract.system_sound`.
10. **PO tactics** (`Tactics.lean`): `discharge_po2` takes the middle value of `seq` apart
    (`obtain ⟨y, hA, hB⟩`) before closing; `discharge_po1`; `discharge_po3` (splits an `if`).
    `autoprove.py` tries the matching one first. Correction to the issue as written: in PO2 the
    middle value is a hypothesis, so it has to be destructured, not supplied as a witness.

Design change behind 1, 3, 4, 10: **the model writes definitions only** (L1: `Mid` + two
contracts; L2: one function with the signature it is given). The harness writes every PO
statement, so a model can no longer prove a weaker theorem under the right name, and when a PO
fails it tries each conjunct on its own and names the one that does not follow (`PO1 fails: <A>.post
does not give \`m.inStock = true\``). `weakened()` is off for L1/L2: dropping an assumption from a
component `pre` is a legitimate repair.

### Qwen results (2026-11-13, job 74718)

`runs/qwen-chain-v3.sbatch`, commit `372bda4`, Qwen 2.5 7B, seeds 42–44, L0 frozen at `qwen-v10.1/rep1`. 2 h 36 min
for all four settings on a GTX 1080 Ti. Mean (min–max) over 3 reps; full tables in `runs/<doc>/qwen-chain-v3/summary.md`,
write-up in `results.md` at the repo root.

| | gamma j (61) | video search (15) |
|---|---|---|
| end to end, v2 (1 run) | 19 | 7 (of 14) |
| end to end, v3 strict | **38.67** (37–40) | **6.67** (6–7) |
| end to end, v3 `--fallback-single` | **50.67** (50–51) | **9.33** (7–11) |
| single-step specs (routed, no split) / end to end | 38 / 34.67 | 5 / 5.00 |
| specs needing a split / L1 accepted (strict) / end to end | 23 / 6.33 / 4.00 | 10 / 3.67 / 1.67 |
| strength of accepted chains (of 5) | 4.94 | 4.19 |
| main L1 failure classes (strict) | po1 4.67, visibility 3.67, identity 3.33 | po2 4.00, identity 1.33 |
| main L2 failure classes (strict) | po3 3.00, unknown-field 2.00 | po3 2.33 |

- Data constraints: **17/17 end to end** in every rep (v2: 0/17). Requirements 15.33/27, use cases 6.33/17 (strict);
  fallback 20.67/27 and 13.00/17.
- The expectation below held: single-step routing is the gain, real decompositions stay rare (~28 % / 37 % of the specs
  that need one), but the ones accepted are real (strength ≈ 5/5 on gamma j).
- One-of-two L2 failures are now **always the second component** (consumer of `Mid`); v2's backwards-implementation
  failures of the first component are gone. `3.2.3/S1` and `UC-customer-add-item-to-cart` fail with `unknown-field`
  on the second component in every rep.
- Video search's 15 specs vs v2's 14: v3 reads `qwen-v10.1/rep1`, which has `REQ-6` accepted; v2 used its own L0 copy.

### Expected effect and risk (written before the run; see results above)
- Data constraints and one-condition specs (38 of 75 on the two SRSs) should now reach verified code
  through the single path: v2 got 0/17 data constraints end to end.
- The two-component rate may **fall**: v2's passes were identities, and whether Qwen 7B can write
  real decompositions with the new prompt and feedback is not known. If it cannot, most specs end
  as `single` / `single-fallback`, which is the honest result.

## chain-v4 (2026-11-13): what the v3 Qwen run showed, and the fixes. **Run with Qwen 2026-11-13 on 18 SRS** (numbers in *v11 / chain-v5 → Qwen results*)

Read from `runs/*/qwen-chain-v3*/rep*/l1l2.json` (job 74718). `results.md` reports the counts; these are the causes.

### Issues found in the v3 run
1. **Accepted gamma j chains were fake.** 11 of the 12 verified chains (3 reps) have a first component that copies
   fields and sets a constant: `m.ok = true`, `m.logged_in = false`, `m.ok = true ↔ <the precondition>`. The model
   satisfied the identity check with a constant field; the v3 prompt and feedback suggested it ("e.g. a `Bool`
   decision"). The strength score gave these 5/5.
2. **The real chains repeat the prompt example**: video search `REQ-5` and `REQ-7#2` are `FindMatches` → `ShowResults`
   with a `found` list, i.e. Example 2 of the architect prompt.
3. **Forcing a split was the wrong rule.** 23 gamma j specs were split only because `post` has more than one condition;
   most have independent conditions, not stages. They produced the identity / visibility / PO1 failures.
4. **Repair loops made no progress**: 25 of 50 gamma j L1 failures and 11 of 17 L2 failures hit the same stage 5 times.
5. **L2 second component set fields `Output` does not have** (`ok := x.ok`, copied from `Mid`): `3.2.3/S1` and
   `UC-customer-add-item-to-cart` in every rep, both settings. The feedback was Lean's raw message.
6. **Weak L0 specs → stub implementations.** "The initial inventory will be 100 items" verifies with
   `{ items := x.items }`; register-customer with `cookie := "abc123"`.
7. **PO1 failures share one pattern**: the second `pre` selects the success case (`m.ok`, `m.passwordMatch`).
8. Video search PO2 failures are list properties (sorted, permutation, "every wanted item is in the results") that
   do not survive `Mid`. Not addressed.
9. Some specs fail PO3 even as one component (`SI-1.2`, `UC-administrator-add-user`, `…-remove-user`, `3.1.3/S1`,
   `3.1.3/S3`, `REQ-1`, `REQ-4`, `REQ-6`). `add-user`'s `post` looks contradictory; the others are not checked.

### Fixes (all harness-side; `CHAIN_VERSION = "chain-v4"`)
| Fix | Where | What |
|-----|-------|------|
| Routing | `chain_checks.single_step`, `intermediate_results` | A spec is split only if a condition of `Spec.post` relates two output fields (one output stated in terms of another = an intermediate result). The architect is told which fields. Everything else is one component; its decomposition belongs to the graph path |
| Constant result | `chain_checks.constant_fields`, `copied_fields`, in `prove_obligations` | Lean tries to prove each first-component result field equal for any two inputs satisfying `pre` (constant) or equal to an `Input` field of the same type (copy hidden in a `↔`). If no field is left, the architecture is rejected (`identity` class). `Bool` hints removed from prompt and feedback; prompt Example 1 replaced by one with a real intermediate (total → budget decision) |
| PO1 repair | `prove_obligations` | When PO1 fails, the conjuncts of the second `pre` that the first `post` does not give are removed by the harness (`repairs` in the record); PO1/PO2 are proved for the repaired definitions. Sound: PO2 does not use the second `pre`, and L2 must then implement the stronger contract |
| L2 fields | `chain_coder.record_problems` | Before Lean, the returned record's fields are compared with the result structure; unknown / missing / repeated fields are reported with the exact field list. The list is also in the first prompt |
| Weak-spec flag | `chain_checks.trivial_witness`, `spec_check` in the record | Up to 48 implementations made of copied input fields and constants are tried against `Spec` in one Lean run. A hit marks the spec `trivial` (with the witness). A flag, not a rejection; `summarize_e2e.py` reports "weak specs" and "end to end, non-trivial spec" |

Strength is now out of 6 (new: `first_result_depends_on_input`). `summarize_e2e.py` also counts repaired chains.

### Replay of the v3 records under v4 (no model; Lean only)
| | gamma j (61) | video search (15) |
|---|---|---|
| routed to a split | 4 (`3.1.3/S1`, `3.1.3/S2`, `5.1/R5`, `UC-customer-login-customer`) | 4 (`REQ-3`, `REQ-4`, `REQ-5`, `REQ-7#2`) |
| weak specs (copy/constant witness) | 24 (12 requirements, 12 use cases; 0 data constraints) | 6 |
| v3 chain architectures, 3 reps | 57 now single; of 12 still split: 4 accepted (3 by PO1 repair: login-customer), 5 identity, 3 PO1/PO2 | 18 now single; of 12: 7 accepted, 1 identity, 4 PO2 |
| v3 L2 unknown-field / type-error failures now named by the harness | 7 of 8 | 2 of 2 |

All 11 fake chains are rejected or no longer split. **What this does not show:** whether Qwen acts on the new
messages, and the end-to-end count. Expect the "chain" count to fall to a handful and the single count to rise;
the number to report is "end to end, non-trivial spec". Run `sbatch runs/qwen-chain-v4.sbatch`.

### Still open
- Weak L0 specs (30 of 76) are an L0 problem: the fix belongs in the L0 checks (reject or repair a spec with a
  trivial witness), not in the chain path. **Done in v11** (fed back once, then recorded; see *v11*).
- Per-spec decomposition applies to 8 specs. Real architecture work is the graph path (`--until arch`).
- Items 8 and 9 above.

### Graph v2 (`req_graph.py`, issue 6; part of chain-v3 work, 2026-11-12)
| | v1 | v2 `--vocab full` | v2 `--vocab srs` (no Domain.lean, no synonyms file) |
|---|---|---|---|
| gamma j fields mapped | 47.2 % (36.2 % without Domain.lean) | 74.0 % | 73.2 % |
| groups / components | 8 / 9 | 9 / 18 | 16 / 23 |
| largest component | 47 operations | 15 | 9 |
| cycles | 6, one merged set | 5, none merged, 4 feedback edges | 2, 1 feedback edge |
| isolated operations | 15 | 10 | 10 |

Video search (it has no Domain.lean): 58.5 % mapped, 1 group, 3 components, no cycles.
- **Vocabulary from the specs themselves**: helper structures of the L0 specs are entities, and a
  field name that one spec reads and another writes is a state entity (`signedIn`, `logged`,
  `username`, …) even as a `Bool`. Domain.lean and the synonyms file are optional extras.
- **Split rule**: Louvain always above 8 operations, and from 4 operations when the communities
  are real (modularity ≥ 0.1); the settings are in `graph.json`.
- **Cycles are broken, not merged** (`CF_GRAPH_CYCLES=break`; `merge` = v1): components stay, the
  order with the least backward dataflow is used, backward edges are recorded. L1's proofs do not
  depend on the order, so nothing is lost; merging put 47 of 52 operations in one component.
- Plumbing check of graph L1 on the v2 gamma j graph (main group: 52 compiling operations, chain
  of 9 components) with a fake model that copies each L0 `pre`/`post`: 113/113 obligations (8 PO1,
  PO2, `system_sound`), `Arch.lean` compiles standalone in 14 s. The fake's copies failed the
  contract check for 34 operations, which were degraded, so this also ran degrading at scale; it
  says nothing about Qwen.
- State entities are structural, so generic names (`name`, `success`, `result`) can link specs that
  only share a word. Not reviewed by hand yet.

## v11 / chain-v5 (2026-11-13): fixes for the failure patterns. **Run with Qwen 2026-11-14** (results below)

Source: `docs/failure_patterns.pdf` (18 SRS, qwen-v10.1 L0, qwen-chain-v4 L1/L2, 3 reps). Rule: every fix works
for any SRS (no field, function or requirement names); deterministic harness checks before prompt changes.
`HARNESS_VERSION = "v11"` (L0), `CHAIN_VERSION = "chain-v5"`. Job: `runs/qwen-v11.sbatch` (L0 v11 + chain-v5 strict
/ fallback, plus chain-v5 on the frozen v10.1 L0 as an ablation). Each fix has a `CF_*` switch (`=0` → old behaviour).

| Issue | Fix | Where | Switch |
|---|---|---|---|
| 4 spec defects | **Output-mention**: every `post` conjunct must constrain the output. A conjunct with no `o.`, or one that only talks about the input once the outputs `post` fixes elsewhere are put in (`o.items = i.items ∧ ∀ t ∈ o.items, t.id ≠ 0`), and that Lean cannot prove from `pre` → L0.5 **fail**, fed back ("move it to `pre` …") | `spec_checks.unrealizable_conjuncts`, `validate.hard_checks` / `review` | `CF_SPEC_CHECKS` |
| 4 | **Copy-satisfiability**: `trivial_witness` (chain-v4) moved into L0: a weak spec is fed back **once**, then accepted and recorded as weak (`l05.strength.class`: strong / weak / copy-ok / unrealizable). Status unchanged, so weak specs still reach L1/L2 | `spec_checks.loop_checks`, `spec_strength` | `CF_SPEC_CHECKS` |
| 4 | If the model's stronger retries all fail, the weak attempt is re-checked (the once-only finding is silent now) and accepted (`weak_fallback` in specs.json), so a weak spec is never dropped for being weak | `spec_agent.run_spec` | – |
| 4 | **copy-ok**: weak, but the requirement only passes data through (echo verb, no compute verb, no condition/bound/number) → not fed back, reported apart | `spec_checks.copy_ok` | – |
| 4 | **Realizability search**: built, **off** (see replay) | `spec_checks.realizability_misses` | `CF_REALIZABILITY=1` |
| 6 / 1 names | **Lean doc lookup**: signature + first docstring sentence + an example from the Lean 4.29.1 environment (`findDocString?`), cached in `framework/.lake/cf_core_docs.json`; ≤3 entries per error: invented name → `?`/`D` variants and near names; missing instance → the container type's functions (`Membership _ String` → `String.contains`); type error → the real signature of the projection in the term | `lean_docs.py`, `repair.format_feedback` | `CF_LEAN_DOCS` |
| 1 L1 visibility | Harness adds every `Input` field the second contract reads to `Mid` (+ `m.f = i.f` in the first `post`; foreign `i.f` rewritten). `Spec` never changes | `chain_checks.carry_input_fields`, architect `prepare` | `CF_CARRY_FIELDS` |
| 2 identity | 2 identity splits → loop stops; the spec is verified as one component, mode `single-not-decomposable` (not an L1 failure) | `chain_architect.stop_on`, `chain_pipeline` | `CF_IDENTITY_STOP`, `CF_NOT_DECOMPOSABLE_FALLBACK` |
| 3 relational post | **Spec-directed skeleton**: `o.f = e` → `f := e`; `o.f = true ↔ c` → `decide c`; `A → o.f = e` (+ `¬A → …`) → `if`; `∀ e ∈ o.L, P e` → `filter` (+ `.take n`); unconstrained → copy/constant. Complete → PO3 tried with no model call (`harness_only`); else the skeleton (with `FILL`) is in the prompt. PO3 feedback adds actions ("add a branch on `x.mode = …`"). Records `fields: {harness, model}` | `skeleton.py`, `chain_coder` | `CF_SKELETON` |
| 5 loop | Same check again → (1) fresh prompt, (2) fresh + `strategy_hint` (L2: skeleton + actions), (3) stop. Same failure word for word 3× → stop (after the hint was tried). names ↔ types swing → both layers in one feedback | `base.generate_verified`, `repair.format_feedback(also_stage=)` | – |

Summary (`summarize_e2e.py`) adds: not decomposable, copy-ok, L2 by the skeleton alone, harness vs model fields,
loops stopped early, and **"end to end, non-trivial spec, model wrote code"**. Expect "end to end" to drop when
weak specs get strengthened at L0; read the non-trivial numbers.

### Replay on existing records (no model; Lean only; 18 SRS, v10.1 rep1 L0 = 541 accepted specs, chain-v4 strict)
| Check | Result |
|---|---|
| Output-mention | **32 of 541** specs fail (26 only after substituting fixed outputs). 30 reached chain-v4: **0 verified in any rep**. **87 of the 285** chain-v4 PO3 failures are on these specs. (The first version without the `pre` check had 2 false alarms, both verified; fixed) |
| Copy-satisfiable | 241 weak, 237 strong, 8 copy-ok (narrow verb list: 18 of 541 tagged copy-ok by verbs). In chain-v4: weak specs verified in 560/657 spec-runs (85 %), strong in 390/621 (63 %) |
| Realizability search | 48 misses; but 56 of the 129 chain-v4 spec-runs it flags **verified** (a PO3 proof shows an output exists) → too many search misses; off |
| Doc lookup | First Lean error of the 110 saved L0 compile failures: invented functions 23/31 get entries (e.g. `List.last` → `getLast?`, `getLastD`, `getLast`), typeclass 4/12 (the 6 `Decidable (a = b)` keep the `deriving DecidableEq` hint), types 7/18; + 22 undeclared fields with the existing hint ≈ 56/110 addressed |
| Mid carrying | 8 L1 visibility failures: field added in 7 (the 8th's stored code no longer has it); what remains is the real problem (identity) |
| Identity → not decomposable | 66 identity splits; in the chain-v4 **fallback** runs, 42 of them verified as one component |
| Skeleton | 285 PO3 failures (113 distinct contracts): skeleton derives ≥1 field in 187, complete in 141, PO3 proved by the harness alone in 9 (3 distinct). 87 of the 132 complete-but-unproved are the L0-defective specs above |
| Skeleton on **all** L2 components (successes too) | 1373 components (481 distinct), v4 implemented 1059. The skeleton alone proves PO3 for **751 of the 1059** (71 %) and 13 of the failed ones. 0 exceptions in skeleton / action / provenance / carry over all real inputs |

**Read this before the chain-v5 numbers:** about 70 % of components verified in chain-v5 are expected to be
`harness_only` (the harness's own code; no model call). "End to end" will mostly measure the harness. The model's
share is "end to end, non-trivial spec, model wrote code" and the harness / model field counts. `CF_SKELETON=0`
gives the chain-v4 coder for a model-only comparison.

**What this does not show:** whether Qwen acts on the doc entries, skeletons and actions, and the end-to-end
numbers. Run `sbatch runs/qwen-v11.sbatch` (see its header; build the doc index once before parallel jobs).
**Report caveat:** harness-derived L2 code is correct by construction for the conjuncts it came from: report
`harness_only` components and harness-written fields separately from model-written ones.

## Decisions

- **Lean version:** use the installed Lean 4.29.1 (`framework/lean-toolchain`). Do not reinstall via elan.
- **Python:** use the local miniconda Python; teammates can use a venv (see README).
- **No Mathlib.** Framework and prompts use Lean core only (`List.Pairwise`, `List.Perm`) to keep builds fast.
- **Keys live in `.env`** (gitignored) and are loaded by `config.py` via `python-dotenv`. `.env.example` holds key *names only*.
- **Model ids are overridable** with env vars (`CF_DEEPSEEK_MODEL`, `CF_GROQ_MODEL`, `CF_GEMMA_MODEL`, `CF_QWEN_MODEL`) so a renamed model doesn't need a code change.
- **Groq default is `llama-3.3-70b-versatile`**, not the guide's `deepseek-r1-distill-llama-70b`.
- **Gemma default is `gemma-4-31b-it`** (changed from `gemma-4-27b-it`, 2026-10-30).
- **Default `--model` in `main.py` is `qwen`** (or `$CF_MODEL`).
- **Agents never write `import` lines.** `lean_runner.check_lean` strips them and prepends `import ContractForge` / `open ContractForge`.
- **`sorry` counts as failure** in `check_lean`.
- **Locked context:** already-verified Lean (spec, contracts) is passed as `context` to `generate_verified` and prepended at check time, so later agents can't change it.
- **Gemma has no system role**, so `llm.py` puts the system prompt in front of the user prompt.
- **API errors are retried separately from Lean repairs.** `CF_API_RETRIES` (default 6) covers 429/5xx/network errors inside `call_llm`; `CF_MAX_RETRIES` (default 5) is the Lean generate → check → repair budget. Other exceptions are raised immediately.
- **L0 prompt hardening (2026-10-30).** The models kept making the same mistakes, so the spec prompt now:
  - says `Contract` already exists and must not be redefined;
  - requires `structure Input` / `structure Output` defined before `Spec`;
  - requires a satisfiability `example` of the form `Spec.pre i ∧ Spec.post i o` (never `Spec x y`);
  - forbids Bool `true`/`false` used as a `Prop`;
  - lists Lean 3 syntax to avoid (`begin…end`, `λ x,`, `cases … with`, `split`, comma-separated tactics, `#eval`);
  - includes a full template that compiles.
- **L0 prompt v2 + repair loop (2026-10-31)**, because v1 passed 30/75 and repairs almost never fixed anything:
  - prompt: `deriving DecidableEq, Repr` on every structure; values built with named fields `{ f := … }`, never `⟨…⟩`; prove the example with `by unfold Spec; decide` (`decide` alone can't see through `Spec`, and `simp [Spec]` fails on strings); strings inspected via `.toList` (`String.all` doesn't evaluate under `decide`); a whitelist of core functions checked with `#check` on 4.29.1 and a list of ones that don't exist; no recursion; keywords banned as field names; three compiling templates (requirement, data field, use case);
  - repair loop (`agents/base.py`, `agents/repair.py`): repairs are a conversation (original request + last 2 attempts); Lean output is cut to the first 3 errors, each with its line of the model's code and a hint chosen by error type (e.g. the real fields of `Input`, `String.forall` → `s.toList.all`); if the same error repeats, start over at temperature 0.7 (`CF_RESTART_TEMPERATURE`).
  - Result: 30/75 → 55/75.
- **v3 (2026-10-31): staged repair + L0.5 (`validate.py`, `main.py` stage `check`).** Repairs show only the earliest error layer (syntax → names → types → proof); mechanical fixes (`agents/fixups.py`) run before each check; when only the `example` is wrong the definitions are locked and the model writes new values, told which `∧`-part its values break; a repair that weakens the spec (`pre`/`post` → `True`, `post` ignores `o`) is rejected; unknown names get "did you mean" from Lean's own name list (`lean_runner.core_names`, cached in `framework/.lake/`); prompt adds a type table and "specify what, not how" with `-- IMPL:` comments for requirements that prescribe a method. L0.5 checks: housekeeping, vacuity (`post` must reject a changed output), parser facts (runtime fields/bounds), data tests built from the parser's length/charset/format rules. Hard L0.5 problems are fed back into the repair loop; `--on-l0-fail stop|redo|exclude`.
- **v4 (2026-10-31):** Qwen server context raised to 16384 (`CF_QWEN_CTX`; 8192 overflowed with repair history, peak GPU memory 47%); a conversation that still overflows is retried without history. When only the example is wrong, the harness searches for example values itself (`validate.find_witness`: values from the spec's own numbers/strings and strings of the lengths it mentions); if none exist the spec is treated as contradictory and the model must fix `pre`/`post`. Numeric data fields (parser `type: money`, `default`, `max_ref`) get `value : Nat`. `--only`/`--kinds`/`--limit` keep other entries in `specs.json`. `scripts/usage_guard.sh` stops a run above 75% GPU memory or job RAM.
- **v5 (2026-10-31, branch `fix/l0-spec-quality`): negative-case check + stricter prompt.** Why: the qwen-v3 login spec (`post := o.signedIn = true ∧ o.cookie.isSome = true`) compiled and passed L0.5, yet every login succeeds, wrong password included; nothing tested what `post` must reject.
  - **Negative check** (`agents/negative.py`, run as the last validator in `generate_verified`): once a spec compiles and passes the hard L0.5 checks, the model names one input satisfying `pre` and an output the *requirement* forbids. The harness writes the statement itself and Lean must prove `Spec.pre IN` and `¬ Spec.post IN OUT`. If `decide` proves `post` true, the repair loop gets "your spec accepts a forbidden behaviour …"; a repaired spec must first reject that same example. Unusable examples (wrong fields, input outside `pre`, empty reply, API error) never block a spec. `CF_NEGATIVE_CHECK=0` turns it off; `CF_NEG_ATTEMPTS` (2) tries per spec.
  - The bad-example prompt must say outright that OUT is the *wrong* answer (e.g. wrong password → signed in). With a vaguer prompt, Gemma 26B returned the correct refusal instead (wrong password → not signed in); the old spec rejects that, so the check passed it.
  - **Prompt:** `post` must say *when* the success and failure outcomes happen (`↔` / `if`); state the decision depends on (accounts, stock) goes in `Input` (helper structures and `List <Structure>` allowed); `String.all` doesn't reduce under `decide`; Lean core only. New template: login with `o.signedIn = true ↔ ∃ a ∈ i.accounts, …` (`∃ a ∈ xs` decides on 4.29.1).
  - **Outputs:** `specs.json` has `compiles` and `rejects_bad_example` (`true`/`false`/`null`) plus `bad_example`; `checked` still means everything passed. Saved `lean/<id>.lean` files start with `lean_runner.HEADER`, so they compile on their own. L0.5 review and the report's "Compiles" now use `compiles`.
  - `validate.example_errors` returns Lean errors per extra example. A failed Lean run without a positioned error (e.g. a timeout) used to count every example as passing; it now counts as failing.
  - **Tested:** `tests/test_negative_check.py` (8 Lean-only tests: the old login spec is caught, the account-based one passes, unusable examples don't block). With Gemma 26B on the real qwen-v3 login spec: `accepts_forbidden` with "wrong password → signed in".
- **v6 failures checked by hand (2026-10-31).** Recompiling all 75 `qwen-v6/lean/*.lean` files gives the same 64/11 as the `compiles` headers. Of the 11 failures, 4 use names that don't exist in Lean 4 (`List.nth?`, `String.substring`, `List.nodup`, `.map` on a function), 4 are type errors, and 3 are prompt gaps (items 9–11 below). Two (`5.3_R5`, `DD-credit-card-expiry-date`) declared `Input`/`Output`/`Spec` twice because of a harness bug, and two (`3.1.3/S3`, `5.3/R5`) had compiled at an earlier attempt but the broken last attempt was saved.
- **v7 harness fixes (2026-10-31; run as `qwen-v7`, see the L0 table).** Tests: `harness/tests/test_harness_fixes.py` (16 tests; whole suite 30, passing).
  - `llm.extract_lean` keeps only the last ```lean block that defines `Spec` (else the last block). It used to join every block, so a draft + correction declared everything twice.
  - Example-only repair (`base.with_locked_defs`): if the reply has no `example`, keep the previous one instead of appending the whole reply to the locked definitions.
  - `lean_runner.check_lean` matches ``declaration uses `sorry` `` (backticks, Lean 4.29) as well as the old `'sorry'`. Before, a `sorry` proof exits 0 and passed.
  - `generate_verified` returns the attempt that got furthest (compiles-but-fails-L0.5 > Lean error > weakened), not the last one, and logs `{"stage": "returned", "attempt": N}`.
  - Prompt rules: a structure must never contain itself (store trees flat with `id`/`parent : Option Nat`; Lean can't derive `DecidableEq` for `List Category` inside `Category`); a changing value is a field of both `Input` and `Output` linked as `o.x = i.x + 1`, never `x + 1 = x`; the example's `Spec.post` input must be exactly the `Spec.pre` input.
  - `validate.check_contradictions` (`x + n = x` / `x = x + n`, same `x`) and `check_example_inputs` run first in `hard_checks`; the contradiction check is also appended to the feedback when Lean fails, since `5.3/R5`'s `a.failedAttempts + 1 = a.failedAttempts` fails inside `decide` where `hard_checks` never runs. Neither flags any currently compiling spec in any run.
  - Repair hints (`agents/repair.py`): "None of the deriving handlers" on a self-containing structure → flat id/parent layout; "has already been specified" / "Fields missing" → reuse the `Spec.pre` input record and list every structure's fields.
  - Still open: the 4 invented-name failures need entries in the prompt's "don't exist" list / `MISSING_API`.
- **v8 fixes (2026-10-31, after reviewing qwen-v7; not yet run).** Whole test suite 41, passing (`test_harness_fixes.py` 27).
  - **Vacuity false alarm fixed:** `validate.one_line` collapses whitespace outside strings; `example_witness` and `_pre_input` return one-line literals, so pasted records parse (this also fixes `false_conjuncts`, which pasted them the same way). Re-reviewing the saved v7 specs in memory: L0.5 fail 18 → 11 (every remaining fail is a compile error), pass 42 → 53.
  - **Negative check:** `NEG_SYSTEM` now asks for `IN := {…}` / `OUT := {…}` lines only; `negative._bad_values` accepts that, `let IN := {…}` (what Qwen wrote) and the inline `Spec.post {…} {…}`. 7/8 of the logged qwen replies in `runs/negdiag/negdiag.log` parse now (0/8 before; the 8th is truncated in the log).
  - **Numeric data fields:** `value : Nat` specs no longer get "data tests skipped". Money fields have no bounds in the SRS, so nothing is tested; `max_ref` (quantity ≤ stock) is tested with value = limit (valid) and limit + 1 (invalid).
  - **Fixups:** `s.all`/`s.any` on a `String` field → `s.toList.all`/`.any` (fixes DD-item-name); end-of-line `// comment` → `-- comment` (not on lines with `{`, Lean's subtype `{ x // p }`). Applied to the 122 compiling specs of all runs that contain these patterns: none broke.
  - **Repair hints:** `i.accounts` missing from `Input` with `∃ a ∈ i.accounts, a.f …` → add `accounts : List Account` and a `structure Account` with the fields `post` reads (the 3 login failures); a field of the other record (`i.orderConfirmed` that is in `Output`) → write `o.…`; tuples without `LE` → helper structure; proof-dependent `Option.get` → `getD` / `= some v`. `MISSING_API`: `String.substring`, `String.slice`, `List.nth`, `List.nth?`, `List.nodup`, `Function.sum`, `Function.map`.
  - **Prompt:** those names in the "don't exist" list, plus no `String.split`, no tuples, no `Option.get`, `--` comments; new *Fields* section (`i.` = Input fields, `o.` = Output fields; `∃ a ∈ i.accounts` needs `accounts : List Account`).
  - Not code-fixable: `DD-shipping-date` compiles but rejects a valid date and accepts an invalid one (meaning error, flagged by the data tests); `pre := True` on performance requirements is correct.
- **v9 fixes (2026-11-02, after reviewing video search v8; run as `qwen-v9` on both SRSs).** Whole test suite 47, passing (`tests/test_v9_fixes.py`, template in `tests/search_template.lean`).
  - **Prompt (`spec_agent.py`):** new *Searching, listing, filtering, sorting, showing results* section (input items as `items : List Item`, results ⊆ items and complete, `Bool` options, `List.Pairwise` for order, `length ≤ N`, message ↔ empty) and a search template that compiles as is. No `x ≥ 0` on a `Nat`.
  - **Parser (`req_parser.py`):** `STATE_OP` also matches filter/exclude/sort/"arranged in"/"order by"/ascending/descending/alphabetical/"not be displayed"; `COUNT_RE` knows more nouns (results, entries, rows, pages, files, …); sentences in *scope*/*overview* sections are dropped unless they have a quantity or data relation.
  - **L0.5 (`validate.py`):** `i.x ≥ 0` / `0 ≤ o.x` is a housekeeping error; vacuity mutants are checked one at a time; a spec whose negative check found an accepted forbidden output fails.
- **v10 / v10.1 (2026-11-02). L0 is frozen at v10.1** (`HARNESS_VERSION` "v10.1", prompt hash `a4ace6f72b38`, branch `l0-v10`). Every fix is generic. Test suite: 5 files, all pass (`tests/test_v10_fixes.py` added).
  - **Fix 13, reproducible evaluation:** `CF_TEMPERATURE` 0.2, `CF_SEED` 42 (sent to Qwen), `main.py --repeat N` → `runs/<doc>/<model>-<version>/rep<k>/` with seed 42+k−1; `meta` in specs.json (version, model, temperature, seed, prompt hash, git commit). `evaluation/compare_runs.py <A> <B> [-o]`: mean (min–max) per metric; "better"/"worse" only when |Δmean| > spread. **Why:** single runs moved ±5 L0.5 passes on their own, so earlier "improvements" were noise.
  - **Fix 2, string helpers:** `framework/ContractForge/Strings.lean` (`allDigits`, `allAlnum`, `lenBetween`, `splitOn`, `digitVal`, `twoDigitNat`, `isMonth`, `isDay`, `isMMYY`, `isMMDDYYYY`, all over `List Char`, decidable). The prompt points to them instead of "do not split strings". Frozen.
  - **Fix 3, name suggestions:** unknown names/fields get the 3 closest real names by edit distance (Lean core, framework helpers, local names); `MISSING_API` table removed (the prompt's "These DO NOT exist" list stays). **Regression found and fixed in v10.1:** the table also held usage advice (`Function.sum`/`Function.map`), now generic hints: a list operation applied to a function → `(xs.map (fun x => …)).f`; "Function expected at X" names X and only mentions `Spec.pre`/`Spec.post` when X is `Spec`. Downside kept: `List.nth` now suggests `List.lt`/`List.nil`.
  - **Fix 4:** fixup adds `deriving DecidableEq, Repr` to structures without it (skips functions, `Float`, `Prop`, `Type`, self-reference). Qwen already derives: no measurable effect, safety net only.
  - **Fix 5:** undeclared field → names the field, the lines using it, "Add `x : <type>` to `structure S`". Never auto-inserted.
  - **Fix 6, truncation:** `CF_MAX_TOKENS` 2048, retry once with `CF_MAX_TOKENS_RETRY` 4096, then the attempt is marked truncated, never sent to Lean, and the loop restarts. Truncated = `finish_reason` length, or an unclosed fence only when no finish reason is given (an unclosed fence with "stop" is not truncation). Fired once per run on `DD-location` (the v9 runaway).
  - **Fix 7:** vacuity feedback quotes the requirement sentence for the field `post` never mentions.
  - **Fix 9:** `req_parser` marks `has_precondition`; L0.5 flags `pre True` only when the requirement has one. **This is most of v10's L0.5 pass gain** (a scoring change, not better specs).
  - **Fix 11:** data constraints get up to 3 forbidden inputs from the parser's rules (no LLM); pass only if all are rejected. Money fields and `DD-location` have no rules → `negative_verdict` unknown.
  - **Fix 12:** parser drops UI-only sentences (reason `ui: …`). Drops nothing new on either SRS today; only relabels.
- **Requirements parser is rule-based and must stay AI-free.** Same XML bytes → same JSON bytes (tested across hash seeds). Every dropped statement is kept in `dropped` with the rule that removed it; tune the word lists at the top of `req_parser.py`, not ad hoc.
- **Performance requirements are kept**, tagged `verification: "lean+python_runtime"`. Bounds are integers (µs, per-second, counts) so a Python-measured value can be checked against the Lean spec with `decide`.
- Module is `req_parser.py`, not `parser.py`: Python 3.9 ships a stdlib `parser` module.
- **Local Qwen (`model="qwen"`)** = Qwen 2.5 7B GGUF via llama.cpp `llama-server` on **port 8082** (`scripts/start_qwen_server.sh`). Kept isolated from other projects on ada: own port (8080 vrspecml, 8081 housing-trends), own `CF_`-prefixed env vars, own `venv/` inside this repo; the shared model file and binary are only read.
- **Qwen on an ada GPU is the main L0 model now** (2026-10-31). With a GPU it takes seconds per entry; Gemma 26B over the API took ~140 s per call. Setup is in the README (*Run local Qwen on ada*).

## Proof obligations (naming used everywhere)

- **PO1** `Contract.Compatible c₁ c₂` — c₁'s guarantee meets c₂'s assumption.
- **PO2** `Contract.Refines c s` — composed contract refines the spec.
- **PO3** `Contract.Satisfies c f` — implementation meets its contract.
- `Contract.system_sound` combines PO1 + PO2 + PO3 into end-to-end correctness.
- Use `discharge_po [<contracts>, Spec]` (names to unfold); plain `discharge_po` cannot see inside user contracts.
- Per obligation: `discharge_po1 [A, B]`, `discharge_po2 [A, B, Spec]`, `discharge_po3 [C, CImpl]`. In the chain path the harness writes these itself.

## Gotchas

- `simp only [defs]` can close a goal completely (a `True` precondition, `x ↔ x`); a following
  `intro` or `first | simp_all | …` then fails with "no goals". Every generated proof script starts
  its alternatives with `done`. Without it the PO diagnosis reported conjuncts that hold.
- `matches` is a Lean keyword: not usable as a field name (it was in a draft prompt example).
- Prompt examples are checked: `test_chain.py` and the replay ran both architect examples through
  `static_check` and Lean. Do the same when changing them.

- **L1 needs spaCy**: `python -m pip install spacy && python -m spacy download en_core_web_sm`
  (`runs/qwen-L1-v1.sbatch` installs it). graph.json records the versions; a different model can
  change lemmas and so the graph.
- spaCy lemmatises `id` to `i`: req_graph leaves words of ≤ 3 letters alone.
- `maxHeartbeats` is per declaration: a `simp` per `match` branch over a large inductive is
  quadratic and timed out PO1/PO2 at 67 operations. Generated PO proofs use `cases`/`exact` only.
- In generated proofs pass `i`/`o` explicitly: with `pre := fun _ => True` Lean cannot infer `_`.
- `obtain ⟨_, rfl, _⟩ := h` also succeeds on a plain equality; put `subst`/`cases` first.

- Run harness code from inside `harness/` (modules import each other as `from config import ...`).
- Run `lake build` in `framework/` once before the harness, or `import ContractForge` won't resolve (`main.py` builds it on first run).
- **`lake env lean <file>` only uses the Lake project in the current directory.** Run inside `runs/.../lean/` it finds none and fails with "unknown module prefix 'ContractForge'". Run from the repo root or `framework/`, or use `lake -d <repo root> env lean <file>`. In VS Code, open the repo root folder (the root `lakefile.lean` makes the infoview resolve the import) and restart the Lean server.
- **Lean marks a broken `def` with `sorry`.** "declaration uses `sorry`" next to a real error is a side effect, not the model writing `sorry`.
- **A real Gemini key was committed to `.env.example` in `dd2bdfe` and pushed to GitHub.** The working copy is now blanked, but the key is still in history: **revoke it in Google AI Studio** and put a new one in `.env`.
- `Requirements/parsed/0000 - gamma j.json` committed in 2573d72 was parsed from an older XML; re-parsing the current XML only changes `source.sha256`.
- Run logs (`runs/*.log`, e.g. `runs/qwen_server.log` written by `main.py`) are gitignored.
- **One negative example is a weak test.** The model picks it, and may pick an easy one the spec happens to reject; `rejects_bad_example: true` is evidence, not proof, that `post` is tight. It also only catches a `post` that accepts too much, not one that rejects correct outputs.
- **(Fixed in v8, kept for history.) L0.5 "`post` accepted every changed output" was a false alarm in every case in v6/v7 (found 2026-10-31).** `validate.check_vacuity` pastes the example's input record from `example_witness` into a new `example : ¬ (Spec.post {…} {…})`. When the model wrote that record across several lines, the pasted text doesn't parse in that position (`unexpected identifier; expected '}'`), the Lean run fails, and the failure is reported as a vacuous `post`. With the record on one line, all 11 flagged specs (v6: 4, v7: 7) reject the changed output. Until it is fixed, treat that L0.5 reason as unverified. The negative check (`agents/negative.py`) also depends on the example being in one exact form, so it probably has the same kind of bug.
- **Lean "checked" only means it compiles.** The `example` proves the spec is satisfiable, not that it matches the requirement. Vague requirements ("Confirm Orders") give specs that compile but say too little; review them by hand.
- **`gemma-4-31b-it` returned 500 INTERNAL on every call on 2026-10-30.** `gemma-4-26b-a4b-it` worked (`CF_GEMMA_MODEL=gemma-4-26b-a4b-it`), but at ~140 s per call.
- **ada setup (no sudo):**
  - Ollama's installer needs sudo, so don't use it; use llama.cpp.
  - `pip` isn't on PATH; use `python -m pip`.
  - Plain `conda install` fails until you accept Anaconda's ToS; use `--override-channels -c conda-forge`, or `python -m pip install --user cmake`.
  - CUDA comes from modules: `module load u22/cuda/12.4`.
- **Build llama.cpp with `-DGGML_NATIVE=OFF`.** A build on `ada-gw1` uses that CPU's instructions and crashes on the GPU nodes with exit code `-4` (illegal instruction). Also pass `-DCMAKE_CUDA_ARCHITECTURES="61;75;80;86;89"` (61 = GTX 1080 Ti, e.g. gnode005), because the login node has no GPU to detect.
- **Wait for llama-server with `curl -sf`, not `curl -s`.** While it loads the model it answers 503, which `curl -s`
  counts as up; `main.py` then sees it down, starts a second server on 8082 and the bind fails (job 74716, 2026-11-12).
  Fixed in `runs/qwen-chain-v3.sbatch`; copy the `-f` into any new sbatch.
- **Default `lake` on ada is Lean 4.35.0**; inside `framework/`, elan switches to 4.29.1 from `lean-toolchain`.

## Tests (2026-11-18)

`cd harness && python -m pytest`: **1447 pass, 0 failed, 0 xfail** (~11 min with Lean). d7d12df added property-based
(Hypothesis), metamorphic and contract-output tests (`test_pbt_text.py`, `test_pbt_pipeline.py`, `test_metamorphic.py`,
`test_contract_outputs.py`); their 10 xfails (H1–H7) were fixed 2026-11-18. Golden tests read stored data:
`Requirements/parsed/*.json` must equal a fresh parse (regenerate after a parser change);
`test_field_provenance_replay` knows the 8 records whose stored `fields` predate H1 (`STORED_BEFORE_H1_FIX`);
the shape test knows ertms `4.3.4.2`, which H4 now correctly flags (`_CAUGHT_AFTER_H4`).

Before 2026-11-18: **194 pass, 0 skipped** (4 min with Lean; v11/chain-v5 added `test_v11_fixes.py` (28) and `test_l05_loop.py` (4). Earlier: `test_chain.py` is now 26: plus routing by intermediate result, constant result, PO1 repair, weak-spec witness, coder field feedback). If you see
skips, `networkx`/spaCy are missing (`pip install -r requirements.txt`): the graph tests skip silently. New: `tests/test_chain.py` (21: static
checks, PO diagnosis, single-step routing, coder, pipeline with a scripted model, repetition summary);
`test_arch.py` 15 (degrading); `test_req_graph.py` 15 (state entities, split rule, broken cycles).

### Qwen results (2026-11-14, jobs 76822–76826, 76932, 78269; all 18 SRS, 3 seeds)
End to end, sum over SRS of the per-SRS mean over seeds 42–44. peering and get real 0.2 parse to 1 requirement,
flagged at L0.5, so 0 specs reach the chain (their summary step exits 1). Per SRS: `runs/<doc>/qwen-chain-v5/summary.md`.

| Run | L0 specs | end to end | non-trivial e2e | non-trivial, model wrote code |
|---|---|---|---|---|
| chain-v4 strict (v10.1 L0) | 483 | 343.3 | 149.7 | – |
| chain-v4 fallback | 483 | 365.0 | 157.3 | – |
| chain-v5 strict on v10.1 L0 (ablation) | 483 | 372.0 | 163.7 | 56.3 |
| **L0 v11 + chain-v5 strict** | 517 | **390.3** | **193.3** | 64.0 |
| **L0 v11 + chain-v5 fallback** | 517 | **400.7** | **200.0** | 70.7 |

Funnel over all 718 L0 entries (P6): 609 compile (the stored `summary.compiles` = 615 is stale after
`--on-l0-fail loop` reruns), 517 pass L0.5, end to end 54 % / 56 % of 718 (75 % / 77 % of the 517),
non-trivial 27 % / 28 % of 718.

- L1/L2 alone (ablation vs chain-v4, same specs): better or equal on every SRS; beyond the seed spread on eirene_fun_7-2,
  eirene sys 15, gemini, keepass, phin, tcs. No regression.
- New L0: drops on gamma j (≈53 → 49), ertms (31–33 → 28–29), dii (5 → 3) that the ablation does not show, so they come
  from L0 v11. Not yet investigated.
- Most verified components are the harness skeleton; the model wrote the code for ~1/3 of verified non-trivial specs.
- Incidents: job 76825 landed on gnode042 (CUDA init failed → Qwen on CPU, 4 tok/s); cancelled and rerun excluding it.
  Job 76932 hit the 16G limit and the OOM killer took the Qwen server during microcare strict (21 CRASH spec-runs,
  kept in `runs/2005 - microcare/qwen-chain-v5.oom-damaged`); microcare strict rerun as 78269 with 32G. The sbatch now
  asks for 32G and exits at startup when the server has no usable GPU.

## Next steps (2026-11-18; full list with fixes in `docs/issues.tex`)

Done 2026-11-18: H1–H7; item 2 (parser: peering +1 spec-able requirement, get real 0.2 out of scope: no formalizable
requirements); item 4 (no default: strict and fallback are both reported, the user picks).

Done and removed from this list: chain-v3, chain-v4 and L0 v11 + chain-v5 Qwen runs; mid-submission; wiring L1/L2 into
`main.py`; `requirements.txt`. Older items are in git history.

**Results / L0 v11**
1. Find why L0 v11 lost end-to-end specs on gamma j (≈53 → 49), ertms (33 → 28–29) and dii (5 → 3): compare
   `qwen-v10.1/rep1` and `qwen-v11/rep1` for those SRS (the failures are mostly PO3).
2. ~~peering and get real 0.2~~ done (parser `<req>` rule; get real 0.2 out of scope). Rerun L0 on peering, keepass,
   ertms, eirene_fun_7-2 to pick up the 10 new entries.
3. Every chain repetition reads `qwen-v11/rep1`; run L0 ×3 if the spread should include L0.
4. ~~Default setting~~ decided: report strict and `--fallback-single` side by side.

**L1/L2 (chain path)**
5. Real two-component decompositions are rare; most splits fail PO3 on the second component (consumer of `Mid`).
6. Video search PO2: list properties (sorted, permutation, every wanted item in the results) do not survive `Mid`.
7. Specs that fail PO3 even as one component (`UC-administrator-add-user` looks contradictory; `…-remove-user`,
   `3.1.3/S1`, `3.1.3/S3`, `SI-1.2`, `REQ-1`, `REQ-4`, `REQ-6` not checked).

**L0 / spec quality**
8. Weak specs still reach L1/L2 and verify with stub implementations (fed back once in v11, then accepted).
9. Recurring L0 compile failures: `5.5/R1`, `DD-shipping-date`, `DD-credit-card-expiry-date`, `DD-location`,
   `UC-customer-checkout-an-order`.
10. Review the checked specs for meaning, not just compilation (see *Gotchas*).

**Graph path**
11. Rebuild the gamma j graph (`--until graph`, still version 1 in the tree) and rerun graph L1 ×3 with Qwen to measure
    degrading and graph v2.
12. Why `3.5.3/S2` and `3.1.3/S1` break the harness's own trace proof ("Expected type must not contain free variables").
13. Review the state entities by hand. Optional: Gemma run of L1 (`--model gemma`, needs `.env`), agent mode.

**Not built**
14. Lean implementation → Python (last step of the pipeline).
15. ~~`harness/reverify.py`~~ (done 2026-11-28), ~~`evaluation/metrics.py`~~ (done 2026-11-29), a benchmark system (`benchmark/bank_ledger/`).
16. A truly held-out SRS for L0 (video search was seen during v9; the other 16 were not used for design).
