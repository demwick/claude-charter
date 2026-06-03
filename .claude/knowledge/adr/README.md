# ADR ownership

`claude-charter` owns the **format and template** of Architectural
Decision Records in this directory:

- `0000-template.md` — the canonical ADR shape (status, context,
  decision, consequences, alternatives, references).
- This directory is the canonical location for ADRs.

## Who writes ADRs

- **Standalone** (no engine installed): the `/adr` command drafts ADRs
  here, using `0000-template.md`.
- **With the `software-engineer` engine installed** (Detect & Defer):
  the engine is the side that **generates** ADRs. It still writes them
  into this directory and still follows this template — charter keeps
  ownership of the *format*, the engine takes ownership of the *act of
  producing* them.

Charter defines the shape; the engine, when present, executes the
generation. See the repository README's "Part of a three-layer toolkit"
section.
