pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string _backlightDevice: ""
    readonly property bool hasBacklight: _backlightDevice !== ""
    property int brightness: 0

    function refresh(): void {
        getBrightnessProc.running = true;
        // console.log("getBrightness()", 50);
        // return 50;
    }

    function set(value: int): void { // brightness in percent
        console.log("setBrightness()", value);
        // console.log("setBrightness()", setBrightnessProc.command, value);
        // if (_backlightDevice === "")
        //     return;

        // setBrightnessProc.value = value;
        // setBrightnessProc.running = true;
        Quickshell.execDetached(["/bin/sh", "-c", `ddcutil set 10 ${value}`]);
    }

    Process {
        id: getBrightnessProc
        command: ["/bin/sh", "-c", `ddcutil getvcp 10 --brief`]

        stdout: StdioCollector {
            onStreamFinished: {
                if (text === "")
                    return;
                var val = text.split("\ ")[3].trim();
                root.brightness = parseInt(val);
            }
        }
    }
    // Process {
    //     id: setBrightnessProc
    //     property int value: 0
    //     command: ["/bin/sh", "-c", `brightnessctl set ${value}%`]
    // }
}
