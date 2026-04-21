import QtQuick 2.15
import QtQuick.Controls 2.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#0e0e12"

    property string currentUser: userModel.lastUser
    property int currentIndex: userModel.lastIndex

    Connections {
        target: sddm
        function onLoginSucceeded() { }
        function onLoginFailed() {
            passwordField.text = ""
            errorMsg.text = "Wrong password"
            errorTimer.start()
        }
    }

    Timer {
        id: errorTimer
        interval: 3000
        onTriggered: errorMsg.text = ""
    }

    // Clock
    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height * 0.25
        spacing: 8

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "HH:mm")
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 72
            color: "#a0a8b8"

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: parent.text = Qt.formatTime(new Date(), "HH:mm")
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDate(new Date(), "dddd, d MMMM")
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 16
            color: "#5b9bf8"

            Timer {
                interval: 60000
                running: true
                repeat: true
                onTriggered: parent.text = Qt.formatDate(new Date(), "dddd, d MMMM")
            }
        }
    }

    // Login form
    Column {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 60
        spacing: 12
        width: 280

        // Username
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: currentUser
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 16
            color: "#a0a8b8"
        }

        // Password
        TextField {
            id: passwordField
            width: parent.width
            height: 40
            echoMode: TextInput.Password
            placeholderText: ""
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 13
            horizontalAlignment: TextInput.AlignHCenter

            color: "#a0a8b8"

            background: Rectangle {
                color: "#1a1a22"
                radius: 8
                border.width: 1
                border.color: passwordField.activeFocus ? "#5b9bf8" : "#2a2c36"
            }

            Keys.onReturnPressed: sddm.login(currentUser, passwordField.text, sessionModel.lastIndex)
            Keys.onEnterPressed: sddm.login(currentUser, passwordField.text, sessionModel.lastIndex)

            Component.onCompleted: forceActiveFocus()
        }

        // Error
        Text {
            id: errorMsg
            anchors.horizontalCenter: parent.horizontalCenter
            text: ""
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 12
            color: "#e06070"
        }
    }

    // Power buttons
    Row {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 20
        spacing: 16

        Text {
            text: "⏻"
            font.pixelSize: 18
            color: "#4a4e5a"
            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: sddm.powerOff()
            }
        }

        Text {
            text: "⟳"
            font.pixelSize: 18
            color: "#4a4e5a"
            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: sddm.reboot()
            }
        }
    }
}
