# Yevqo OS Roadmap

Status legend: `[ ]` not started · `[~]` in progress · `[x]` verified complete

## Phase 0 — Repository and device research
- [x] Create project repository documentation.
- [ ] Confirm exact device model and firmware on the Kindle.
- [ ] Collect non-sensitive device diagnostics (CPU architecture, memory, mounts, available commands, free storage).
- [x] Research Kindle Touch-specific jailbreak and recovery references; device-side confirmation remains open.
- [ ] Document current stock UI launch and application integration mechanisms.

## Phase 1 — Safe development foundation\n\nCurrent: read-only probe and standalone-OS architecture strategy committed. No device has been modified.
- [ ] Select the lightest compatible implementation language/toolkit.
- [ ] Define configuration, logging, and data directories.
- [x] Add read-only capability/device probe script; execution on physical device remains open.
- [ ] Add backup and rollback scripts.
- [ ] Establish an emulator/mock mode for UI development where practical.

## Phase 2 — Yevqo interface
- [x] Browser-based Yevqo Launcher navigation prototype (device port remains open).
- [x] Initial Yevqo Home screen prototype (device rendering remains untested).
- [ ] E-Ink typography, spacing, and grayscale asset rules.
- [ ] Touch navigation and reliable exit to stock Kindle UI.
- [ ] Test refresh behavior and responsiveness on the actual device.

## Phase 3 — Library and reading workflow
- [ ] Library indexing without modifying source files.
- [ ] Collections, search, favorites, and reading history.
- [ ] Native-reader integration research.
- [ ] Notes, bookmarks, and highlights storage/export.
- [ ] Dictionary integration research.

## Phase 4 — Settings and personalization
- [ ] Yevqo Settings.
- [ ] Lock-screen/screensaver integration research.
- [ ] Safe theme and typography options.
- [ ] Recovery and reset workflow.

## Phase 5 — Optional integrations
- [x] Yevqo Books: official Yandex Books web shortcut added to launcher; Kindle browser compatibility remains unverified.
- [ ] DRM-free user-owned book import workflow.
- [ ] Yevqo Cloud protocol and companion-relay design.
- [ ] Sync conflict handling and offline queue.

## Phase 6 — Packaging and release
- [ ] Reproducible package build.
- [ ] Installer preflight checks.
- [ ] Upgrade, uninstall, and rollback tests.
- [ ] Device compatibility matrix.
- [ ] Release notes and checksums.

## Release rule

A task is marked complete only after the implementation exists in the repository and the relevant behavior has been tested. Documentation or a mockup alone does not count as a working device feature.
