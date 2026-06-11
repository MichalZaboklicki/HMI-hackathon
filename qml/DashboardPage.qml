import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

ScrollView {
    id: dashboardPage

    required property int steps
    required property int stepGoal
    required property int activeMinutes
    required property int activeGoal
    required property int calories
    required property int calorieGoal
    required property real distanceKm
    required property int liveHeartRate
    required property int readinessScore
    property bool compact: false
    readonly property bool stackedGoalPanels: compact || width < 980

    contentWidth: availableWidth

    function dayLabel(index) {
        switch (index) {
        case 0:
            return qsTr("Mon")
        case 1:
            return qsTr("Tue")
        case 2:
            return qsTr("Wed")
        case 3:
            return qsTr("Thu")
        case 4:
            return qsTr("Fri")
        case 5:
            return qsTr("Sat")
        default:
            return qsTr("Sun")
        }
    }

    ColumnLayout {
        width: parent.width
        spacing: 18

        RowLayout {
            Layout.fillWidth: true
            spacing: 18

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 6

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Today")
                    color: "#aab8c5"
                    font.pixelSize: 14
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("How active am I right now?")
                    color: "#f5f8fb"
                    font.pixelSize: 30
                    font.bold: true
                    wrapMode: Text.WordWrap
                }
            }

            Rectangle {
                Layout.preferredWidth: 168
                Layout.preferredHeight: 58
                radius: 8
                color: "#1f2a36"
                border.color: "#354556"

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 12

                    Label {
                        text: qsTr("Live HR")
                        color: "#aab8c5"
                        font.pixelSize: 13
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("%1 bpm").arg(dashboardPage.liveHeartRate)
                        color: "#ff7a59"
                        font.pixelSize: 20
                        font.bold: true
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: dashboardPage.compact ? 2 : 4
            columnSpacing: 14
            rowSpacing: 14

            MetricTile {
                Layout.fillWidth: true
                Layout.preferredHeight: 124
                label: qsTr("Steps")
                value: Number(dashboardPage.steps).toLocaleString(Qt.locale(), "f", 0)
                unit: qsTr("/ %1").arg(Number(dashboardPage.stepGoal).toLocaleString(Qt.locale(), "f", 0))
                accent: "#29d17d"
            }

            MetricTile {
                Layout.fillWidth: true
                Layout.preferredHeight: 124
                label: qsTr("Calories burned")
                value: String(dashboardPage.calories)
                unit: qsTr("kcal")
                accent: "#ff7a59"
            }

            MetricTile {
                Layout.fillWidth: true
                Layout.preferredHeight: 124
                label: qsTr("Active minutes")
                value: String(dashboardPage.activeMinutes)
                unit: qsTr("min")
                accent: "#ffd166"
            }

            MetricTile {
                Layout.fillWidth: true
                Layout.preferredHeight: 124
                label: qsTr("Distance")
                value: dashboardPage.distanceKm.toFixed(1)
                unit: qsTr("km")
                accent: "#4aa3ff"
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: dashboardPage.stackedGoalPanels ? 1 : 2
            columnSpacing: 18
            rowSpacing: 18

            SectionPanel {
                Layout.fillWidth: true
                Layout.preferredHeight: dashboardPage.compact ? 430 : 222
                title: qsTr("Daily Goal Progress")
                titleHorizontalAlignment: dashboardPage.compact ? Text.AlignHCenter : Text.AlignLeft

                GridLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    columns: dashboardPage.compact ? 1 : 3
                    columnSpacing: 18
                    rowSpacing: 14

                    ProgressRing {
                        Layout.fillWidth: true
                        Layout.preferredWidth: dashboardPage.compact ? 112 : 96
                        Layout.preferredHeight: dashboardPage.compact ? 112 : 96
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        label: qsTr("Steps")
                        value: qsTr("%1%").arg(Math.round(dashboardPage.steps / dashboardPage.stepGoal * 100))
                        progress: dashboardPage.steps / dashboardPage.stepGoal
                        accent: "#29d17d"
                    }

                    ProgressRing {
                        Layout.fillWidth: true
                        Layout.preferredWidth: dashboardPage.compact ? 112 : 96
                        Layout.preferredHeight: dashboardPage.compact ? 112 : 96
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        label: qsTr("Move")
                        value: qsTr("%1%").arg(Math.round(dashboardPage.calories / dashboardPage.calorieGoal * 100))
                        progress: dashboardPage.calories / dashboardPage.calorieGoal
                        accent: "#ff7a59"
                    }

                    ProgressRing {
                        Layout.fillWidth: true
                        Layout.preferredWidth: dashboardPage.compact ? 112 : 96
                        Layout.preferredHeight: dashboardPage.compact ? 112 : 96
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        label: qsTr("Active")
                        value: qsTr("%1%").arg(Math.round(dashboardPage.activeMinutes / dashboardPage.activeGoal * 100))
                        progress: dashboardPage.activeMinutes / dashboardPage.activeGoal
                        accent: "#ffd166"
                    }
                }
            }

            SectionPanel {
                Layout.fillWidth: dashboardPage.stackedGoalPanels
                Layout.preferredWidth: dashboardPage.stackedGoalPanels ? -1 : 330
                Layout.preferredHeight: 260
                title: qsTr("Health Status")

                ProgressLine {
                    Layout.fillWidth: true
                    label: qsTr("Readiness")
                    detail: qsTr("%1 / 100").arg(dashboardPage.readinessScore)
                    progress: dashboardPage.readinessScore / 100
                    accent: "#29d17d"
                }

                ProgressLine {
                    Layout.fillWidth: true
                    label: qsTr("Stress")
                    detail: qsTr("Moderate")
                    progress: 0.42
                    accent: "#ffd166"
                }

                ProgressLine {
                    Layout.fillWidth: true
                    label: qsTr("Recovery")
                    detail: qsTr("76%")
                    progress: 0.76
                    accent: "#4aa3ff"
                }
            }
        }

        SectionPanel {
            Layout.fillWidth: true
            Layout.preferredHeight: 230
            title: qsTr("This Week")
            titleHorizontalAlignment: Text.AlignHCenter

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter
                spacing: dashboardPage.compact ? 10 : 24

                Repeater {
                    model: [0.72, 0.58, 0.91, 0.64, 0.83, 0.47, 0.76]

                    TrendBar {
                        required property int index
                        required property real modelData

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        label: dashboardPage.dayLabel(index)
                        value: modelData
                        accent: index === 3 ? "#29d17d" : "#4aa3ff"
                    }
                }
            }
        }
    }
}
