# Tank Calc 3.0 (Flutter rebuild)

Cross-platform rebuild of the Tank Calc refinery calculator —
**Android, iOS, Windows and Web** from one Flutter codebase.

Tank Calc is a condensate fractionation refinery process & tank
calibration calculator: dip gauging, blending, production/ERP
reporting, process loss, chemical injection, CRU WAIT, ASTM VCF
temperature correction and master-data management.

> Status: **Step 5 complete** — all 18 modules working, PDF / Excel /
> CSV report export, app icon + splash on every platform, CI quality
> gate and a manual, secrets-only signed-release workflow. Version
> `3.0.0+1`. See [docs/RELEASE.md](docs/RELEASE.md) to ship it.

## Feature matrix (vs the old Android app)

| Old app feature | 3.0 |
| --- | --- |
| Dip → Volume, Volume → Dip | ✅ real calibration data, strict errors |
| Bulk Dip Matrix | ✅ flagged tanks excluded from totals, PDF/XLSX/CSV |
| Tank Transfer | ✅ mode-authoritative readings, gain/loss, ullage |
| Product Blending | ✅ self-blend-safe accounting, saved programs |
| Production & ERP report | ✅ A/B loss, real ERP difference, PDF/XLSX/CSV |
| Process Loss | ✅ dual ASTM/VCC/VCF30, large gain flags RED |
| Chemical Injection | ✅ wt-ppm dosing, dosing-tank drop |
| Solution Making | ✅ volume-% and weight-% kept distinct |
| CRU WAIT | ✅ WAIT/WABT, SOR activity, change-estimator engine |
| N2 Water Column | ✅ interpolation, invalid input flagged |
| ASTM VCF (54A/54B/54D) | ✅ + refinery VCC/VCF30 dual comparison |
| Tank / Product Master | ✅ CRUD, density validation |
| Calibration Editor | ✅ PIN-gated, CSV import (thousands-safe) |
| Saved Drafts | ✅ autosave + resume per module |
| Backup / restore | ✅ checksum **enforced**, old-app JSON migrates |
| Cloud Drive sync | ⏳ deferred (backup file share instead) |
| Password gate | ✅ salted iterated PIN hash + lockout, no master PIN |
| PDF / Excel / CSV export | ✅ production, loss, bulk dip (typed XLSX cells) |
| In-app updater | ❌ removed by design — stores/CI handle updates |
| Platforms | ✅ Android, iOS, Windows, Web (was Android only) |

## Run it

```bash
flutter pub get

# Android (device/emulator)
flutter run -d android

# iOS (requires macOS + Xcode; Apple Developer account to publish)
flutter run -d ios

# Windows (requires Windows + Visual Studio C++ workload)
flutter run -d windows

# Web
flutter run -d chrome
```

Preview the release web build without Flutter:

```bash
flutter build web --release
cd build/web && python3 -m http.server 8080   # http://localhost:8080
```

## Verify

```bash
dart format lib test
flutter analyze
flutter test
flutter build web --release
```

CI (`.github/workflows/ci.yml`) runs format + analyze + test + web
build on every push/PR. Releases are manual only
(`.github/workflows/release.yml`, workflow_dispatch) and signed
exclusively from GitHub secrets — see [docs/RELEASE.md](docs/RELEASE.md).

## Architecture

```
lib/
  main.dart                 entry point
  app/                      MaterialApp + responsive shell (nav rail / bottom nav)
  core/
    theme/                  Material 3 industrial theme (light + dark)
    utils/                  display formatters
  domain/
    entities/               Tank, Product, operations, process records
    engines/                pure Dart, no Flutter imports, fully unit-tested
      calibration_engine    dip <-> volume interpolation, strict validation
      vcf_engine            ASTM D1250-80 VCF (54A/54B/54D bands)
      number_parser         thousands/decimal-comma safe parsing
      bulk_dip_engine       multi-tank matrix, flagged rows, product totals
      transfer_engine       mode-authoritative readings, gain/loss, ullage
      blending_engine       ratio plan, self-blend-safe accounting
      coefficient_table     refinery VCC/VCF30 linear tables
      dual_correction       ASTM vs VCC vs VCF30 @30 °C + deviation
      production_engine     daily balance (A/B loss) + ERP rows
      loss_engine           feed vs product, self-blend-safe, gain flag
      injection_engine      wt-ppm dosing, dosing-tank level drop
      solution_engine       volume-% / weight-% batch recipes
      cru_engine            WAIT/WABT, SOR activity, change estimator
      n2_engine             water-column interpolation
      csv_export            quoting + formula-injection guard
      report_document       one model behind CSV + PDF + Excel exports
      engine_exception      typed errors shown to the operator
  data/
    db/                     Drift/SQLite schema v3 (+ generated code)
    repositories/           master + operations + process repositories
    backup/                 old-backup migration + export (checksum)
    export/                 PDF (landscape A4) + Excel (.xlsx) renderers
  features/
    home/                   dashboard + module catalog (18 modules, all ready)
    dip_volume/ volume_dip/ vcf/   calculators on real DB data
    master/                 Tank/Product master, calibration editor
    operations/             bulk matrix, transfer, blending, drafts
    process/                production, loss, injection, solution, CRU, N2
    settings/ security/     backup UI, PIN gate
test/                       engine golden/regression, migration, backup,
                            PIN, export and widget tests
tool/generate_icon.py       regenerates every platform icon from one motif
docs/ARCHITECTURE.md        design decisions
docs/RELEASE.md             signing, CI, store checklists
```

Design rules carried over from the old app's code review — bugs that
must **not** come back:

- Engines never silently substitute defaults for invalid input
  (no fake 750 kg/m³ density, no clamping, no stale calibration cache).
- Thousands separators parse correctly: `12,500` is twelve thousand.
- One local database as the single source of truth (no dual storage).
- Backup restore enforces checksum/schema before touching data.
- No hardcoded passwords, no signing keys or fallback passwords in
  the repo; releases are gated by tests and signed from CI secrets.

## Roadmap

| Step | Scope |
| --- | --- |
| 1 | Shell, theme, navigation, calibration/VCF/parser engines + tests, Dip → Volume slice ✅ |
| 2 | Tank/Product master, calibration editor, Volume → Dip, ASTM VCF screen, local DB, old-backup JSON import, PIN security ✅ |
| 3 | Bulk dip matrix, tank transfer, blending, saved drafts, schema v2 migration, operations backup import ✅ |
| 4 | Production & ERP, process loss, chemical injection, solution making, CRU WAIT, N2 column, CSV export, schema v3, full backup import ✅ |
| 5 | PDF/Excel export, app icon + splash, CI gates, manual signed-release workflow, release docs ✅ |

## Known limitations / deferred

- First run seeds clearly-marked **demo** tanks/products; delete or
  replace them via Tank Master or backup import.
- Backup import now migrates every section: master data, Step 3
  operations and Step 4 process data (production setup/days, loss
  reports, injection records, solution presets/batches, dosing
  tanks, chemicals, CRU tables/records/beds, reading logs, N2
  tables). Old edit logs are counted in the preview but not
  imported; settings/PIN from backups are never imported, by design.
- PDF / Excel / CSV export is live for production, loss and bulk
  dip sheets, all rendered from one report model so formats agree.
- Production screen ERP rows are derived from product groups;
  configurable ERP setups from an imported backup are stored but not
  yet editable in the UI. Production uses one density field per row
  (the engine supports density15/30 separately).
- CRU change-estimator and refinery VCC/VCF30 + CRU lookup tables
  have engines/import but no dedicated editor UI yet.
- Deferred features: cloud sync, blend-records history log, Excel
  (.xlsx) calibration import (CSV/paste today), biometric unlock.
- iOS/Windows native builds need their toolchains (Mac/Xcode,
  Windows/VS) and store accounts — code, icons and project files
  for all four platforms are generated and shared. Android release
  minify/shrink are enabled; smoke-test the first signed CI build.
