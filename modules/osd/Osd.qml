import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

import "../../utils"

PanelWindow {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: root.sink ? root.sink.audio : null
    readonly property real volume: root.audio ? root.audio.volume : 0
    readonly property bool muted: root.audio ? root.audio.muted : false

    visible: false
    anchors {
        bottom: true
    }
    margins {
        bottom: 72
    }
    implicitWidth: 260
    implicitHeight: 56
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    aboveWindows: true

    function flash(): void {
        root.visible = true
        hideTimer.restart()
    }

    // Bind the default sink so its volume/mute properties can be read and written.
    PwObjectTracker {
        objects: [root.sink]
    }

    Timer {
        id: hideTimer
        interval: Config.osd.timeout
        onTriggered: root.visible = false
    }

    IpcHandler {
        target: "osd"

        function showOsd(): void { root.flash() }

        function volumeUp(): void {
            if (root.audio)
                root.audio.volume = Math.min(root.audio.volume + 0.05, 1.5)
            root.flash()
        }

        function volumeDown(): void {
            if (root.audio)
                root.audio.volume = Math.max(root.audio.volume - 0.05, 0)
            root.flash()
        }

        function mute(): void {
            if (root.audio)
                root.audio.muted = !root.audio.muted
            root.flash()
        }
    }

    Connections {
        target: root.audio

        function onVolumeChanged() { root.flash() }
        function onMutedChanged() { root.flash() }
    }

    Rectangle {
        anchors.fill: parent
        radius: Theme.radius
        color: Theme.bg
        border.width: 1
        border.color: Theme.border

        RowLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10

            Text {
                text: root.muted ? "MUTE" : "VOL"
                color: root.muted ? Theme.fgMuted : Theme.accent
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                font.bold: true
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 8
                radius: 4
                color: Theme.bgAlt

                Rectangle {
                    width: parent.width * Math.max(0, Math.min(root.volume, 1))
                    height: parent.height
                    radius: parent.radius
                    color: root.muted ? Theme.fgMuted : Theme.accent

                    Behavior on width {
                        NumberAnimation { duration: Theme.animFast }
                    }
                }
            }

            Text {
                text: Math.round(root.volume * 100) + "%"
                color: Theme.fg
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
                horizontalAlignment: Text.AlignRight
                Layout.preferredWidth: 38
            }
        }
    }
}
