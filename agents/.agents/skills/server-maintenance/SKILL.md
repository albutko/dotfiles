---
name: server-maintenance
description: Diagnose Linux development-server memory pressure or unresponsiveness and clean up stale processes, containers, build caches, and disk usage. Use for host maintenance, not application bug diagnosis or production operations.
---

# Server maintenance

Restore development-server headroom while preserving active work and persistent data. Start with evidence, reclaim a specific resource, and measure the result. Creating or editing this skill does not authorize host cleanup.

## Inspect first

Run `bash <skill-directory>/scripts/snapshot.sh`. It is read-only, bounds external commands, and reports unavailable checks. Keep command output short and avoid process environments or full command lines that may contain credentials.

Use the snapshot to choose the next investigation:

- **Memory:** Use available memory, memory pressure (PSI), and current swap-in/out together. Low free memory alone is normal with filesystem cache; occupied swap alone does not prove current thrashing. Check CPU and I/O pressure when responsiveness is poor without memory pressure. Compare samples over a short interval before claiming a trend.
- **Ownership:** Attribute large processes to their parent, working directory, service manager, or container/cgroup. Docker/Kubernetes workload processes appear in host process lists too; do not add their RSS to container memory as separate usage. Summed RSS can also double-count shared memory.
- **Staleness:** Establish that an owning task or session has ended or a resource is obsolete. Process age, PPID 1, low CPU, a container's stopped state, or a suggestive name alone do not prove it is disposable. Inspect exact IDs and deterministic ownership metadata; ask when ownership remains unclear.
- **Disk:** Check filesystem space and inodes, then inspect only the implicated directories with bounded, same-filesystem scans. Cache pruning usually reclaims disk, not live process memory. Avoid a recursive whole-home scan on a struggling host.

Keep diagnostics sequential and lightweight during pressure. Bound Docker, Kubernetes, journal, and filesystem commands with timeouts; report timeouts as unknown results. `docker system df` can itself be slow: request it only for disk investigation. Check kernel OOM evidence if readable; state when permissions prevent inspection rather than automatically escalating.

## Act within the requested scope

An explicit request to clean this development server authorizes cleanup of confirmed abandoned development processes and disposable generated artifacts. An audit request authorizes inspection only. Preserve prior authorization; do not ask again for an action already covered by it.

For each candidate, establish its exact identity, owner, expected benefit, and effect before acting. Recheck identity immediately before mutation, since PIDs and resource state can change. Perform one bounded cleanup at a time.

| Candidate | Action and boundary |
| --- | --- |
| Abandoned compiler, test worker, watcher, or development server | Verify its task has ended; terminate the exact process or its verified job through its normal owner, using graceful shutdown first. A current agent, editor, shell, or another session's active job stays running. |
| Container or local Kubernetes environment | Inspect exact container IDs, Compose labels/project paths, mounts, and workload ownership. Use the owning project's shutdown command. Confirmed abandoned disposable containers can be stopped/removed; an active or uncertain environment needs explicit authorization naming it. |
| Build cache, dangling image, or generated output | Inspect usage and use the tool's scoped, age-filtered cleanup where supported. Preserve active builds and useful shared caches. State that rebuilding will cost time; measure reclaimed disk separately from memory. |
| Worktree or source checkout | Use the available `audit-worktrees` skill to assess it. Preserve uncommitted and untracked work; deletion requires authorization for the concrete candidate and compliance with that skill. |
| Logs and temporary files | Use the owning tool's retention/cleanup mechanism on identified disposable data. Preserve diagnostic evidence and files used by live processes. If deleted files still hold space, identify their open-file owner before proposing a restart. |

An authorization gap should produce one concise question naming concrete targets, impact, and the reason approval is needed; finish independent inspection first. Do not add a universal confirmation gate for routine authorized cleanup.

Protect database files, Docker volumes, Kubernetes persistent volumes, credentials, source changes, and session history. Their deletion requires an explicit request covering the named data and its loss. Avoid broad `pkill`, `killall`, process-name matching, `docker system prune`, volume pruning, and `git clean/reset` as cleanup shortcuts. If graceful termination fails, report the exact surviving process before requesting force unless force was already authorized. Zombies need their parent to reap them; killing a zombie does not reclaim meaningful memory.

Kernel cache dropping, disabling swap, rebooting, and restarting Docker/Kubernetes or host services are not routine memory cleanup. Use them only when specifically justified and authorized. Capture the relevant evidence before any restart.

## Blockparty on this server

The development Kubernetes cluster can live inside a Docker controller container. Inspect its ownership and live workloads before treating its memory as a leak or stale state. Processes running as root or service UIDs may belong to this cluster, not to an abandoned host shell.

Read the checkout's current `AGENTS.md` and maintenance targets before invoking them. Resolve Compose project/config paths from container labels and verify the current Kubernetes context before any mutation. A Make target called `clean`, `down`, or `kill` is not evidence that its effects fit the requested cleanup.

Run heavy TypeScript checks, Vitest, and web builds sequentially on this host. Do not start a build or test suite to validate host cleanup. Keep source checkouts and large dependency caches on the primary repository's filesystem, outside `/tmp`.

## Verify and finish

Repeat the relevant snapshot measurements after cleanup. Report before/after available RAM, pressure and swap activity, or disk space as appropriate; list exactly what was stopped or deleted. Verify that a stopped managed resource remains stopped rather than being immediately recreated. A memory drop alone does not establish that an application leak is fixed.

If remaining usage belongs to active workloads, say so and offer the smallest concrete next choice. Propose persistent limits, swap sizing, log retention, or scheduled maintenance only when evidence supports them; changing those settings or installing timers requires the user's requested scope to cover it. Recurring cleanup must not automatically kill work based on age or memory thresholds. Stop when the requested cleanup is complete or remaining actions need an ownership decision.
