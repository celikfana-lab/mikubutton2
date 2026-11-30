# Miku Button (KDE Plasma 6)

A tiny Plasma 6 widget that does exactly one thing: when you click it, it
randomly plays either a fast Miku animation or the Engineer, with sound, then
goes back to the idle Miku picture.

This is a port of the original Plasma 5 widget:
<https://github.com/celikfana-lab/miku-button>

## Requirements

- KDE Plasma 6 (tested on Plasma 6.4.5 / Qt 6.9)
- `kpackagetool6`
- Qt 6 Multimedia QML modules

## Install

```bash
./install.sh
```

Then add **Miku Button** from *Add Widgets…* on your desktop or panel.

To update an already installed copy:

```bash
kpackagetool6 -t Plasma/Applet -u .
```

To remove it:

```bash
kpackagetool6 -t Plasma/Applet -r miku-button
```

You may need to restart Plasma Shell (or log out and back in) before a
freshly installed widget shows up:

```bash
systemctl --user restart plasma-plasmashell.service
```

## Run it without installing

```bash
plasmawindowed miku-button
```

(`plasmawindowed` needs the package installed first.)

## Configuration

Right-click the widget → **Configure Miku Button…**

- master volume
- chance of getting Miku instead of the Engineer
- separate Miku / Engineer volume
- optional custom audio files (WAV, OGG, MP3, FLAC, M4A)

Leave an audio field empty to use the bundled sound.

## Development

The useful bits:

```text
metadata.json
contents/
├── config/
│   ├── config.qml
│   └── main.xml
├── images/
├── sounds/
└── ui/
    ├── configGeneral.qml
    └── main.qml
```

The widget runs on Qt 6 `MediaPlayer` + `AudioOutput`; volume lives on the
`AudioOutput`, not on `MediaPlayer` like it did in Qt 5.

## License

GPL-3.0-only. See [LICENSE](LICENSE).

Original Plasma 5 widget by celikfana-lab. Do whatever you want with it, but
don't find Miku cute.
