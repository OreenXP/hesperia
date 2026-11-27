import QtQuick
import Quickshell.Services.UPower

import "../utils"

// Horizontal battery in the style of macOS, with the percentage inside.
Item {
    id: root

    readonly property var device: UPower.displayDevice
    readonly property int percent: root.device ? Math.round(root.device.percentage * 100) : 0

    visible: root.device !== null && root.device.isPresent
    implicitWidth: 36
    implicitHeight: 18

    Rectangle {
        id: body

        anchors.verticalCenter: parent.verticalCenter
        width: 28
        height: 14
        radius: 3.5
        color: "transparent"
        border.width: 1.5
        border.color: Theme.fg

        Rectangle {
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.margins: 2.5
            width: Math.max(0, (body.width - 5) * root.percent / 100)
            radius: 1.5
            color: Qt.alpha(Theme.fg, 0.35)

            Behavior on width {
                NumberAnimation {
                    duration: Theme.animNormal
                    easing.type: Easing.OutCubic
                }
            }
        }

        Text {
            anchors.centerIn: parent
            text: root.percent
            color: Theme.fg
            font.family: Theme.fontFamily
            font.pixelSize: 9
            font.bold: true
        }
    }

    Rectangle {
        anchors.left: body.right
        anchors.leftMargin: 1
        anchors.verticalCenter: parent.verticalCenter
        width: 2.5
        height: 5.5
        radius: 1.2
        color: Theme.fg
    }
}
