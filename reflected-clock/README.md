# Reflected Clock

![Reference screenshot of the desktop clock](preview.png)

A passive Quickshell clock for a Wayland compositor with the layer-shell protocol (such as Hyprland). It shows the local date, 12-hour time and AM/PM, updating each minute. The transparent 275 × 120 panel sits 48 logical pixels from the bottom-left, passes clicks through, and reserves no desktop space. The screenshot is a reference supplied separately; the included digits are newly drawn, not identical skin sprites.

## Manual install and launch

Install Quickshell (`qs`) with its Qt 6 Quick and Wayland dependencies using your distribution's package manager. No Rainmeter installation, Python runtime, downloaded fonts or image files are required by the widget. From this package directory, in a POSIX shell:

```sh
cfg=${XDG_CONFIG_HOME:-"$HOME/.config"}
dest="$cfg/quickshell/reflected-clock"
mkdir -p -- "$cfg/quickshell" && mkdir -- "$dest" && cp -- src/*.qml "$dest/"
```

If `mkdir` says the destination exists, stop and check it; the command deliberately does not overwrite it. From a terminal in your graphical session, run:

```sh
qs -n -p "${XDG_CONFIG_HOME:-$HOME/.config}/quickshell/reflected-clock"
```

Leave that terminal open, or press Ctrl+C to stop. Nothing starts at login by default. If desired, add the same command to your compositor’s existing user startup script (only once). An existing clock at the same position may overlap this one; edit `margins` in the **installed** `shell.qml` to move this copy.

## Manual uninstall

Remove any startup line you added, then press Ctrl+C in the launch terminal, or run `qs kill -p "$dest"` with `dest` set as below. Do not kill all Quickshell processes. Remove only the installed sources:

```sh
dest="${XDG_CONFIG_HOME:-$HOME/.config}/quickshell/reflected-clock"
rm -f -- "$dest/shell.qml" "$dest/ClockFace.qml" "$dest/ReflectedDigit.qml"
rmdir -- "$dest"  # intentionally refuses to delete unrelated files
```

## Isolated smoke test

Run `sh tests/smoke.sh` from this directory. Requires Qt 6's `qml` runner (set `QML` to its full path if needed), `timeout`, and Python with Pillow. It stages a fresh copy under a temporary home, renders 11:58 PM offscreen without a desktop connection, checks the digit and reflection alpha values, and cleans up. This tests the clock face, not compositor placement or input handling.

`src/ReflectedDigit.qml` defines the generated artwork; `src/ClockFace.qml` controls typography and spacing. See [provenance](PROVENANCE.md), [license](LICENSE) and the [AI handoff prompt](AI-PROMPT.md).
