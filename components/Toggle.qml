import QtQuick

import "../utils"

Rectangle {
    id: root

    property bool checked: false

    signal toggled()

    implicitWidth: 30
    implicitHeight: 16
    radius: height / 2
    color: root.checked ? Theme.fg : "transparent"
    border.width: 1
    border.color: root.checked ? Theme.fg : Theme.border

    Rectangle {
        width: 10
        height: 10
        radius: width / 2
        anchors.verticalCenter: parent.verticalCenter
        x: root.checked ? root.width - width - 3 : 3
        color: root.checked ? Theme.bg : Theme.fgMuted

        Behavior on x {
            NumberAnimation {
                duration: Theme.animFast
                easing.type: Easing.OutCubic
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.toggled()
    }
}
