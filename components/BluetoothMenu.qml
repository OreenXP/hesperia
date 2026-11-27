import QtQuick
import Quickshell
import Quickshell.Bluetooth

import "../utils"

Item {
    id: root

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property var devices: {
        if (!root.adapter || !root.adapter.enabled)
            return [];
        const list = Bluetooth.devices.values.filter(d => d.connected || d.paired || d.bonded || (root.adapter.discovering && d.name !== ""));
        list.sort((a, b) => (b.connected - a.connected) || (b.paired - a.paired) || a.name.localeCompare(b.name));
        return list.slice(0, 8);
    }

    implicitWidth: 22
    implicitHeight: 22

    function activate(device): void {
        if (device.connected)
            device.disconnect();
        else if (device.paired || device.bonded)
            device.connect();
        else
            device.pair();
    }

    Text {
        anchors.centerIn: parent
        text: "\uf293"
        font.family: Theme.iconFont
        font.pixelSize: 15
        color: root.adapter && root.adapter.enabled ? Theme.fg : Theme.fgMuted
    }

    HoverHandler {
        id: iconHover

        onHoveredChanged: iconHover.hovered ? popup.show() : popup.maybeClose()
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: popup.visible ? popup.hide() : popup.show()
    }

    HoverPopup {
        id: popup

        target: root
        contentWidth: 280

        onVisibleChanged: {
            if (root.adapter)
                root.adapter.discovering = popup.visible && root.adapter.enabled;
        }

        Item {
            width: parent.width
            height: 24

            Text {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: "Bluetooth"
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize + 2
                font.bold: true
            }

            Toggle {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                checked: root.adapter ? root.adapter.enabled : false
                onToggled: {
                    if (!root.adapter)
                        return;
                    root.adapter.enabled = !root.adapter.enabled;
                    root.adapter.discovering = popup.visible && root.adapter.enabled;
                }
            }
        }

        Text {
            width: parent.width
            visible: !root.adapter || !root.adapter.enabled
            text: "Bluetooth desactivado"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
        }

        Text {
            width: parent.width
            visible: root.adapter !== null && root.adapter.enabled
            text: "DISPOSITIVOS"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: 9
            font.letterSpacing: 0.8
        }

        Repeater {
            model: root.devices

            Rectangle {
                id: row

                required property var modelData

                width: parent.width
                height: 34
                radius: 8
                color: rowHover.hovered ? Theme.bgHover : "transparent"

                Behavior on color {
                    ColorAnimation { duration: Theme.animFast }
                }

                HoverHandler {
                    id: rowHover
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 6
                    anchors.verticalCenter: parent.verticalCenter
                    text: "\uf293"
                    color: row.modelData.connected ? Theme.fg : Theme.fgMuted
                    font.family: Theme.iconFont
                    font.pixelSize: 12
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 28
                    anchors.right: side.left
                    anchors.rightMargin: 6
                    anchors.verticalCenter: parent.verticalCenter
                    text: row.modelData.name
                    color: row.modelData.connected ? Theme.fg : Theme.fgMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSize
                    font.bold: row.modelData.connected
                    elide: Text.ElideRight
                }

                Text {
                    id: side

                    anchors.right: parent.right
                    anchors.rightMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    text: row.modelData.connected ? "Desconectar"
                        : row.modelData.pairing ? "Emparejando…"
                        : row.modelData.paired ? "Conectar" : "Emparejar"
                    color: Theme.fgMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: 9
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.activate(row.modelData)
                }
            }
        }

        Text {
            width: parent.width
            visible: root.adapter !== null && root.adapter.enabled && root.devices.length === 0
            text: "Sin dispositivos"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
        }
    }
}
