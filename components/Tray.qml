import QtQuick
import Quickshell.Services.SystemTray

import "../utils"

Row {
    id: root

    spacing: 6

    Repeater {
        model: SystemTray.items

        delegate: Item {
            id: trayItem

            required property var modelData

            width: 16
            height: 16

            Image {
                anchors.fill: parent
                source: trayItem.modelData.icon
                sourceSize: Qt.size(16, 16)
                smooth: true
                fillMode: Image.PreserveAspectFit
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                cursorShape: Qt.PointingHandCursor

                onClicked: (mouse) => {
                    if (mouse.button === Qt.RightButton)
                        trayItem.modelData.secondaryActivate()
                    else
                        trayItem.modelData.activate()
                }
            }
        }
    }
}
