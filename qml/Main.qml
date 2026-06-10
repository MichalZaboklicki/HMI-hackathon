import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 640
    height: 420
    visible: true
    title: qsTr("Hello World QML")

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#f8fbff" }
            GradientStop { position: 1.0; color: "#dde8f5" }
        }
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 18

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Hello, World!")
            font.pixelSize: 42
            font.bold: true
            color: "#102033"
        }

        Button {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Click me")
            onClicked: text = qsTr("Hello from QML")
        }
    }
}
