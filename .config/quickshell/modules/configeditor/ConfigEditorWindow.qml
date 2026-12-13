import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../../services"
import "../../config"

Loader {
    active: ShellState.configeditor
    onActiveChanged: console.log("configeditor: ", active)

    sourceComponent: PanelWindow {
        id: root

        exclusionMode: ExclusionMode.Normal

        implicitWidth: Math.min(1280, screen.width - 40)
        implicitHeight: Math.min(720, screen.height - 40)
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

            Keys.onEscapePressed: ShellState.configeditor = false

            Rectangle {
                id: panel
                anchors.fill: parent
                // anchors.margins: 16
                radius: 20
                color: ThemeService.background
                clip: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 20

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Settings"
                            font.pixelSize: 32
                            font.bold: true
                            color: "white"
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                        // ComboBox {
                        //     model: ["Desktop", "Documents", "Downloads"]
                        //     editable: true
                        // }
                        // Button {
                        //     text: "Folder: " + Config.wallpapersDir
                        //     onClicked: folderDialog.open()
                        // }

                        // FolderDialog {
                        //     id: folderDialog
                        //     // currentFolder: StandardPaths.standardLocations(StandardPaths.PicturesLocation)[0]
                        // }
                    }

                    ScrollView {
                        id: wallpaperList
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                    }
                }
            }
        }
    }
}
