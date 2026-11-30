# Guards

Guards turn workspace invariants into read-only checks with actionable findings. They provide feedback about what must stay intact as humans and agents change the system.

Run the checks relevant to the change before calling the affected workspace consistent. A useful finding includes the check ID, affected path, observed problem, and expected condition. Report checks that could not run as incomplete. Keep remediation an explicit action in the owning project or package.

Some protections depend on human judgment. Before retiring or replacing knowledge, preserve the context, identify the replacement, and surface any consequential loss for a decision. A machine check can find broken references or missing artifacts. The owner judges whether the meaning was preserved.

The proposed contract and migration map for `vaibe instance guards` are in `.vaibe/packages/core/docs/guards.md`. Until that command is available, use the checks that are implemented in the current workspace and verify the remaining invariants directly.
