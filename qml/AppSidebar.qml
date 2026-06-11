import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

Rectangle {
    id: sidebar

    required property int selectedPage
    required property int readinessScore

    signal pageSelected(int page)

    radius: 8
    color: "#131b24"
    border.color: "#263343"

    function navLabel(index) {
        switch (index) {
        case 0:
            return qsTr("Dashboard")
        case 1:
            return qsTr("Activity")
        case 2:
            return qsTr("Health")
        case 3:
            return qsTr("Goals")
        default:
            return qsTr("Coach")
        }
    }

    function navIcon(index) {
        switch (index) {
        case 0:
            return "qrc:/qt/qml/FitnessTracker/icons/dashboard.png"
        case 1:
            return "qrc:/qt/qml/FitnessTracker/icons/activity.png"
        case 2:
            return "qrc:/qt/qml/FitnessTracker/icons/health.png"
        case 3:
            return "qrc:/qt/qml/FitnessTracker/icons/goals.png"
        default:
            return "qrc:/qt/qml/FitnessTracker/icons/coach.svg"
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 18

        Label {
            Layout.fillWidth: true
            text: qsTr("PulseFit")
            color: "#f5f8fb"
            font.pixelSize: 28
            font.bold: true
        }

        Label {
            Layout.fillWidth: true
            text: qsTr("Fitness Tracker HMI")
            color: "#aab8c5"
            font.pixelSize: 13
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 8

            Repeater {
                model: 5

                Button {
                    id: navButton

                    required property int index

                    Layout.fillWidth: true
                    Layout.preferredHeight: 46
                    text: sidebar.navLabel(index)
                    checkable: true
                    checked: sidebar.selectedPage === index
                    onClicked: sidebar.pageSelected(index)

                    contentItem: RowLayout {
                        spacing: 10

                        Image {
                            Layout.preferredWidth: 22
                            Layout.preferredHeight: 22
                            source: sidebar.navIcon(navButton.index)
                            sourceSize.width: 24
                            sourceSize.height: 24
                            fillMode: Image.PreserveAspectFit
                            asynchronous: true
                            opacity: navButton.checked ? 1.0 : 0.78
                        }

                        Label {
                            Layout.fillWidth: true
                            text: navButton.text
                            color: navButton.checked ? "#10151b" : "#d8e1ea"
                            font.pixelSize: 14
                            font.bold: navButton.checked
                            verticalAlignment: Text.AlignVCenter
                            elide: Text.ElideRight
                        }
                    }

                    background: Rectangle {
                        radius: 8
                        color: navButton.checked ? "#29d17d" : navButton.hovered ? "#1f2a36" : "transparent"
                        border.color: navButton.checked ? "#29d17d" : "#263343"
                    }
                }
            }
        }

        Item {
            Layout.fillHeight: true
        }

        SectionPanel {
            Layout.fillWidth: true
            Layout.preferredHeight: 156
            title: qsTr("Morning Readiness")

            RowLayout {
                Layout.fillWidth: true
                spacing: 14

                Label {
                    text: String(sidebar.readinessScore)
                    color: "#29d17d"
                    font.pixelSize: 44
                    font.bold: true
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 5

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Ready")
                        color: "#f5f8fb"
                        font.pixelSize: 18
                        font.bold: true
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Light intervals recommended")
                        color: "#aab8c5"
                        font.pixelSize: 12
                        wrapMode: Text.WordWrap
                    }
                }
            }
        }
    }
}
