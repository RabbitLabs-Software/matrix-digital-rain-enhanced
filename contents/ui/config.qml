import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15 as QQC2
import QtQuick.Layouts 1.15
import org.kde.kirigami 2.19 as Kirigami
import org.kde.kquickcontrols 2.0 as KQuickControls

Item {
    id: root
    property var configDialog: null
    property var wallpaperConfiguration: null
    width: 600
    height: 650

    // Provide a themed background so it doesn't render as solid white when tested via raw qml-qt6
    Rectangle {
        anchors.fill: parent
        color: Kirigami.Theme.backgroundColor
        z: -1
    }

    // Define all config properties on the root item so KCM can bind them!
    property int cfg_numColumns: 80
    property int cfg_scalingMode: 1
    property int cfg_characterSize: 8
    property double cfg_animationSpeed: 1.0
    property double cfg_fallSpeed: 0.3
    property double cfg_cycleSpeed: 0.03
    property double cfg_raindropLength: 0.75
    property double cfg_slant: 0.0
    property double cfg_bloomSize: 0.4
    property double cfg_bloomStrength: 0.7
    property color cfg_cursorColor: "#c1ff75"
    property color cfg_backgroundColor: "#000000"
    property color cfg_glintColor: "#c1ff75"
    property double cfg_trailBrightness: 1.0
    property double cfg_glintIntensity: 0.35
    property double cfg_cursorIntensity: 0.7

    // Performance and power management
    property int cfg_animationFrequency: 30
    property int cfg_powerSaveFrequency: 10
    property bool cfg_powerSaveEnabled: true
    property bool cfg_autoPowerSwitch: true

    readonly property var frequencyValues: [10, 15, 20, 30, 45, 60, 0]
    readonly property var frequencyLabels: [
        translate("10 Hz - Maximum Power Saving"),
        translate("15 Hz - Power Saving"),
        translate("20 Hz - Balanced"),
        translate("30 Hz - Recommended"),
        translate("45 Hz - High Smoothness"),
        translate("60 Hz - Maximum Smoothness"),
        translate("Unlimited")
    ]



    // Helper for standalone translation fallback
    function translate(x) { return typeof i18n !== "undefined" ? i18n(x) : x; }

    // Rabbit Labs - Appearance Presets
    readonly property var classicPreset: ({
        numColumns: 80,
        scalingMode: 1,
        characterSize: 8,
        animationSpeed: 1.0,
        fallSpeed: 0.3,
        cycleSpeed: 0.03,
        raindropLength: 0.75,
        slant: 0.0,
        bloomSize: 0.4,
        bloomStrength: 0.7,
        cursorColor: "#c1ff75",
        backgroundColor: "#000000",
        glintColor: "#c1ff75",
        trailBrightness: 1.0,
        glintIntensity: 0.35,
        cursorIntensity: 0.7
    })

    readonly property var appearancePresets: [
        classicPreset,

        Object.assign({}, classicPreset, {
            characterSize: 8,
            animationSpeed: 0.7986328125000001,
            fallSpeed: 0.20097515737410054,
            cycleSpeed: 0.2463607239208633,
            raindropLength: 2.1992721447841728,
            slant: 7.086892985611513,
            bloomSize: 0.29237859712230213,
            bloomStrength: 1.0,
            cursorColor: "#6f6f6e",
            glintColor: "#c2c3c1",
            trailBrightness: 1.308333801708633,
            glintIntensity: 0.3938567895683453,
            cursorIntensity: 4.643941097122302
        }),

        Object.assign({}, classicPreset, {
            characterSize: 8,
            cursorColor: "#ff00b3",
            glintColor: "#00e5ff",
            bloomSize: 0.35,
            bloomStrength: 0.85
        }),

        Object.assign({}, classicPreset, {
            characterSize: 8,
            cursorColor: "#dd0000",
            glintColor: "#ffdd00",
            bloomSize: 0.3,
            bloomStrength: 0.8
        }),

        Object.assign({}, classicPreset, {
            characterSize: 8,
            animationSpeed: 0.8,
            fallSpeed: 0.2,
            raindropLength: 1.5,
            cursorColor: "#333333",
            backgroundColor: "#ffffff",
            glintColor: "#000000",
            bloomSize: 0.0,
            bloomStrength: 0.0,
            cursorIntensity: 0.0,
            glintIntensity: 0.0
        })
,

        Object.assign({}, classicPreset, {
            characterSize: 8,
            animationSpeed: 0.8,
            fallSpeed: 0.2,
            cycleSpeed: 0.03,
            raindropLength: 1.5,
            slant: 0.0,
            trailBrightness: 1.0,
            cursorColor: "#450000",
            backgroundColor: "#ffffff",
            glintColor: "#8a0303",
            bloomSize: 1.0,
            bloomStrength: 1.0,
            cursorIntensity: 5.0,
            glintIntensity: 0.0
        })
    ]

    readonly property var appearanceNames: [
        translate("Classic Matrix"),
        translate("Silver Rain Matrix"),
        translate("Cyberpunk Matrix"),
        translate("Burning Matrix"),
        translate("White Rabbit Edition"),
        translate("Horror Matrix"),
        translate("Custom")
    ]

    function applyAppearancePreset(index) {
        if (index < 0 || index >= appearancePresets.length)
            return

        const preset = appearancePresets[index]

        for (const key of Object.keys(preset))
            root["cfg_" + key] = preset[key]
    }

    function detectAppearancePreset() {
        for (let i = 0; i < appearancePresets.length; i++) {
            const preset = appearancePresets[i]

            if (Qt.colorEqual(root.cfg_cursorColor, preset.cursorColor)
                && Qt.colorEqual(root.cfg_backgroundColor, preset.backgroundColor)
                && Qt.colorEqual(root.cfg_glintColor, preset.glintColor))
                return i
        }

        return appearancePresets.length
    }

    property bool manualCustom: false

    readonly property bool customAppearance:
        manualCustom || detectedAppearancePreset === appearancePresets.length

    readonly property int detectedAppearancePreset:
        detectAppearancePreset()

    function resetToDefaults() {
        cfg_numColumns = 80
        cfg_scalingMode = 1
        cfg_characterSize = 8
        cfg_animationSpeed = 1.0
        cfg_fallSpeed = 0.3
        cfg_cycleSpeed = 0.03
        cfg_raindropLength = 0.75
        cfg_slant = 0.0
        cfg_bloomSize = 0.4
        cfg_bloomStrength = 0.7
        cfg_cursorColor = "#c1ff75"
        cfg_backgroundColor = "#000000"
        cfg_glintColor = "#c1ff75"
        cfg_trailBrightness = 1.0
        cfg_glintIntensity = 0.35
        cfg_cursorIntensity = 0.7
        cfg_animationFrequency = 30
        cfg_powerSaveFrequency = 10
        cfg_powerSaveEnabled = true
        cfg_autoPowerSwitch = true


    }

    QQC2.ScrollView {
        id: scrollView
        anchors.fill: parent
        contentWidth: availableWidth

        ColumnLayout {
            width: scrollView.availableWidth - 10
            spacing: Kirigami.Units.largeSpacing

            Kirigami.FormLayout {
                Layout.fillWidth: true
                wideMode: true

                // Rabbit Labs - Appearance Presets
                Kirigami.Separator {
                    Kirigami.FormData.label: translate("Appearance Presets")
                    Layout.fillWidth: true
                }

                QQC2.ComboBox {
                    Kirigami.FormData.label: translate("Appearance:")
                    model: root.appearanceNames
                    currentIndex: root.customAppearance
                        ? root.appearancePresets.length
                        : root.detectedAppearancePreset

                    onActivated: {
                        const selected = currentIndex
                        if (selected === root.appearancePresets.length) {
                            root.manualCustom = true
                        } else {
                            root.manualCustom = true
                            root.applyAppearancePreset(selected)
                            root.manualCustom = false
                        }
                    }
                    Layout.fillWidth: true
                }

                QQC2.Label {
                    text: translate("Appearance presets do not affect performance or power-saving settings.")
                    wrapMode: Text.Wrap
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    Layout.preferredWidth: 250
                    opacity: 0.75
                }

                KQuickControls.ColorButton {
                    visible: root.customAppearance
                    Kirigami.FormData.label: translate("Cursor/Tracer Color:")
                    color: root.cfg_cursorColor
                    onColorChanged: root.cfg_cursorColor = color
                }

                KQuickControls.ColorButton {
                    visible: root.customAppearance
                    Kirigami.FormData.label: translate("Background Color:")
                    color: root.cfg_backgroundColor
                    onColorChanged: root.cfg_backgroundColor = color
                }

                KQuickControls.ColorButton {
                    visible: root.customAppearance
                    Kirigami.FormData.label: translate("Glint Highlight Color:")
                    color: root.cfg_glintColor
                    onColorChanged: root.cfg_glintColor = color
                }

                // Category: Simulation & Grid
                Kirigami.Separator {
                    Kirigami.FormData.label: translate("Simulation & Effects")
                    Layout.fillWidth: true
                }

                QQC2.ComboBox {
                    id: scalingModeCombo
                    Kirigami.FormData.label: translate("Column Scaling Mode:")
                    model: ["Fixed Number of Columns", "Fixed Character Size (Auto-fill)"]
                    currentIndex: Math.max(0, root.cfg_scalingMode)
                    onActivated: root.cfg_scalingMode = currentIndex
                }

                QQC2.SpinBox {
                    Kirigami.FormData.label: translate("Number of Columns:")
                    from: 10
                    to: 500
                    value: root.cfg_numColumns
                    editable: true
                    onValueChanged: root.cfg_numColumns = value
                    visible: root.cfg_scalingMode === 0
                }

                QQC2.SpinBox {
                    Kirigami.FormData.label: translate("Character Size (px):")
                    from: 8
                    to: 256
                    value: root.cfg_characterSize
                    editable: true
                    onValueChanged: root.cfg_characterSize = value
                    visible: root.cfg_scalingMode === 1
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Animation Speed:")
                    QQC2.Slider {
                        id: animSpeedSlider
                        from: 0.1
                        to: 5.0
                        value: root.cfg_animationSpeed
                        onMoved: root.cfg_animationSpeed = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: animSpeedSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Fall Speed:")
                    QQC2.Slider {
                        id: fallSpeedSlider
                        from: -2.0
                        to: 5.0
                        value: root.cfg_fallSpeed
                        onMoved: root.cfg_fallSpeed = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: fallSpeedSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Glyph Cycle Speed:")
                    QQC2.Slider {
                        id: cycleSpeedSlider
                        from: 0.0
                        to: 1.0
                        value: root.cfg_cycleSpeed
                        onMoved: root.cfg_cycleSpeed = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: cycleSpeedSlider.value.toFixed(3)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Raindrop Length:")
                    QQC2.Slider {
                        id: raindropLengthSlider
                        from: 0.1
                        to: 5.0
                        value: root.cfg_raindropLength
                        onMoved: root.cfg_raindropLength = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: raindropLengthSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Rain Slant (Angle):")
                    QQC2.Slider {
                        id: slantSlider
                        from: -90.0
                        to: 90.0
                        value: root.cfg_slant
                        onMoved: root.cfg_slant = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: slantSlider.value.toFixed(1) + "°"
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Trail Brightness:")
                    QQC2.Slider {
                        id: trailBrightnessSlider
                        from: 0.5
                        to: 3.0
                        value: root.cfg_trailBrightness
                        onMoved: root.cfg_trailBrightness = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: trailBrightnessSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Bloom Size:")
                    QQC2.Slider {
                        id: bloomSizeSlider
                        from: 0.0
                        to: 1.0
                        value: root.cfg_bloomSize
                        onMoved: root.cfg_bloomSize = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: bloomSizeSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Bloom Strength:")
                    QQC2.Slider {
                        id: bloomStrengthSlider
                        from: 0.0
                        to: 1.0
                        value: root.cfg_bloomStrength
                        onMoved: root.cfg_bloomStrength = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: bloomStrengthSlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Lead Glyph Glow:")
                    QQC2.Slider {
                        id: cursorIntensitySlider
                        from: 0.0
                        to: 5.0
                        value: root.cfg_cursorIntensity
                        onMoved: root.cfg_cursorIntensity = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: cursorIntensitySlider.value.toFixed(1)
                        Layout.preferredWidth: 40
                    }
                }

                RowLayout {
                    Kirigami.FormData.label: translate("Trail Sparkle Intensity:")
                    QQC2.Slider {
                        id: glintIntensitySlider
                        from: 0.0
                        to: 2.0
                        value: root.cfg_glintIntensity
                        onMoved: root.cfg_glintIntensity = value
                        Layout.fillWidth: true
                    }
                    QQC2.Label {
                        text: glintIntensitySlider.value.toFixed(2)
                        Layout.preferredWidth: 40
                    }
                }

                // Category: Performance & Power
                Kirigami.Separator {
                    Kirigami.FormData.label: translate("Performance & Power")
                    Layout.fillWidth: true
                }

                QQC2.ComboBox {
                    Kirigami.FormData.label: translate("Animation Frequency:")
                    model: manualSaving ? root.frequencyLabels.slice(0, 6) : root.frequencyLabels

                    readonly property bool manualSaving:
                        root.cfg_powerSaveEnabled && !root.cfg_autoPowerSwitch

                    currentIndex: root.frequencyValues.indexOf(
                        manualSaving ? (root.cfg_powerSaveFrequency === 0 ? 10 : root.cfg_powerSaveFrequency)
                                     : root.cfg_animationFrequency
                    )

                    onActivated: {
                        if (manualSaving)
                            root.cfg_powerSaveFrequency = root.frequencyValues[currentIndex]
                        else
                            root.cfg_animationFrequency = root.frequencyValues[currentIndex]
                    }

                    Layout.fillWidth: true
                }

                QQC2.Label {
                    text: translate("Higher frequencies may increase power consumption, temperature and fan noise. Recommended: 30 Hz.")
                    wrapMode: Text.Wrap
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    Layout.preferredWidth: 250
                    opacity: 0.75
                }

                QQC2.CheckBox {
                    text: translate("Enable Power Saving Mode")
                    checked: root.cfg_powerSaveEnabled
                    onToggled: root.cfg_powerSaveEnabled = checked
                }

                QQC2.CheckBox {
                    text: translate("Automatically switch between AC and battery power")
                    checked: root.cfg_autoPowerSwitch
                    visible: root.cfg_powerSaveEnabled
                    onToggled: root.cfg_autoPowerSwitch = checked
                }

                QQC2.ComboBox {
                    Kirigami.FormData.label: translate("Power Saving Frequency:")
                    model: root.frequencyLabels.slice(0, 6)
                    currentIndex: root.frequencyValues.indexOf(root.cfg_powerSaveFrequency === 0 ? 10 : root.cfg_powerSaveFrequency)
                    onActivated: root.cfg_powerSaveFrequency = root.frequencyValues[currentIndex]
                    visible: root.cfg_powerSaveEnabled && root.cfg_autoPowerSwitch
                    Layout.fillWidth: true
                }

                QQC2.Label {
                    text: translate("Lower frequencies reduce animation smoothness but may extend battery life. Recommended: 10 Hz.")
                    visible: root.cfg_powerSaveEnabled && root.cfg_autoPowerSwitch
                    wrapMode: Text.Wrap
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    Layout.preferredWidth: 250
                    opacity: 0.75
                }

                // Category: Mode & Advanced
                Kirigami.Separator {
                    Kirigami.FormData.label: translate("Special Modes & Advanced")
                    Layout.fillWidth: true
                }





                RowLayout {
                    Kirigami.FormData.label: translate("Actions:")
                    Layout.fillWidth: true

                    QQC2.Button {
                        text: translate("Reset to Defaults")
                        icon.name: "edit-undo"
                        onClicked: {
                            root.resetToDefaults()
                        }
                    }

                    QQC2.Button {
                        text: translate("Launch Fullscreen Preview")
                        icon.name: "media-playback-start"
                        onClicked: {
                            testWindowComponent.createObject(root)
                        }
                    }
                }
            }
        }
    }

    Component {
        id: testWindowComponent
        Window {
            id: testWin
            visible: true
            visibility: Window.FullScreen
            color: "black"
            onClosing: testWin.destroy()

            // Proxy the config settings for main.qml.
            // We define the properties directly on testWin because QML does not allow declaring new properties on inline objects.
            property int numColumns: root.cfg_numColumns
            property int scalingMode: root.cfg_scalingMode
            property int characterSize: root.cfg_characterSize
            property real animationSpeed: root.cfg_animationSpeed
            property real fallSpeed: root.cfg_fallSpeed
            property real cycleSpeed: root.cfg_cycleSpeed
            property real raindropLength: root.cfg_raindropLength
            property real slant: root.cfg_slant
            property real bloomSize: root.cfg_bloomSize
            property real bloomStrength: root.cfg_bloomStrength
            property color cursorColor: root.cfg_cursorColor
            property color backgroundColor: root.cfg_backgroundColor
            property color glintColor: root.cfg_glintColor
            property real trailBrightness: root.cfg_trailBrightness
            property real glintIntensity: root.cfg_glintIntensity
            property real cursorIntensity: root.cfg_cursorIntensity
            property int animationFrequency: root.cfg_animationFrequency
            property int powerSaveFrequency: root.cfg_powerSaveFrequency
            property bool powerSaveEnabled: root.cfg_powerSaveEnabled
            property bool autoPowerSwitch: root.cfg_autoPowerSwitch




            property var wallpaper: ({
                configuration: testWin
            })

            Loader {
                anchors.fill: parent
                source: "main.qml"
                onLoaded: item.testProxyConfig = wallpaper.configuration
            }

            // Close on click or key press
            MouseArea {
                anchors.fill: parent
                onClicked: testWin.close()
            }
            Item {
                focus: true
                anchors.fill: parent
                Keys.onPressed: testWin.close()
            }
        }
    }
}
