import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

import "../../utils"
import "../../components"

PanelWindow {
    id: root

    property var modelData
    screen: modelData

    readonly property bool atTop: Config.bar.position !== "bottom"
    readonly property var monitor: Hyprland.monitorFor(root.screen)

    anchors {
        top: root.atTop
        bottom: !root.atTop
        left: true
        right: true
    }

    margins {
        left: 8
        right: 8
        top: 8
        bottom: 8
    }

    implicitHeight: Config.bar.height
    exclusiveZone: Config.bar.height + 16
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: Theme.radius
        color: Theme.bg
        border.width: 1
        border.color: Theme.border
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.padding
        anchors.rightMargin: Theme.padding
        spacing: Theme.spacing

        Workspaces {
            visible: Config.bar.showWorkspaces
            monitor: root.monitor
        }

        Item { Layout.fillWidth: true }

        ActiveWindow {
            visible: Config.bar.showActiveWindow
        }

        Item { Layout.fillWidth: true }

        RowLayout {
            spacing: Theme.spacing + 4

            MediaIndicator {
                visible: Config.bar.showMedia
            }

            Clock {
                visible: Config.bar.showClock
            }

            Tray {
                visible: Config.bar.showTray
            }
        }
    }
}
