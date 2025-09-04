import QtQuick 2.9
import QtQuick.Controls 2.2

Item {
    id: root
    objectName: "DIYScreen"
    
    Rectangle {
        anchors.fill: parent
        color: "#0E1326"   // or any background color
        z: -1              // stay behind all content
    }

    // Sample data model for the steps
    ListModel {
        id: stepsModel
        ListElement {
            title: "Step 1: Configure your Cloud Provider"
            stepNumber: 1
            expanded: true
        }
        ListElement {
            title: "Step 2: Network Configuration"
            stepNumber: 2
            expanded: false
        }
        ListElement {
            title: "Step 3: Security Settings"
            stepNumber: 3
            expanded: false
        }
        ListElement {
            title: "Step 4: Resource Allocation"
            stepNumber: 4
            expanded: false
        }
        ListElement {
            title: "Step 5: Final Review"
            stepNumber: 5
            expanded: false
        }
    }
    
    // Main content area with scrollable list
    ScrollView {
        anchors {
            fill: parent
            margins: 10
        }
        
        Column {
            id: stepsColumn
            width: parent.width
            spacing: 10
            
            /*
            Text {
                text: "Cloud Setup Wizard"
                font.pixelSize: 24
                font.bold: true
                width: parent.width
                bottomPadding: 10
            }
            */

            // Repeater to create collapsible items for each step
            Repeater {
                model: stepsModel
                
                Rectangle {
                    id: stepContainer
                    width: parent.width
                    height: stepHeader.height + (expanded ? (contentLoader.item ? contentLoader.item.height : 0) + 20 : 0)
                    color: "#1D2647"
                    radius: 10
                    clip: true
                    
                    // Header with title and expand/collapse button
                    Rectangle {
                        id: stepHeader
                        width: parent.width
                        height: 50
                        topLeftRadius: 10
                        topRightRadius: 10
                        bottomLeftRadius: 0
                        bottomRightRadius: 0
                        color: expanded ? "#96ACFF" : "transparent"
                        
                        Text {
                            text: title
                            color: "white"
                            font.pixelSize: 16
                            font.bold: true
                            anchors {
                                left: parent.left
                                right: expandButton.left
                                verticalCenter: parent.verticalCenter
                                margins: 10
                            }
                            wrapMode: Text.WordWrap
                        }
                        
                        Button {
                            id: expandButton
                            width: 30
                            height: 30
                            text: expanded ? "▲" : "▼"
                            anchors {
                                right: parent.right
                                verticalCenter: parent.verticalCenter
                                margins: 10
                            }
                            onClicked: stepsModel.setProperty(index, "expanded", !expanded)
                        }
                    }
                    
                    // Content loader that handles different step content
                    Loader {
                        id: contentLoader
                        width: parent.width - 20
                        anchors {
                            left: parent.left
                            right: parent.right
                            top: stepHeader.bottom
                            margins: 10
                        }
                        active: expanded
                        
                        sourceComponent: {
                            if (!expanded) return undefined;
                            return stepComponent;
                        }
                        
                        Component {
                            id: stepComponent
                            Item {
                                width: parent.width
                                height: childrenRect.height
                                
                                // Dynamic content based on step number
                                Loader {
                                    width: parent.width
                                    sourceComponent: {
                                        switch(stepNumber) {
                                            case 1: return step1Component;
                                            case 2: return step2Component;
                                            case 3: return step3Component;
                                            case 4: return step4Component;
                                            case 5: return step5Component;
                                            default: return null;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // Animation for smooth expansion/collapse
                    Behavior on height {
                        NumberAnimation { duration: 200 }
                    }
                }
            }
        }
    }
    
    // Step 1 Component
    Component {
        id: step1Component
        Column {
            width: parent.width
            spacing: 10
            
            Text {
                text: "Select your cloud provider"
                font.bold: true
                width: parent.width
                color: "white"
            }
            
            ComboBox {
                id: cloudCombo
                width: parent.width
                model: ["AWS", "GCP", "Azure"]
            }
            
            Text {
                text: "Configure your cloud provider credentials locally"
                font.bold: true
                width: parent.width
                color: "white"
            }

            Loader {
                id: providerLoader
                width: parent.width
                active: true
                sourceComponent: (cloudCombo.currentIndex === 0 ? awsComponent :
                                cloudCombo.currentIndex === 1 ? gcpComponent :
                                cloudCombo.currentIndex === 2 ? azureComponent : null)
                height: item ? item.implicitHeight : 0
            }

            
            Button {
                text: "Save Configuration"
                onClicked: console.log("Cloud provider configured")
            }
        }
    }
    
    // AWS Component
    Component {
        id: awsComponent
        Item {
            width: parent.width
            Column {
                spacing: 5
                
                Text { text: "AWS Access Key"; color: "white" }
                TextField { width: parent.width; placeholderText: "Enter AWS Key" }
            }
        }
    }

    // GCP Component
    Component {
        id: gcpComponent
        Item {
            width: parent.width
            Column {
                spacing: 5
                Text { text: "GCP Project ID"; color: "white" }
                TextField { width: parent.width; placeholderText: "Enter Project ID" }
            }
        }
    }

    // Azure Component
    Component {
        id: azureComponent
        Item {
            width: parent.width
            Column {
                spacing: 5
                Text { text: "Azure Subscription ID"; color: "white" }
                TextField { width: parent.width; placeholderText: "Enter Subscription ID" }
            }
        }
    }

    // Step 2 Component
    Component {
        id: step2Component
        Column {
            width: parent.width
            spacing: 10
            
            Text {
                text: "Network Configuration"
                font.bold: true
                width: parent.width
            }
            
            TextField {
                width: parent.width
                placeholderText: "VPC ID"
            }
            
            TextField {
                width: parent.width
                placeholderText: "Subnet ID"
            }
            
            CheckBox {
                text: "Enable public IP"
                checked: true
            }
        }
    }
    
    // Step 3 Component
    Component {
        id: step3Component
        Column {
            width: parent.width
            spacing: 10
            
            Text {
                text: "Security Settings"
                font.bold: true
                width: parent.width
            }
            
            ComboBox {
                width: parent.width
                model: ["Standard", "High", "Maximum"]
                currentIndex: 0
                onCurrentTextChanged: console.log("Security level set to: " + currentText)
            }
            
            TextArea {
                width: parent.width
                height: 100
                placeholderText: "Additional security notes..."
            }
        }
    }
    
    // Step 4 Component
    Component {
        id: step4Component
        Column {
            width: parent.width
            spacing: 10
            
            Text {
                text: "Resource Allocation"
                font.bold: true
                width: parent.width
            }
            
            Row {
                width: parent.width
                spacing: 10
                
                Text { text: "CPU Cores:"; width: 100 }
                Slider {
                    id: cpuSlider
                    width: parent.width - 150
                    from: 1
                    to: 16
                    stepSize: 1
                    value: 4
                }
                Text { text: Math.round(cpuSlider.value) }
            }
            
            Row {
                width: parent.width
                spacing: 10
                
                Text { text: "Memory (GB):"; width: 100 }
                Slider {
                    id: memSlider
                    width: parent.width - 150
                    from: 2
                    to: 64
                    stepSize: 2
                    value: 8
                }
                Text { text: Math.round(memSlider.value) }
            }
        }
    }
    
    // Step 5 Component
    Component {
        id: step5Component
        Column {
            width: parent.width
            spacing: 15
            
            Text {
                text: "Review Your Configuration"
                font.bold: true
                font.pixelSize: 16
                width: parent.width
            }
            
            Text {
                text: "Please review all your settings before proceeding."
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            Button {
                text: "Complete Setup"
                width: parent.width
                height: 40
                onClicked: console.log("Cloud setup completed!")
            }
        }
    }
    
    Component.onCompleted: {
        console.log("DIYScreen loaded")
    }
}
