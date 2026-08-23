package com.example.helloworld

import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.platform.Font

@Composable
actual fun emojiFontFamily(): FontFamily = remember {
    // NotoColorEmoji in COLRv1 (vector, color) form, bundled under
    // src/desktopMain/resources/font/. Skiko/Skia supports COLRv1 color glyphs;
    // the older bitmap (CBDT) NotoColorEmoji.ttf does not render well on desktop.
    // `Font(resource = ...)` resolves the classpath-relative path lazily.
    FontFamily(Font(resource = "font/noto_emoji_colrv1.ttf"))
}
