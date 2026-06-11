import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ScrollView {
    id: goalsPage

    required property int steps
    required property int stepGoal
    required property int calories
    required property int calorieGoal
    property bool compact: false

    contentWidth: availableWidth

    ColumnLayout {
        width: parent.width
        spacing: 18

        Label {
            Layout.fillWidth: true
            text: qsTr("Goals & Progress")
            color: "#f5f8fb"
            font.pixelSize: 30
            font.bold: true
        }

        GridLayout {
            Layout.fillWidth: true
            columns: goalsPage.compact ? 1 : 2
            columnSpacing: 18
            rowSpacing: 18

            SectionPanel {
                Layout.fillWidth: true
                Layout.preferredHeight: 330
                title: qsTr("Goal Settings")

                ProgressLine { Layout.fillWidth: true; label: qsTr("Daily steps"); detail: qsTr("%1 / %2").arg(goalsPage.steps).arg(goalsPage.stepGoal); progress: goalsPage.steps / goalsPage.stepGoal; accent: "#29d17d" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Weekly workouts"); detail: qsTr("4 / 5"); progress: 0.8; accent: "#4aa3ff" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Weight goal"); detail: qsTr("72.4 / 70 kg"); progress: 0.62; accent: "#7be0d6" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Calorie target"); detail: qsTr("%1 / %2 kcal").arg(goalsPage.calories).arg(goalsPage.calorieGoal); progress: goalsPage.calories / goalsPage.calorieGoal; accent: "#ff7a59" }
            }

            SectionPanel {
                Layout.fillWidth: goalsPage.compact
                Layout.preferredWidth: goalsPage.compact ? -1 : 360
                Layout.preferredHeight: 380
                title: qsTr("Achievements")

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 10
                    Layout.rightMargin: 10
                    spacing: 12

                    MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 86; label: qsTr("Current streak"); value: "12"; unit: qsTr("days"); accent: "#29d17d" }
                    MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 86; label: qsTr("Weekly report"); value: "4"; unit: qsTr("workouts"); accent: "#4aa3ff" }
                    MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 86; label: qsTr("Monthly badges"); value: "7"; unit: qsTr("earned"); accent: "#ffd166" }
                }
            }
        }
    }
}
