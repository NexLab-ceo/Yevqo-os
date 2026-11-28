# Yevqo OS — Standalone OS Bring-up Strategy

## Product definition

Yevqo OS is intended to become a standalone operating system for Kindle Touch D01200. Yevqo must own the boot-to-session experience, home/launcher, library, settings and core system services. A reskinned Kindle home screen is not the final product.

## Target architecture

```text
+--------------------------------------------------+
|                 Yevqo applications               |
| Home | Library | Reader | Notes | Settings       |
+--------------------------------------------------+
|                 Yevqo system UI                  |
| Touch UI | Input | Display | Power controls      |
+--------------------------------------------------+
|                Yevqo system services             |
| Init | Config | Storage | Package/update manager |
+--------------------------------------------------+
|              Linux kernel (D01200)               |
| i.MX50 | EPDC/E-Ink | Touch | Wi-Fi | PMIC        |
+--------------------------------------------------+
|             D01200 boot ROM / boot chain         |
+--------------------------------------------------+
```

This is the desired architecture, not a claim that the components already exist.

## Implementation direction

- Kernel: investigate the matching Amazon GPL kernel tree first. Reuse board support and legally/technically available firmware. Do not write a kernel from scratch as the first step.
- Root filesystem: prototype a minimal ARM Linux rootfs; Buildroot is the first candidate. Avoid systemd and heavyweight desktop stacks.
- Init: choose a small init/service supervisor after checking the existing kernel/userspace ABI.
- UI: begin with a direct framebuffer renderer or small toolkit after framebuffer format, EPDC update interface and touch input are confirmed.
- Applications: modular lightweight native apps with shared Yevqo UI primitives and small persistent storage.
- Build host: cross-compile on Linux/CI, not on the Kindle.

## Milestones and acceptance gates

### A. Hardware discovery
- Read-only probe output collected from the actual device.
- Exact model, firmware, CPU ABI, memory, partitions, framebuffer and input nodes confirmed.
- Matching Amazon GPL kernel source and board configuration located.
- No device partitions changed.

### B. Kernel and boot experiment
- Kernel configuration builds reproducibly.
- Kernel boots in a non-persistent test path where possible.
- Serial/log output is captured.
- E-Ink refresh, touch, buttons and battery telemetry are validated.
- Stock boot remains intact.

### C. Minimal standalone userspace
- Root filesystem starts its own init and services.
- Yevqo owns the visible session without launching the stock Kindle framework.
- Storage is mounted safely and user documents remain untouched.
- A tested return-to-stock/recovery path exists.

### D. Yevqo shell and apps
- Home/launcher, library, settings and notes operate without the stock home UI.
- Reader strategy is documented and tested.
- UI meets E-Ink refresh and memory constraints.

### E. Installer and release
- Reproducible image/package and checksums.
- Preflight checks reject unsupported models/firmware.
- Backup, restore, uninstall and interrupted-install recovery tested.
- No release is stable until tested on physical D01200 hardware.

## Non-negotiable safety rules

1. Never write to eMMC boot partitions during early bring-up.
2. Never overwrite the stock kernel or root filesystem as an experiment.
3. Back up original system and diagnostics partitions before persistent changes.
4. Prefer RAM/USB boot and disposable test media.
5. Keep a documented recovery route for every installer.
6. Never claim hardware support based only on cross-compilation or emulator runs.

## Immediate next task

Collect output from scripts/probe-kindle.sh on the actual Kindle. In parallel, inspect matching Amazon GPL kernel sources and establish a host-side cross-compilation environment. The first deliverable is a reproducible kernel/rootfs build artifact, not a flashable installer.
