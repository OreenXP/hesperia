import QtQuick
import Quickshell.Hyprland

import "../utils"

Rectangle {
    id: root

    property var workspace: null

    readonly property bool focused: workspace ? workspace.focused : false
    readonly property bool active: workspace ? workspace.active : false
    readonly property bool urgent: workspace ? workspace.urgent : false

    implicitWidth: Math.max(24, label.implicitWidth + 16)
    implicitHeight: 24
    radius: Theme.radius - 4
    color: root.focused ? Theme.accent : (root.active ? Theme.bgHover : "transparent")
    border.width: root.urgent ? 1 : 0
    border.color: Theme.danger

    Behavior on color {
        ColorAnimation { duration: Theme.animFast }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.workspace
              ? (root.workspace.id > 0 ? String(root.workspace.id) : root.workspace.name)
              : ""
        color: root.focused ? Theme.bg : Theme.fgMuted
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
        font.bold: root.focused || root.active
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: if (root.workspace) root.workspace.activate()
    }
}
