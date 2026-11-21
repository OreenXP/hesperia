import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Notifications

import "../../utils"
import "../../components"

Scope {
    id: root

    NotificationServer {
        id: server

        keepOnReload: false
        actionsSupported: true
        imageSupported: true
        bodyMarkupSupported: false

        onNotification: function(notification) {
            notification.tracked = true
        }
    }

    PanelWindow {
        id: popups

        anchors {
            top: true
            right: true
        }
        margins {
            top: Config.bar.height + 20
            right: 12
        }
        implicitWidth: 340
        implicitHeight: Math.min(column.implicitHeight, 520)
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        aboveWindows: true
        visible: server.trackedNotifications.values.length > 0

        ColumnLayout {
            id: column
            anchors.fill: parent
            spacing: 8

            Repeater {
                model: server.trackedNotifications

                delegate: NotificationCard {
                    required property var modelData
                    Layout.fillWidth: true
                    notification: modelData
                }
            }
        }
    }
}
