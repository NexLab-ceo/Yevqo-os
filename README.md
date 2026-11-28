# Yevqo OS

A lightweight, E-Ink-first custom system layer for the Amazon Kindle Touch (D01200).

> Yevqo OS is developed for the Kindle Touch running Kindle firmware 5.3.7.3. The initial implementation is designed as a custom launcher and system experience on top of the original Kindle Linux environment—not as a replacement kernel or a from-scratch firmware.

## Goals

- A fast, monochrome interface designed for a 6-inch E-Ink touchscreen.
- A custom home screen and navigation experience.
- A unified personal library with collections, search, favorites, and reading history.
- Reading tools, bookmarks, highlights, and notes.
- Device settings and lock-screen customization where the firmware safely permits it.
- Optional integrations, including Yevqo Cloud and Yevqo Books, subject to device/network/API compatibility.

## Planned components

| Component | Responsibility |
| --- | --- |
| Yevqo Home | Home screen and reading overview |
| Yevqo Launcher | Main navigation and application entry points |
| Yevqo Library | Books, collections, search, favorites, and history |
| Yevqo Reader | Reading preferences and reading workflow integration |
| Yevqo Notes | Notes, highlights, and bookmarks |
| Yevqo Dictionary | Dictionary lookup integration |
| Yevqo Settings | Yevqo interface and device preferences |
| Yevqo Lock | Lock-screen presentation and screensavers |
| Yevqo Books | Entry point for Yandex Books and compatible book imports |
| Yevqo Cloud | Optional synchronization service; planned for a later phase |

## Development principles

1. Preserve the original Kindle firmware and its hardware drivers.
2. Verify every modification against the exact Kindle Touch model and firmware.
3. Keep the runtime lightweight; avoid heavy web stacks and unnecessary background services.
4. Prefer reversible changes and provide a recovery path.
5. Never bypass DRM. Protected subscription content is supported only through official, permitted integrations.
6. Do not claim a feature is supported until it has been tested on the target device.

## Target device

- Device: Amazon Kindle Touch, model D01200
- Reported firmware: 5.3.7.3
- Target UI: monochrome E-Ink, touch-first, low-refresh design

## Project status

<escape>⚠️</escape> Initial repository setup. No installer or device modifications are provided yet.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the initial technical design, [docs/DEVICE-RESEARCH.md](docs/DEVICE-RESEARCH.md) for verified hardware research, [docs/BOOT-AND-OS-STRATEGY.md](docs/BOOT-AND-OS-STRATEGY.md) for the standalone OS bring-up plan, [docs/YANDEX-BOOKS-INTEGRATION.md](docs/YANDEX-BOOKS-INTEGRATION.md) for the Yandex Books shortcut and compatibility limits, and [ROADMAP.md](ROADMAP.md) for development phases.
