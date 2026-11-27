import QtQuick
import Quickshell
import Quickshell.Widgets

import "../utils"

Item {
    id: root

    implicitWidth: 24
    implicitHeight: 24

    ClippingRectangle {
        anchors.fill: parent
        radius: width / 2
        color: Theme.bgHover

        Text {
            anchors.centerIn: parent
            text: "\uf007"
            font.family: Theme.iconFont
            font.pixelSize: 14
            color: Theme.fgMuted
            visible: avatar.status !== Image.Ready
        }

        Image {
            id: avatar

            anchors.fill: parent
            source: "file://" + (Quickshell.env("HOME") || "") + "/.face"
            sourceSize: Qt.size(48, 48)
            fillMode: Image.PreserveAspectCrop
            smooth: true
            visible: status === Image.Ready
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: "transparent"
        border.width: 1
        border.color: Theme.border
    }
}
