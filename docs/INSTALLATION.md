# Installation and Recovery Policy

## Current status
There is no Yevqo OS installer yet. Do not install files from this repository on a Kindle at this stage.

## Preconditions for a future installer
- Verify compatibility with Kindle Touch D01200 and the target firmware.
- Verify any required jailbreak prerequisite from trusted, device-specific documentation.
- Document and test a recovery route before modifying startup behavior.
- Back up every file that may be changed.
- Test uninstall and rollback on the target device.
- Check model, firmware, free storage and runtime capabilities before installation.

## Planned installer behavior
1. Run read-only preflight checks.
2. Refuse unsupported models and firmware.
3. Install into a dedicated Yevqo-owned location where possible.
4. Preserve original files and record backup paths and hashes.
5. Add startup integration only after compatibility checks.
6. Provide a safe disable and rollback path.
7. Never overwrite firmware, kernel, bootloader or vendor drivers.

## Recovery
Recovery instructions will be published only after the exact device-specific procedure has been verified against reliable documentation. Until then, system-level installation is unsupported.
