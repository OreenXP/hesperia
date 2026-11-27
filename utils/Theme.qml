pragma Singleton

import Quickshell
import QtQuick

// Central design tokens. Change these and the whole shell follows.
Singleton {
    id: root

    // Typography
    readonly property string fontFamily: "Google Sans Flex"
    readonly property string iconFont: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 12
    readonly property int fontSizeSmall: 10
    readonly property int fontSizeLarge: 16

    // Geometry
    readonly property int barHeight: 36
    readonly property int radius: 12
    readonly property int spacing: 8
    readonly property int padding: 10

    // Palette — "Hesperia": black glass and white ink
    readonly property color bg: "#0a0a0a"
    readonly property color bgAlt: "#141414"
    readonly property color bgHover: "#202020"
    readonly property color fg: "#f2f2f2"
    readonly property color fgMuted: "#8c8c8c"
    readonly property color accent: "#ffffff"
    readonly property color accentAlt: "#c8c8c8"
    readonly property color border: "#2e2e2e"
    readonly property color danger: "#d6d6d6"

    // Motion
    readonly property int animFast: 120
    readonly property int animNormal: 220
    readonly property int animMorph: 280
}
