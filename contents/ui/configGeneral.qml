import QtQuick
import QtQuick.Layouts
import QtQuick.Dialogs
import QtCore

import org.kde.kcmutils as KCM
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents3

KCM.SimpleKCM {
    id: page

    property alias cfg_volume: volumeSlider.value
    property alias cfg_mikuChance: mikuChanceSlider.value
    property alias cfg_mikuVolume: mikuVolumeSlider.value
    property alias cfg_engineerVolume: engineerVolumeSlider.value
    property alias cfg_mikuSound: mikuSoundPath.text
    property alias cfg_engineerSound: engineerSoundPath.text

    readonly property url audioFolder: {
        const musicFolder = StandardPaths.writableLocation(StandardPaths.MusicLocation)
        return musicFolder.toString().length > 0
            ? musicFolder
            : StandardPaths.writableLocation(StandardPaths.HomeLocation)
    }

    Kirigami.FormLayout {
        RowLayout {
            Kirigami.FormData.label: i18n("Master volume:")

            PlasmaComponents3.Slider {
                id: volumeSlider
                Layout.fillWidth: true
                from: 0
                to: 100
                stepSize: 1
            }

            PlasmaComponents3.Label {
                text: Math.round(volumeSlider.value) + "%"
                Layout.minimumWidth: Kirigami.Units.gridUnit * 3
                horizontalAlignment: Text.AlignRight
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Miku chance:")

            PlasmaComponents3.Slider {
                id: mikuChanceSlider
                Layout.fillWidth: true
                from: 0
                to: 1
                stepSize: 0.05
            }

            PlasmaComponents3.Label {
                text: Math.round(mikuChanceSlider.value * 100) + "%"
                Layout.minimumWidth: Kirigami.Units.gridUnit * 3
                horizontalAlignment: Text.AlignRight
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Miku volume:")

            PlasmaComponents3.Slider {
                id: mikuVolumeSlider
                Layout.fillWidth: true
                from: 0
                to: 100
                stepSize: 1
            }

            PlasmaComponents3.Label {
                text: Math.round(mikuVolumeSlider.value) + "%"
                Layout.minimumWidth: Kirigami.Units.gridUnit * 3
                horizontalAlignment: Text.AlignRight
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Engineer volume:")

            PlasmaComponents3.Slider {
                id: engineerVolumeSlider
                Layout.fillWidth: true
                from: 0
                to: 100
                stepSize: 1
            }

            PlasmaComponents3.Label {
                text: Math.round(engineerVolumeSlider.value) + "%"
                Layout.minimumWidth: Kirigami.Units.gridUnit * 3
                horizontalAlignment: Text.AlignRight
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Miku audio:")

            PlasmaComponents3.TextField {
                id: mikuSoundPath
                Layout.fillWidth: true
                readOnly: true
                placeholderText: i18n("Bundled miku-fixed.wav")
            }

            PlasmaComponents3.Button {
                text: i18n("Browse…")
                icon.name: "document-open"
                onClicked: mikuDialog.open()
            }

            PlasmaComponents3.Button {
                text: i18n("Reset")
                enabled: mikuSoundPath.text.length > 0
                onClicked: mikuSoundPath.text = ""
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Engineer audio:")

            PlasmaComponents3.TextField {
                id: engineerSoundPath
                Layout.fillWidth: true
                readOnly: true
                placeholderText: i18n("Bundled engineer.wav")
            }

            PlasmaComponents3.Button {
                text: i18n("Browse…")
                icon.name: "document-open"
                onClicked: engineerDialog.open()
            }

            PlasmaComponents3.Button {
                text: i18n("Reset")
                enabled: engineerSoundPath.text.length > 0
                onClicked: engineerSoundPath.text = ""
            }
        }
    }

    FileDialog {
        id: mikuDialog
        title: i18n("Choose Miku audio")
        currentFolder: page.audioFolder
        nameFilters: [i18n("Audio files (*.wav *.ogg *.mp3 *.flac *.m4a)")]
        onAccepted: mikuSoundPath.text = selectedFile.toString()
    }

    FileDialog {
        id: engineerDialog
        title: i18n("Choose Engineer audio")
        currentFolder: page.audioFolder
        nameFilters: [i18n("Audio files (*.wav *.ogg *.mp3 *.flac *.m4a)")]
        onAccepted: engineerSoundPath.text = selectedFile.toString()
    }
}
