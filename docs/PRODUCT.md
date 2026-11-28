# Product requirements

## Experience
- Original high-quality 2.5D artwork; clear flat controls; landscape only; top-down board with 180-degree rotation.
- Shared visual language and interchangeable skins across games.
- Backgammon first; Nine Men's Morris, checkers, chess and Go planned.
- Local two-player and offline AI; online live and asynchronous games; random and skill-based matchmaking.

## Privacy and social features
- No account or network required for offline play. Temporary online identities and optional persistent pseudonymous accounts.
- Optional profile name, avatar or photo, short biography, favourite games, language and per-field visibility. Optional social links and official consent-based integrations; no compulsory address-book access.
- Friend invitations by ID, QR code or link. Optional notifications, blocking and abuse reporting.
- End-to-end encrypted text and voice, no persistent chat history or audio recording; no message content in logs, backups or notifications. Explicit user-submitted abuse evidence is a separate policy decision.
- Minimize metadata; no trackers; no mandatory email or telephone. Do not promise absolute anonymity.

## Distribution and funding
- Public GitHub repository, open source, no ads, no pay-to-win, free complete core games and modes.
- Donations first; optional skins and additional games later. Self-hostable online service.
- GPL-3.0-only confirmed. Review third-party engine and asset licenses before inclusion.

## Architecture and roadmap
- Flutter/Dart, pure Dart game rules, CustomPainter rendering, local persistence as needed.
- Later: authoritative online game service, PostgreSQL, WebSockets, authenticated WebRTC and TURN, reviewed E2EE protocol, optional encrypted synchronization.
- Camera-based board recognition and move analysis are future modules, not initial scope.
- First milestone: installable landscape prototype, then tested Backgammon rules and local play.
- Keep the codebase simple; extract packages only when justified.

## Web platform (confirmed)
- Android and desktop web browsers are first-class targets from the outset.
- Share pure Dart rules, AI, rendering and application logic across platforms.
- Responsive desktop layouts with mouse and keyboard input; touch remains supported. Android landscape orientation must not impose a browser orientation lock.
- Avoid unconditional dart:io imports and Android-only dependencies in shared code; isolate platform-specific storage and services.
- Online games must support cross-platform opponents. Evaluate PWA installation and offline caching separately.
- Include Android APK and Flutter web builds in development verification. Browser runtime testing is required before web release.
