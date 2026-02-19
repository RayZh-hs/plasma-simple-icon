import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    
    TextField {
        id: iconNameField
        Kirigami.FormData.label: "Icon Name:"
        placeholderText: "e.g., firefox, start-here-kde"
        text: plasmoid.configuration.iconName
        onTextChanged: plasmoid.configuration.iconName = text
    }

    TextField {
        id: labelField
        Kirigami.FormData.label: "Text Label:"
        placeholderText: "Optional text..."
        text: plasmoid.configuration.textLabel
        onTextChanged: plasmoid.configuration.textLabel = text
    }

    CheckBox {
        id: positionCheck
        Kirigami.FormData.label: "Layout:"
        text: "Place text before icon"
        checked: plasmoid.configuration.textBeforeIcon
        onCheckedChanged: plasmoid.configuration.textBeforeIcon = checked
    }
}