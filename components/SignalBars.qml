import QtQuick

import "../utils"

// Four little bars showing Wi-Fi signal strength (0..1).
Item {
    id: root

    property real strength: 0

    implicitWidth: 15
    implicitHeight: 11

    Repeater {
        model: 4

        Rectangle {
            required property int index

            x: index * 4
            y: root.height - height
            width: 2
            height: 3 + index * 2.5
            radius: 1
            color: root.strength * 4 > index ? Theme.fgMuted : Theme.border
        }
    }
}
