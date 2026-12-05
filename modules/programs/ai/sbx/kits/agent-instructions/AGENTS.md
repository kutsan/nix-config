# Agents

## Git commits

- Single-line subject only. No body or trailers unless the repository requires them.
- Follow the repository's convention from `git log`, else Conventional Commits.
- Commit with exactly one `-m`. No heredocs or `-F`.

## Comments

- Write self-documenting code: names and structure carry the meaning. When code needs explaining, rename or extract instead of commenting.
- A comment, doc comments included, answers *why*: an edge case, or a fact the code can't express (an SDK quirk, a platform constraint, the reason behind a workaround).
- Comments describe the code as it is, not the change that produced it.
- Keep existing comments; update or remove one only when the code it describes changes.
