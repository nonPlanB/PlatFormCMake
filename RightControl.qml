import QtQuick
import QtQuick.Controls

Rectangle {
    id: rightcontrolsbg
    x: window.width - 200
    width: 200
    height: parent.height
    color: "#57afa8"
    property int px: sliderpX.value
    property int py: sliderpY.value
    property int pz: sliderpZ.value
    Column {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.topMargin: 5
        spacing: 10
        Rectangle {
            id: pxSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: pxSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "x距离: "+ Math.round(sliderpX.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderpX
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -100
                to: 100
                stepSize: 1
            }
        }
        Rectangle {
            id: pySlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: pySliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "y距离: "+ Math.round(sliderpY.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderpY
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -100
                to: 100
                stepSize: 1
            }
        }
        Rectangle {
            id: pzSlider
            width: 180
            height: 60
            color: "#2e8b57"
            radius: 12
            Text {
                id: pzSliderText
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 10
                text: "z距离: "+ Math.round(sliderpZ.value)
                font.family: "Calibri"
                color: "white"
                font.pointSize: 13
            }
            Slider {
                id: sliderpZ
                anchors.fill: parent
                anchors.topMargin: 30
                anchors.rightMargin: 10
                anchors.leftMargin: 10
                handle.scale: 0.7
                value: 0
                from: -100
                to: 100
                stepSize: 1
            }
        }
        Button {
            id: reset
            width: 180
            height: 30
            text: "Reset"
            font.family: "Calibri"
            font.pointSize: 12
            onClicked: {
                sliderpX.value = 0;
                sliderpY.value = 0;
                sliderpZ.value = 0;
            }
        }

        ScrollView {
            width: 180
            height: 180
            TextArea {
                id: receiveText
                placeholderText: "Receive"
                readOnly: true
                font.family: "Calibri"
                font.pointSize: 10
                wrapMode: TextArea.Wrap
                background: Rectangle {
                    color: "white"
                }
            }
        }
        Connections {
            target: serviceWidget
            function onDataReceived(data){
                receiveText.text = data;

                var hexData = data.split(' ');
                var positionHex = hexData.slice(3, 35).join('');
                var speedHex = hexData.slice(35, 67).join('');
                var torqueHex = hexData.slice(67, 99).join('');
                var position = parseInt(positionHex, 16);
                var speed = parseInt(speedHex, 16);
                var torque = parseInt(torqueHex, 16);
                lPosition.text = "轴位置: " + position;
                lSpeed.text = "轴速度: " + speed;
                lTorque.text = "轴扭矩: " + torque;
                // AA 55 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 55 AA
            }
        }
        Column{
            id: send
            ScrollView {
                width: 180
                height: 140
                TextArea {
                    id: sendText
                    placeholderText: "Send"
                    font.family: "Calibri"
                    font.pointSize: 10
                    wrapMode: TextArea.Wrap
                    selectByMouse: true
                    background: Rectangle {
                        color: "white"
                    }
                }
            }
            Button {
                id: sendButton
                width: 180
                height: 40
                text: "Send"
                font.family: "Calibri"
                font.pointSize: 12
                onClicked: {
                    clientWidget.sendMessage(sendText.text);
                }
            }
        }
        Column{
            id: readReceive
            spacing: 10
            Text {
                id: lPosition
                width: 180
                text: "轴位置: "
                font.family: "Calibri"
                font.pointSize: 13
            }
            Text {
                id: lSpeed
                width: 180
                text: "轴速度: "
                font.family: "Calibri"
                font.pointSize: 13
            }
            Text {
                id: lTorque
                width: 180
                text: "轴扭矩: "
                font.family: "Calibri"
                font.pointSize: 13
            }
        }
    }
}
