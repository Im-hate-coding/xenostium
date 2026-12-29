import QtQuick
import QtQuick.Layouts
import "../../quickshell/sdk"

BarFace {
    id: root
    implicitWidth: row.implicitWidth + 20
    implicitHeight: 28

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 6

        PluginIcon {
            icon: "  "
            color: root.accentColor
        }

        PluginText {
            text: "XENOS"
            font.weight: Font.Bold
            color: root.textColor
        }
    }
}
