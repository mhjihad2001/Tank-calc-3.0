# Release guide

Tank Calc 3.0 is one Flutter codebase for **Android, iOS, Windows
and Web**. This document is the checklist for shipping it. Nothing
here publishes automatically: CI only verifies, and the release
workflow runs only when a human starts it.

## Versioning

- Single source of truth: `version:` in `pubspec.yaml`
  (currently `3.0.0+1` = versionName `3.0.0`, versionCode `1`).
- Bump the build number (`+N`) for **every** store upload; bump the
  name for user-visible changes. Never reuse a versionCode — stores
  reject it, and Android refuses downgrade installs.
- The manual release workflow also accepts `build_name` /
  `build_number` inputs to override pubspec for one build; prefer
  bumping pubspec so the repo records what shipped.

## Android signing (secrets only)

Release signing reads **environment variables only**
(`android/app/build.gradle.kts`):

| Variable | Meaning |
| --- | --- |
| `TANKCALC_KEYSTORE_PATH` | path to the upload keystore file |
| `TANKCALC_KEYSTORE_PASSWORD` | keystore password |
| `TANKCALC_KEY_ALIAS` | key alias inside the keystore |
| `TANKCALC_KEY_PASSWORD` | key password |
| `TANKCALC_REQUIRE_SIGNING` | `true` in CI: build fails if the above are missing |

Rules, learned from the old app's review:

- **No keystore, password or fallback password in the repo, ever.**
  `.gitignore` blocks `*.jks`, `*.keystore`, `key.properties`, `.env*`.
- **No auto-generated keystore.** If secrets are missing, the
  release build fails loudly instead of inventing a new signing
  identity (a new key = existing users cannot update in place).
- Keep an offline backup of the keystore + passwords. Losing the
  upload key means a Play Console key reset process; losing a
  self-managed signing key means a new app listing.

### One-time setup

1. Create the upload keystore **once**, on your own machine:
   ```bash
   keytool -genkeypair -v -keystore upload-keystore.jks \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   > ⚠️ If you want existing Tank-Calc-2.0 users to update in place,
   > the new APK must be signed with the **same key** as the old app
   > and keep the same applicationId. The old keystore/password must
   > be recovered from your own records — and because the old repo
   > exposed a fallback keystore password publicly, treat that key
   > as compromised: prefer Play App Signing with a key upgrade, or
   > a fresh listing, over reusing it silently. Decide this before
   > the first release.
2. In GitHub: **Settings → Secrets and variables → Actions**, add:
   - `ANDROID_KEYSTORE_BASE64` — `base64 -w0 upload-keystore.jks`
   - `ANDROID_KEYSTORE_PASSWORD`
   - `ANDROID_KEY_ALIAS`
   - `ANDROID_KEY_PASSWORD`
3. Run **Actions → Release → Run workflow**. It verifies secrets,
   runs analyze + tests, builds signed APK + AAB + web, and uploads
   them as artifacts (30-day retention). It does **not** create a
   GitHub Release or push to any store.

### Local signed build

```bash
export TANKCALC_KEYSTORE_PATH=/path/to/upload-keystore.jks
export TANKCALC_KEYSTORE_PASSWORD=... TANKCALC_KEY_ALIAS=upload
export TANKCALC_KEY_PASSWORD=... TANKCALC_REQUIRE_SIGNING=true
flutter build appbundle --release
```

Without those variables, local `--release` builds use debug keys
(fine for testing, never distribute them).

## CI

`.github/workflows/ci.yml` runs on push to `main` and on pull
requests: format check, `flutter analyze`, `flutter test`, web
release build. No secrets needed, nothing published. Keep it green;
a red CI blocks release by policy (the release workflow re-runs
analyze + tests itself).

## iOS

- Requires a **Mac with Xcode** and an **Apple Developer Program**
  account ($99/year) to publish; signing is managed in Xcode
  (Runner target → Signing & Capabilities → your team).
- `flutter build ipa --release`, then upload via Xcode Organizer or
  Transporter to App Store Connect → TestFlight → review.
- App icon set is generated (`tool/generate_icon.py`); privacy
  manifest / data-collection answers: the app stores data only
  on-device, no tracking, no accounts.

## Windows

- Requires **Windows + Visual Studio** (Desktop development with
  C++ workload). `flutter build windows --release` produces
  `build/windows/x64/runner/Release/`.
- For distribution: zip the Release folder, or package with MSIX
  (`msix` package) for the Microsoft Store; code-signing certificate
  recommended to avoid SmartScreen warnings.
- Icon: `windows/runner/resources/app_icon.ico` (generated).

## Web

- `flutter build web --release` → static `build/web/` folder; host
  on any static host (GitHub Pages, Netlify, your own server).
  Must be served over HTTPS for PWA install + SQLite-WASM
  (cross-origin isolation headers may be needed for OPFS storage;
  the app falls back gracefully).
- Preview locally: `cd build/web && python3 -m http.server 8080`.

## Store checklist (first submission)

- [ ] Decide signing identity (see warning above) and applicationId
      (`com.mhjihad2001.tank_calc`) — both are effectively permanent.
- [ ] Bump `pubspec.yaml` version; tag the release commit.
- [ ] Screenshots per platform (phone, tablet/desktop, web).
- [ ] Store listing text, privacy policy URL (on-device-only data).
- [ ] Data-safety / privacy-nutrition forms: no data collected.
- [ ] Test upgrade path: install old version → install new → data
      intact; test old-backup JSON import on a real device.
- [ ] Verify the first CI release build end-to-end (minify/shrink
      are enabled for Android release; smoke-test the signed APK).
