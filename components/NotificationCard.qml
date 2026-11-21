import QtQuick
import QtQuick.Layouts
import Quickshell

import "../utils"

Rectangle {
    id: root

    property var notification: null

    signal dismissed()

    implicitHeight: layout.implicitHeight + 20
    radius: Theme.radius
    color: Theme.bgAlt
    border.width: 1
    border.color: Theme.border

    Timer {
        interval: root.notification
                  ? Math.max(root.notification.expireTimeout || 0, Config.notifications.timeout)
                  : Config.notifications.timeout
        running: root.visible
        onTriggered: {
            if (root.notification)
                root.notification.dismiss()
            root.dismissed()
        }
    }

    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Image {
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            source: root.notification && root.notification.appIcon
                    ? Quickshell.iconPath(root.notification.appIcon, true)
                    : ""
            visible: source !== ""
            smooth: true
            fillMode: Image.PreserveAspectFit
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                Layout.fillWidth: true
                text: root.notification ? root.notification.summary : ""
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
                font.bold: true
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                text: root.notification ? root.notification.body : ""
                color: Theme.fgMuted
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.WordWrap
                maximumLineCount: 4
                elide: Text.ElideRight
                visible: text !== ""
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (root.notification)
                root.notification.dismiss()
            root.dismissed()
        }
    }
}
