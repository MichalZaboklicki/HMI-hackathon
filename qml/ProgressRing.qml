import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Shapes

Item {
    id: progressRing

    required property string label
    required property real progress
    required property string value
    property color accent: "#29d17d"

    implicitWidth: 142
    implicitHeight: 142

    Shape {
        anchors.fill: parent
        layer.enabled: true
        layer.samples: 4

        ShapePath {
            strokeColor: "#2a3542"
            strokeWidth: 10
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: 71
                centerY: 71
                radiusX: 52
                radiusY: 52
                startAngle: -90
                sweepAngle: 360
            }
        }

        ShapePath {
            strokeColor: progressRing.accent
            strokeWidth: 10
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: 71
                centerY: 71
                radiusX: 52
                radiusY: 52
                startAngle: -90
                sweepAngle: Math.max(0.02, Math.min(1.0, progressRing.progress)) * 360
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 2

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            text: progressRing.value
            color: "#f5f8fb"
            font.pixelSize: 22
            font.bold: true
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            text: progressRing.label
            color: "#aab8c5"
            font.pixelSize: 12
        }
    }
}
