---
name: simplify-change
description: Simplify a branch or feature when the user asks to prune complexity, reduce abstractions, consolidate ownership, or contain a sprawling change. Produce concrete cuts that preserve required behavior; implement when the request authorizes edits.
---

# Simplify Change

Find the smallest design that keeps the required behavior and makes its ownership clear.
Use the current repository's contracts and policies as authority.

## Establish what must survive

Identify the change's purpose, comparison base, required behavior, and explicit exclusions.
Include uncommitted work when that is the requested surface.
State the observable success condition and the behavior that must stay the same.
Inspect the representative flow and its callers before judging its structure.

For an audit or discussion request, report proposed cuts without editing.
For an implementation request, carry out justified changes within its scope.
Ask only when a cut changes a product guarantee or requires a material choice the user has not settled.

## Find complexity with a concrete cost

Inspect the changed production path first, then the tests, configuration, and documentation supporting it.
Consider these opportunities when the code demonstrates them:

| Opportunity | Evidence to establish | Smallest useful change |
| --- | --- | --- |
| Repeated policy decisions | The same fact branches across callers | Decide once at the owner and pass the result |
| Parallel models | Fields and meaning duplicate an existing contract | Reuse the owning model; retain separate types when semantics differ |
| Generic execution framework | Callers reconstruct ordinary control flow through metadata or registries | Use direct functions and the established runner |
| Shallow indirection | A layer forwards data without hiding a decision or invariant | Inline or move the behavior into its real owner |
| Optional required state | Supported callers already possess the value | Require it at the boundary and remove the fallback |
| Repeated reads or conversions | A flow reloads known data or converts a value out and back | Carry the validated value or batch the actual reads |
| Unsupported defensive path | A branch handles a state excluded by an enforced contract | Make the contract explicit and fail visibly on violation |
| Redundant verification | Assertions repeat configuration, counts, or tooling guarantees | Keep the check that proves the distinct product failure |

These are investigation prompts, not automatic deletion rules.
For each proposed cut, identify what obligation the code currently serves and where that obligation will live afterward.
Check callers, registration, serialization, persisted data, and documented external contracts as relevant; a missing direct reference alone does not prove a feature is unused.
Treat fewer lines or fewer classes as evidence of a smaller surface, not as the success criterion.

## Choose cuts that fit the change

Present material choices as: current cost → proposed cut → behavioral effect → evidence.
Recommend the highest-value coherent cut first.
Separate required correctness work from optional cleanup and unrelated pre-existing problems.
If a deeper cleanup can wait, explain why deferring it preserves the current guarantee.
Get agreement before reducing required scope for an 80/20 tradeoff.

Keep the distinction between normal-operation correctness and deployment overlap.
Apply the repository's accepted deployment policy rather than inventing compatibility requirements.
Preserve migration history and existing data obligations even when application compatibility is unnecessary.

## Implement and prove the result

Keep the system working through small coherent edits.
Remove the replaced path and update its callers together, rather than adding another route through the same complexity.
Reuse established configuration and public interfaces where they fit.

Use the relevant existing workflow and checks.
For a new regression test, name the concrete failure it catches beyond existing coverage, and test observable behavior at the cheapest stable seam.
Preserve security, isolation, data integrity, and approval guarantees while allowing implementation freedom.
For development tooling, prefer exercising the real workflow and native validators when those already prove success.

Finish with what became simpler, what behavior changed or stayed equivalent, validation actually run, and any meaningful deferred work.
Follow the repository's commit and pre-commit requirements.
Stop when the agreed behavior works and required checks pass; expand verification only for a new failure or unresolved concern.

## Skill maintenance

When changing this workflow or its companion skills, consult [History evidence](references/history-evidence.md) for the preferences and their limits.
Ordinary use does not require reading it.
