import QtQuick

Item {
    id: face
    required property date date
    readonly property string digits: Qt.formatDateTime(date, "hh:mm AP").slice(0, 5)
    width: 275; height: 120
    Text {
        text: Qt.formatDateTime(face.date, "d-MMM, dddd")
        color: "white"; font.pixelSize: 17
        style: Text.Outline; styleColor: "#55101820"
    }
    Row {
        y: 27; spacing: 2
        Repeater {
            model: 5
            ReflectedDigit { required property int index; glyph: face.digits.charAt(index) }
        }
        Text { text: Qt.formatDateTime(face.date, "AP"); color: "white"; font.pixelSize: 15 }
    }
}
