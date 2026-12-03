# Cleana for macOS Sequoia

A fork of [Cleana](https://github.com/onmyway133/Cleana), made on December 3, 2026 and vibe coded
with Claude, so that Cleana 1.5.0 runs on macOS 15 Sequoia and macOS 26 Tahoe, on Apple silicon
and Intel Macs.

```bash
xcodegen generate
xcodebuild -project Cleana.xcodeproj -scheme Cleana -configuration Release -derivedDataPath build/DD build
open build/DD/Build/Products/Release/Cleana.app
```
