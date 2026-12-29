import QtQuick
import QtQuick.Layouts
import "../../quickshell/sdk"

Popup {
    id: popup
    width: 240
    height: col.implicitHeight + 28

    ColumnLayout {
        id: col
        anchors.fill: parent
        anchors.margins: 14
        spacing: 10

        PluginText {
            text: "🛸 Xenostium Pulse"
            font.weight: Font.Bold
            font.pixelSize: 15
            color: popup.accentColor
        }

        PluginText {
            text: "Core: Active • OTA: Self-hosted"
            font.pixelSize: 12
            color: popup.subtextColor
        }

        PluginButton {
            Layout.fillWidth: true
            text: "Check for Updates"
            onClicked: popup.api.system.exec(["xenostium", "update", "check"])
        }
    }
}
