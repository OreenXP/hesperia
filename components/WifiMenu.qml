import QtQuick
import Quickshell
import Quickshell.Networking

import "../utils"

Item {
    id: root

    readonly property var device: Networking.devices.values.find(d => d.type === DeviceType.Wifi) ?? null
    readonly property var connectedNetwork: {
        if (!root.device)
            return null;
        return root.device.networks.values.find(n => n.connected) ?? null;
    }
    readonly property var networks: {
        if (!root.device)
            return [];
        const list = root.device.networks.values.filter(n => n.name !== "");
        list.sort((a, b) => (b.connected - a.connected) || (b.signalStrength - a.signalStrength));
        return list.slice(0, 10);
    }

    property var pendingNetwork: null

    implicitWidth: 22
    implicitHeight: 22

    function activate(network): void {
        if (network.connected) {
            network.disconnect();
            return;
        }
        if (network.known || network.security === WifiSecurityType.Open) {
            network.connect();
            return;
        }
        root.pendingNetwork = network;
        pskField.text = "";
        Qt.callLater(() => pskField.forceActiveFocus());
    }

    function submitPassword(): void {
        if (!root.pendingNetwork)
            return;
        root.pendingNetwork.connectWithPsk(pskField.text);
        root.pendingNetwork = null;
    }

    function cancelPassword(): void {
        root.pendingNetwork = null;
        pskField.text = "";
    }

    Text {
        anchors.centerIn: parent
        text: "\uf1eb"
        font.family: Theme.iconFont
        font.pixelSize: 15
        color: !Networking.wifiEnabled
            ? Theme.fgMuted
            : root.connectedNetwork ? Theme.fg : Theme.fgMuted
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
        takingKeyboard: root.pendingNetwork !== null

        onVisibleChanged: {
            if (root.device)
                root.device.scannerEnabled = popup.visible;
            if (!popup.visible)
                root.pendingNetwork = null;
        }

        Item {
            width: parent.width
            height: 24

            Text {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: "Wi-Fi"
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize + 2
                font.bold: true
            }

            Toggle {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                checked: Networking.wifiEnabled
                onToggled: Networking.wifiEnabled = !Networking.wifiEnabled
            }
        }

        Text {
            width: parent.width
            visible: !Networking.wifiEnabled
            text: "Wi-Fi desactivado"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
        }

        Text {
            width: parent.width
            visible: Networking.wifiEnabled && root.connectedNetwork !== null
            text: "Conectado a " + (root.connectedNetwork ? root.connectedNetwork.name : "")
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeSmall
            elide: Text.ElideRight
        }

        Text {
            width: parent.width
            visible: Networking.wifiEnabled
            text: "REDES DISPONIBLES"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: 9
            font.letterSpacing: 0.8
        }

        Repeater {
            model: Networking.wifiEnabled ? root.networks : []

            Rectangle {
                id: row

                required property var modelData

                readonly property bool secure: modelData.security !== WifiSecurityType.Open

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

                SignalBars {
                    anchors.left: parent.left
                    anchors.leftMargin: 6
                    anchors.verticalCenter: parent.verticalCenter
                    strength: row.modelData.signalStrength
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 30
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

                Row {
                    id: side

                    anchors.right: parent.right
                    anchors.rightMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 6

                    Text {
                        visible: row.secure
                        text: "\uf023"
                        color: Theme.fgMuted
                        font.family: Theme.iconFont
                        font.pixelSize: 8
                    }

                    Text {
                        text: row.modelData.connected ? "Desconectar" : (row.modelData.known ? "Conectar" : "")
                        color: Theme.fgMuted
                        font.family: Theme.fontFamily
                        font.pixelSize: 9
                    }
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
            visible: Networking.wifiEnabled && root.networks.length === 0
            text: "Buscando redes…"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
        }

        Rectangle {
            width: parent.width
            height: 34
            radius: 8
            visible: root.pendingNetwork !== null
            color: Theme.bgAlt
            border.width: 1
            border.color: Theme.border

            TextInput {
                id: pskField

                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8
                verticalAlignment: TextInput.AlignVCenter
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
                echoMode: TextInput.Password
                selectionColor: Theme.fgMuted
                selectedTextColor: Theme.bg
                clip: true

                onAccepted: root.submitPassword()

                Keys.onEscapePressed: root.cancelPassword()
            }

            Text {
                anchors.left: parent.left
                anchors.leftMargin: 8
                anchors.verticalCenter: parent.verticalCenter
                visible: pskField.text.length === 0
                text: "Contraseña de " + (root.pendingNetwork ? root.pendingNetwork.name : "")
                color: Theme.fgMuted
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                elide: Text.ElideRight
                width: parent.width - 16
            }
        }

        Text {
            width: parent.width
            visible: root.pendingNetwork !== null
            text: "Enter para conectar · Esc para cancelar"
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: 9
        }
    }
}
