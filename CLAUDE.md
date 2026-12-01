# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project state

`smart_bag` is a freshly generated Flutter app (Dart SDK `^3.14.0`). `lib/main.dart` still holds the default counter template and `test/widget_test.dart` is the matching smoke test. Only the **Android** platform is scaffolded (no `ios/`, `web/`, etc.). It is not yet a git repository.

## Commands

```sh
flutter pub get                      # install dependencies
flutter run                          # run on a connected Android device/emulator
flutter analyze                      # lint (flutter_lints; build/ and android/ are excluded)
dart format .                        # format
flutter test                         # all tests
flutter test test/widget_test.dart   # one test file
flutter test --plain-name "Counter increments smoke test"   # one test by name
flutter build apk                    # Android release build
```

## Conventions specific to this repo

- **Material widgets come from `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`.** Both `lib/` and `test/` import it this way; follow the same import in new files.
- Code uses Dart **dot shorthands** (e.g. `colorScheme: .fromSeed(...)`, `mainAxisAlignment: .center`). This is valid with the project's SDK constraint; keep the style consistent rather than "fixing" it to fully qualified names.
