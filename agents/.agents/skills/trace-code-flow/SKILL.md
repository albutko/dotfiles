---
name: trace-code-flow
description: Trace a concrete behavior through existing code when the user wants to understand a flow, locate responsibility, or walk through a proposed change before editing. For bug repair, use the debugging workflow instead.
---

# Trace Code Flow

Give the user a code-grounded explanation they can use to make a design decision.
Start with a concrete action and follow execution order, rather than listing files or classes.

## Establish the question

Use the user's scenario and current checkout to identify the entry point and desired outcome.
If reviewing a branch, identify its base and distinguish existing behavior from introduced behavior.
Follow the current request's scope: explanation is read-only; an implementation request may continue into edits after the relevant uncertainty is resolved.

## Follow one complete path

Trace input → boundary checks → domain operation → state change → returned or visible result.
Use real symbol names and clickable file locations.
At each meaningful transition, explain:

- What information arrives, where it came from, and what it represents.
- Which checks have already established validity or permission.
- Which function owns the next decision, and why that responsibility belongs there.
- What changes or fails, and what the caller observes.

Follow delegation far enough to identify the actual owner; a wrapper calling another wrapper is not an explanation.
Mark uncertainty when a dependency or runtime fact is unavailable.
Separate code-backed behavior from intended behavior and design suggestions.

Once the main path is clear, trace only the alternative scenarios that change the answer.
For example, refresh and opening a shared link may have different sources of state even when both display the same resource.
Explain precedence where multiple sources can write the same state.

## Make the decision visible

Lead with the behavioral answer, then show a compact path and the few code locations that prove it.
Highlight repeated decisions, round-trip conversions, or responsibilities spread across callers when they affect the user's question.
Explain the consequence before suggesting a refactor.
Preserve useful existing behavior when evaluating a proposed change.

If the user requests an interactive walkthrough, give an overview and work through one coherent part per exchange.
Otherwise, deliver the complete focused explanation without adding approval checkpoints.
Use a diagram when it clarifies state or ownership; create a separate artifact only when requested or needed for the deliverable.

The trace is complete when the entry point, decision owner, state source, and observable outcome are accounted for, with unresolved facts identified.
It need not explain every helper on the path.
