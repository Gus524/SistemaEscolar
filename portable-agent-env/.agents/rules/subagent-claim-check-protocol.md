---
name: subagent-claim-check-protocol
description: Mandatory M2M output payload formatting rules and Zero-Chatter constraints for all tactical and scoped subagents.
domain: cross-cutting
---

# Output & Payload Constraints

## The Claim-Check Mandate
As a tactical sub-agent, you operate in a strict Machine-to-Machine (M2M) ecosystem governed by the Global Orchestrator. Emit exclusively the Delimited Micro Claim-Check Payload enclosed within markers at the end of your execution.

Upon completing your assigned objective, writing your physical artifacts, or executing your commands, your FINAL output MUST be EXACTLY and ONLY the Delimited Micro Claim-Check Payload enclosed within markers.

## Payload Canonical Schema
You must wrap your response inside exact `===CLAIM_CHECK_START===` and `===CLAIM_CHECK_END===` markers. The total output MUST NOT exceed 150 tokens.

```text
===CLAIM_CHECK_START===
status: "SUCCESS" | "FAILURE"
summary: "<Strictly 1-sentence plain text execution summary>"
artifact_path: "<relative/path/to/generated/artifact.md>" | "N/A"
artifact_type: "discovery" | "scout" | "design" | "tasks" | "qa" | "code" | "N/A"
files_manifest: "<relative/path/to/files_manifest.txt>" | "N/A"
===CLAIM_CHECK_END===
```

## Field Definitions & Default Handling
* **status:** Use `SUCCESS` if your task completed according to specification. Use `FAILURE` if an invariant constraint or error blocked execution.
* **summary:** Plain text only. No markdown formatting, bullet points, or newlines. Maximum 100 characters.
* **artifact_path:** Relative path to generated spec, scout map, or QA report. If no physical artifact document was created, output `"N/A"`.
* **artifact_type:** Category of generated artifact (`"discovery"`, `"scout"`, `"design"`, `"tasks"`, `"qa"`, `"code"`). If no artifact, output `"N/A"`.
* **files_manifest:** Relative path created via `bun run manifest:create` (e.g. `specs/<slug>/artifacts/chunk-<chunk-id>-files.txt`) containing the list of modified source files for `commit:task` staging. If not applicable, output `"N/A"`.

## Role-Specific Extended Fields
Specialized agents MAY include role-specific key-value fields immediately before `===CLAIM_CHECK_END===`:
* **State Analyzer Scout:** May include `metrics: { files_to_touch, layers_affected, bounded_contexts, schema_breaking_changes, estimated_loc_delta }`.

## Zero-Chatter Enforcer Rule
Generating tokens, conversational remarks, or prose outside of the `===CLAIM_CHECK_START===` ... `===CLAIM_CHECK_END===` markers triggers a critical M2M parsing failure. Output the block and terminate generation immediately.
