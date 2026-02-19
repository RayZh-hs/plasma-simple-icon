import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    
    // Automatic binding to KCFG entries via "cfg_" prefix
    property alias cfg_iconName: iconNameField.text
    property alias cfg_textLabel: labelField.text
    property alias cfg_textBeforeIcon: positionCheck.checked

    TextField {
        id: iconNameField
        Kirigami.FormData.label: "Icon Name:"
        placeholderText: "e.g., firefox, start-here-kde"
    }

    TextField {
        id: labelField
        Kirigami.FormData.label: "Text Label:"
        placeholderText: "Optional text..."
    }

    CheckBox {
        id: positionCheck
        Kirigami.FormData.label: "Layout:"
        text: "Place text before icon"
    }
}