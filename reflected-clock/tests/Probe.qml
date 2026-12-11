import QtQuick
Window {
    visible: true; width: 275; height: 120; color: "transparent"
    ClockFace { id: face; date: new Date(2020, 0, 1, 23, 58) }
    Timer {
        interval: 500; running: true
        onTriggered: {
            if (face.digits !== "11:58") Qt.exit(1)
            else face.grabToImage(function(r) { Qt.exit(r.saveToFile("face.png") ? 0 : 2) })
        }
    }
}
