pragma Singleton

import Quickshell
import QtQuick

// Central design tokens. Change these and the whole shell follows.
Singleton {
    id: root

    // Typography
    readonly property string fontFamily: "monospace"
    readonly property int fontSize: 12
    readonly property int fontSizeSmall: 10
    readonly property int fontSizeLarge: 16

    // Geometry
    readonly property int barHeight: 36
    readonly property int radius: 12
    readonly property int spacing: 8
    readonly property int padding: 10

    // Palette — "Hesperia": blue night with amber owl eyes
    readonly property color bg: "#101218"
    readonly property color bgAlt: "#1b1f2b"
    readonly property color bgHover: "#252b3a"
    readonly property color fg: "#e8e3d5"
    readonly property color fgMuted: "#939aab"
    readonly property color accent: "#e0a84e"
    readonly property color accentAlt: "#7aa2f7"
    readonly property color border: "#2a3142"
    readonly property color danger: "#e06c75"

    // Motion
    readonly property int animFast: 120
    readonly property int animNormal: 220
}
