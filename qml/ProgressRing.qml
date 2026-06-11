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
    readonly property real ringSize: Math.min(width, height)
    readonly property real ringCenter: ringSize / 2
    readonly property real ringRadius: Math.max(18, ringSize * 0.37)
    readonly property real ringStroke: Math.max(7, ringSize * 0.07)

    Shape {
        width: progressRing.ringSize
        height: progressRing.ringSize
        anchors.centerIn: parent
        layer.enabled: true
        layer.samples: 4

        ShapePath {
            strokeColor: "#2a3542"
            strokeWidth: progressRing.ringStroke
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: progressRing.ringCenter
                centerY: progressRing.ringCenter
                radiusX: progressRing.ringRadius
                radiusY: progressRing.ringRadius
                startAngle: -90
                sweepAngle: 360
            }
        }

        ShapePath {
            strokeColor: progressRing.accent
            strokeWidth: progressRing.ringStroke
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: progressRing.ringCenter
                centerY: progressRing.ringCenter
                radiusX: progressRing.ringRadius
                radiusY: progressRing.ringRadius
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
            font.pixelSize: Math.max(16, progressRing.ringSize * 0.16)
            font.bold: true
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            text: progressRing.label
            color: "#aab8c5"
            font.pixelSize: Math.max(10, progressRing.ringSize * 0.085)
        }
    }
}
