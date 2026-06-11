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

    function navGlyph(index) {
        switch (index) {
        case 0:
            return "#"
        case 1:
            return ">"
        case 2:
            return "+"
        case 3:
            return "o"
        default:
            return "*"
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
                text: bottomNav.navGlyph(index) + "\n" + bottomNav.navLabel(index)
                checkable: true
                checked: bottomNav.selectedPage === index
                onClicked: bottomNav.pageSelected(index)

                contentItem: Label {
                    text: navButton.text
                    color: navButton.checked ? "#10151b" : "#d8e1ea"
                    font.pixelSize: 11
                    font.bold: navButton.checked
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    lineHeight: 0.88
                    elide: Text.ElideRight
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
