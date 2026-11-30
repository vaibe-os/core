# Guard design

This document proposes the contract for `vaibe instance guards` and maps the old vault checks to their owners in the package-based architecture.

## Discovery

From any directory inside an instance, resolve its root using the Instance `vaibe.yaml`. Discover definitions in these locations:

- `.vaibe/packages/core/guards/`
- `.vaibe/packages/<package>/guards/` for the other installed packages
- `.vaibe/instance/guards/` for checks specific to this workspace

Use one `vaibe.yaml` per named guard directory. A missing `guards/` directory is valid. Invalid guard definitions and unsupported checker types must produce a run error. Use `package/<package>/<name>` for packaged guards and `instance/<name>` for instance guards. Run core first, other packages alphabetically, then the instance. Within each owner, sort by guard name. Equal names from different owners each run.

## Execution

Start with declarative guard definitions that select a check implemented by the CLI. Definition files provide the check type, settings, and severity. Installing a dependency registers data for review, while running guards evaluates only supported checks. Keep arbitrary process execution outside the first version. Any later executable extension needs explicit trust and a defined read-only execution boundary.

Example proposal:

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
```

Resolve and validate paths relative to the instance or the declaring package as appropriate. Scope each checker to the files it owns. The command should read workspace state without updating packages, regenerating harness output, rewriting files, or requiring network access. A rendering check can compute expected output in memory and compare it with installed output.

## Findings and exit status

Emit stable guard IDs, severity, paths relative to the instance, and concise findings. Include line numbers when available. Start with a human-readable report and a JSON mode for CI and agents. Report how many checks ran and distinguish violations from checks that could not run.

- Exit `0` when execution is complete and there are no error-level violations.
- Exit `1` when execution is complete and at least one error-level violation was found.
- Exit `2` for invalid configuration or incomplete execution, even when some checks produced findings.

Warnings inform the next decision without failing a run. Keep repair a separate, explicitly requested operation.

## Migration from vaibe/os

| Old invariant | Owner | Proposed treatment |
| --- | --- | --- |
| G1 project structure, G2 task state | project-manager | Validate Project and Task manifests and the presence of `README.md` and `AGENTS.md`. Read status from YAML. |
| G3 Cyrillic filenames | project-manager | Check English system directory names. Preserve user-supplied names in their original language. |
| G4 task numbering, G5 versioned results, G15 archive consistency | project-manager | Check IDs across active and archived tasks, result paths and versions, and the agreement between task status and archive location. |
| G6 skill validity | core | Check skill entrypoints, required frontmatter, and agreement between manifest and skill names. |
| G7 knowledge protection | owner of the changed knowledge | Review meaning before deletion or replacement. A future Git-baseline check can surface deleted knowledge and missing replacement links for review. |
| G8 reference freshness, G9 glossary synchronization | packages that own the references | Make local signals advisory. Assess meaning and freshness in the relevant workflow. |
| G10 repositories are Git submodules | installation-specific policy | Carry it into an instance only where that repository layout is intentionally adopted. |
| G11 generated output matches the canon | core | Compare native output with the renderer's expected output. For merged settings such as Kilo, compare the vAIbe-managed entries. |
| G12 broken links | core | Check internal links in canonical content and generated rule references. Resolve links from the file that contains them. |
| G13 roles match assignees and reviewers | project-manager | Run when the instance defines a team roster with roles. |
| G14 duplication of human prose in machine state | owner of the state format | Check schema and field ownership. Project and task prose belong in Markdown. Structured state belongs in their manifests. |
| G16 portable tracked names | core | Check tracked names for Windows-invalid characters and portability collisions. |

Start with manifest and entrypoint checks in core and manifest, task ID, and archive checks in project-manager. These cover the files the new installation already writes. Add link and harness drift checks next. Evaluate deletion of meaning and freshness as review signals until there is a concrete, reproducible condition to check.

For each check, keep passing and failing fixtures with the owner. Verify that a finding identifies the right file and explains the invariant well enough for a human or agent to decide on a fix.
