import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

Rectangle {
    id: workoutPlanDetail

    required property int planIndex

    signal backRequested()

    color: "#10151b"

    function planTitle() {
        switch (planIndex) {
        case 0:
            return qsTr("Weight Loss")
        case 1:
            return qsTr("Running")
        case 2:
            return qsTr("Muscle Gain")
        default:
            return qsTr("General Fitness")
        }
    }

    function planSummary() {
        switch (planIndex) {
        case 0:
            return qsTr("A steady calorie-burn session with easy intensity and a short core finisher.")
        case 1:
            return qsTr("A controlled tempo run for aerobic strength without overreaching.")
        case 2:
            return qsTr("An upper-body strength session focused on clean reps and balanced volume.")
        default:
            return qsTr("A mobility-led session to keep the body fresh and ready for tomorrow.")
        }
    }

    function planDuration() {
        switch (planIndex) {
        case 0:
            return qsTr("45 min")
        case 1:
            return qsTr("6 km")
        case 2:
            return qsTr("4 sets")
        default:
            return qsTr("20 min")
        }
    }

    function planStep(index) {
        if (planIndex === 0) {
            switch (index) {
            case 0:
                return qsTr("Warm up with 8 minutes of brisk walking.")
            case 1:
                return qsTr("Complete 28 minutes in Zone 2 using walk-jog intervals.")
            case 2:
                return qsTr("Add 6 minutes of bodyweight squats, planks, and glute bridges.")
            default:
                return qsTr("Cool down for 3 minutes and stretch calves and hips.")
            }
        }
        if (planIndex === 1) {
            switch (index) {
            case 0:
                return qsTr("Jog 1 km at an easy conversational pace.")
            case 1:
                return qsTr("Run 3 km at tempo effort, steady but controlled.")
            case 2:
                return qsTr("Recover with 1 km easy jogging.")
            default:
                return qsTr("Finish with 4 relaxed strides and light mobility.")
            }
        }
        if (planIndex === 2) {
            switch (index) {
            case 0:
                return qsTr("Warm up shoulders with band pull-aparts and push-ups.")
            case 1:
                return qsTr("Do 4 sets of push, row, overhead press, and pulldown.")
            case 2:
                return qsTr("Keep 60-90 seconds rest between sets.")
            default:
                return qsTr("Finish with 5 minutes of chest and lat stretching.")
            }
        }
        switch (index) {
        case 0:
            return qsTr("Start with 5 minutes of easy breathing and joint circles.")
        case 1:
            return qsTr("Move through hips, hamstrings, thoracic spine, and ankles.")
        case 2:
            return qsTr("Add 6 minutes of low-intensity core stability.")
        default:
            return qsTr("End with a relaxed walk and hydration check.")
        }
    }

    Button {
        id: backButton

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 16
        anchors.topMargin: 16
        width: 44
        height: 44
        text: "<"
        onClicked: workoutPlanDetail.backRequested()

        contentItem: Label {
            text: backButton.text
            color: "#f5f8fb"
            font.pixelSize: 24
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        background: Rectangle {
            radius: 8
            color: backButton.hovered ? "#1f2a36" : "#17212b"
            border.color: "#263343"
        }
    }

    Flickable {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: backButton.bottom
        anchors.bottom: parent.bottom
        anchors.margins: 24
        contentWidth: width
        contentHeight: detailLayout.implicitHeight

        ColumnLayout {
            id: detailLayout

            width: parent.width
            spacing: 18

            Label {
                Layout.fillWidth: true
                text: workoutPlanDetail.planTitle()
                color: "#f5f8fb"
                font.pixelSize: 34
                font.bold: true
                wrapMode: Text.WordWrap
            }

            Label {
                Layout.fillWidth: true
                text: workoutPlanDetail.planSummary()
                color: "#aab8c5"
                font.pixelSize: 16
                wrapMode: Text.WordWrap
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 64
                radius: 8
                color: "#17212b"
                border.color: "#263343"

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 16

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Plan target")
                        color: "#aab8c5"
                        font.pixelSize: 14
                    }

                    Label {
                        text: workoutPlanDetail.planDuration()
                        color: "#29d17d"
                        font.pixelSize: 22
                        font.bold: true
                    }
                }
            }

            Repeater {
                model: 4

                Rectangle {
                    id: planStepCard

                    required property int index

                    Layout.fillWidth: true
                    Layout.preferredHeight: 82
                    radius: 8
                    color: "#17212b"
                    border.color: "#263343"

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 14

                        Label {
                            Layout.preferredWidth: 32
                            text: String(planStepCard.index + 1)
                            color: "#29d17d"
                            font.pixelSize: 24
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }

                        Label {
                            Layout.fillWidth: true
                            text: workoutPlanDetail.planStep(planStepCard.index)
                            color: "#f5f8fb"
                            font.pixelSize: 16
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }
        }
    }
}
