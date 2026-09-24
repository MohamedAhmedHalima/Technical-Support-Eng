# Flutter Base

Reusable Flutter base with feature-first structure, shared design system, routing,
authentication helpers, localization, tests, and three build environments.

## Environments

| Flavor | App name | Android application ID | Base URL |
| --- | --- | --- | --- |
| `dev` | My App Dev | `com.example.environment.dev` | `http://10.4.245.141:5000/api` |
| `staging` | My App Staging | `com.example.environment.staging` | `https://staging.example.com/api` |
| `production` | My App | `com.example.environment` | `https://api.example.com/api` |

The URLs are defined once in `lib/core/config/app_config.dart`. The active native
flavor selects the appropriate URL automatically. `APP_ENV` is only a fallback
for a run without a flavor.

## Run locally

```bash
flutter pub get
flutter run --flavor dev
flutter run --flavor staging
flutter run --flavor production
```

## Build release artifacts

```bash
flutter build appbundle --flavor production --release
flutter build ipa --flavor production --release
```

> iOS builds require macOS and Xcode with an Apple signing team configured.

## Development auth bypass

The temporary auth bypass is enabled only for the `dev` flavor. To turn it off:

```bash
flutter run --flavor dev --dart-define=BYPASS_AUTH_FOR_DEVELOPMENT=false
```

It is always disabled in staging and production.

## Change the app name

Change the base name in these **three locations** when creating a new project.
The `Dev` and `Staging` suffixes are added automatically.

1. Flutter UI: `lib/core/config/app_config.dart`

   ```dart
   static const String projectName = 'My App';
   ```

2. Android name below the app icon: `android/app/build.gradle.kts`

   ```kotlin
   val projectName = "My App"
   ```

3. iOS name below the app icon: `ios/Flutter/AppBranding.xcconfig`

   ```text
   APP_BASE_NAME = My App
   ```

For example, if the base name is `Store`, the generated names are `Store Dev`,
`Store Staging`, and `Store`.

## Before starting a new project

1. Update `name`, `description`, and `version` in `pubspec.yaml`.
2. Replace `com.example.environment` with your real Android application ID and iOS bundle ID.
3. Follow the **Change the app name** section above.
4. Update the three URLs, icon, splash asset, and `AppConfig` support links.
5. Configure Android release signing and the Apple signing team before publishing.
6. Add service keys (Firebase, Maps, and so on) through platform-specific configuration files. Never commit real secrets.

## Quality checks

```bash
flutter analyze --no-fatal-warnings --no-fatal-infos
flutter test
```

For CI usage and Git commands, see [CI_README.md](CI_README.md).
