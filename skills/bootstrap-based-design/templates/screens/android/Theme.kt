// Theme.kt — Material 3 theme mapped to the Bootstrap-based tokens
package com.bootstrapbaseddesign.ui.theme

import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

private val LightColors = lightColorScheme(
    primary = BrandButton, onPrimary = BrandOnButton,
    secondary = BrandSecondary, onSecondary = BrandOnSecondary,
    tertiary = BrandAccent,
    background = BrandBackground, onBackground = BrandInk,
    surface = BrandSurface, onSurface = BrandInk,
    surfaceVariant = BrandBand, onSurfaceVariant = BrandInk2,
    outline = BrandLine, error = BrandError,
)

// Register the font files under res/font and swap FontFamily.Default for FontFamily(Font(R.font.xxx))
val DisplayFamily = FontFamily.Default   // system-ui
val BodyFamily = FontFamily.Default      // system-ui
val MonoFamily = FontFamily.Monospace    // ui-monospace

val BootstrapbasedTypography = Typography(
    displayLarge = TextStyle(fontFamily = DisplayFamily, fontWeight = FontWeight.W500, fontSize = 44.sp, lineHeight = 48.sp, letterSpacing = (0).sp),
    headlineMedium = TextStyle(fontFamily = DisplayFamily, fontWeight = FontWeight.W500, fontSize = 28.sp, lineHeight = 32.sp),
    titleMedium = TextStyle(fontFamily = BodyFamily, fontWeight = FontWeight.Medium, fontSize = 16.sp),
    bodyLarge = TextStyle(fontFamily = BodyFamily, fontSize = 16.sp, lineHeight = 24.sp),
    labelLarge = TextStyle(fontFamily = BodyFamily, fontWeight = FontWeight.W400, fontSize = 16.sp),   // buttons
    labelSmall = TextStyle(fontFamily = MonoFamily, fontSize = 11.sp, letterSpacing = 0.8.sp),
)

val BootstrapbasedShapes = Shapes(
    small = RoundedCornerShape(3.dp),
    medium = RoundedCornerShape(6.dp),
    large = RoundedCornerShape(6.dp),
)

// Pass these to Button and OutlinedButton: shape = BrandButtonShape, contentPadding = BrandButtonPadding
val BrandButtonShape = RoundedCornerShape(6.dp)
val BrandButtonPadding = PaddingValues(horizontal = 12.dp, vertical = 8.dp)

@Composable
fun BootstrapbasedTheme(content: @Composable () -> Unit) {
    MaterialTheme(colorScheme = LightColors, typography = BootstrapbasedTypography, shapes = BootstrapbasedShapes, content = content)
}
