package com.example.helloworld

import androidx.compose.runtime.Composable
import androidx.compose.ui.text.font.FontFamily

/**
 * A [FontFamily] that includes a color emoji font, so emoji glyphs render with
 * color consistently across platforms.
 *
 * On Android the system default font family already ships color emoji glyphs,
 * so [FontFamily.Default] is all that is needed there. On the desktop target
 * (Skiko/Skia) there is no color emoji font installed by default, which is why
 * emoji appear as missing boxes on desktop while looking fine on Android.
 *
 * To fix the desktop build we bundle NotoColorEmoji in its COLRv1 (vector
 * color) form — a format Skiko understands, unlike the older bitmap (CBDT)
 * NotoColorEmoji build — and load it under [androidx.compose.ui.text.platform.Font].
 *
 * Usage is cheap: the font bytes are read lazily from the classpath only when
 * the family is first resolved for drawing, so calling this from any composable
 * is safe.
 */
@Composable
expect fun emojiFontFamily(): FontFamily
