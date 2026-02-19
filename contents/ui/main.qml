import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

Item {
    // Defines that this widget has no background/frame, so it won't highlight on hover
    Plasmoid.backgroundHints: Plasmoid.NoBackground
    Plasmoid.preferredRepresentation: fullRepresentation

    RowLayout {
        id: fullRepresentation
        anchors.fill: parent
        spacing: 4 
        
        // Flip layout if "Text Before Icon" is selected
        layoutDirection: Plasmoid.configuration.textBeforeIcon ? Qt.RightToLeft : Qt.LeftToRight

        // The Icon (Using Kirigami for Plasma 6 best practices)
        Kirigami.Icon {
            source: Plasmoid.configuration.iconName
            
            Layout.preferredWidth: parent.height
            Layout.preferredHeight: parent.height
            Layout.alignment: Qt.AlignVCenter
            
            // Ensures the icon scales smoothly within the panel
            isMask: false 
        }

        // The Text
        PlasmaComponents.Label {
            text: Plasmoid.configuration.textLabel
            visible: text !== ""
            Layout.alignment: Qt.AlignVCenter
        }
    }
}