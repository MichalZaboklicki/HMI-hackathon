import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Rectangle {
    id: sectionPanel

    default property alias content: body.data
    property string title: ""
    property int titleHorizontalAlignment: Text.AlignLeft

    radius: 8
    color: "#17212b"
    border.color: "#263343"
    border.width: 1

    ColumnLayout {
        id: body
        anchors.fill: parent
        anchors.margins: 18
        spacing: 14

        Label {
            Layout.fillWidth: true
            text: sectionPanel.title
            color: "#f5f8fb"
            font.pixelSize: 18
            font.bold: true
            visible: sectionPanel.title.length > 0
            horizontalAlignment: sectionPanel.titleHorizontalAlignment
            elide: Text.ElideRight
        }
    }
}
