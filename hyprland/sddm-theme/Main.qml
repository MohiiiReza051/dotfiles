import QtQuick 2.15
import SddmComponents 2.0

Rectangle {
    width: Screen.width
    height: Screen.height
    color: "#0d0d0d"
    property string currentUser: userModel.name(userModel.lastIndex)
    property bool showingUsers: false
    property bool showingPower: false

    // Main login view
    Column {
        anchors.centerIn: parent
        spacing: 0
        width: 320

        // Clock
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#ffffff"
            font.pixelSize: 72
            font.bold: true
            font.family: "JetBrains Mono Nerd Font"
            text: new Date().toLocaleTimeString(Qt.locale(), "hh:mm")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: parent.text = new Date().toLocaleTimeString(Qt.locale(), "hh:mm")
            }
        }

        // Date
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#666666"
            font.pixelSize: 14
            font.family: "JetBrains Mono Nerd Font"
            text: new Date().toLocaleDateString(Qt.locale(), "dddd, MMMM d")
        }

        // Spacer
        Item { height: 42; width: 1 }

        // User selector
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 48
            radius: 10
            color: "#151515"
            border.color: "#252525"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "  " + (currentUser !== "" ? currentUser : "select user")
                color: currentUser !== "" ? "#cccccc" : "#555555"
                font.pixelSize: 15
                font.family: "JetBrains Mono Nerd Font"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    showingUsers = !showingUsers
                }
            }
        }

        // Spacer
        Item { height: 8; width: 1 }

        // Password
        PasswordBox {
            id: password
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 48
            color: "#151515"
            borderColor: "#252525"
            textColor: "#ffffff"
            font.pixelSize: 15
            font.family: "JetBrains Mono Nerd Font"
            radius: 10
            focus: true
        }

        // Spacer
        Item { height: 8; width: 1 }

        // Login button
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 44
            radius: 10
            color: "#1e1e1e"
            border.color: "#2a2a2a"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "unlock"
                color: "#cccccc"
                font.pixelSize: 14
                font.family: "JetBrains Mono Nerd Font"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: sddm.login(username.text, password.text, sessionModel.lastIndex)
            }
        }
    }

    // Hidden username
    TextBox {
        id: username
        visible: false
        text: currentUser
    }

    // User selection overlay
    Rectangle {
        visible: showingUsers
        anchors.fill: parent
        color: "#0d0d0d"

        Rectangle {
            anchors.centerIn: parent
            width: 320
            radius: 14
            color: "#151515"
            border.color: "#252525"
            border.width: 1

            Column {
                anchors.centerIn: parent
                spacing: 0
                width: parent.width - 20

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "select user"
                    color: "#555555"
                    font.pixelSize: 13
                    font.family: "JetBrains Mono Nerd Font"
                    padding: 18
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 1
                    color: "#222222"
                }

                ListView {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    height: Math.min(220, userModel.count * 54)
                    clip: true
                    model: userModel
                    spacing: 4

                    delegate: Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width - 20
                        height: 48
                        radius: 8
                        color: model.name === currentUser ? "#252525" : "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: model.name
                            color: model.name === currentUser ? "#ffffff" : "#999999"
                            font.pixelSize: 15
                            font.family: "JetBrains Mono Nerd Font"
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                currentUser = model.name
                                showingUsers = false
                                password.focus = true
                            }
                        }
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 1
                    color: "#222222"
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    height: 44
                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "back"
                        color: "#555555"
                        font.pixelSize: 14
                        font.family: "JetBrains Mono Nerd Font"
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            showingUsers = false
                            password.focus = true
                        }
                    }
                }
            }
        }
    }

    // Power menu overlay
    Rectangle {
        visible: showingPower
        anchors.fill: parent
        color: "#0d0d0d"

        Rectangle {
            anchors.centerIn: parent
            width: 320
            radius: 14
            color: "#151515"
            border.color: "#252525"
            border.width: 1

            Column {
                anchors.centerIn: parent
                spacing: 0
                width: parent.width - 20

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "system"
                    color: "#555555"
                    font.pixelSize: 13
                    font.family: "JetBrains Mono Nerd Font"
                    padding: 18
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 1
                    color: "#222222"
                }

                // Shutdown
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 48
                    radius: 8
                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "⏻  shut down"
                        color: "#ff5f57"
                        font.pixelSize: 15
                        font.family: "JetBrains Mono Nerd Font"
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: sddm.powerOff()
                    }
                }

                // Restart
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 48
                    radius: 8
                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "󰑐  restart"
                        color: "#febc2e"
                        font.pixelSize: 15
                        font.family: "JetBrains Mono Nerd Font"
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: sddm.reboot()
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 20
                    height: 1
                    color: "#222222"
                }

                // Back
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    height: 44
                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "back"
                        color: "#555555"
                        font.pixelSize: 14
                        font.family: "JetBrains Mono Nerd Font"
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            showingPower = false
                            password.focus = true
                        }
                    }
                }
            }
        }
    }

    Keys.onReturnPressed: sddm.login(username.text, password.text, sessionModel.lastIndex)
    Keys.onEnterPressed: sddm.login(username.text, password.text, sessionModel.lastIndex)

    // Power button
    Rectangle {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 30
        width: 42
        height: 42
        radius: 21
        color: "#151515"
        border.color: "#252525"
        border.width: 1

        Text {
            anchors.centerIn: parent
            text: "⏻"
            color: "#ff5f57"
            font.pixelSize: 20
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                showingPower = !showingPower
            }
        }
    }

    // Hostname
    Text {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 30
        color: "#333333"
        font.pixelSize: 11
        font.family: "JetBrains Mono Nerd Font"
        text: sddm.hostName
    }
}
