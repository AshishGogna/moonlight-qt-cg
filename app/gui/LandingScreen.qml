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
       //  anchors.fill: parent
       //  color: "#80000000"
    // }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20
        width: parent.width * 0.8

        // Title
        Text {
            id: titleText
            text: qsTr("Cloud Console")
            color: "white"
            font.pixelSize: 48
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        // Subtitle
        Text {
            id: subtitleText
            text: qsTr("Play high end games on any device")
            color: "white"
            font.pixelSize: 24
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
        }

        // DIY Button with Image
        Button {
            id: diyButton
            Layout.preferredWidth: 700
            Layout.preferredHeight: 300  
            Layout.alignment: Qt.AlignHCenter
            
            // Remove the default button background and padding
            background: Item {}
            padding: 0
            
            // Image content
            contentItem: Image {
                source: "qrc:/res/start_console_button.png"
                fillMode: Image.PreserveAspectFit
                sourceSize.width: parent.width
                sourceSize.height: parent.height
            }
            
            onClicked: {
                // Navigate to the DIY Screen
                stackView.push(null, "qrc:/gui/DIYScreen.qml")
            }
        }
    }
}
