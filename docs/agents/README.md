# Agentic Conventions

## UI Icons: Compose Vector Drawables (not Emoji Text)

**Root cause identified:** Emoji rendered via Compose `Text("...")` composables (e.g. `"👋"`, `"✨"`, `"🌍"`) displayed correctly on Android (Noto Color Emoji) but rendered as empty squares (tofu) on Windows Desktop, because the JVM font stack on Windows does not resolve a color-emoji font for these Unicode codepoints.

**Decision:** Decorative icons are delivered via shared Compose vector drawables under `composeApp/src/commonMain/composeResources/drawable/` and referenced with `painterResource(Res.drawable.*)`, using the generated resource API at `helloworldapp.composeapp.generated.resources`.

**Convention:**
- Do NOT use emoji `Text("…")` composables for icons or decorative glyphs.
- Add new vector drawable XMLs to `composeApp/src/commonMain/composeResources/drawable/` so they are available to both Android and Desktop targets.
- Reference them as `Image(painter = painterResource(Res.drawable.<name>), contentDescription = null, modifier = Modifier.size(...))`.
- For decorative-only icons, set `contentDescription = null`.