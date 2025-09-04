import QtQuick 2.9
import QtQuick.Controls 2.2
import QtQuick.Layouts 1.3

Item {
    id: root
    anchors.fill: parent

    // Background image
    Image {
        id: background
        anchors {
            left: parent.left
            top: parent.top
        }
        width: Math.max(parent.width, parent.height * (sourceSize.width / sourceSize.height))
        height: Math.max(parent.height, parent.width * (sourceSize.height / sourceSize.width))
        source: "qrc:/res/landing_background.png"
        fillMode: Image.PreserveAspectFit
        opacity: 1
    }

    // Dark overlay for better text visibility
    // Rectangle {
    //     anchors.fill: parent
    //     color: "#80000000"
    // }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20
        width: parent.width * 0.8

        Image {
            id: logotype
            source: "qrc:/res/logotype.png"
            anchors.centerIn: parent
            sourceSize.width: 250
            sourceSize.height: 250
            fillMode: Image.PreserveAspectFit
            anchors.verticalCenterOffset: -20
        }

        Item {
            id: startConsoleButtonContainer
            width: 700
            height: 400
            Layout.alignment: Qt.AlignHCenter

            // Shadow (purely visual, not clickable)
            /*
            Image {
                id: buttonShadow
                anchors.centerIn: parent
                width: 700
                height: 400
                source: "qrc:/res/start_console_button_shadow.png"
                fillMode: Image.PreserveAspectFit
                anchors.verticalCenterOffset: 120
            }
            */

            // Button (clickable area = button face only)
            Button {
                id: startConsoleButton
                width: 400
                height: 300        
                anchors.centerIn: parent
                hoverEnabled: true
                anchors.verticalCenterOffset: -80

                background: Item {}
                padding: 0

                contentItem: Item {
                    id: buttonContent
                    anchors.fill: parent

                    Image {
                        id: buttonImage
                        anchors.fill: parent
                        source: "qrc:/res/start_console_button.png"
                        fillMode: Image.PreserveAspectFit
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: -82.5
                    }

                    Row {
                        id: textWithIcon
                        spacing: 15
                        anchors.centerIn: parent
                        height: startConsoleButton.height 

                        Image {
                            id: powerIcon
                            source: "qrc:/res/power_icon.png"
                            width: 22
                            height: 22
                            fillMode: Image.PreserveAspectFit
                            anchors.verticalCenter: parent.verticalCenter
                            opacity: 0.7
                        }

                        Text {
                            id: startConsoleButtonText
                            text: qsTr("START CONSOLE")
                            color: "white"
                            font.pixelSize: 24
                            verticalAlignment: Text.AlignVCenter
                            anchors.verticalCenter: parent.verticalCenter
                            opacity: 0.8
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: {
                        powerIcon.opacity = 1
                        powerIcon.source = "qrc:/res/power_icon.png"
                        startConsoleButtonText.opacity = 1
                        //startConsoleButtonText.color = "#ffffff"
                    }
                    onExited: {
                        powerIcon.opacity = 0.7
                        //powerIcon.source = "qrc:/res/power_icon_purple.png"
                        startConsoleButtonText.opacity = 0.8
                        //startConsoleButtonText.color = "#96ACFF"
                    }
                    onClicked: startConsoleButton.clicked()  // forward click
                }

                onClicked: {
                    stackView.push(null, "qrc:/gui/StartConsoleScreen.qml")
                }
            }
        }


    }

    // Bottom navigation links
    Row {
        id: bottomLinks
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 40
        }
        spacing: 20
        
        // DIY Button
        Text {
            id: diyButton
            text: qsTr("DIY")
            color: "white"
            font.pixelSize: 16
            font.underline: true
            opacity: 0.7
            
            MouseArea {
                id: diyMouseArea
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                hoverEnabled: true
                onEntered: diyButton.opacity = 1.0
                onExited: diyButton.opacity = 0.7
                onClicked: stackView.push(null, "qrc:/gui/DIYScreen.qml")
            }
        }
        
        // Separator
        Text {
            text: "|"
            color: "white"
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
            opacity: 0.7
        }
        
        // Compatible Games Button
        Text {
            id: gamesButton
            text: qsTr("COMPATIBLE GAMES")
            color: "white"
            font.pixelSize: 16
            font.underline: true
            opacity: 0.7
            
            MouseArea {
                id: gamesMouseArea
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                hoverEnabled: true
                onEntered: gamesButton.opacity = 1.0
                onExited: gamesButton.opacity = 0.7
                // Add click handler for compatible games
            }
        }
        
        // Separator
        Text {
            text: "|"
            color: "white"
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
            opacity: 0.8
        }
        
        // How It Works Button
        Text {
            id: howItWorksButton
            text: qsTr("HOW IT WORKS")
            color: "white"
            font.pixelSize: 16
            font.underline: true
            opacity: 0.8
            
            MouseArea {
                id: howItWorksMouseArea
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                hoverEnabled: true
                onEntered: howItWorksButton.opacity = 1.0
                onExited: howItWorksButton.opacity = 0.7
                // Add click handler for how it works
            }
        }
    }
}
