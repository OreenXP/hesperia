import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

import "../../utils"
import "../../components"

PanelWindow {
    id: root

    property string query: ""

    readonly property var results: {
        const q = root.query.trim().toLowerCase()
        const apps = DesktopEntries.applications.values.filter(e => !e.noDisplay)
        const filtered = q.length === 0
              ? apps
              : apps.filter(e => {
                    const keywords = Array.isArray(e.keywords)
                          ? e.keywords.join(" ")
                          : String(e.keywords || "")
                    const haystack = [
                        String(e.name || ""),
                        String(e.genericName || ""),
                        keywords
                    ].join(" ").toLowerCase()
                    return haystack.includes(q)
                })
        return filtered
              .sort((a, b) => a.name.localeCompare(b.name))
              .slice(0, Config.launcher.maxResults)
    }

    visible: false
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"
    focusable: true
    aboveWindows: true

    function openLauncher(): void {
        root.query = ""
        root.visible = true
        Qt.callLater(() => search.forceActiveFocus())
    }

    function closeLauncher(): void {
        root.visible = false
    }

    function toggleLauncher(): void {
        if (root.visible)
            root.closeLauncher()
        else
            root.openLauncher()
    }

    function launch(entry): void {
        if (!entry)
            return
        entry.execute()
        root.closeLauncher()
    }

    function launchCurrent(): void {
        const entry = root.results[resultsList.currentIndex] || root.results[0]
        root.launch(entry)
    }

    IpcHandler {
        target: "launcher"

        function toggle(): void { root.toggleLauncher() }
        function open(): void { root.openLauncher() }
        function close(): void { root.closeLauncher() }
    }

    Item {
        anchors.fill: parent
        focus: true

        MouseArea {
            anchors.fill: parent
            onClicked: root.closeLauncher()
        }

        Rectangle {
            id: card

            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: parent.height * 0.16
            width: Math.min(Config.launcher.width, parent.width - 48)
            implicitHeight: layout.implicitHeight + 24
            radius: Theme.radius + 4
            color: Theme.bg
            border.width: 1
            border.color: Theme.border

            MouseArea {
                anchors.fill: parent
            }

            ColumnLayout {
                id: layout
                anchors.fill: parent
                anchors.margins: 12
                spacing: 8

                TextInput {
                    id: search

                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    color: Theme.fg
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeLarge
                    selectionColor: Theme.accent
                    selectedTextColor: Theme.bg
                    focus: true

                    onTextChanged: root.query = text
                    onAccepted: root.launchCurrent()

                    Keys.onEscapePressed: root.closeLauncher()
                    Keys.onDownPressed: resultsList.incrementCurrentIndex()
                    Keys.onUpPressed: resultsList.decrementCurrentIndex()

                    Text {
                        anchors.fill: parent
                        visible: search.text.length === 0
                        text: "Buscar aplicaciones…"
                        color: Theme.fgMuted
                        font: search.font
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1
                    color: Theme.border
                }

                ListView {
                    id: resultsList

                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.min(contentHeight, 340)
                    clip: true
                    model: root.results
                    currentIndex: 0
                    boundsBehavior: Flickable.StopAtBounds

                    onModelChanged: currentIndex = 0

                    delegate: LauncherItem {
                        required property var modelData
                        required property int index

                        width: resultsList.width
                        entry: modelData
                        selected: index === resultsList.currentIndex
                        onActivated: root.launch(modelData)
                    }
                }
            }
        }
    }
}
