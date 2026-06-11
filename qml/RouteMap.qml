import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Shapes

pragma ComponentBehavior: Bound

Rectangle {
    id: routeMap

    radius: 8
    clip: true
    color: "#101820"
    border.color: "#263343"

    Repeater {
        model: 9

        Rectangle {
            required property int index

            x: routeMap.width * (index + 1) / 10
            y: 0
            width: 1
            height: routeMap.height
            color: "#1f2a36"
        }
    }

    Repeater {
        model: 5

        Rectangle {
            required property int index

            x: 0
            y: routeMap.height * (index + 1) / 6
            width: routeMap.width
            height: 1
            color: "#1f2a36"
        }
    }

    Shape {
        anchors.fill: parent

        ShapePath {
            strokeColor: "#29d17d"
            strokeWidth: 5
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathMove { x: routeMap.width * 0.08; y: routeMap.height * 0.78 }
            PathCubic {
                x: routeMap.width * 0.31
                y: routeMap.height * 0.63
                control1X: routeMap.width * 0.14
                control1Y: routeMap.height * 0.54
                control2X: routeMap.width * 0.22
                control2Y: routeMap.height * 0.74
            }
            PathCubic {
                x: routeMap.width * 0.58
                y: routeMap.height * 0.33
                control1X: routeMap.width * 0.42
                control1Y: routeMap.height * 0.52
                control2X: routeMap.width * 0.48
                control2Y: routeMap.height * 0.29
            }
            PathCubic {
                x: routeMap.width * 0.92
                y: routeMap.height * 0.47
                control1X: routeMap.width * 0.70
                control1Y: routeMap.height * 0.40
                control2X: routeMap.width * 0.78
                control2Y: routeMap.height * 0.64
            }
        }
    }

    Label {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: 14
        text: qsTr("GPS Route - 6.8 km")
        color: "#f5f8fb"
        font.pixelSize: 16
        font.bold: true
    }
}
