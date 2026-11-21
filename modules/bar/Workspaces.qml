import QtQuick
import Quickshell.Hyprland

import "../../utils"
import "../../components"

Row {
    id: root

    // HyprlandMonitor for this bar, or null during startup.
    property var monitor: null

    spacing: 4

    readonly property var items: {
        const all = Hyprland.workspaces.values
        if (!root.monitor)
            return all
        return all.filter(w => w.monitor === root.monitor)
    }

    Repeater {
        model: root.items

        delegate: WorkspacePill {
            required property var modelData
            workspace: modelData
        }
    }
}
