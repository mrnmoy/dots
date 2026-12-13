pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Polkit

Singleton {
    property ShellScreen screen: Quickshell.screens[0]
    // property bool activeFocus: mediaplayer

    property bool bar: true
    property bool controlcenter: false
    property bool mediaplayer: false
    property bool launcher: false
    property bool clipboard: false
    property bool osd: false
    property bool osn: NotificationService.onScreenNotificationsModel.count > 0
    property bool help: false
    property bool wallpaper: false
    property bool logout: false
    property bool mpd: false
    property bool configeditor: false
    property bool workspaces: false
    property bool authflow: PolkitAgent.isActive

    // onControlcenterChanged: if (controlcenter) {
    //     if (osn)
    //         NotificationService.onScreenNotificationsModel.clear();
    // }
}
