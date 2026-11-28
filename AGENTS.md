# Boardroom coding standards

- Write readable, idiomatic Dart with descriptive English names and focused functions.
- Prefer simple implementations. Introduce abstractions only for demonstrated needs.
- Explain non-obvious rules, algorithms and decisions in English comments; avoid restating code.
- Keep game rules independent of Flutter, rendering, storage and networking.
- Add deterministic tests for game rules, edge cases and regressions.
- Do not add dependencies or change architecture without justification and review.
- Run formatting, static analysis and relevant tests before proposing changes.
- Keep changes small; do not push directly to main or publish without approval.
- Never commit credentials, private data or signing keys.
- Preserve offline functionality, basic usability, privacy and the free core feature set.
- Do not implement custom cryptography. Use reviewed protocols and libraries.
- Record significant architectural decisions in docs/.
