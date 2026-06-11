import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ScrollView {
    id: coachPage

    required property int readinessScore
    property bool compact: false
    readonly property int plannerColumns: compact ? 1 : width < 980 ? 2 : 4
    readonly property int plannerTileHeight: compact ? 88 : plannerColumns === 2 ? 116 : 190
    readonly property int plannerPanelHeight: compact ? 504 : plannerColumns === 2 ? 360 : 320

    signal planSelected(int planIndex)

    contentWidth: availableWidth

    ColumnLayout {
        width: parent.width
        spacing: 18

        Label {
            Layout.fillWidth: true
            text: qsTr("AI Fitness Coach")
            color: "#f5f8fb"
            font.pixelSize: 30
            font.bold: true
        }

        GridLayout {
            Layout.fillWidth: true
            columns: coachPage.compact ? 1 : 2
            columnSpacing: 18
            rowSpacing: 18

            SectionPanel {
                Layout.fillWidth: true
                Layout.preferredHeight: 280
                title: qsTr("Recommendation")

                Label {
                    Layout.fillWidth: true
                    text: qsTr("You slept poorly last night. Consider a light recovery run today.")
                    color: "#f5f8fb"
                    font.pixelSize: 24
                    font.bold: true
                    wrapMode: Text.WordWrap
                }

                ProgressLine { Layout.fillWidth: true; label: qsTr("Sleep impact"); detail: qsTr("High"); progress: 0.74; accent: "#ff7a59" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Training load"); detail: qsTr("Moderate"); progress: 0.56; accent: "#ffd166" }
            }

            SectionPanel {
                Layout.fillWidth: coachPage.compact
                Layout.preferredWidth: coachPage.compact ? -1 : 320
                Layout.preferredHeight: 280
                title: qsTr("Readiness Score")

                ProgressRing {
                    Layout.preferredWidth: 172
                    Layout.preferredHeight: 172
                    Layout.alignment: Qt.AlignHCenter
                    label: qsTr("Ready")
                    value: String(coachPage.readinessScore)
                    progress: coachPage.readinessScore / 100
                    accent: "#29d17d"
                }
            }
        }

        SectionPanel {
            Layout.fillWidth: true
            Layout.preferredHeight: coachPage.plannerPanelHeight
            title: qsTr("Smart Workout Planner")

            GridLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                columns: coachPage.plannerColumns
                columnSpacing: 14
                rowSpacing: 14

                WorkoutPlanTile { Layout.fillWidth: true; Layout.preferredHeight: coachPage.plannerTileHeight; compact: coachPage.compact; label: qsTr("Weight loss"); value: qsTr("Zone 2"); unit: qsTr("45 min"); accent: "#29d17d"; onClicked: coachPage.planSelected(0) }
                WorkoutPlanTile { Layout.fillWidth: true; Layout.preferredHeight: coachPage.plannerTileHeight; compact: coachPage.compact; label: qsTr("Running"); value: qsTr("Tempo"); unit: qsTr("6 km"); accent: "#ff7a59"; onClicked: coachPage.planSelected(1) }
                WorkoutPlanTile { Layout.fillWidth: true; Layout.preferredHeight: coachPage.plannerTileHeight; compact: coachPage.compact; label: qsTr("Muscle gain"); value: qsTr("Upper"); unit: qsTr("4 sets"); accent: "#ffd166"; onClicked: coachPage.planSelected(2) }
                WorkoutPlanTile { Layout.fillWidth: true; Layout.preferredHeight: coachPage.plannerTileHeight; compact: coachPage.compact; label: qsTr("General fitness"); value: qsTr("Mobility"); unit: qsTr("20 min"); accent: "#4aa3ff"; onClicked: coachPage.planSelected(3) }
            }
        }
    }
}
