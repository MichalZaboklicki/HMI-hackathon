import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ColumnLayout {
    id: trendBar

    required property string label
    required property real value
    property color accent: "#29d17d"

    spacing: 8

    Rectangle {
        Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
        Layout.preferredWidth: 20
        Layout.preferredHeight: 118
        radius: 8
        color: "#263343"

        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: Math.max(8, parent.height * Math.max(0, Math.min(1, trendBar.value)))
            radius: 8
            color: trendBar.accent
        }
    }

    Label {
        Layout.alignment: Qt.AlignHCenter
        text: trendBar.label
        color: "#aab8c5"
        font.pixelSize: 12
    }
}
