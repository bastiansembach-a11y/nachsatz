# Changelog

## Unreleased

- Optional screen context ("Bildschirm als Kontext", off by default): while you type, Nachsatz reads the visible text of the screen at most every 45 seconds with on-device text recognition and gives up to 600 characters near the caret to the model. Needs the Screen Recording permission.
- New light bento layout for the main window: rounded tiles in different sizes, some with soft gradients, instead of Liquid Glass. The window is always light.
- Memory entries are shown as paper stacks, one per app. Click a stack to see and delete its entries.
- New app icon in the same style.
- "Ganz ausschalten" in the menu bar and under Allgemein: Nachsatz keeps running but reads no keys, fields or screen content and suggests nothing until switched on again. The menu bar icon shows a pause symbol meanwhile.

## 0.1.0

First public version.

- Inline completion in German and English with Gemma 4 E2B, streamed word by word
- Filling gaps in the middle of a sentence
- One-click spelling and grammar fixes
- Encrypted memory and personal style in four levels
- Support for native, WebKit, Chromium and Electron text fields
- Main window with Liquid Glass, word counter in the menu bar
