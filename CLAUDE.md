# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Layout

The Flutter project lives in `farm_journal/` (inside the outer `schedule app/` folder, which also holds a stray `build/ios`). Run all commands from `farm_journal/`. There is no git repo and the README is the Flutter template.

## Commands

- `flutter pub get` — install dependencies
- `flutter run` — run on a connected device/emulator (Android, iOS, macOS, web, Linux, Windows scaffolds all exist; the app uses `sqflite` and `image_picker`/`file_picker`, so mobile is the real target)
- `flutter analyze` — lint (uses `flutter_lints`, no custom rules)
- `flutter test` / `flutter test test/widget_test.dart` — run tests

The only tests are two pure-Dart `Plant` model tests in `test/widget_test.dart`. Widget tests that boot the full app need `sqflite` mocked (no plugin in the test VM).

## Architecture

Offline-only app for journaling plants on a farm. No backend, no state-management package; screens are `StatefulWidget`s that call the database directly and reload with `setState`.

- `lib/main.dart` → `MainScreen` (bottom nav: Home, Plants, More). `main.dart` also imports `home_screen.dart` unused.
- `lib/database/database_helper.dart` — singleton `DatabaseHelper.instance` (~900 lines). **All** SQLite access goes through it: table creation, migrations, and every CRUD/aggregate query for all entities. Add new queries here rather than in screens.
- `lib/models/` — plain classes with `toMap`/`fromMap` for `Plant`, `Activity`, `PlantPhoto`, `Reminder`, `Expense`. `farm.dart` exists as a model but has no table and nothing uses it.
- `lib/screens/` — one file per screen; `plant_detail_screen.dart` (~830 lines) is the hub for a plant's activities, photos, reminders and expenses.
- `lib/widgets/` — dashboard cards used by `home_screen.dart`.
- `lib/data/zones.dart` — `farmZones` is a hardcoded list of zone names. Zones are not a table; `plants.zone` stores the name string, so renaming a zone requires migrating data.
- `lib/services/backup_service.dart` — exports all tables to `farm_backup.json` in the app documents directory and imports from a user-picked JSON file (via `file_picker`).

## Database gotchas

- DB file `farm_journal.db`, currently **version 6**. Schema changes need three things: bump `version` in `_initDB`, update `_createDB` for fresh installs, and add an `if (oldVersion < N)` step in `_onUpgrade`.
- Child tables (`activities`, `photos`, `reminders`, `expenses`) reference `plantId` by convention only. There are no foreign keys or cascades, so `deletePlant` cleans up children in code (activities, photos, reminders; it does not delete the plant's expenses). Plants have a `status` field (`Active` by default); "archived" means status `Dead` or `Removed` (`getArchivedPlants`), shown on a separate screen.
- Photos are stored as file paths (`photoPath`), not blobs. The JSON backup contains those paths, not the image files, so restoring on another device will not bring images back.
- Any new column or table must also be added to `BackupService` export/import, or it will be silently dropped from backups.
