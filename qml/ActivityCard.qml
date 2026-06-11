import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Rectangle {
    id: activityCard

    required property string activityName
    required property string durationText
    required property string distanceText
    required property string paceText
    required property string caloriesText
    required property string zoneText
    property color accentColor: "#4aa3ff"

    radius: 8
    color: "#17212b"
    border.color: "#263343"
    border.width: 1

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 10

        RowLayout {
            Layout.fillWidth: true

            Label {
                Layout.fillWidth: true
                text: activityCard.activityName
                color: "#f5f8fb"
                font.pixelSize: 16
                font.bold: true
                elide: Text.ElideRight
            }

            Rectangle {
                Layout.preferredWidth: 10
                Layout.preferredHeight: 10
                radius: 5
                color: activityCard.accentColor
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 2
            columnSpacing: 14
            rowSpacing: 8

            Label { text: qsTr("Duration"); color: "#aab8c5"; font.pixelSize: 12 }
            Label { text: activityCard.durationText; color: "#f5f8fb"; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
            Label { text: qsTr("Distance"); color: "#aab8c5"; font.pixelSize: 12 }
            Label { text: activityCard.distanceText; color: "#f5f8fb"; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
            Label { text: qsTr("Pace"); color: "#aab8c5"; font.pixelSize: 12 }
            Label { text: activityCard.paceText; color: "#f5f8fb"; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
            Label { text: qsTr("Calories"); color: "#aab8c5"; font.pixelSize: 12 }
            Label { text: activityCard.caloriesText; color: "#f5f8fb"; font.pixelSize: 12; horizontalAlignment: Text.AlignRight }
            Label { text: qsTr("HR Zone"); color: "#aab8c5"; font.pixelSize: 12 }
            Label { text: activityCard.zoneText; color: activityCard.accentColor; font.pixelSize: 12; font.bold: true; horizontalAlignment: Text.AlignRight }
        }
    }
}
