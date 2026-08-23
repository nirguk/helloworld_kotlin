package com.example.helloworld

import androidx.compose.ui.test.junit4.createComposeRule
import androidx.compose.ui.test.onNodeWithText
import org.junit.Rule
import org.junit.Test

class DesktopAppTest {
    @get:Rule
    val composeTestRule = createComposeRule()

    @Test
    fun textRendererWorks() {
        composeTestRule.setContent {
            SplashScreen()
        }

        composeTestRule.waitForIdle()
        // The splash screen renders "Hello World" text immediately
        composeTestRule.onNodeWithText("Hello World").assertExists()
    }
}