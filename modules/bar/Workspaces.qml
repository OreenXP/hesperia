import QtQuick
import Quickshell.Hyprland

import "../../utils"
import "../../components"

Row {
    id: root

    // HyprlandMonitor for this bar, or null during startup.
    property var monitor: null

    spacing: 0

    readonly property int baseCount: Math.max(1, Config.workspaces.shown)
    readonly property bool showUnoccupied: Config.workspaces.showUnoccupied

    readonly property var existingIds: {
        const all = Hyprland.workspaces.values
        return all
            .filter(w => w.id > 0 && (!root.monitor || w.monitor === root.monitor))
            .map(w => w.id)
            .sort((a, b) => a - b)
    }

    readonly property int count: root.showUnoccupied
        ? Math.max(root.baseCount, root.existingIds.length > 0 ? root.existingIds[root.existingIds.length - 1] : 0)
        : root.existingIds.length

    readonly property var wsIds: root.showUnoccupied
        ? Array.from({ length: root.count }, (_, i) => i + 1)
        : root.existingIds

    // Occupied, non-focused workspaces share one pill background.
    function grouped(id): bool {
        const ws = Hyprland.workspaces.values.find(w => w.id === id);
        return ws !== undefined && ws !== null && ws.toplevels.values.length > 0 && !ws.focused;
    }

    Repeater {
        model: root.wsIds

        delegate: WorkspaceDot {
            required property int modelData
            required property int index

            wsId: modelData
            firstInGroup: !root.grouped(modelData) || index === 0 || !root.grouped(root.wsIds[index - 1])
            lastInGroup: !root.grouped(modelData) || index === root.wsIds.length - 1 || !root.grouped(root.wsIds[index + 1])
        }
    }
}
