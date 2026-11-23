# Release process

1. Update `CHANGELOG.md` Unreleased section.
2. Run `scripts/update-version.sh <versionName> <versionCode>`.
3. Move Unreleased entries to a new version heading.
4. Build APK/AAB in CI or locally with Android Studio.
5. Publish to F-Droid / Google Play as applicable.
