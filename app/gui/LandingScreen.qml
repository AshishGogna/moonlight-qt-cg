import QtQuick 2.9
import QtQuick.Controls 2.2
import QtQuick.Layouts 1.3

Item {
    id: root
    anchors.fill: parent

    // Background image
    Image {
        id: background
        anchors.fill: parent
        source: "qrc:/res/background.jpg"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.8
    }

    // Dark overlay for better text visibility
    Rectangle {
        anchors.fill: parent
        color: "#80000000"
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 40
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

        // DIY Button
        Button {
            id: diyButton
            text: qsTr("DIY")
            font.pixelSize: 18
            Layout.preferredWidth: 200
            Layout.preferredHeight: 50
            Layout.alignment: Qt.AlignHCenter
            
            background: Rectangle {
                color: diyButton.down ? "#4CAF50" : "#8BC34A"
                radius: 25
            }
            
            contentItem: Text {
                text: diyButton.text
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            
            onClicked: {
                // Navigate directly to the main app view
                stackView.replace(null, "qrc:/gui/PcView.qml")
            }
        }
    }
}
