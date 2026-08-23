# AGENTS.md — Project knowledge for pi (and other coding agents)

This file is a [pi context file](https://docs.pi.local/usage#context-files): it is loaded into
the system prompt automatically from the repo root so every agent run shares the same baseline.

## Project layout
- `composeApp/src/commonMain/kotlin/com/example/helloworld/App.kt` — shared UI (Splash, Pager, Hello & World pages).
- `composeApp/src/androidMain/...` — Android entry point (`MainActivity.kt`, resources).
- `composeApp/src/desktopMain/...` — JVM/Desktop entry point (`Main.kt`) + desktop-only sources/resources.
- `composeApp/src/desktopMain/resources/font/` — desktop-only font assets; files here are placed on the
  JVM classpath at runtime as `font/<name>`.
- `config/detekt/detekt.yml` — detekt static analysis configuration.
- `composeApp/src/commonTest/...` — shared unit tests (common module).
- `composeApp/src/desktopTest/...` — desktop-specific Compose UI tests.
- `composeApp/src/androidUnitTest/...` — Android unit tests (JVM, non-instrumented).
- `.editorconfig` — IDE/editor code style configuration.
- Versions in `gradle/libs.versions.toml`; `compose = 1.7.3`, Kotlin `2.1.0`.

## Build & run (see `menu.sh`)
- Run desktop app: `./gradlew :composeApp:run`
- Build everything: `./gradlew build`
- Assemble debug APK: `./gradlew :composeApp:assembleDebug`
- Compile only (fast feedback): `./gradlew :composeApp:compileKotlinDesktop :composeApp:compileKotlinMetadata`
- Run all tests: `./gradlew :composeApp:allTests`
- Run desktop tests: `./gradlew :composeApp:desktopTest`
- Run detekt: `./gradlew detekt`
- Run all checks: `./gradlew check`
- Clean: `./gradlew clean`
- Note: builds work offline once Gradle/AndroidX/Skiko deps are cached.

## ⚠️ Emoji rendering — cross-platform gotcha (already solved in this repo)
- On **Android**, `Text("👋")` renders colored emoji via the system font automatically.
- On **desktop** (Skiko/Skia), the default system font has **no color-emoji glyphs**, so emoji render as
  missing boxes/tofu. The older bitmap (CBDT) `NotoColorEmoji.ttf` also does **not** render well in Skia.
- Fix used in this project: bundle the **COLRv1** (vector, color) build of NotoColorEmoji —
  `composeApp/src/desktopMain/resources/font/noto_emoji_colrv1.ttf` — and expose it cross-platform via
  `expect/actual`:
  - `commonMain/.../EmojiFont.kt` → `@Composable expect fun emojiFontFamily(): FontFamily`
  - `androidMain/.../EmojiFont.kt` → `actual ... = FontFamily.Default` (system font already has emoji)
  - `desktopMain/.../EmojiFont.kt` → `actual` loads `Font(resource = "font/noto_emoji_colrv1.ttf")`
    (classpath-relative; resolved lazily by `contextClassLoader.getResourceAsStream`).
  - Apply `fontFamily = emojiFontFamily()` to any `Text` containing an emoji (see `App.kt`).
- Why not a global Skiko fallback? The public Compose 1.7.x API has no reachable global font-fallback
  registrar (`FontCache`/`FontCollection.setDefaultFontManager` are internal to skiko), so the idiomatic
  per-`Text` `FontFamily` is the reliable approach.

## Conventions
- Prefer simple, standard APIs and verify against the installed dependency sources before building custom ones.
- `.gitignore` ignores `build/`, `.gradle/`, `*.log`, `scratch/`, and `.env.*`.

## Web Search Preference
- All autonomous agents should execute `web_search` with `workflow: "none"` by default to avoid requiring user authorization or interaction. Only override this when explicitly directed to involve the user in the search curation process.

## `scratch/` — temporary workspace
A user-accessible scratch directory at the repo root. It is git-ignored by design
(`scratch/` is in `.gitignore`), so drop-in files never pollute version control.
Use it for:
- Quick experiment scripts, one-off downloads, or preview assets.
- Work-in-progress that does not belong in `composeApp/`.
- Agent scratch output (e.g. generated samples, diffs) that should live outside the build.
- Holding files for fast hand-off to the user (just point them at `./scratch/...`), then
  clean up when done. Since it is untracked, there is no need to `git rm` before removing.

