# apk/

## Download ClassConnect Android APK

- **Latest Release APK (Direct Download):** https://github.com/12Swathi12/classconnect/releases/tag/latest-apk
- **Build Status (GitHub Actions):** https://github.com/12Swathi12/classconnect/actions
- **Live Web Preview:** https://12swathi12.github.io/classconnect/

---

Release APKs are built automatically by `.github/workflows/build-apk.yml` and published to **GitHub Releases** (instead of committing large binaries to Git).

To build locally:

```powershell
cd ..\Source-Code
flutter build apk --release
Copy-Item ..\Source-Code\build\app\outputs\flutter-apk\app-release.apk .\<app_name>-1.0.0.apk
```

Install on a connected phone with `adb install -r <file>.apk`, or with
`flutter install` from `Source-Code/`.

Release builds currently use the Flutter debug signing config. Configure a production
keystore before publishing to a store.
