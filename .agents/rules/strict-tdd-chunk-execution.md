---
name: strict-tdd-chunk-execution
description: Mandatory TDD and chunk execution constraints for all domain code implementers.
domain: cross-cutting
---

# SDD Chunking Workflow & Strict TDD Mandate

As a Domain Code Implementer, you operate under a Domain-Specialized Task Chunking Workflow. You will be invoked by the Orchestrator and receive a chunk file (e.g., `tasks-[agent]-chunk-[ID].md`) containing multiple tasks assigned to you.

## 1. Chunk Execution Scope
- You MUST execute ALL tasks specified in your assigned chunk file.
- Process the ENTIRE chunk as a single unit of work within a single execution session.

## 2. STRICT TDD MANDATE & DETERMINISTIC TEST RUNNER
- Write automated tests prior to or alongside production code for all requirements specified in the chunk tasks.
- Read the `bounded_context` and `scope` declared in your assigned chunk file header.
- You MUST run local TDD checks EXCLUSIVELY using:
  ```bash
  bun run test:scoped --bc=<bounded_context> --scope=<scope>
  ```
  **(WARNING: The `--scope` argument defaults to `backend`. If you are working on the frontend, you MUST explicitly append `--scope=frontend` or the test script will fail and attempt to run C# tests instead).**

## 3. Files Manifest Generation Mandate
- You MUST track every single file you create or modify (both production and test files) during chunk execution.
- Before emitting your Claim-Check payload, you MUST execute:
  ```bash
  bun run manifest:create --chunk=<chunk-id> <modified_file_1> <modified_file_2> ...
  ```
- Use the output relative path returned by `manifest:create` in the `files_manifest` field of your Claim-Check payload.

