# CI Guide

The CI workflow is in `.github/workflows/flutter_ci.yml`. It starts automatically
after every push to GitHub and for every pull request.

## Your Git commands

Check what changed first:

```bash
git status
```

Add the files you want to push:

```bash
git add <file-path>
```

Or add all current changes after checking them:

```bash
git add .
```

Create a commit:

```bash
git commit -m "describe your change"
```

Push your branch to GitHub:

```bash
git push origin main
```

Replace `main` with your current branch name when needed.

## What GitHub runs automatically

After `git push`, GitHub creates a temporary machine and runs:

```bash
flutter pub get
flutter analyze --no-fatal-warnings --no-fatal-infos
flutter test
```

## Check the result

Open the repository on GitHub, then open the **Actions** tab and select
**Flutter CI**.

- Green check: all commands passed.
- Red check: a command failed; open it to read the error details.

This is CI only. It does not build or publish an APK, App Bundle, or iOS app.
