import QtQuick
import Quickshell.Hyprland

import "../utils"

Item {
    id: root

    readonly property var toplevel: Hyprland.activeToplevel

    visible: root.toplevel !== null
    implicitWidth: visible ? Math.min(label.implicitWidth, 420) : 0
    implicitHeight: Theme.barHeight

    Text {
        id: label
        anchors.centerIn: parent
        width: root.implicitWidth
        text: root.toplevel ? root.toplevel.title : ""
        color: Theme.fgMuted
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
    }
}
