import QtQuick 2.9
import QtQuick.Controls 2.2

Item {
    id: root
    objectName: "StartConsoleScreen"
    
    // Background
    Rectangle {
        anchors.fill: parent
        color: "#0E1326"
        z: -1
    }
    
    // Main content will go here
    
    Component.onCompleted: {
        console.log("StartConsoleScreen loaded")
    }
}