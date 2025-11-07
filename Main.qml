import QtQuick
import QtGraphs

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Graphs X Axis Line Bug Reproducer")

    property real lineWidth: 1

    Timer {
        interval: 5000
        repeat: true
        running: true

        onTriggered: lineWidth = (lineWidth == 1) ? 2 : 1
    }

    GraphsView {
        anchors.fill: parent

        theme: GraphsTheme {
            axisX.mainWidth: lineWidth
            axisY.mainWidth: lineWidth
            axisX.subWidth: lineWidth
            axisY.subWidth: lineWidth
            grid.subWidth: lineWidth
            grid.mainWidth: lineWidth
        }

        axisX: ValueAxis {
            id: xAxis
            min: 0
            max: 10
        }
        axisY: ValueAxis {
            id: yAxis
            min: 0
            max: 10
        }
    }

    Rectangle {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: 60
        anchors.bottomMargin: 50
        width: 570
        height: 20
        radius: 10
        color: "transparent"
        border.color: "blue"
        border.width: 1
    }
}
