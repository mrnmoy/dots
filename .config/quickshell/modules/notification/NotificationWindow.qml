import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import "../../services"
import "../../config"
import "../notification"

Loader {
    active: ShellState.osn
    sourceComponent: PanelWindow {
        id: root

        // onVisibleChanged: if (visible)
        //     inAnimation.start()

        anchors {
            top: true
            right: true
            // bottom: true
        }

        implicitWidth: 360
        implicitHeight: content.height + 52
        // implicitHeight: scope.height
        color: "transparent"

        screen: Quickshell.screens[0]

        Timer {
            id: closeTimer
            running: true
            interval: Config.onScreenNotification.timeout
            // onTriggered: NotificationService.onScreenNotificationsModel.clear()
            onTriggered: outAnimation.start()
        }

        HoverHandler {
            onHoveredChanged: hovered ? closeTimer.stop() : closeTimer.restart()
        }

        MultiEffect {
            source: background
            anchors.fill: background
            maskEnabled: true
            maskSource: mask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }

        Rectangle {
            id: background
            anchors.fill: parent
            visible: false
            // smooth: true
            color: ThemeService.background
            // color: "cyan"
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
                startY: 0

                PathArc {
                    radiusX: 20
                    radiusY: 20
                    x: 20
                    y: 20
                }
                PathLine {
                    x: 20
                    y: mask.height - 40
                }
                PathArc {
                    direction: PathArc.Counterclockwise
                    radiusX: 20
                    radiusY: 20
                    x: 40
                    y: mask.height - 20
                }
                PathLine {
                    x: mask.width - 20
                    y: mask.height - 20
                }
                PathArc {
                    radiusX: 20
                    radiusY: 20
                    x: mask.width
                    y: mask.height
                }
                PathLine {
                    x: mask.width
                    y: 20
                }
                PathArc {
                    direction: PathArc.Counterclockwise
                    radiusX: 20
                    radiusY: 20
                    x: mask.width - 20
                    y: 0
                }
                PathLine {
                    x: 0
                    y: 0
                }
            }
        }

        FocusScope {
            id: scope
            // height: 0
            clip: true
            height: content.height + 52

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right

                leftMargin: 20
                bottomMargin: 20
            }

            // PropertyAnimation {
            //     id: inAnimation
            //     target: scope
            //     property: "height"
            //     alwaysRunToEnd: true
            //     to: content.height
            //     duration: ThemeService.animationDuration
            //     easing.type: Easing.InOutCirc
            // }

            PropertyAnimation {
                id: outAnimation
                target: scope
                property: "height"
                alwaysRunToEnd: true
                to: 0
                duration: ThemeService.animationDuration
                easing.type: Easing.InOutCirc
                onFinished: {
                    NotificationService.onScreenNotificationsModel.clear();
                    // ShellState.osn = false;
                }

                Binding on running {
                    when: ShellState.controlcenter
                    value: true
                }
            }

            Column {
                id: content
                spacing: 16
                // width: parent.width

                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                    // topMargin: 16
                    // rightMargin: 16
                    // leftMargin: 36
                    // bottomMargin: 36
                    margins: 16
                }

                Repeater {
                    model: NotificationService.onScreenNotificationsModel

                    NotificationCard {
                        id: card

                        // Timer {
                        //     id: closeTimer
                        //     running: true
                        //     interval: Config.onScreenNotification.timeout
                        //     onTriggered: NotificationService.onScreenNotificationsModel.remove(card.index)
                        // }
                        //
                        // HoverHandler {
                        //     onHoveredChanged: if (hovered)
                        //         closeTimer.stop()
                        //     else
                        //         closeTimer.restart()
                        // }

                        onDismiss: {
                            NotificationService.onScreenNotificationsModel.remove(index);
                            NotificationService.dismiss(modelData.id);
                        }
                    }
                }
            }
        }
    }
}
