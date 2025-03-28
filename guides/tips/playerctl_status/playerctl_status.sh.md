`playerctl` is a command-line controller for mpris enabled media players.

`playerctl_status.sh` is a proof-of-concept standalone status tool that provides basic status info like whether music is playing or is paused, a scrolling title and some controls.

It consists of four scripts:
   - [playerctl_status.sh](https://github.com/bakkeby/dusk.resources/blob/master/scripts/statusbar/playerctl_status.sh) - the script that is run which waits for player status changes
   - [playerctl_updater.sh](https://github.com/bakkeby/dusk.resources/blob/master/scripts/statusbar/playerctl_updater.sh) - the script that is responsible for updating the status, started by `playerctl_status.sh`
   - [playerctl_status_click.sh](https://github.com/bakkeby/dusk.resources/blob/master/scripts/statusbar/playerctl_status_click.sh) - the script that handles click actions, called from the main click handling script \[[ref](https://github.com/bakkeby/dusk.resources/blob/c526e9c5f6380848736f682a6d61c2eca810b951/scripts/statusbar/statusclick.sh#L13)\]
   - [playerctlmenu.sh](https://github.com/bakkeby/dusk.resources/blob/master/scripts/context_menu/playerctlmenu.sh) - a context menu script that lets you specify which player the status should focus on

When the `playerctl_status.sh` is stopped / killed it is going to stop the `playerctl_updater.sh` script automatically and clear the status.

Example demonstration of what the status might look like:

![playerctl_status.gif](guides/tips/playerctl_status/playerctl_status.gif)

## Dependencies

Combined the scripts have the following dependencies:
   - [playerctl](https://github.com/altdesktop/playerctl)
   - [xmenu](https://github.com/bakkeby/xmenu) - for the context menu
   - [marquee](https://github.com/bakkeby/marquee) - for the text scrolling
   - [libgrapheme](https://libs.suckless.org/libgrapheme/) - for multi-byte character handling
   - `duskc`
   - `pgrep`
   - `awk`

If you plan on using this then expect having to tailor the scripts to suit your needs.

---

Back to [[Other scripts and life hacks]].
