import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Hyprland

import "../utils"

// One workspace marker. Occupied workspaces show the first window's app icon
// inside a shared pill; the focused one becomes a white circle with the icon
// recoloured black. Empty workspaces are small dots.
Item {
    id: root

    property int wsId: 0
    property bool firstInGroup: true
    property bool lastInGroup: true

    readonly property var workspace: Hyprland.workspaces.values.find(w => w.id === root.wsId) ?? null
    readonly property var toplevel: {
        if (!root.workspace)
            return null;
        const windows = root.workspace.toplevels.values;
        return windows.length > 0 ? windows[0] : null;
    }
    readonly property string appClass: root.toplevel ? (root.toplevel.lastIpcObject.class || "") : ""
    readonly property var entry: root.appClass !== "" ? DesktopEntries.heuristicLookup(root.appClass) : null
    readonly property string iconSource: {
        if (root.appClass === "")
            return "";
        const name = root.entry && root.entry.icon ? root.entry.icon : root.appClass.toLowerCase();
        return Quickshell.iconPath(name, true);
    }

    readonly property bool occupied: root.toplevel !== null
    readonly property bool focused: root.workspace ? root.workspace.focused : false
    readonly property bool urgent: root.workspace ? root.workspace.urgent : false
    readonly property bool grouped: root.occupied && !root.focused

    readonly property real slotWidth: root.focused ? 28 : root.grouped ? 26 : 14
    readonly property real leftRadius: root.focused || root.firstInGroup ? height / 2 : 0
    readonly property real rightRadius: root.focused || root.lastInGroup ? height / 2 : 0

    width: root.slotWidth
    height: 28

    Behavior on width {
        NumberAnimation {
            duration: Theme.animMorph
            easing.type: Easing.BezierSpline
            easing.bezierCurve: [0.2, 0, 0, 1]
        }
    }

    HoverHandler {
        id: hover
    }

    Rectangle {
        id: background

        anchors.fill: parent
        visible: root.occupied || root.focused
        color: root.focused ? Theme.fg
             : root.urgent ? Theme.fgMuted
             : hover.hovered ? Theme.border : Theme.bgHover
        topLeftRadius: root.leftRadius
        topRightRadius: root.rightRadius
        bottomLeftRadius: root.leftRadius
        bottomRightRadius: root.rightRadius

        Behavior on color {
            ColorAnimation {
                duration: Theme.animFast
                easing.type: Easing.BezierSpline
                easing.bezierCurve: [0.2, 0, 0, 1]
            }
        }

        Behavior on topLeftRadius {
            NumberAnimation { duration: Theme.animMorph }
        }

        Behavior on topRightRadius {
            NumberAnimation { duration: Theme.animMorph }
        }

        Behavior on bottomLeftRadius {
            NumberAnimation { duration: Theme.animMorph }
        }

        Behavior on bottomRightRadius {
            NumberAnimation { duration: Theme.animMorph }
        }
    }

    Image {
        id: appIcon

        anchors.centerIn: parent
        width: 16
        height: 16
        source: root.iconSource
        visible: root.occupied && source !== ""
        fillMode: Image.PreserveAspectFit
        smooth: true
        layer.enabled: root.focused
        layer.effect: MultiEffect {
            colorization: 1
            colorizationColor: Theme.bg
        }

        scale: root.focused ? 0.9 : 1

        Behavior on scale {
            NumberAnimation {
                duration: Theme.animMorph
                easing.type: Easing.BezierSpline
                easing.bezierCurve: [0.2, 0, 0, 1]
            }
        }
    }

    Text {
        anchors.centerIn: parent
        visible: root.occupied && root.iconSource === ""
        text: root.wsId
        color: root.focused ? Theme.bg : Theme.fgMuted
        font.family: Theme.fontFamily
        font.pixelSize: 10
        font.bold: true
    }

    Rectangle {
        anchors.centerIn: parent
        visible: !root.occupied
        width: root.focused ? 8 : hover.hovered ? 6 : 4
        height: width
        radius: root.focused ? 2 : width / 2
        color: root.focused ? Theme.bg : hover.hovered ? Theme.fg : Theme.border

        Behavior on width {
            NumberAnimation {
                duration: Theme.animFast
                easing.type: Easing.OutCubic
            }
        }

        Behavior on height {
            NumberAnimation {
                duration: Theme.animFast
                easing.type: Easing.OutCubic
            }
        }

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            if (root.workspace)
                root.workspace.activate();
            else
                Hyprland.dispatch("workspace " + root.wsId);
        }
    }
}
