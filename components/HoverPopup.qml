import QtQuick
import Quickshell

import "../utils"

// Popup panel used by the bar status icons. It opens below the trigger and
// stays visible while the mouse is over the icon or the panel itself.
PopupWindow {
    id: root

    property Item target: null
    property int contentWidth: 270
    property bool takingKeyboard: false

    default property alias content: body.data

    function show(): void {
        closeTimer.stop();
        root.visible = true;
    }

    function hide(): void {
        closeTimer.stop();
        root.visible = false;
    }

    function maybeClose(): void {
        if (!panelHover.hovered)
            closeTimer.restart();
    }

    anchor.item: target
    anchor.edges: Edges.Bottom | Edges.Right
    anchor.gravity: Edges.Bottom | Edges.Left
    anchor.margins.top: 4
    anchor.adjustment: PopupAdjustment.Slide

    visible: false
    grabFocus: root.takingKeyboard
    color: "transparent"
    implicitWidth: root.contentWidth
    implicitHeight: panel.implicitHeight

    Rectangle {
        id: panel

        anchors.fill: parent
        implicitHeight: body.implicitHeight + Theme.padding * 2 + 6
        radius: 14
        color: Theme.bgAlt
        border.width: 1
        border.color: Theme.border

        transformOrigin: Item.TopRight
        scale: root.visible ? 1 : 0.96
        opacity: root.visible ? 1 : 0

        Behavior on scale {
            NumberAnimation {
                duration: 170
                easing.type: Easing.BezierSpline
                easing.bezierCurve: [0.2, 0, 0, 1]
            }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 150
                easing.type: Easing.OutCubic
            }
        }

        Column {
            id: body

            anchors.fill: parent
            anchors.margins: Theme.padding + 3
            spacing: 8
        }

        HoverHandler {
            id: panelHover

            onHoveredChanged: {
                if (!panelHover.hovered)
                    root.maybeClose();
                else
                    closeTimer.stop();
            }
        }
    }

    Timer {
        id: closeTimer

        interval: 220
        onTriggered: root.hide()
    }
}
