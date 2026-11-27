import QtQuick
import Quickshell
import Quickshell.Hyprland

import "../../utils"
import "../../components"

PanelWindow {
    id: root

    property var modelData
    screen: modelData

    readonly property var monitor: Hyprland.monitorFor(root.screen)

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: Config.bar.height
    exclusiveZone: Config.bar.height
    color: Theme.bg

    Rectangle {
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: 1
        color: Theme.border
    }

    Item {
        anchors.fill: parent
        anchors.leftMargin: Theme.padding
        anchors.rightMargin: Theme.padding

        Workspaces {
            visible: Config.bar.showWorkspaces
            monitor: root.monitor
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
        }

        Clock {
            visible: Config.bar.showClock
            anchors.centerIn: parent
        }

        Row {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            WifiMenu {}
            BluetoothMenu {}
            BatteryIcon {}
            UserIcon {}
        }
    }
}
