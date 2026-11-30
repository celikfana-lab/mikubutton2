import QtQuick
import QtMultimedia

import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    width: 128
    height: 128

    preferredRepresentation: fullRepresentation
    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    Plasmoid.title: i18n("Miku Button")
    toolTipMainText: i18n("Miku Button")
    toolTipSubText: i18n("Click for chaos")

    readonly property url idleImage: Qt.resolvedUrl("../images/miku.png")
    readonly property url mikuImage: Qt.resolvedUrl("../images/4051639.gif")
    readonly property url engineerImage: Qt.resolvedUrl("../images/engineer-tf2.gif")

    readonly property url mikuSound: configuredSound(
        Plasmoid.configuration.mikuSound,
        Qt.resolvedUrl("../sounds/miku-fixed.wav"))
    readonly property url engineerSound: configuredSound(
        Plasmoid.configuration.engineerSound,
        Qt.resolvedUrl("../sounds/engineer.wav"))

    readonly property real masterVolume: normalizedVolume(Plasmoid.configuration.volume)
    readonly property real mikuVolume: normalizedVolume(Plasmoid.configuration.mikuVolume)
    readonly property real engineerVolume: normalizedVolume(Plasmoid.configuration.engineerVolume)
    readonly property real mikuChance: normalizedChance(Plasmoid.configuration.mikuChance)

    function configuredSound(value, fallback) {
        return value && value.length > 0 ? value : fallback
    }

    function normalizedVolume(value) {
        const safeValue = (value === undefined || value === null) ? 100 : value
        return Math.max(0, Math.min(1, safeValue / 100))
    }

    function normalizedChance(value) {
        const safeValue = (value === undefined || value === null) ? 0.5 : value
        return Math.max(0, Math.min(1, safeValue))
    }

    fullRepresentation: Item {
        id: representation

        property bool isPlaying: false
        property bool playbackStarted: false

        function resetToIdle() {
            isPlaying = false
            playbackStarted = false
            player.stop()
            player.source = ""
            display.speed = 1
            display.source = root.idleImage
            display.playing = true
        }

        function trigger() {
            if (isPlaying) {
                return
            }

            const useMiku = Math.random() < root.mikuChance

            isPlaying = true
            playbackStarted = false

            player.stop()
            player.source = ""

            if (useMiku) {
                display.speed = 4
                display.source = root.mikuImage
                audioOutput.volume = root.masterVolume * root.mikuVolume
                player.source = root.mikuSound
            } else {
                display.speed = 1
                display.source = root.engineerImage
                audioOutput.volume = root.masterVolume * root.engineerVolume
                player.source = root.engineerSound
            }

            display.playing = true
            player.play()
        }

        AnimatedImage {
            id: display
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            smooth: true
            playing: true
            source: root.idleImage
        }

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            Accessible.name: i18n("Miku Button")
            Accessible.description: i18n("Play a random Miku or Engineer animation and sound")
            Accessible.role: Accessible.Button
            onClicked: trigger()
            Accessible.onPressAction: trigger()
        }

        MediaPlayer {
            id: player

            audioOutput: AudioOutput {
                id: audioOutput
                volume: 0
            }

            onPlaybackStateChanged: {
                if (playbackState === MediaPlayer.PlayingState) {
                    representation.playbackStarted = true
                } else if (playbackState === MediaPlayer.StoppedState
                           && representation.playbackStarted
                           && representation.isPlaying) {
                    representation.resetToIdle()
                }
            }

            onErrorOccurred: function(error, errorString) {
                if (representation.isPlaying) {
                    console.warn("Miku Button audio error:", errorString)
                    representation.resetToIdle()
                }
            }

            onMediaStatusChanged: {
                if (mediaStatus === MediaPlayer.EndOfMedia) {
                    representation.resetToIdle()
                } else if (mediaStatus === MediaPlayer.InvalidMedia && representation.isPlaying) {
                    console.warn("Miku Button: could not play", source)
                    representation.resetToIdle()
                }
            }
        }
    }
}
