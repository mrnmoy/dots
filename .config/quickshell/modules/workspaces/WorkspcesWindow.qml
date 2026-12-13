import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import "../../config"
import "../../controls"
import "../../services"

PanelWindow {
    id: root
    visible: active

    readonly property bool active: ShellState.workspaces

    onActiveChanged: if (active)
        inAnimation.start()

    anchors {
        bottom: true
    }

    color: "transparent"
    implicitWidth: 1080
    implicitHeight: 120

    screen: Quickshell.screens[0]
    exclusionMode: ExclusionMode.Normal

    function close(): void {
        outAnimation.start();
    }

    FocusScope {
        id: scope
        focus: true

        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: 0

        PropertyAnimation {
            id: inAnimation
            target: scope
            property: "height"
            alwaysRunToEnd: true
            to: root.height
            duration: Config.appearence.animationDuration || 500
            easing.type: Easing.InOutCirc
        }

        PropertyAnimation {
            id: outAnimation
            target: scope
            property: "height"
            alwaysRunToEnd: true
            to: 0
            duration: Config.appearence.animationDuration || 500
            easing.type: Easing.InOutCirc
            onFinished: {
                ShellState.workspaces = false;
            }
        }

        Keys.onEscapePressed: root.close()
        Keys.onLeftPressed: {
            workspacesList.decrementCurrentIndex();
            workspacesList.currentItem.modelData.activate();
        }
        Keys.onRightPressed: {
            workspacesList.incrementCurrentIndex();
            workspacesList.currentItem.modelData.activate();
        }

        HoverHandler {
            id: hoverHandler
            onHoveredChanged: {
                if (hovered)
                    closeTimer.stop();
                else if (root.visible)
                    closeTimer.restart();
            }
        }

        Timer {
            id: closeTimer
            interval: Config.appearence.timeout
            onTriggered: if (!hoverHandler.hovered)
                root.close()
        }

        MultiEffect {
            source: background
            anchors.fill: background
            maskEnabled: true
            maskSource: mask

            // layer.smooth: true

            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }

        Rectangle {
            id: background
            anchors.fill: parent
            visible: false
            // smooth: true
            color: ThemeService.background
        }

        Shape {
            id: mask
            anchors.fill: background
            antialiasing: true

            visible: false
            layer.enabled: true

            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                strokeColor: "transparent"

                startX: 0
                startY: mask.height

                PathArc {
                    direction: PathArc.Counterclockwise
                    radiusX: 20
                    radiusY: 20
                    x: 20
                    y: mask.height - 20
                }
                PathLine {
                    x: 20
                    y: 20
                }
                PathArc {
                    radiusX: 20
                    radiusY: 20
                    x: 40
                    y: 0
                }
                PathLine {
                    x: mask.width - 40
                    y: 0
                }
                PathArc {
                    direction: PathArc.Clockwise
                    radiusX: 20
                    radiusY: 20
                    x: mask.width - 20
                    y: 20
                }
                PathLine {
                    x: mask.width - 20
                    y: mask.height - 20
                }
                PathArc {
                    direction: PathArc.Counterclockwise
                    radiusX: 20
                    radiusY: 20
                    x: mask.width
                    y: mask.height
                }
                PathLine {
                    x: 0
                    y: mask.height
                }
            }
        }

        ScrollView {
            id: scrollable
            anchors {
                fill: background

                topMargin: 16
                leftMargin: 36
                rightMargin: 36
                bottomMargin: 16
            }
            clip: true

            ScrollBar.vertical.interactive: false
            ScrollBar.horizontal.interactive: true
            ScrollBar.vertical.policy: ScrollBar.AlwaysOff
            ScrollBar.horizontal.policy: ScrollBar.AsNeeded

            ListView {
                id: workspacesList
                model: Hyprland.workspaces
                orientation: Qt.Horizontal
                snapMode: ListView.NoSnap
                spacing: 8

                delegate: Rectangle {
                    id: card

                    required property HyprlandWorkspace modelData
                    required property int index

                    width: 100
                    height: scrollable.height
                    color: index === workspacesList.currentIndex ? ThemeService.colors.color3 : "#0fffffff"
                    radius: 20

                    TapHandler {
                        onTapped: card.modelData.activate()
                    }

                    Text {
                        text: card.index + 1
                        color: "white"
                        font.pixelSize: 20
                        font.bold: true
                        anchors.centerIn: parent
                    }
                }
            }
        }
    }
}
