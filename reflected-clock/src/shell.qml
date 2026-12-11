import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    SystemClock { id: clock; precision: SystemClock.Minutes }
    PanelWindow {
        WlrLayershell.namespace: "reflected-clock"
        WlrLayershell.layer: WlrLayer.Bottom
        exclusionMode: ExclusionMode.Ignore
        anchors { left: true; bottom: true }
        margins { left: 48; bottom: 48 }
        implicitWidth: 275
        implicitHeight: 120
        color: "transparent"
        mask: Region {}
        ClockFace { date: clock.date }
    }
}
