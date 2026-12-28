# Automation (madunia_admin)

- Working branch: `release/madunia-admin` (made from `main`). Every push there runs CI, builds the APKs and publishes the web to https://mdunia-admin.web.app.
- New work: `feature/<name>` → CI passes → `git merge --no-ff` into `release/madunia-admin`.
- `ci-flutter.yml`: analyze (infos and warnings do not fail the run; errors do) + tests. Flutter 3.44.6 (same as the app; `.fvmrc` still says 3.32.5 but pubspec needs Dart 3.9+) (repo variable `ADMIN_FLUTTER_VERSION` overrides it).
- `android-apk.yml`: arm64, armv7, universal APKs (debug-signed; the admin app is not on Google Play). Tag `v*` attaches them to a Release.
- `web-firebase.yml`: creates the Hosting site `mdunia-admin` if missing, builds, deploys, checks `build.txt` equals the commit.
- `test/widget_test.dart`: the default counter test (it could never pass in this app) is replaced by a smoke test.
- Ops scripts live in the Madunia repo: `tool/ops/` (they cover both repos).
- Secret: `FIREBASE_SERVICE_ACCOUNT` (same JSON as Madunia).
