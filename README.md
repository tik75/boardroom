# Boardroom

An open-source, advertising-free platform for classic board games.

Android, /e/OS and desktop web browsers. Landscape-only, top-down boards with original 2.5D artwork and optional 180-degree rotation.

The free core will support offline play against AI, local multiplayer and online play. Backgammon is the first implementation, followed by Nine Men's Morris, checkers, chess and Go.

See [product requirements](docs/PRODUCT.md) and [coding standards](AGENTS.md).

Status: initial development. Licensed under GPL-3.0-only.

## Development

Local: open this repository in VS Code. From `app/`, run `flutter pub get`, `flutter test`, `flutter run -d web-server --web-port 8080` or `flutter build apk --debug`.

Codespaces: create a codespace from the repository, then run `cd app && flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080` and open the forwarded port. Android builds are handled locally or by CI.

CI verifies Android and web builds. The main branch is intended to deploy to https://tik75.github.io/boardroom/.
