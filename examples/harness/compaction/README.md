# Harness — compaction configuration correction

For the isolated DeepSeek Harness 0.2.2-rc.5 web installation. See [context-management research](../../../research/context-management/README.md) and [platform documentation](../../../docs/platforms/deepseek-harness.md) for the diagnosis and limitations.

The [fragment](compaction.fragment.yml) reproduces the relevant list item from all four captured, modified Web App presets. It is not a full preset, an automatic patch or an upstream runtime modification. The full upstream presets are not redistributed here. The original [MIT notice](UPSTREAM_LICENSE.txt) accompanies the adapted fragment.

## Configuration

- contextWindow: 131072
- maxTokens: 16384 in the active provider model entries (profile-specific)
- headroomTokens: 8192
- thresholdRatio: 0.8
- retainRatio: 0.16

The previous default headroom of 65536 together with maxTokens=32768 made the calculated threshold 32768 tokens. The revised calculation is min(131072 × 0.8, 131072 − 16384 − 8192) ≈ 104858 tokens. This is a calculated threshold, not an empirically measured boundary.

## Manual application (version-specific)

1. Stop the target Harness instance and confirm that the relevant installed package versions and preset structure match the documented environment. Do not change older or separate installations.
2. Locate the installed @deepseek-ai/dsh-web-app/presets directory and back up the four files: cordis.patch.yml, minimal.patch.yml, ptc.patch.yml and standard.patch.yml. Back up the active profile cordis.patch.yml separately.
3. In each preset locate its existing compaction-basic list item. Add only the three config values shown in the fragment, preserving indentation and neighboring entries. If there is already a config mapping, merge deliberately rather than adding a duplicate key. Stop if the expected entry is missing or ambiguous.
4. In the actual profile, verify contextWindow and the intended maxTokens values. Do not blindly overwrite the full profile or credentials. The original profile is not included in this repository.
5. Check YAML syntax, inspect the diff and restart the intended instance. Verify basic operation and monitor compaction during a normal workload. Keep tool-result pruning separate from compaction.
6. If a regression occurs, stop that instance and restore the affected backups, checking that unrelated newer changes are not lost. Package updates may overwrite local preset edits.

No automatic changes to runtime code, summary limits, cache settings or sampling are part of this example.

## Evidence

The four original post-change preset files were collected and their SHA-256 values verified. The compaction-basic list item was checked in each. Source hashes:

| Preset | SHA-256 of captured post-change original |
| --- | --- |
| cordis.patch.yml | `bdfbbb7352b6a41b561558f5376056da344ef167a98f8c9d6eaf4dd9d03dd639` |
| minimal.patch.yml | `aa9ed06a3feb3f97e558f8270e6285303f10b0726decfccaf99ec508a72d6118` |
| ptc.patch.yml | `a72fda8bebdc8e4733b185fa8e1472d03114e4b5046a728124ff891a17e2397d` |
| standard.patch.yml | `6da22fde272e7d2184dd77f1a80e2c99eedf3dff50b167e33438ef7e9429ea2d` |

The previous local session reached approximately 63.8K tokens without compaction. A later recorded Tiel session triggered compaction near 105118 tokens, consistent with the calculated threshold. Summary fidelity and recovery remain unverified; no matched speedup or universal compatibility is claimed. The original pre-change backup files were not in this export, so this is not a byte-for-byte before/after diff. The published fragment has not been installed or executed independently.
