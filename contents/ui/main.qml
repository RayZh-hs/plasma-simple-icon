import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components 3.0 as PC3
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root
    
    // Defines that this widget has no background/frame
    Plasmoid.backgroundHints: Plasmoid.NoBackground

    // Panel widgets use "compactRepresentation" by default
    compactRepresentation: RowLayout {
        spacing: Kirigami.Units.smallSpacing
        
        // Handling the "Text Before Icon" logic
        // We set layoutDirection based on the config. 
        layoutDirection: Plasmoid.configuration.textBeforeIcon ? Qt.RightToLeft : Qt.LeftToRight

        Kirigami.Icon {
            source: Plasmoid.configuration.iconName || "unknown"
            
            // Standard logic to fill the panel height (vertical panel) or width (horizontal)
            Layout.fillHeight: true
            Layout.preferredWidth: height
            
            // Keeps the icon aspect ratio correct
            Layout.alignment: Qt.AlignVCenter
        }

        PC3.Label {
            text: Plasmoid.configuration.textLabel
            visible: text !== ""
            Layout.alignment: Qt.AlignVCenter
            
            // Prevents text from pushing the icon out of view if panel is small
            Layout.maximumWidth: 200 
            elide: Text.ElideRight
        }
    }
    
    // If the user drags this to the Desktop (not panel), it uses fullRepresentation.
    // We can just reuse the compact view for simplicity.
    fullRepresentation: compactRepresentation
}