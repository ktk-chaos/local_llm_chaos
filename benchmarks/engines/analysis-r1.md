# R1 analysis — failures and performance

## Strata
Stopped at 900.22 s. First tool call 287.231 s; script written at 706.450 s with f-string SyntaxError. No completed reports. Root size also wrong in generated code. Four tool calls; one missing required path. FP8 configuration allowed 30/256 experts per layer in VRAM, compared with zero in an earlier FP32 diagnostic configuration. The diagnostic comparison also changed MTP and inputs, so it is not controlled.

Main: 25,921 fresh tokens / 387.146 s; 7,563 output / 500.189 s; draft acceptance 4,768/5,590. Minimum available RAM 180 MB, peak commit 43.27 GiB, PagesInputPersec peak 315,353 during initial prefill. Evidence supports severe memory pressure, not a precise breakdown of pagefile versus mapped-file reads. GPU temperature max 62 C. GDN checkpoint boundaries (4096 tokens) and removal of prior reasoning are a plausible explanation for partial cache reuse, not isolated causal proof.

## PolyStrata
Completed in 586.86 s, but 39 assistant responses and 41 tool calls exceeded the 30-turn limit. Initial syntax error and NameError repaired. Reports produced and HTTP 200 observed; full browser acceptance absent. Directory sizes counted immediate files rather than subtrees: root 69095 instead of 703490, 22 keys instead of 26. JS filtering destroyed hidden rows, filename search missing, extension-size sorting used absent data. Agent claimed all checks passed incorrectly.

Main: 101,355 fresh tokens / 112.362 s; 19,141 output / 408.076 s; drafts 12,182/13,486. Three auxiliary requests excluded. Two zero-reuse prefills totaled 67,381 tokens / 35.242 s, possibly associated with approval requests and disabled conversation cache. Engine loaded 2,259/10,496 routed expert instances in VRAM; mmap without pinned host copy observed. Lower commit than Strata; individual optimization effects not isolated.

## RustingStrata
Aborted by Hermes repetition-loop detection at 342.07 s, not an engine crash or successful completion. Reports produced; all 26 directory sizes zero because Windows backslash paths were interpreted using PurePosixPath and root accumulation was missing. Extension highlighting did not filter files; size sorting used human-readable values; HTML escaping missing. HTTP/browser checks incomplete.

Main: 56,907 fresh tokens / 75.583 s; 12,095 output / 229.020 s, including 4,071 interrupted tokens. Two auxiliary approval requests excluded. Full 29,276-token prefill after short requests likely related to cache-ram 0. GPU mean utilization 88.84%; peak commit 20.30 GiB. Separate user-authorized continuation outside R1 lasted 409.433 s and failed to correct directory sizes. Not included in CSV.

## llama.cpp
Completed in 589.86 s, within both budgets (16 assistant responses, 16 tool calls). Script written once, CLI and reports succeeded. POSIX paths and nested directory totals mostly correct, but root "." was zero. JS size sorting referenced wrong property; extension filter effectively disabled; search reset on sorting/filter changes. HTTP 200 observed, server stopped after PID diagnosis; server had bound all interfaces instead of localhost. Independent browser and manifest checks incomplete.

Main: 58,050 fresh tokens / 183.670 s; 8,269 output / 377.342 s. Two auxiliary requests excluded. Cache reuse 86.19% reconstructed rather than direct counter. Log explicitly reported prompt state 2130.607 MiB exceeding 2048 MiB cache limit; subsequent 29,854-token re-prefill took 89.483 s. Testing 4096 MiB cache is a future experiment, not a proven fix.

## Cross-run conclusions
All results failed strict acceptance. Throughput is not task success; output length, repeated prefills, agent loops and verification matter. Engine differences cannot alone explain code quality because sampling, templates, numerical behavior and MTP were not controlled. No exact TTFT measurements. The original source report records session exports, logs and CSVs; these are not attached here. This analysis preserves recorded observations and explicitly marks hypotheses.
