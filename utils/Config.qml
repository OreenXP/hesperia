pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

// Runtime configuration loaded from config.json.
// Missing keys and a missing file fall back to the defaults below.
Singleton {
    id: root

    FileView {
        id: file
        path: Quickshell.shellPath("config.json")
        watchChanges: true
        printErrors: false
        onFileChanged: reload()

        JsonAdapter {
            id: adapter

            property JsonObject bar: JsonObject {
                property int height: 36
                property bool showWorkspaces: true
                property bool showClock: true
            }

            property JsonObject workspaces: JsonObject {
                property int shown: 5
                property bool showUnoccupied: true
            }

            property JsonObject launcher: JsonObject {
                property int width: 560
                property int maxResults: 8
            }

            property JsonObject osd: JsonObject {
                property int timeout: 1500
            }

            property JsonObject notifications: JsonObject {
                property int timeout: 6000
            }
        }
    }

    readonly property var bar: adapter.bar
    readonly property var workspaces: adapter.workspaces
    readonly property var launcher: adapter.launcher
    readonly property var osd: adapter.osd
    readonly property var notifications: adapter.notifications
}
