import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Button {
    id: workoutPlanTile

    required property string label
    required property string value
    property string unit: ""
    property color accent: "#29d17d"
    property bool compact: false

    hoverEnabled: true

    contentItem: Item {
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: workoutPlanTile.compact ? 10 : 16
            spacing: workoutPlanTile.compact ? 3 : 8

            Label {
                Layout.fillWidth: true
                text: workoutPlanTile.label
                color: "#aab8c5"
                font.pixelSize: workoutPlanTile.compact ? 12 : 13
                elide: Text.ElideRight
            }

            Item {
                Layout.preferredHeight: workoutPlanTile.compact ? 2 : 1
                Layout.fillHeight: !workoutPlanTile.compact
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                Label {
                    Layout.fillWidth: true
                    text: workoutPlanTile.value
                    color: "#f5f8fb"
                    font.pixelSize: workoutPlanTile.compact ? 25 : 30
                    font.bold: true
                    elide: Text.ElideRight
                }

                Label {
                    Layout.alignment: Qt.AlignBottom
                    text: workoutPlanTile.unit
                    color: workoutPlanTile.accent
                    font.pixelSize: workoutPlanTile.compact ? 12 : 13
                    font.bold: true
                    visible: workoutPlanTile.unit.length > 0
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 3
                radius: 2
                color: workoutPlanTile.accent
            }
        }
    }

    background: Rectangle {
        radius: 8
        color: workoutPlanTile.down ? "#203040" : workoutPlanTile.hovered ? "#1f2a36" : "#17212b"
        border.color: workoutPlanTile.hovered ? workoutPlanTile.accent : "#263343"
        border.width: 1
    }
}
