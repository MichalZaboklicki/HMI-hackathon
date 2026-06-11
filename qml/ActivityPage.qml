import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

ScrollView {
    id: activityPage

    property bool compact: false

    contentWidth: availableWidth

    function activityLabel(index) {
        switch (index) {
        case 0:
            return qsTr("Walking")
        case 1:
            return qsTr("Running")
        case 2:
            return qsTr("Cycling")
        case 3:
            return qsTr("Gym")
        case 4:
            return qsTr("Swimming")
        default:
            return qsTr("Hiking")
        }
    }

    ListModel {
        id: activityModel
        ListElement { duration: "46 min"; distance: "3.4 km"; pace: "13:31 /km"; calories: "214 kcal"; zone: "Zone 2"; accentHex: "#29d17d" }
        ListElement { duration: "28 min"; distance: "5.1 km"; pace: "5:29 /km"; calories: "392 kcal"; zone: "Zone 4"; accentHex: "#ff7a59" }
        ListElement { duration: "52 min"; distance: "18.6 km"; pace: "21.5 km/h"; calories: "486 kcal"; zone: "Zone 3"; accentHex: "#4aa3ff" }
        ListElement { duration: "61 min"; distance: "-"; pace: "Strength"; calories: "355 kcal"; zone: "Zone 2"; accentHex: "#ffd166" }
        ListElement { duration: "34 min"; distance: "1.2 km"; pace: "2:50 /100m"; calories: "306 kcal"; zone: "Zone 3"; accentHex: "#7be0d6" }
        ListElement { duration: "2 h 15 min"; distance: "8.9 km"; pace: "15:10 /km"; calories: "688 kcal"; zone: "Zone 2"; accentHex: "#c084fc" }
    }

    ColumnLayout {
        width: parent.width
        spacing: 18

        Label {
            Layout.fillWidth: true
            text: qsTr("Activity Tracking")
            color: "#f5f8fb"
            font.pixelSize: 30
            font.bold: true
        }

        GridLayout {
            Layout.fillWidth: true
            columns: activityPage.compact ? 1 : 3
            columnSpacing: 14
            rowSpacing: 14

            Repeater {
                model: activityModel

                ActivityCard {
                    required property int index
                    required property string duration
                    required property string distance
                    required property string pace
                    required property string calories
                    required property string zone
                    required property string accentHex

                    Layout.fillWidth: true
                    Layout.preferredHeight: 188
                    activityName: activityPage.activityLabel(index)
                    durationText: duration
                    distanceText: distance
                    paceText: pace
                    caloriesText: calories
                    zoneText: zone
                    accentColor: accentHex
                }
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: activityPage.compact ? 1 : 2
            columnSpacing: 18
            rowSpacing: 18

            SectionPanel {
                Layout.fillWidth: true
                Layout.preferredHeight: 310
                title: qsTr("Route Map")

                RouteMap {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }
            }

            SectionPanel {
                Layout.fillWidth: activityPage.compact
                Layout.preferredWidth: activityPage.compact ? -1 : 330
                Layout.preferredHeight: 310
                title: qsTr("Heart Rate Zones")

                ProgressLine { Layout.fillWidth: true; label: qsTr("Zone 1"); detail: qsTr("12 min"); progress: 0.24; accent: "#7be0d6" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Zone 2"); detail: qsTr("31 min"); progress: 0.62; accent: "#29d17d" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Zone 3"); detail: qsTr("18 min"); progress: 0.36; accent: "#ffd166" }
                ProgressLine { Layout.fillWidth: true; label: qsTr("Zone 4"); detail: qsTr("8 min"); progress: 0.16; accent: "#ff7a59" }
            }
        }
    }
}
