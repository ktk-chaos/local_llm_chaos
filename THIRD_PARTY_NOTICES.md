# Third-party provenance and notices

Initial inventory, 30 November 2026. **Not a completed license clearance.** PolyForm Noncommercial 1.0.0 with the [additional individual-use permission](ADDITIONAL_PERMISSION.md) applies to original Local LLM Chaos contributions, not automatically to third-party material. Preserve upstream licenses, copyright and NOTICE files, and identify modifications when required. Do not redistribute unreviewed components.

## Known upstream repositories

Links below are recorded in existing project documentation. Exact imported revisions, license texts and redistribution obligations remain to be verified against local artifacts.

| Component | Original repository | Project relationship |
|---|---|---|
| Hermes Agent | https://github.com/NousResearch/hermes-agent | Historical runtime v0.23.3; active migration lab v1.0.0 |
| Hermes official plugins | https://github.com/NousResearch/hermes-official-plugins | Advanced Delegation |
| llama.cpp | https://github.com/ggml-org/llama.cpp | Reference inference engine |
| PolyStrata | https://github.com/simplexai-labs/PolyStrata | Active inference engine |
| Hermes Readonly Guard | https://github.com/mciocchi/hermes-readonly-guard | Guard integration reference |
| Elephant Goldfish Model | https://github.com/google/elephant-goldfish-model | Review methodology reference |
| Ponytail | https://github.com/DietrichGebert/ponytail | Skill adaptation |
| Hermes Agent Self-Evolution | https://github.com/NousResearch/hermes-agent-self-evolution | GEPA research reference |
| Hermes Curator Evolver | https://github.com/pingchesu/hermes-curator-evolver | Maintenance research reference |
| Hermes Self Improvement | https://github.com/ryonakae/hermes-self-improvement | Alternative research reference |
| Turn Budget Guard | https://github.com/argszero/cordis-plugin-turn-budget-guard | Reviewed candidate, not installed |

## Local artifact evidence — 30 November 2026

The private snapshot report records local Git HEAD and origin candidates; the accompanying 116-file review archive was checked against its SHA-256 manifest. The following entries are based on local license texts, package manifests, catalog records or Git metadata, not on independent verification of remote commit objects. A local checkout or package version does not prove that every active file is unmodified. Keep these records separate from a redistribution decision.

| Component | Origin recorded locally | Local revision / version | License evidence |
|---|---|---|---|
| Hermes Agent | https://github.com/NousResearch/hermes-agent | `8dcdda84eeb0f1164df6e71a9393fbba4f85b49f` | MIT, Nous Research |
| Advanced Delegation | https://github.com/NousResearch/hermes-official-plugins | catalog SHA `13b2c1c9c8204bf333df240b2aacf98c3e6250b7` | MIT, Nous Research |
| Readonly Guard | https://github.com/mciocchi/hermes-readonly-guard | `1f2d12e215fe95c7b2ecf743ef06e12f07a0ff68` | MIT, Matt Ciocchi |
| Skill Router | https://github.com/xXLODXx/hermes-skill-router | `7b27e37958617d6dfd682fd5d44202e74e4d0d76` | MIT, Skill Router contributors |
| Loaded Skills Indicator | https://github.com/yugasurfer/loaded-skills-indicator | `1c501473b192a45cbb36d08d1bc8c51f940ea416` | MIT, yugasurfer |
| Hermes OTel | https://github.com/briancaffey/hermes-otel | catalog SHA `32554cf76c8dbeb8d382eaff9007112abf3f7b2c` | Apache-2.0 |
| DeepSeek Harness / Web App / Compaction Basic | https://github.com/deepseek-ai/deepseek-harness | 0.2.2-rc.5 (Web App and Compaction Basic manifests) | MIT, DeepSeek; original license texts collected |
| Plugin Hub | https://github.com/dshplugin/dsh-plugin-hub | dsh-plugin 2.4.4 | MIT declared in manifest; full notice pending |
| Skin Lab | https://github.com/soarGuo/dsh-skin-lab | 1.0.4 | MIT declared in manifest; full notice pending |
| Tool Governor | https://github.com/George-Java/dsh-tool-governor | 1.1.0 | MIT declared in manifest; full notice pending |
| Dafeiyu | https://github.com/QCYTSN/dsh-dafeiyu | 0.1.23 | Manifest points to ASSET_LICENSE.md; not collected, no redistribution clearance |
| PolyStrata | https://github.com/simplexai-labs/PolyStrata (project record) | directory suffix d62dfac; no .git | MIT, Niko1221 / Strata contributors and VecSzn / PolyStrata contributors |
| Graphify | https://github.com/Graphify-Labs/graphify | local clone `02c27dc246cd7bc359d0f4acaf53a3fce595bc1e`, manifest 0.9.120 | Apache-2.0 and historical MIT notice; installed runtime version not established by this clone |
| Caveman | https://github.com/JuliusBrussee/caveman | `47c61be2d10a354f0c5cbe2b90959d24c06b16c6` | Apache-2.0 from 3.0.0, historical MIT notice; determine exact copied Skill revision |
| Dependency Doctor / Scope Creep Detector | https://github.com/Shubhamsaboo/awesome-llm-apps | local clone `14c5f8ff0094659f321801385d2b52ccc65fea3b` | Apache-2.0 declared in both Skill headers; source repository license collected |
| UI/UX Pro Max | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | `bde080f4c6d546fea1313bff76960c99045b2ae7` | MIT, Next Level Builder |
| Unslop | https://github.com/heydamir/unslop | `620163eedb3529d9cd23a3994ed8d287d06f760d` | CC BY 4.0; local clone only, active use not established |
| Ponytail | https://github.com/DietrichGebert/ponytail (project record) | exact source revision pending | MIT, DietrichGebert |
| Grill for Unknowns | https://github.com/nicobailon/grill-for-unknowns | adapted Skill declares 0.1.4 | MIT, Matt Pocock and Nico Bailon |
| Archify | https://github.com/tt-a1i/archify; original lineage https://github.com/Cocoon-AI/architecture-diagram-generator | exact local source revision pending | Apache-2.0 and NOTICE collected; separately versioned Harness adapter MIT; bundled Skill follows its pinned source license |

### Release constraints found in local artifacts

- Caveman and Graphify retain historical MIT grants alongside current Apache-2.0 licensing. Preserve applicable historical notices and identify the revision of the copied material.
- Archify's NOTICE distinguishes its Apache-2.0 runtime, MIT Harness adapter and bundled Skill license. Do not assign one blanket license to all three.
- Dafeiyu's asset license was not collected. Do not redistribute its assets.
- The Reactive UI snapshot includes original-project SVG approximations described as inspired by Darkest Dungeon. Their provenance statement is not a legal clearance; keep the symbols and visual references out of a public release until reviewed.
- Local adapter code, modified upstream files and original contributions must be classified per file. Do not apply the project PolyForm terms to upstream code in a way that removes upstream grants.
- The snapshot excluded live configurations, credential-field candidates and the private theme specification. No raw snapshot contents have been committed through this provenance update.

## Hermes v1.0 upstream verification — 11 December 2026

The upstream `v1.0.0` tag resolves to [`2e0157dd930767521e3f9ed1a7f61a7b59a0576d`](https://github.com/NousResearch/hermes-agent/commit/2e0157dd930767521e3f9ed1a7f61a7b59a0576d). The [LICENSE at that revision](https://github.com/NousResearch/hermes-agent/blob/2e0157dd930767521e3f9ed1a7f61a7b59a0576d/LICENSE) states MIT, copyright 2025 Nous Research, and includes a third-party credentials/fork notice: redistributions must use their own Google Cloud OAuth client credentials. This is upstream revision and license verification for the version named in the public migration documentation, not a fresh local tree/hash audit or redistribution clearance. The earlier v0.23.3 local revision remains a separate historical record. No upstream source or credentials are redistributed by this documentation update.

## Provenance pending local inspection

Cordis exact source revision and license; Strata and RustingStrata; exact copied Skill revisions; Dafeiyu asset license; full notices for manifest-only packages; other installed plugins, Skills, dependencies, fonts and visual assets. Recover exact original repository/package URLs and revisions from local manifests, Git remotes and original archives. Do not guess missing origins.

## Additional upstream references — 1 December 2026

These are dependency-only or documentation references; no source is redistributed. Version-specific upstream LICENSE files were inspected for the three optimization libraries.

| Component | Upstream | Recorded version / license |
|---|---|---|
| DSPy | https://github.com/stanfordnlp/dspy | 3.3.0; MIT, Stanford Future Data Systems |
| GEPA | https://github.com/gepa-ai/gepa | 0.1.1; MIT, Lakshya A Agrawal |
| LiteLLM | https://github.com/BerriAI/litellm | 1.111.0; MIT outside separately licensed enterprise directory; Berri AI |
| caveman-commit | https://github.com/JuliusBrussee/caveman/tree/main/skills/caveman-commit | Upstream reference; exact local origin/revision pending |
| commit-archaeologist / project-graveyard / thinking-out-loud | https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/agent_skills | Upstream references; exact local origins/revisions pending |

## Model artifacts

Model candidates are linked in [Model Lab](research/model-lab/README.md). Record original base model, fine-tune, quantizer, GGUF repository, exact revision and applicable license separately before redistributing any weights or derived artifacts. Listing a model does not grant redistribution rights.

## Research reference — KeepRoLLMing (1 December 2026)

[KeepRoLLMing](https://github.com/danielebruneo/KeepRoLLMing), danielebruneo and upstream contributors, AGPL-3.0 as recorded in the prior project review. Reference for reasoning interception, repetition detection and recovery under [HAR-09](research/reasoning-loop-guard/README.md). The examined RLSFinalizer reportedly decides at finalize(); the exact reviewed revision and license text were not collected in this update. Owner decision: independent mechanism, no fork for now. No upstream code is imported by this documentation change.

## Attribution and reuse policy

- Credit original authors/copyright holders and link the original repository when publishing third-party work.
- Distinguish copied or modified code, dependency-only use, architectural ideas/research references and independently authored work.
- Preserve applicable upstream licenses and required notices; document modifications and the source revision where available.
- Do not present adapted third-party implementations as wholly original. The project license applies only within the rights the project can grant; it does not supersede upstream grants.
- Keep unreviewed materials out of release artifacts. An attribution entry does not itself establish permission to redistribute.

## Import checklist

For each component record original repository and author/copyright holder, exact revision/version, upstream license and NOTICE, local files affected, whether copied/adapted/dependency-only/research-only, modifications, and redistribution decision. Include required original notices with distributed files. This inventory does not replace upstream license texts or mandatory NOTICE files.
