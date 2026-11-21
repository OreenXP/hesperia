import QtQuick
import Quickshell.Services.Mpris

import "../utils"

Item {
    id: root

    readonly property var player: {
        const players = Mpris.players.values
        for (let i = 0; i < players.length; i++)
            if (players[i].isPlaying)
                return players[i]
        return players.length > 0 ? players[0] : null
    }

    visible: root.player !== null
    implicitWidth: visible ? row.implicitWidth : 0
    implicitHeight: Theme.barHeight
    clip: true

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: "♪"
            color: Theme.accent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize + 2
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            width: Math.min(implicitWidth, 180)
            text: root.player
                  ? root.player.trackTitle
                    + (root.player.trackArtist ? " — " + root.player.trackArtist : "")
                  : ""
            color: Theme.fgMuted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
            elide: Text.ElideRight
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: if (root.player) root.player.togglePlaying()
        onWheel: (wheel) => {
            if (!root.player) return
            if (wheel.angleDelta.y > 0) root.player.next()
            else root.player.previous()
        }
    }
}
