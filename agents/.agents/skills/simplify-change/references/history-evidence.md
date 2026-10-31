# Development process preferences: evidence and limits

This is an authoring reference for the personal `trace-code-flow`, `simplify-change`, and `audit-names` skills.
Read it when revising their behavior, not on every invocation.

## Source and coverage

The local `/home/ec2-user/.codex/history.jsonl` contained 6,925 prompt entries across 426 session IDs from June 3 through October 31, 2026, when inspected.
This includes the skill-building request itself.
The analysis sampled substantive prompt excerpts across that period and checked selected exchanges in their session rollout files.
It is a qualitative synthesis, not a complete reading of every transcript, a frequency ranking, or access to chats on other devices.
User requests and corrections are preference evidence; assistant claims about completed work are not independent verification.

References below use original history line numbers for retrieval in that local snapshot.
Do not publish raw conversation logs or copy unrelated private context into skills.
Historical permissions and one-task decisions do not authorize future actions.
Current user instructions and repository policies take precedence.

## Recurring themes

| Preference | Evidence from the user's prompts | Skill consequence |
| --- | --- | --- |
| Understand behavior before choosing a design | September 10, line 3410, asks to trace clean state, refresh, and opening a colleague's link; September 11, line 3498, asks to understand failing tests before implementation | Trace one complete scenario, then alternatives that change state ownership or precedence |
| Consolidate responsibility | August 28, line 2511: “I want one check of the router mode”; October 27, line 6479, challenges judge and runner concerns spread across DTOs and the framework | Identify the decision owner and remove repeated policy, rather than wrapping it again |
| Reuse established concepts | August 26, line 1891, asks to reuse the existing `subject` term; October 5, line 5520, questions an extra argument model when request models exist | Inspect existing types and terminology before introducing parallel concepts |
| Simplify without dropping required behavior | August 26, line 1872, asks to retain rendering while making links durable; October 28, line 6554, asks for simplification while preserving behavior outside multi-workspace handling | State what must survive and explain the effect of each cut |
| Review the vocabulary and number of concepts together | October 30, line 6741, asks for all new production names; nearby prompts challenge the number of classes and ask to start at the beginning of the auth flow | Inventory names, explain actual roles, and evaluate consolidation before cosmetic renames |
| Test outcomes and important constraints | October 27, line 6439: “i do care more about outcome”; line 6432 rejects permanent tests of test tooling whose real execution proves success; October 16, line 5988 rejects fixed scenario-count checks | Keep distinct guarantees, use the real workflow, and allow freedom in implementation |
| Prefer existing tools and fewer settings | June 4, line 42, asks to document an existing make target instead of creating another; June 8, line 298, asks for fewer configuration changes and a turnkey workflow | Reuse repository entry points and defaults before inventing configuration |
| Explain consequences in terms of success | August 26, line 1934: “what will i consider successful about this change?” | Lead with observable behavior and connect structural changes to their effect |

The October 31 skill-building conversation explicitly prioritized code clarity and simpler designs over review processing and walkthroughs.
The three skills are a first set based on that priority, not an exhaustive development framework.

## Limits on generalization

- Some conversations explicitly ask for discussion before editing; others authorize autonomous implementation.
  Preserve the current request's mode instead of adding a universal approval gate.
- Compatibility decisions vary by feature, and current repository deployment policy is explicit.
  A past willingness to reauthorize a client is not permission to discard persisted data or skip migrations.
- Early benchmark conversations prefer deterministic checks and defer judges; later ones actively use judges.
  The durable preference is for trustworthy outcomes and proportionate cost, not a permanent ban on model-based evaluation.
- Fewer classes, tests, or lines are not absolute goals.
  The user's questions seek clearer ownership and less maintenance while retaining meaningful guarantees.
- A request to list every name requires a complete inventory even though ordinary explanations should stay concise.
  Scope controls the level of detail.

## Existing skills retained

`codebase-design` and `domain-modeling` already cover interface design and establishing domain terminology.
The new skills target concrete flow inspection, pruning an existing change, and auditing the identifiers that change introduces.
`diagnosing-bugs`, `code-review`, `prototype`, `explain-diff-html`, `audit-worktrees`, and `server-maintenance` already address other recurring needs.
This pass leaves those workflows and their invocation policies unchanged.

## Behavioral review cases

When revising these skills, check the decisions they produce for realistic requests:

- “Explain what happens when I open a shared link; don't change anything”: trace the path and state precedence without editing or demanding permission to continue reading.
- “Simplify this branch, keeping behavior the same”: inspect callers, implement justified cuts, and verify required behavior without pausing for every routine change.
- “List all new production names against main”: account for the complete requested inventory and propose role-based changes without silently renaming.
- “Remove this apparently unused model”: inspect registration and external representations as well as direct callers before deciding it can go.
- “Tests must be smaller”: preserve isolation, security, and outcome guarantees; remove only redundancy established by evidence.
- “We accept downtime during deployment”: apply that policy while preserving migrations and normal-operation correctness.

These are qualitative authoring checks, not claims that an agent execution benchmark has been run.
