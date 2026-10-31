---
name: audit-names
description: Audit names introduced by a change when the user wants to review new classes and functions or align identifiers with the domain. Explain roles and consolidation opportunities before proposing renames; apply renames when requested.
---

# Audit Names

Make names reveal the domain concept, lifecycle, and responsibility of the code they label.
Treat a hard-to-name object as a possible design problem before inventing another noun.

## Inventory the requested surface

Resolve the branch or PR base from the user's request or repository metadata.
Include the relevant uncommitted changes when auditing work in progress.
Start with introduced or materially changed production symbols; keep test and fixture names separate unless requested.
Use language-aware symbol tools when available, and verify definitions and callers in code.
If the requested inventory is exhaustive, account for all relevant changed files and identify any inspection gaps.

Read existing domain terms and follow the main flow from its entry point.
Compare each symbol's meaning with the names already used by neighboring models and callers.

## Explain roles before choosing words

For each name that needs attention, establish:

- The entity or action it represents, in one plain sentence.
- Its lifecycle: input request, persisted record, validated value, or active operation, as relevant.
- What responsibility it owns beyond carrying another object's data.
- Whether an established domain term already means the same thing.

Distinguish a confusing name from two concepts that should merge.
Keep separate types when they protect different validity, security, or lifecycle guarantees.
Prefer reusing an existing honest term over adding near-synonyms.
Choose domain-specific names where generic words such as context, connection, or manager obscure the role; those words remain appropriate when they describe the actual concept.

Present a compact table: current symbol and location, actual role, proposed name or consolidation, and reason.
For a large inventory, show the full list if requested, then discuss related groups in execution order.
Propose a preferred name with its tradeoff instead of generating a long list of synonyms.
Flag ambiguous domain meaning for discussion; infer routine spelling and consistency choices from established terminology.

## Apply an authorized rename

An inventory or naming discussion stays read-only.
When edits are requested, update the definition, references, imports, relevant tests, and maintained documentation as one coherent change.
Check whether identifiers are exposed in payloads, storage, routes, configuration, or external clients before changing them.
Preserve external representations for an internal rename; handle any requested contract change under the repository's migration policy.
Keep naming work separate from unrelated behavior changes.

Run the applicable type, lint, and focused behavioral checks, including pre-commit requirements.
Report the final vocabulary and any remaining semantic ambiguity.
Complete the repository's required commit workflow.
