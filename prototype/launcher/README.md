# Yevqo Launcher prototype

This folder contains the first interactive visual prototype of the Yevqo E-Ink launcher.

## Preview

Open `index.html` in a desktop or mobile browser. It demonstrates:
- Home screen with a continue-reading panel.
- Recent books and application shortcuts.
- Bottom navigation: Home, Library, Apps, Settings.
- Placeholder section screens and touch-friendly controls.
- Monochrome styling sized around a 600×800 Kindle Touch viewport.

## Important compatibility note

This is a browser-based UI prototype, **not an installable Kindle application**. The Kindle Touch firmware's supported runtime, application-launch mechanism, display refresh interface, and input APIs have not yet been inspected on the physical device. Do not copy this HTML into Kindle system directories or replace the stock launcher.

The next implementation step is to identify a safe, reversible way to launch a Yevqo process from the confirmed firmware/jailbreak environment, then port the visual design to a compatible runtime while retaining the stock Kindle reader and a recovery path.
