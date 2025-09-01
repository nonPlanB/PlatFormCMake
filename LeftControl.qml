import QtQuick.Controls
import QtQuick

Rectangle {
    id: controlsbg
    width: 200
    height: parent.height
    color: "#57afa8"
    property int ax: sliderX.value
    property int ay: sliderY.value
    property int az: sliderZ.value
    property int dx: sliderDx.value
    property int dy: sliderDy.value
    property int dz: sliderDz.value
    property int durationValue: 2000
    property int d: sliderD.value
    property int a: sliderA.value
    Column {
        anchors.fill: parent
        anchors.leftMargin: 5
        anchors.topMargin: 5
        spacing: 10
        Rectangle {
            id: xSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: xSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "X轴: "+ Math.round(sliderX.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderX
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -15
                to: 15
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        //加速到一半，然后减速
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: ySlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: ySliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "Y轴: "+ Math.round(sliderY.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderY
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -15
                to: 15
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: zSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: zSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "Z轴: "+ Math.round(sliderZ.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderZ
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -15
                to: 15
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: dxSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: dxSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "X距离: "+ Math.round(sliderDx.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderDx
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -60
                to: 60
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: dySlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: dySliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "Y距离: "+ Math.round(sliderDy.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderDy
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 190
                from: 190
                to: 290
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: dzSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: dzSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "Z距离: "+ Math.round(sliderDz.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderDz
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -45
                to: 45
                stepSize: 1
                Behavior on value {
                    NumberAnimation {
                        duration: controlsbg.durationValue
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
        Rectangle {
            id: dSlider
            width: 180
            height: 30
            color: "transparent"
            radius: 12
            Label {
                id: dSliderLabel
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                text: "D"
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderD
                anchors.fill: parent
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -350
                to: 350
                stepSize: 1
            }
        }
        Rectangle {
            id: aSlider
            width: 180
            height: 30
            color: "transparent"
            radius: 12
            Label {
                id: aSliderLabel
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                text: "A"
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderA
                anchors.fill: parent
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -360
                to: 360
                stepSize: 1
            }
        }
        TextField {
            id: axyzInput
            width: 180
            height: 30
            placeholderText: "X轴　Y轴　Z轴"
            inputMethodHints: Qt.ImhFormattedNumbersOnly
            font.family: "Calibri"
            font.pointSize: 10
        }
        TextField {
            id: dxyzInput
            width: 180
            height: 30
            placeholderText: "X距离　Y距离　Z距离"
            inputMethodHints: Qt.ImhFormattedNumbersOnly
            font.family: "Calibri"
            font.pointSize: 10
        }
        Row{
            Button {
                id: apply
                width: 90
                height: 30
                text: "Apply"
                font.family: "Calibri"
                font.pointSize: 12
                onClicked: {
                    var axyzValues = axyzInput.text.trim().split(/\s+/);
                    if (axyzValues.length === 3) {
                        var x = parseFloat(axyzValues[0]);
                        var y = parseFloat(axyzValues[1]);
                        var z = parseFloat(axyzValues[2]);
                        if (!isNaN(x)) sliderX.value = x;
                        if (!isNaN(y)) sliderY.value = y;
                        if (!isNaN(z)) sliderZ.value = z;
                    }
                    var dxyzValues = dxyzInput.text.trim().split(/\s+/);
                    if (dxyzValues.length === 3) {
                        var dx = parseFloat(dxyzValues[0]);
                        var dy = parseFloat(dxyzValues[1]);
                        var dz = parseFloat(dxyzValues[2]);
                        if (!isNaN(dx)) sliderDx.value = dx;
                        if (!isNaN(dy)) sliderDy.value = dy;
                        if (!isNaN(dz)) sliderDz.value = dz;
                    }
                }
            }
            Button {
                id: reset
                width: 90
                height: 30
                text: "Reset"
                font.family: "Calibri"
                font.pointSize: 12
                onClicked: {
                    sliderX.value = 0;
                    sliderY.value = 0;
                    sliderZ.value = 0;
                    sliderDx.value = 0;
                    sliderDy.value = 190;
                    sliderDz.value = 0;
                }
            }
        }
        Connection{
            id: connection
        }
    }
}
