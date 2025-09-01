import QtQuick

Rectangle {
    id: mouseCaptureArea
    width: 1000
    height: 1000
    anchors.centerIn: parent
    color: "transparent"
    MouseArea {
        anchors.fill: parent
        property real lastX
        property real lastY
        property real azimuth: 0
        property real elevation: 0
        property real distance: 900

        onPressed: (mouse) => {
                       lastX = mouse.x
                       lastY = mouse.y
                   }

        onPositionChanged: (mouse) => {
                               var dx = mouse.x - lastX
                               var dy = mouse.y - lastY
                               azimuth -= dx * 0.1
                               elevation -= dy * 0.1
                               lastX = mouse.x
                               lastY = mouse.y
                               updateCameraPosition()
                           }

        onWheel: (wheel) => {
                     distance += wheel.angleDelta.y * 0.1
                     updateCameraPosition()
                 }

        function updateCameraPosition() {
            var radAzimuth = azimuth * Math.PI / 180
            var radElevation = elevation * Math.PI / 180
            camera.position.x = distance * Math.sin(radAzimuth) * Math.cos(radElevation)
            camera.position.y = distance * Math.sin(radElevation)
            camera.position.z = distance * Math.cos(radAzimuth) * Math.cos(radElevation)
            camera.lookAt(Qt.vector3d(0, 0, 0))
        }
    }
}
