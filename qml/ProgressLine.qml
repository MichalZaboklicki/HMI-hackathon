import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ColumnLayout {
    id: progressLine

    required property string label
    required property real progress
    required property string detail
    property color accent: "#29d17d"

    spacing: 8

    RowLayout {
        Layout.fillWidth: true

        Label {
            Layout.fillWidth: true
            text: progressLine.label
            color: "#f5f8fb"
            font.pixelSize: 14
            elide: Text.ElideRight
        }

        Label {
            text: progressLine.detail
            color: "#aab8c5"
            font.pixelSize: 13
        }
    }

    ProgressBar {
        id: progressBar

        Layout.fillWidth: true
        Layout.preferredHeight: 8
        from: 0
        to: 1
        value: Math.max(0, Math.min(1, progressLine.progress))

        background: Rectangle {
            radius: 4
            color: "#263343"
        }

        contentItem: Item {
            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: parent.width * progressBar.visualPosition
                radius: 4
                color: progressLine.accent
            }
        }
    }
}
