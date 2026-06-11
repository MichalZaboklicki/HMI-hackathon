import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

pragma ComponentBehavior: Bound

Rectangle {
    id: bottomNav

    required property int selectedPage

    signal pageSelected(int page)

    radius: 8
    color: "#131b24"
    border.color: "#263343"

    function navLabel(index) {
        switch (index) {
        case 0:
            return qsTr("Dash")
        case 1:
            return qsTr("Move")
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

    RowLayout {
        anchors.fill: parent
        anchors.margins: 6
        spacing: 4

        Repeater {
            model: 5

            Button {
                id: navButton

                required property int index

                Layout.fillWidth: true
                Layout.fillHeight: true
                text: bottomNav.navLabel(index)
                checkable: true
                checked: bottomNav.selectedPage === index
                onClicked: bottomNav.pageSelected(index)

                contentItem: ColumnLayout {
                    spacing: 2

                    Image {
                        Layout.alignment: Qt.AlignHCenter
                        Layout.preferredWidth: 20
                        Layout.preferredHeight: 20
                        source: bottomNav.navIcon(navButton.index)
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
                        font.pixelSize: 10
                        font.bold: navButton.checked
                        horizontalAlignment: Text.AlignHCenter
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
}
