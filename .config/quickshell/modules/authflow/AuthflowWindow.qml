import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../../controls"
import "../../services"

Loader {
    active: ShellState.authflow
    sourceComponent: PanelWindow {
        id: root

        exclusionMode: ExclusionMode.Normal

        implicitWidth: Math.min(640, screen.width - 40)
        implicitHeight: Math.min(520, screen.height - 40)
        color: "transparent"

        screen: Quickshell.screens[0]
        WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

        FocusScope {
            id: panelContent
            anchors.fill: parent

            transformOrigin: Item.TopRight
            scale: visible ? 1.0 : 0.5
            opacity: visible ? 1.0 : 0.0

            focus: true
            // Keys.onEscapePressed: ShellState.authflow = false

            Rectangle {
                id: panel
                anchors.fill: parent
                anchors.margins: 16
                radius: 16
                color: ThemeService.background
                clip: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 16

                    Text {
                        text: "Authentication"
                        font.family: "Inter"
                        font.pixelSize: 42
                        font.weight: Font.Black
                        color: "#ffffff"
                        lineHeight: 0.9
                    }
                }
            }
        }
    }
}
