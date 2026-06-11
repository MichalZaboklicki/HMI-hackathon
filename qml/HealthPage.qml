import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

ScrollView {
    id: healthPage

    required property int liveHeartRate
    property bool compact: false
    readonly property bool stackedTrendPanels: compact || width < 980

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

        Label {
            Layout.fillWidth: true
            text: qsTr("Health Monitoring")
            color: "#f5f8fb"
            font.pixelSize: 30
            font.bold: true
        }

        GridLayout {
            Layout.fillWidth: true
            columns: healthPage.compact ? 1 : 3
            columnSpacing: 14
            rowSpacing: 14

            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Resting heart rate"); value: "54"; unit: qsTr("bpm"); accent: "#29d17d" }
            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Live heart rate"); value: String(healthPage.liveHeartRate); unit: qsTr("bpm"); accent: "#ff7a59" }
            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Sleep"); value: "7h 12m"; unit: qsTr("86%"); accent: "#4aa3ff" }
            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Recovery score"); value: "76"; unit: qsTr("/ 100"); accent: "#7be0d6" }
            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Stress level"); value: qsTr("Medium"); unit: ""; accent: "#ffd166" }
            MetricTile { Layout.fillWidth: true; Layout.preferredHeight: 124; label: qsTr("Blood oxygen"); value: "98"; unit: qsTr("% SpO2"); accent: "#c084fc" }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: healthPage.stackedTrendPanels ? 1 : 2
            columnSpacing: 18
            rowSpacing: 18

            SectionPanel {
                Layout.fillWidth: true
                Layout.preferredHeight: 260
                title: qsTr("Sleep Trend")
                titleHorizontalAlignment: Text.AlignHCenter

                RowLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.alignment: Qt.AlignHCenter
                    spacing: healthPage.compact ? 10 : 24

                    Repeater {
                        model: [0.78, 0.64, 0.92, 0.70, 0.86, 0.58, 0.88]

                        TrendBar {
                            required property int index
                            required property real modelData

                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            label: healthPage.dayLabel(index)
                            value: modelData
                            accent: "#4aa3ff"
                        }
                    }
                }
            }

            SectionPanel {
                Layout.fillWidth: healthPage.stackedTrendPanels
                Layout.preferredWidth: healthPage.stackedTrendPanels ? -1 : 360
                Layout.preferredHeight: 260
                title: qsTr("Recovery Signals")

                ProgressLine { Layout.fillWidth: true; label: qsTr("Sleep quality"); detail: qsTr("86%"); progress: 0.86; accent: "#4aa3ff" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Resting HR baseline"); detail: qsTr("Good"); progress: 0.81; accent: "#29d17d" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Recent load"); detail: qsTr("Balanced"); progress: 0.68; accent: "#ffd166" }
            }
        }
    }
}
