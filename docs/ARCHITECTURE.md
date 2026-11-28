# Yevqo OS — Initial Architecture

## 1. Scope

The first release is a custom user-space experience for Kindle Touch D01200 on the reported 5.3.7.3 firmware. It should reuse the Kindle's existing Linux kernel, display/input drivers, power management, Wi-Fi stack, and supported document-rendering capabilities.

Replacing the kernel, boot chain, or proprietary hardware services is explicitly out of scope for the initial milestones. A deeper firmware fork can only be considered after hardware and recovery research.

## 2. System layers

```text
+--------------------------------------------------+
|                 Yevqo experience                 |
| Home | Launcher | Library | Notes | Settings     |
+--------------------------------------------------+
|       Yevqo integration and service layer        |
| Config | Index | Metadata | Import | Sync adapter|
+--------------------------------------------------+
|          Kindle-supported user-space APIs        |
| Existing UI hooks | Framework | Reader | SQLite? |
+--------------------------------------------------+
|             Original Kindle Linux OS             |
| Kernel | Drivers | E-Ink | Touch | Wi-Fi | Power |
+--------------------------------------------------+
```

The exact available hooks, process model, filesystem layout, and supported runtimes must be discovered on the device before implementation. The diagram is conceptual, not a claim that all interfaces are already available.

## 3. Proposed repository layout

```text
/
├── README.md
├── ROADMAP.md
├── docs/
│   ├── ARCHITECTURE.md
│   ├── DEVICE-RESEARCH.md
│   └── INSTALLATION.md
├── assets/
│   └── fonts/
├── config/
├── packaging/
├── scripts/
├── src/
│   ├── core/
│   ├── home/
│   ├── launcher/
│   ├── library/
│   ├── notes/
│   ├── settings/
│   └── integrations/
│       ├── books/
│       └── cloud/
└── tests/
```

This layout is a proposal. Runtime language and UI framework remain unselected until the firmware environment is inspected.

## 4. Core subsystems

### Core
- Read and validate configuration.
- Detect device model and firmware.
- Check required capabilities before enabling a feature.
- Write logs to a dedicated Yevqo directory.
- Keep a safe fallback to the original Kindle interface.

### Home and Launcher
- Large touch targets and simple navigation.
- Static, low-refresh screens; no animation-heavy transitions.
- Grayscale-only assets with suitable contrast.
- Clear exit/recovery route to the stock interface.

### Library
- Index only supported, user-accessible book files.
- Store metadata and Yevqo-specific collections separately from original book files.
- Never alter or delete source books during indexing.
- Handle missing files and interrupted indexing safely.

### Reader and Notes
- Prefer integration with the existing Kindle reader if its interfaces allow it.
- Do not assume a custom renderer can replace the native reader.
- Store Yevqo notes and metadata separately, with export and backup support.
- Preserve original annotations wherever possible.

### Integrations
- Yevqo Books: the launcher exposes a shortcut to the official https://books.yandex.ru/ website. This is only a browser link; the Kindle Touch browser may be too old for the current site, login, DRM-protected streaming, or audio playback. Do not promise a native Yandex Books app or offline access to subscription titles. User-owned DRM-free files may be imported separately when supported.
- Yevqo Cloud: later optional sync adapter. Design for old TLS/network limitations and allow a phone/desktop relay if direct Kindle connectivity is unreliable.
- Network features must fail gracefully when Wi-Fi, certificates, or remote APIs are unavailable.

## 5. Compatibility and safety gates

Before any installer or system hook is written:

1. Confirm exact model and firmware from the device's Settings screen.
2. Research a jailbreak method specifically documented for Kindle Touch and this firmware.
3. Confirm the jailbreak's integrity checks and recovery/uninstall procedure.
4. Record free storage, filesystem mounts, CPU architecture, available interpreters, and existing startup mechanisms.
5. Back up user data and preserve the original system files that may be touched.
6. Test changes in reversible user-space locations first.
7. Do not replace startup scripts or framework files until a tested recovery route exists.

No jailbreak instructions should be applied based only on a broad firmware-version range.

## 6. UI constraints

- Portrait 600×800 is a working design target only; confirm actual framebuffer dimensions on device.
- Monochrome palette with a small number of gray levels.
- Large typography and touch targets.
- No hover interactions, complex gestures, or fast animation.
- Minimize full-screen refreshes and background work to reduce E-Ink flashing and battery use.

## 7. Open technical decisions

- Available UI toolkit and rendering path.
- Supported scripting/runtime versions.
- Exact application-launch and home-screen integration points.
- Safe persistence location and configuration format.
- Whether the native reader exposes usable integration hooks.
- Packaging and rollback mechanism.

These decisions must be based on device inspection and primary technical references, not guesses.
