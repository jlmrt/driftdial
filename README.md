# DriftDial

Listen to [SomaFM](https://somafm.com/) from the [Omarchy](https://omarchy.org/) bar. Search stations, star your favorites, copy the current track title, and switch audio outputs without leaving the player.

<img src="preview.png" width="300" alt="DriftDial showing Bossa Beyond, playback and volume controls, the SomaFM donation link, and popular stations">

DriftDial is an independent player based on [SomaFM Bar by ltillegal](https://github.com/ltillegal/somafm-bar). SomaFM is listener-supported. [Donate directly to SomaFM](https://somafm.com/support/) here or choose **Donate to SomaFM** in the player.

## Install

You need the Omarchy shell with plugin support, PipeWire with PulseAudio compatibility, and the following Arch packages.

```bash
sudo pacman -S --needed mpv curl jq socat libpulse wl-clipboard
omarchy plugin add https://github.com/jlmrt/driftdial.git --enable
```

Open the music note in the bar. Press **Play** to listen to Bossa Beyond, or choose a station to start it immediately. DriftDial remembers the last station, volume, and output.

| Action | Control |
| --- | --- |
| Open or close the player | Left-click the note |
| Play or pause | Middle-click the note |
| Stop | Right-click the note |
| Change volume in 5% steps | Scroll over the note |
| Find a station | Search by name or description |
| Add or remove a favorite | Click the star beside a station |
| Copy the track title | Click the copy icon beside the title |

To open the player from a key binding, use `omarchy-shell shell toggle jlmrt.driftdial`. To update, run `omarchy plugin update jlmrt.driftdial`. Stop playback before removing the plugin with `omarchy plugin remove jlmrt.driftdial`.

## Playback and settings

Run these commands from the plugin directory, normally `~/.config/omarchy/plugins/jlmrt.driftdial`.

```bash
./player stations
./player fav-list
./player switch "Groove Salad" "https://api.somafm.com/groovesalad256.pls"
./player pause
./player play
./player volume 40
./player outputs
./player output        # return to the system default
./player status
./player stop
```

The initial station comes from [config.json](config.json). Choosing a station saves an override in `$XDG_DATA_HOME/driftdial/` (normally `~/.local/share/driftdial/`). This directory also holds favorites, preferences, and the station cache. The mpv socket, process state, and logs live in `$XDG_RUNTIME_DIR/driftdial/`.

### AirPlay 2

For an AirPlay 2 receiver, install a compatible `cliairplay` sender separately. It needs permission to bind the PTP ports. Python 3 lets the bridge read the receiver's features. Add your own receiver to `~/.local/share/driftdial/airplay.json` or the equivalent XDG data directory.

```json
{
  "targets": [
    {
      "id": "airplay2.LivingRoom",
      "name": "Living Room",
      "host": "LivingRoom.local",
      "port": 7000
    }
  ]
}
```

Reopen the player and choose the receiver under **Output**. If the receiver blocks its feature query, supply its AirPlay TXT data in the target's `txt` field. The bridge sends audio from a dedicated PipeWire sink to the receiver. If the connection fails, playback can fall back to a local output. Set `SOMAFM_AIRPLAY_FALLBACK=0` in the shell environment to disable fallback.

Use only trusted receivers. An optional `password` field is stored in plain text and passed to the sender as a command-line argument, which other local processes may be able to read.

### Screensaver effects

Run `omarchy-shell jlmrt.driftdial fun` to show the audio effects panel. **Glitch** starts the Omarchy screensaver and applies a temporary effect to playback until the screensaver closes. **Mode** limits the effect to AirPlay, local outputs, or both. **Announce** also applies a short effect when the screensaver starts automatically. Disable it in the panel or run `./player fun set --announce off`.

## Network and permissions

Omarchy plugins run with your user account's permissions. DriftDial fetches the [station catalog](https://somafm.com/channels.json) on startup and when you open the player, reusing a cached copy for an hour. It connects to the selected stream or playlist for playback. Some playlists may use HTTP or point to other hosts. The donation link opens in your browser only when selected.

DriftDial queries local audio outputs and listens for Omarchy screensaver events. It only writes to the clipboard when you copy a track title.

## Development

From a checkout, run the tests with Python 3 and Qt 6 Declarative, validate the manifest, and render the widget on Omarchy.

```bash
python3 -m unittest discover -s tests -p '*.py'
QT_QPA_PLATFORM=offscreen /usr/lib/qt6/bin/qmltestrunner -input tests
omarchy plugin validate .
omarchy agent look plugin .
```

## License

[MIT](LICENSE). Original work © 2026 ltillegal.
