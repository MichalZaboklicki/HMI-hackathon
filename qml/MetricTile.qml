import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Rectangle {
    id: metricTile

    required property string label
    required property string value
    property string unit: ""
    property color accent: "#29d17d"

    radius: 8
    color: "#17212b"
    border.color: "#263343"
    border.width: 1

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 8

        Label {
            Layout.fillWidth: true
            text: metricTile.label
            color: "#aab8c5"
            font.pixelSize: 13
            elide: Text.ElideRight
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 6

            Label {
                Layout.fillWidth: true
                text: metricTile.value
                color: "#f5f8fb"
                font.pixelSize: 30
                font.bold: true
                elide: Text.ElideRight
            }

            Label {
                Layout.alignment: Qt.AlignBottom
                text: metricTile.unit
                color: metricTile.accent
                font.pixelSize: 13
                font.bold: true
                visible: metricTile.unit.length > 0
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 3
            radius: 2
            color: metricTile.accent
        }
    }
}
