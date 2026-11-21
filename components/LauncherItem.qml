import QtQuick
import QtQuick.Layouts
import Quickshell

import "../utils"

Rectangle {
    id: root

    property var entry: null
    property bool selected: false

    signal activated()

    implicitHeight: 44
    radius: Theme.radius - 4
    color: root.selected ? Theme.bgHover : "transparent"

    Behavior on color {
        ColorAnimation { duration: Theme.animFast }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 10

        Image {
            Layout.preferredWidth: 24
            Layout.preferredHeight: 24
            source: root.entry ? Quickshell.iconPath(root.entry.icon, true) : ""
            visible: source !== ""
            smooth: true
            fillMode: Image.PreserveAspectFit
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 0

            Text {
                Layout.fillWidth: true
                text: root.entry ? root.entry.name : ""
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize + 1
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                text: root.entry ? (root.entry.genericName || root.entry.comment || "") : ""
                color: Theme.fgMuted
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                elide: Text.ElideRight
                visible: text !== ""
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.activated()
    }
}
