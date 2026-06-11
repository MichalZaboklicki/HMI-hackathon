import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 405
    height: 900
    minimumWidth: 360
    minimumHeight: 360
    visible: true
    title: qsTr("PulseFit HMI")
    color: "#10151b"

    property int selectedPage: 0
    property int activeWorkoutPlan: -1
    readonly property bool portraitMode: height >= width
    readonly property int edgeMargin: portraitMode ? 12 : 18
    readonly property int steps: 8420
    readonly property int stepGoal: 10000
    readonly property int activeMinutes: 64
    readonly property int activeGoal: 90
    readonly property int calories: 620
    readonly property int calorieGoal: 780
    readonly property real distanceKm: 6.8
    readonly property int liveHeartRate: 118
    readonly property int readinessScore: 82

    function togglePhoneSize() {
        if (window.portraitMode) {
            window.width = 900
            window.height = 405
        } else {
            window.width = 405
            window.height = 900
        }
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#10151b" }
            GradientStop { position: 1.0; color: "#16202a" }
        }
    }

    RowLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.leftMargin: window.edgeMargin
        anchors.rightMargin: window.edgeMargin
        anchors.topMargin: window.edgeMargin
        anchors.bottomMargin: window.edgeMargin + (window.portraitMode ? 74 : 0)
        spacing: window.portraitMode ? 0 : 18

        AppSidebar {
            Layout.preferredWidth: window.portraitMode ? 0 : 220
            Layout.fillHeight: true
            visible: !window.portraitMode
            selectedPage: window.selectedPage
            readinessScore: window.readinessScore
            onPageSelected: page => window.selectedPage = page
        }

        SwipeView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            interactive: false
            currentIndex: window.selectedPage

            DashboardPage {
                steps: window.steps
                stepGoal: window.stepGoal
                activeMinutes: window.activeMinutes
                activeGoal: window.activeGoal
                calories: window.calories
                calorieGoal: window.calorieGoal
                distanceKm: window.distanceKm
                liveHeartRate: window.liveHeartRate
                readinessScore: window.readinessScore
                compact: window.portraitMode
            }

            ActivityPage {
                compact: window.portraitMode
            }

            HealthPage {
                liveHeartRate: window.liveHeartRate
                compact: window.portraitMode
            }

            GoalsPage {
                steps: window.steps
                stepGoal: window.stepGoal
                calories: window.calories
                calorieGoal: window.calorieGoal
                compact: window.portraitMode
            }

            CoachPage {
                readinessScore: window.readinessScore
                compact: window.portraitMode
                onPlanSelected: planIndex => window.activeWorkoutPlan = planIndex
            }
        }
    }

    AppBottomNav {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: window.edgeMargin
        anchors.rightMargin: window.edgeMargin
        anchors.bottomMargin: window.edgeMargin
        height: 62
        visible: window.portraitMode
        selectedPage: window.selectedPage
        onPageSelected: page => window.selectedPage = page
    }

    Button {
        id: resizeButton

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 10
        anchors.topMargin: 10
        z: 10
        width: 42
        height: 34
        opacity: hovered ? 0.8 : 0
        text: window.portraitMode ? qsTr("Wide") : qsTr("Tall")
        onClicked: window.togglePhoneSize()

        contentItem: Label {
            text: resizeButton.text
            color: "#10151b"
            font.pixelSize: 10
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            radius: 8
            color: resizeButton.hovered ? "#7be0d6" : "#29d17d"
            border.color: "#10151b"
        }
    }

    WorkoutPlanDetail {
        anchors.fill: parent
        z: 50
        visible: window.activeWorkoutPlan >= 0
        planIndex: Math.max(0, window.activeWorkoutPlan)
        onBackRequested: window.activeWorkoutPlan = -1
    }
}
