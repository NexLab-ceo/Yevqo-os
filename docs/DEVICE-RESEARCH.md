# Kindle Touch D01200 — Device Research

Last reviewed: 2026-11-28

## Confirmed hardware baseline

| Item | Finding | Confidence |
|---|---|---|
| Model | Amazon Kindle Touch, D01200 | User-provided; verify on device |
| SoC | Freescale/NXP i.MX50 | Independent board documentation |
| RAM | 256 MiB LPDDR1 | Independent board documentation |
| Storage | 2 or 4 GiB eMMC family | Independent board documentation |
| Boot chain | Vendor-modified U-Boot based on 2009.08; SoC ROM supports USB downloader mode | Independent board documentation |
| Firmware | 5.3.7.3 | User-reported; verify on device |

Sources:
- [barebox Kindle 4/5 board documentation](https://www.barebox.org/doc/2025.06.0/boards/imx/amazon-kindle-4-5.html): D01200, i.MX50, memory, eMMC and boot process.
- [Amazon Kindle software updates](https://digprjsurvey.amazon.com/csad/help/node/GKMQC26VQQMM8XSW?theme=light): lists Kindle Touch 5.3.7.3.
- [Inkme Wiki — jailbreak, unbrick and backup](https://wiki.e-ink.me/wiki/kindle/touch-jailbreak/): model-specific historical jailbreak references, partition map and recovery notes.
- [Inkme Wiki — architecture and low-level access](https://wiki.e-ink.me/wiki/kindle/touch-internals/): Kindle Linux, startup and hardware architecture.
- [Inkme Wiki — development/toolchain](https://wiki.e-ink.me/wiki/kindle/touch-development/): Amazon source archive and cross-toolchain notes.
- [MobileRead Kindle Touch Hacking](https://wiki.mobileread.com/wiki/Kindle_Touch_Hacking): historical subsystem and firmware details.

## Standalone OS implications

The D01200 is not an Android device. It is an ARM-based Linux embedded system with a vendor boot chain and device-specific E-Ink, touch and power drivers.

A genuinely independent Yevqo OS requires:
1. A bootable kernel for the i.MX50 and exact D01200 board.
2. Working E-Ink framebuffer/EPDC support and waveform handling.
3. Touch input, buttons, battery/charging, power management and Wi-Fi.
4. A root filesystem and init/service manager sized for available memory and storage.
5. A display/UI stack suitable for a 6-inch E-Ink panel.
6. USB recovery and a verified way to restore the stock system.

The first practical target is dual-track bring-up:
- Track A: develop Yevqo user space against stock firmware without changing boot partitions.
- Track B: investigate a custom Linux kernel/root filesystem and test from RAM/USB where possible before any persistent boot-chain change.

Track A is not a full replacement OS. Yevqo becomes standalone only when it boots into its own user space and no longer depends on the stock Kindle framework for its primary UI/session.

## Kernel source and toolchain lead

The Amazon source-code listing identifies the matching archive as `Kindle_src_5.3.7.3_2715280002.tar.gz`. The Kindle Touch development notes say the Amazon 5.3.7 source archive includes a Makefile for rebuilding Amazon's GCC cross-toolchain; the documented historical toolchain is Linaro GCC 4.5.4. This is a lead to verify against the archive itself, not yet a reproducible build environment.

The old firmware line is reported by the Kindle development references as Linux 2.6.31-rt11-lab126 with eGLIBC 2.12.1. Treat this as a compatibility warning: modern toolchains and libraries may produce binaries that do not run on the stock userspace. A standalone rootfs can choose a newer ABI only after its own kernel and libc are booted together.

## Boot and recovery facts

The barebox board documentation describes USB downloader mode for D01200. With USB connected, hold the power button and Home key during startup; the host may enumerate a device named NS Blank CODEX. It also documents a short USB serial console window when Home is pressed shortly after startup.

This is research, not an instruction to flash anything. Uploading a bootloader image or writing eMMC boot areas can brick the reader. No bootloader or partition writes are part of the current work.

The Kindle Touch recovery guide identifies four main partitions:
- Partition 1: root filesystem/framework.
- Partition 2: diagnostics/recovery system.
- Partition 3: local settings mounted at /var/local.
- Partition 4: user documents mounted at /mnt/us.

The guide strongly recommends backing up partitions 1 and 2 before modifications. Recovery procedures are model-specific; verify the actual partition table before using any recovery method.

## Jailbreak status

The reported 5.3.7.3 firmware is listed by Amazon for Kindle Touch. Historical Kindle Touch documentation covers the 5.3.7 generation with Touch-specific jailbreak methods. Do not confuse those instructions with Paperwhite procedures.

A jailbreak only enables installation/execution of additional packages; it does not replace the kernel or provide a new OS by itself. No jailbreak is assumed installed.

Before installing anything:
- confirm D01200 and firmware 5.3.7.3 on the device;
- verify the exact archive, source and checksum;
- review the procedure and uninstall path;
- back up user data and recovery partitions.

## Read-only inspection

Run `scripts/probe-kindle.sh` from a shell on the Kindle after copying it to user-accessible storage. It only reads system information and prints it to stdout. It does not install packages, change settings, mount filesystems or write to block devices.

Capture CPU/ABI, kernel, memory, mounts, partitions, filesystem capacity, available tools, framebuffer and input nodes, firmware identifiers and user-space storage. Remove serial numbers, MAC addresses, Wi-Fi names, usernames and other identifiers before sharing the output.

## Blockers before custom boot

- Confirm exact D01200 hardware revision and firmware.
- Obtain and inspect the matching Amazon GPL kernel source and configuration.
- Determine whether kernel source contains required D01200 board, EPDC, touch and power drivers.
- Identify a reproducible ARM cross-toolchain and compatible libc ABI.
- Build a minimal root filesystem and prove it starts without the Kindle framework.
- Demonstrate a non-persistent boot/recovery test before any eMMC or bootloader write.
