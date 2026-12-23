# Guards

This document describes `vaibe instance guards` and maps the old vault checks to their owners in the package-based architecture.

## Discovery

From any directory inside an instance, resolve its root using the Instance `vaibe.yaml`. Discover definitions in these locations:

- `.vaibe/packages/core/guards/`
- `.vaibe/packages/<package>/guards/` for the other installed packages
- `.vaibe/instance/guards/` for checks specific to this workspace

Use one `vaibe.yaml` per named guard directory. Packages may override their guard directory with `package.guards.directory`. A missing guard directory is valid. Invalid guard definitions and unsupported checker types produce a run error. Use `package/<package>/<name>` for packaged guards and `instance/<name>` for instance guards. The command runs core first, other active packages alphabetically, then the instance. Within each owner, it sorts by guard name. Equal names from different owners each run.

## Execution

Start with declarative guard definitions that select a check implemented by the CLI. Definition files provide the check type, settings, and severity. Installing a dependency registers data for review, while running guards evaluates only supported checks. Keep arbitrary process execution outside the first version. Any later executable extension needs explicit trust and a defined read-only execution boundary.

Example:

```yaml
schema:
  kind: Guard
  version: 1.0
name: rule-entrypoints
summary: Checks that each rule manifest resolves to an entry file.
version: 1.0.0
guard:
  check: resource-entrypoint
  severity: error
  options:
    kind: Rule
    scope: workspace
```

Available checks:

- `package-integrity` reviews active sources, package manifests and nested Git repositories in the cache. An unrecognized cached source requires review.
- `schema-drift` compares the generated editor file against the current registered schema bundle without writing it.
- `resource-entrypoint` checks that the canonical entry file for `Rule` or `Skill` exists and is a regular file. It uses the manifest's entrypoint or the resource's default filename.
- `skill-frontmatter` checks the skill entry file, its YAML frontmatter, and its name and description. The name must match the directory and manifest.
- `project-integrity` checks the project and task layout and manifests, task numbers across active and archived tasks, archive status, result versions, team roles when a roster exists, and misplaced structured state. The project-management package enables it.
- `harness-drift` compares the renderer's expected output with installed files, including executable permissions, stale generated files, and managed Kilo settings.
- `internal-links` checks local Markdown links in canonical content and in tracked generated Markdown. It resolves paths relative to their containing file, with `.vaibe/` paths resolved from the instance root.
- `portable-paths` checks Git-tracked names for Windows-invalid components and case collisions.
- `knowledge-deletions` flags tracked knowledge removed since `HEAD`. Repositories without a commit have no baseline for this check.
- `reference-freshness` checks Markdown under `references/` that links to external sources. Record the last review as a quoted `references_checked: "YYYY-MM-DD"` in frontmatter. The check warns when a date is missing, future, or more than 18 months old. It does not fetch sources.
- `glossary-terms` checks explicit `terms` lists in reference frontmatter. Glossary entries can be Markdown headings or the first column of tables in `knowledge-base/glossary.md`, `docs/glossary.md`, or a glossary skill.
- `repository-layout` checks that entries in `repositories/` are registered Git submodules or directories grouping them. Enable this check with a local Guard definition when the instance adopts that layout.

Resource and Markdown checks support `options.scope: owner` (the default) for the declaring package or the instance's local resources. Use `workspace` to check all active package and local resource roots. Git, project, and harness checks operate on the full instance.

Resolve and validate paths relative to the instance or the declaring package as appropriate. Scope each checker to the files it owns. The command should read workspace state without updating packages, regenerating harness output, rewriting files, or requiring network access. A rendering check can compute expected output in memory and compare it with installed output.

## Findings and exit status

Run `vaibe instance guards` for text or `vaibe instance guards --format json` for CI and agents. Findings include stable guard IDs, severity, paths relative to the instance, and concise messages. Findings and discovery errors may include a `recommendation` code. Known hints are `review`, `package-install`, `schema-build` and `harness-install`. Never execute a value as shell input. Check ownership and authorization before any repair. Zero definitions produces an incomplete report with exit code 2. The report distinguishes completed checks, violations, and checks that could not run.

- Exit `0` when execution is complete and there are no error-level violations.
- Exit `1` when execution is complete and at least one error-level violation was found.
- Exit `2` for invalid configuration or incomplete execution, even when some checks produced findings.

Warnings inform the next decision without failing a run. Keep repair a separate, explicitly requested operation.

## Migration from vaibe/os

| Old invariant | Owner | Implemented check or review signal |
| --- | --- | --- |
| G1 project structure, G2 task state | project-management | Validate Project and Task manifests and the presence of `README.md` and `AGENTS.md`. Read status from YAML. |
| G3 Cyrillic filenames | project-management | Check English system directory names. Preserve user-supplied names in their original language. |
| G4 task numbering, G5 versioned results, G15 archive consistency | project-management | Check IDs across active and archived tasks, result paths and versions, and the agreement between task status and archive location. |
| G6 skill validity | core | Check skill entrypoints, required frontmatter, and agreement between manifest and skill names. |
| G7 knowledge protection | owner of the changed knowledge | `knowledge-deletions` flags tracked deletions against `HEAD`. The owner reviews meaning and replacement. |
| G8 reference freshness, G9 glossary synchronization | packages that own the references | `reference-freshness` and `glossary-terms` check explicit review dates and declared terms. |
| G10 repositories are Git submodules | instance | `repository-layout` is available as an opt-in check. |
| G11 generated output matches the canon | core | Compare native output with the renderer's expected output. For merged settings such as Kilo, compare the vAIbe-managed entries. |
| G12 broken links | core | Check internal links in canonical content and generated rule references. Resolve links from the file that contains them. |
| G13 roles match assignees and reviewers | project-management | Run when the instance defines a team roster with roles. |
| G14 duplication of human prose in machine state | owner of the state format | Check schema and field ownership. Project and task prose belong in Markdown. Structured state belongs in their manifests. |
| G16 portable tracked names | core | Check tracked names for Windows-invalid characters and portability collisions. |

The checks measure observable workspace state. Deletions, source age, and glossary findings prompt review of the affected knowledge.

For each check, keep passing and failing fixtures with the owner. Verify that a finding identifies the right file and explains the invariant well enough for a human or agent to decide on a fix.
